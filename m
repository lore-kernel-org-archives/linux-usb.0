Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130981;
	b=LP3gMLvrr78Rq3FXGgUqwcHSctymBp186GePJcc1QVGQ0DAoeywNPJlEigRINC/TdzKc
	 uwgiBVZc3xQAgC1NdQ04e7iCIRCEE3P4Q0CAf4l9qnO3mwaxwusohzJtTXKup0plUXzd3
	 byCD5/mxbLv+2NvjpyqLLS46liOJRh0ynnJpdJFTjEiN3Q0IWdCDpMtH9nU1jkrspXBLp
	 E04p2n0yIhGCoB3ujSzbXNVjdlanNAjDCljYkJqm7N0vK1/FNk1GR8XHMfqI84JqOBOkb
	 /9GvVHwuHkOzNHGT3XSgcCXIrHvZCLx7DL3q5d/NJmvOELPk0FM63R3o34nD+WgtveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130981;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=HDgm14SVGREKc6pwiHagd6ej+EnLzCqDzmn3g3N32GY=;
	b=KBX+wQKbg9k8bLVG+HxvEhmBb3U1xAFU9/Ry5/H+ox42senvJMgDZ5sgyoe3qq7TdNSU
	 fuDZ2lgDHelP0Wt/YkmkLvOMa4PHoaGHXLz59xBkYhgjF95V4YwFblm0jmzT7nN+LIf9t
	 BivlsZufiZpaRwYM9hYC2Vo4RjxZAUhlfnVVVdQKYsejs1GJUA3Y51EFSZyTpySNfpGYv
	 1rplHRtfbq6DS++9I2cc/EBavNZyCkYS8GSeY0FpIaKA8KI7pNcw8sMTyqUBEnLAdhPcF
	 jJR3o6sEJ5iLmCvFmG9rom5ZDRCPSkOVCTLTtPtDd4bheEkm4Sk2PThVBfERF4ksInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIVfnik9;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6C1606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 13:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIVfnik9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=HD
	gm14SVGREKc6pwiHagd6ej+EnLzCqDzmn3g3N32GY=; b=LIVfnik9MQHisW/CCD
	ezQtIlyxNrxZrGyaWOAprA5NUaz5ePaC74mrdjCi0afe83F0POh2Z6WpB+G0f1DE
	kRMk2Iec/vX8DHHl0UCJNM6/9gbG5+Qa3kltKnDP4vYf8UeWt77KgoaU+s8lhxbB
	Vy5oyDnRf9k6Nl2MKN6/eFxRM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S3;
	Tue, 01 Dec 2026 21:15:09 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 1/3] usb: gadget: fsl_udc: Fix incorrect freeing of DMA queue heads
Date: Tue,  1 Dec 2026 21:14:59 +0800
Message-Id: <20261201131501.3418743-2-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrtryUtFWrur4fGw4ruFyDKFg_yoWkWFb_C3
	48Wr17Wr1Yqw1akr17W345ZryI9r18Xrs5uFnYkF43AFyYga12qw17Xr95Wa15ZFWDZFs5
	Cw4kJay2yw4IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUb_Ma5UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h2nR2sOyF0xNAAA3m

struct_udc_setup() allocates queue heads using dma_alloc_coherent(),
but frees them using kfree() if a subsequent allocation fails.

Use dma_free_coherent() instead to correctly release the DMA memory.

Found it by code inspection. Compile-test passed.

Fixes: 4ab2b48c98f2 ("usb: gadget: fsl_udc_core: check allocation return value and cleanup on failure")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..ae65ff89e4a7 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2290,7 +2290,8 @@ static int struct_udc_setup(struct fsl_udc *udc,
 udc_req_buf_alloc_failed:
 	kfree(udc->status_req);
 udc_status_alloc_failed:
-	kfree(udc->ep_qh);
+	dma_free_coherent(&pdev->dev, udc->ep_qh_size,
+			  udc->ep_qh, udc->ep_qh_dma);
 	udc->ep_qh_size = 0;
 ep_queue_alloc_failed:
 	kfree(udc->eps);
-- 
2.25.1

