Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121688;
	b=lZikTe2haO1XiNRKNEA1Cl5GFo6hv0VzlxtIHrKldtsI3mOrbQ7PHy943rKvLLaUBG+2
	 Q/hvg54jntEuTpEUd9uHhjpL1IMJxWxwx7m+3guSAXGGwDygJ+E2ZReMTKi4C/4Bp7BBT
	 4rRBkVU/SOdyNl+0s0yqXQaYAcSACwxO24cbQriBnA5F/xKv2jBloyOErnZcmXAACE+LS
	 YA4/Tmsk9LDmpX+DdWPAMj7tMDV0LL2dlxqg6V6VmZuDcGAK/HUHAjCAPS7kOF5kPdtBl
	 swY838O6OqcgVASqWizrGsm5MxQZtWLh8c28jdgO4vOL+j6ZSdhS26xG4Gbf8Te6lxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121688;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=sR1aIgiCnRcmZW3QgFD0GKCVAvaC1F8uCTcxTSHbUyM=;
	b=g0Y+ELUXODqn8v24DdQ2qxJx2IAJOuOfigXnWcRmpKx3p+waJyIGqjynY2Qdus/tfUDt
	 Tg+IvUqGRs8ohb0sURzAvKfV0LXwEGbaTLGbEfqvGNWc45ioHcVZwR17PtiObysfZasvI
	 gNB+H5iyfE9HT0k9heyXurKTfy8KlFozY1wr5lNmersa2lNE8+zxLgk/QxWlehkqGjZYJ
	 Sq4Ns+nIbqodBnP2dKwXqKw34R/AgM0DN7Y5Cizuy74Aks9f0QOwdvH+kUg75xDXGwiN4
	 P2YU7Yi/KX7Uo70xg6Tikfz4FTw6mv6id53e2YhhaOz7/5KC00Vn6DOywRMijcevovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="YO//s0vG";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69888606A333
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 10:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69888606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YO//s0vG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sR
	1aIgiCnRcmZW3QgFD0GKCVAvaC1F8uCTcxTSHbUyM=; b=YO//s0vGcsV/x5CyMV
	mXF6UHKP3tXzsFkYwUzhqPZjDiA8zIYvJdKvT/fc1FZ9P1goVJ5t8YnJeJzMTjAn
	g20z3mQs90UkCm4PRR3U++65PfG+V8ohIt9AlIC4GHzpUVXfEs40ugDvW9OuCoyW
	zRzzGnIFJwzUth3JLU/kqey2w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3X8bSow5rBggYLw--.15394S2;
	Tue, 01 Dec 2026 18:39:15 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	haoxiang_li2024@163.com,
	X.Xie@freescale.com,
	arnd@arndb.de,
	leoyang.li@nxp.com,
	balbi@ti.com,
	sebastian@breakpoint.cc
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] usb: gadget: fsl_qe_udc: Fix gadget lifetime and probe resource leaks
Date: Tue,  1 Dec 2026 18:39:11 +0800
Message-Id: <20261201103911.3309038-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3X8bSow5rBggYLw--.15394S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48Gw4DGrW5JFWfWw4kJFb_yoW5ZF1DpF
	WkGayUtrWUAFWvva17Ar1kZ3WFyws7tryxKr4xKFWxZ3WrX34xXr1Utr1ayFW8XFW8uF42
	qanrK3WrtFZ7ZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U16wtUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RR8HGsOo9RQhAAA3f

qe_udc_config() allocates an endpoint parameter block in MURAM.
However, failures in qe_udc_probe() free the controller without
releasing this block.

Furthermore, usb_add_gadget_udc_release() drops the gadget
reference on registration failure, potentially invoking
qe_udc_release() before probe has finished unwinding. This can
result in a NULL pointer dereference in complete(), use-after-free
and double free. A similar lifetime issue exists on removal.

Initialize the gadget immediately after qe_udc_config() succeeds
and register it separately using usb_add_gadget(). Release the
initial gadget reference only after the remaining resources have
been cleaned up on probe failure and removal.

Found it by self-developed static analysis tool. Compile-test
passed.

Fixes: 3948f0e0c999 ("usb: add Freescale QE/CPM USB peripheral controller driver")
Fixes: d77c1198666d ("usb: gadget: fsl_qe_udc: convert to new style start/stop")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_qe_udc.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_qe_udc.c b/drivers/usb/gadget/udc/fsl_qe_udc.c
index 603c77ff129f..bca063882863 100644
--- a/drivers/usb/gadget/udc/fsl_qe_udc.c
+++ b/drivers/usb/gadget/udc/fsl_qe_udc.c
@@ -2461,14 +2461,14 @@ static int qe_ep_config(struct qe_udc *udc, unsigned char pipe_num)
 static void qe_udc_release(struct device *dev)
 {
 	struct qe_udc *udc = container_of(dev, struct qe_udc, gadget.dev);
-	int i;
+	struct completion *done = udc->done;
 
-	complete(udc->done);
 	cpm_muram_free(cpm_muram_offset(udc->ep_param[0]));
-	for (i = 0; i < USB_MAX_ENDPOINTS; i++)
-		udc->ep_param[i] = NULL;
 
 	kfree(udc);
+
+	if (done)
+		complete(done);
 }
 
 /* Driver probe functions */
@@ -2493,6 +2493,8 @@ static int qe_udc_probe(struct platform_device *ofdev)
 		return -ENOMEM;
 	}
 
+	usb_initialize_gadget(&ofdev->dev, &udc->gadget, qe_udc_release);
+
 	udc->soc_type = (unsigned long)device_get_match_data(&ofdev->dev);
 	udc->usb_regs = of_iomap(np, 0);
 	if (!udc->usb_regs) {
@@ -2579,8 +2581,7 @@ static int qe_udc_probe(struct platform_device *ofdev)
 		goto err4;
 	}
 
-	ret = usb_add_gadget_udc_release(&ofdev->dev, &udc->gadget,
-			qe_udc_release);
+	ret = usb_add_gadget(&udc->gadget);
 	if (ret)
 		goto err5;
 
@@ -2614,7 +2615,7 @@ static int qe_udc_probe(struct platform_device *ofdev)
 err2:
 	iounmap(udc->usb_regs);
 err1:
-	kfree(udc);
+	usb_put_gadget(&udc->gadget);
 	return ret;
 }
 
@@ -2637,9 +2638,8 @@ static void qe_udc_remove(struct platform_device *ofdev)
 	unsigned int size;
 	DECLARE_COMPLETION_ONSTACK(done);
 
-	usb_del_gadget_udc(&udc->gadget);
+	usb_del_gadget(&udc->gadget);
 
-	udc->done = &done;
 	tasklet_disable(&udc->rx_tasklet);
 
 	if (udc->nullmap) {
@@ -2679,6 +2679,8 @@ static void qe_udc_remove(struct platform_device *ofdev)
 
 	iounmap(udc->usb_regs);
 
+	udc->done = &done;
+	usb_put_gadget(&udc->gadget);
 	/* wait for release() of gadget.dev to free udc */
 	wait_for_completion(&done);
 }
-- 
2.25.1

