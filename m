Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365336;
	b=hx3l8BmuDhuppm8/X2xFHDybMCzoh6lN08vw6UyPIkHngWB0p/U/YTzrE/eXoDtLO2Of
	 bBt+YAfTVtfQrjQMsLmSoBlvuCcOgoPkacgyJTiyIk4z8HjM+t+axkSPkopX2mKny7lEJ
	 3A/j7vj1Vv2sDU0e8ft1Dgqph4wv1hOc2gtObE01gZFaGYJEahha754Tubx3fB+khwnkP
	 QGtYfSJnK45RDyJRWRRZKhUxtppt+2B57mR5MYLDsd0x9QCDqYBuKZuObvtEtC3PHpPx0
	 dv8WzzwAeXipWpZB+aWFIy0/doHONvyZ139u2PJY9Ie0/dUt0yobjGTY7+nPPjUIpBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365336;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=K8PZmlD+2mVrrxB9TG5R9VPnOT176stTDt4CcsVDPc0=;
	b=gGGQ/xyzdX1k7plkpmnZI1GUyLJINWs+3JfiUWqA57TrjXCHn+yZ1IMeIEAznIcaR6UZ
	 MNzDibwKasVwlzKEZdFPej/Za0YndFrdPGKZBfWwqSUYG+TVoP96VqD/ZPOy5en00TENn
	 oeH/tHHRoqlgiYAQUAp04obJlXom91bMNMN+JZ6y3W9ylbr3RzNuk6UX6OjRn0E/0G6Wb
	 XlR7deNzxk0503mj7JPXSdnp/UY2V6f4FX2zSwF7iLWv5KpEC7Aihe1+WhRQ4TzY9K+Uz
	 metrlief1xK4PinnaGnwq3j2WqG4f+tlIBLur12XE6sl8lkJACucDc4YjMPHHTyIElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OMRGYzdA;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5457606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 06:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5457606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OMRGYzdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=K8
	PZmlD+2mVrrxB9TG5R9VPnOT176stTDt4CcsVDPc0=; b=OMRGYzdAxtuVSQlgY6
	KTuHrw/pToAXMPRUHym7PdhLrRUbCL2LxwjDNN+PHsq2cZ/MMgFiJTKNEN/omw1O
	IJxTyA7fTlxuNkq6Z2piAqw5tZZ/jFqcayTqrmNtxGrD7gPLdDFCNUbjZSO6uhsA
	8W54kfvdTHoLBxrCQV92hxFzU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3X+ytWxJruODoNA--.25569S2;
	Fri, 04 Dec 2026 14:20:30 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	jiashengjiangcool@gmail.com,
	shuangpeng.kernel@gmail.com,
	christophe.jaillet@wanadoo.fr,
	yun.zhou@windriver.com,
	zzzccc427@gmail.com,
	nab@linux-iscsi.org,
	balbi@ti.com,
	bigeasy@linutronix.de
Cc: linux-usb@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] usb: gadget: f_tcm: Free data buffer on read queue failure
Date: Fri,  4 Dec 2026 14:19:52 +0800
Message-Id: <20261204061952.1513011-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3X+ytWxJruODoNA--.25569S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtry8KFy5Zr1rCr1kZrW7CFg_yoWkJwcEgF
	4F9r17Gr4Ykws0gr4UK3y3Ar47Gan5ZFn7WF4vgFy3CFW7X393Awn8Zrn5Ca4UZr4xGryD
	C3s3tasI9w1xJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj0zutUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Q9hAWsSW69EtQAA3+

uasp_prepare_r_request() may allocate a data buffer. If
usb_ep_queue() fails, uasp_status_data_cmpl() returns
without doing cleanup, resulting in a memory leak.

Jump to the existing cleanup path to fix this.

Found by a self-developed static analysis tool and
compile-test passed.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/function/f_tcm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 9e6d4f39900a..7f520137d966 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -682,8 +682,10 @@ static void uasp_status_data_cmpl(struct usb_ep *ep, struct usb_request *req)
 		if (ret)
 			goto cleanup;
 		ret = usb_ep_queue(fu->ep_in, stream->req_in, GFP_ATOMIC);
-		if (ret)
+		if (ret) {
 			pr_err("%s(%d) => %d\n", __func__, __LINE__, ret);
+			goto cleanup;
+		}
 		break;
 
 	case UASP_RECEIVE_DATA:
-- 
2.25.1

