Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130976;
	b=xSXCEqvUIUe9OsjiyvFyTOf0+s2+mDGtv86DlklLhZtMVDUs8pWhg4iCbVSaO8CkOE0J
	 c8p7sNUSwFvQ36LUdBotYHPzaFkIU1AvT6UBiht8PTgo6eAgiKxAvsP3pqsTs8N1LwRge
	 D0B9RUKeqB/G/nkGymYbgDXTmAJtNgegGBIrEqRzybUxl1dzbmsqloltxENPGh6Xm2TF+
	 nRKwq6pToszWrOiBFJKfMzCUvpL4Nb1CPBs8crjAHwKg2JKo2V7RU7YTAxgByQgYcmnEe
	 9YsUaEtCmOPNL4c3ecvt54piqIBLer41musxaf4kBnVLeQwpQG8Zb7zGvC34StxXp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130976;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=zJOm0i4qwoOsP8Wk2TjFAnB7gEMxoMypkMV7rmAwWtY=;
	b=e7PCBj4diLDyCuj8w6loDqt4NHiQ/zqYdd82mArWex5vqjS0Zyi+h+QmMUyPCBtYZN9X
	 2C+qrsenU5TJdO4WxmeUMYg8/pwxOk3VYpRtHQTvBCEGgNfIFNBIozCaS8ThPVfzXMLbZ
	 3rzwp65tDdWcmGSG4o8I7Yh1hahZaMqkjijv2JpNzVmFh6TrrXPERbaiWpsZNvNIPYrhb
	 6MiF6FnSNGLr2XksfdMKP+F7gAdKBiNK2qr/6Bgutt0SteoWecthusFVsdn/f2cw08JYx
	 8QwujbGDQfXvbBPoGqRQdRCdh/2YWOQcfJrjJMvr2Wd4dH3fa8sY2s5zsrv+xxCX+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EN1hfz0V;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEB3606A329
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 13:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EN1hfz0V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zJ
	Om0i4qwoOsP8Wk2TjFAnB7gEMxoMypkMV7rmAwWtY=; b=EN1hfz0V3OzhEjokbN
	eByxqAAAqg2VlrTS7FOoSD/qhsDZWWA1raJ/1sINHD0XpbX39FuuVyDjNd87UJHj
	kYJq+iTs+e5ZDizUenQDnaTZtiR5kGCQms5TRTf3kMS2kx702Mdlx4Iq6swBch6H
	3O5kfrUKDBF18h54HGgKH5kIo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S5;
	Tue, 01 Dec 2026 21:15:10 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 3/3] usb: gadget: fsl_udc: Register IRQ after allocating controller resources
Date: Tue,  1 Dec 2026 21:15:01 +0800
Message-Id: <20261201131501.3418743-4-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201131501.3418743-1-fuwh1120@163.com>
References: <20261201131501.3418743-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3KF4rtrykZr1DuFWxZwb_yoW5XF45pa
	13Gay3JrW0qFn3JFWUGw18ZF1fXrZrt3W8KrZrKr1fWr4Sy3s8Ary8AryFyay8JF93Kr12
	kFs5tFs7AF1DurUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY-erUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h6nR2sOyF4xcQAA3j

The interrupt handler can access endpoint state and the DMA descriptor
pool. However, the IRQ is currently requested before these resources are
allocated, complicating the probe error handling.

Move request_irq() after struct_udc_setup() and dma_pool_create() so
that the resources can be released in reverse acquisition order.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 29 +++++++++++++--------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index bf30c64e4983..398a4c19e86d 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2451,22 +2451,14 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	}
 	udc_controller->irq = ret;
 
-	ret = request_irq(udc_controller->irq, fsl_udc_irq, IRQF_SHARED,
-			driver_name, udc_controller);
-	if (ret != 0) {
-		dev_err(&pdev->dev, "cannot request irq %d err %d\n",
-				udc_controller->irq, ret);
-		goto err_exit;
-	}
-
 	/* Initialize the udc structure including QH member and other member */
 	if (struct_udc_setup(udc_controller, pdev)) {
 		dev_err(&pdev->dev, "Can't initialize udc data structure\n");
 		ret = -ENOMEM;
-		goto err_free_irq;
+		goto err_exit;
 	}
 
-	/* Allocate the pool before programming the queue head address. */
+	/* Acquire the pool and IRQ before programming the queue head address. */
 	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
 						  sizeof(struct ep_td_struct),
 						  DTD_ALIGNMENT,
@@ -2476,6 +2468,14 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		goto err_free_setup;
 	}
 
+	ret = request_irq(udc_controller->irq, fsl_udc_irq, IRQF_SHARED,
+			  driver_name, udc_controller);
+	if (ret) {
+		dev_err(&pdev->dev, "cannot request irq %d err %d\n",
+			udc_controller->irq, ret);
+		goto err_destroy_pool;
+	}
+
 	if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 		/* initialize usb hw reg except for regs for EP,
 		 * leave usbintr reg untouched */
@@ -2518,18 +2518,17 @@ static int fsl_udc_probe(struct platform_device *pdev)
 
 	ret = usb_add_gadget(&udc_controller->gadget);
 	if (ret)
-		goto err_free_setup;
+		goto err_free_irq;
 
 	create_proc_file();
 	return 0;
 
-err_free_setup:
+err_free_irq:
 	free_irq(udc_controller->irq, udc_controller);
+err_destroy_pool:
 	dma_pool_destroy(udc_controller->td_pool);
+err_free_setup:
 	struct_udc_cleanup(udc_controller);
-	goto err_exit;
-err_free_irq:
-	free_irq(udc_controller->irq, udc_controller);
 err_exit:
 	if (pdata->exit)
 		pdata->exit(pdev);
-- 
2.25.1

