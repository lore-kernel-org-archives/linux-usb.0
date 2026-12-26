Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297182;
	b=dBEDTSw99SkqAvEXk+5YWKQLhdBfVFTrgoMXIEsfJzm/zNarsr/CwXQV0tzeOOMuxNVY
	 P3HdqBvnm194r8PrR7VKnryI2gzVkIs/qt/bSAqkURS1N656GaQEfEBPPfR9MiuNSkSUO
	 k9s3vuKqHjjIbdscjN+TuHp6Axjp+OOUkcR4o6lcw4bnnuqE19bjnu5Vis/XmwHgYlwBX
	 F4qgW7jytDZZ7t5fDl5jpJ6+61RJ+d7rWvqYpQeIUmyxeNyGPUtq3JzprDTvfzvl1CiGQ
	 eyQetTDMYEKr/ZEfYas9uZsIh8ypfeA7XJDCBb3Gp/qEG1vmCivoLm4Nbx4ymJCoQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297182;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=iuPa2cL0OLWVhyQ0C8nYd2ZDlhTtQpnNPCA9vTlFdIw=;
	b=oSlInS1fJUcqTBYwoP/okZ59LCMwttlAMgzi4J7g1YEKiq+MHkb+Z/sEc/NKQ8KG1oAW
	 kDpB2S3PKYH9suzTvlClAxURm/2FW3TZjSfYZY+kAzwAwBRUMqr8ArjDCUUh7G0YHwcdn
	 K/NyrqcuGSLuApBo/YTyiLLLsT+Om3NsdLpEsPOGmidSs/5QrZVt9q2EACgF0TM0SFnI4
	 +/xLbZ+AOjds1T9xuMcezHwjf9466fTy5qq7IgdchcDRgyU1YJCECSaaQg4GJyDxsitOe
	 unVYUWzHtsH8hC0pvrjSaXPxFOAHvC0T1uES3kpBRUTdZJoYkX95jINSbWwUyqGJu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=156.224.83.77
Received: from mail-m8377.xmail.ntesmail.com (mail-m8377.xmail.ntesmail.com [156.224.83.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D14606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 14:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7252ce977;
	Sat, 26 Dec 2026 22:59:29 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Pawel Laszczak <pawell@cadence.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH v2] usb: cdns2: use 32-bit write to disable ep_ien in cdns2_quiesce()
Date: Sat, 26 Dec 2026 22:59:12 +0800
Message-ID: <20261226145912.1347188-1-yongchao.wu@autochips.com>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2b2dd2cc903a8kunme4e698f04ff49a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSB5KVkMaSh1IT0lIS05CQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkxNTVVKS0tVSkJLS1kG

ep_ien is a 32-bit register where bits 0-15 control OUT endpoints and
bits 16-31 control IN endpoints. A 16-bit writew() in cdns2_quiesce()
leaves IN endpoint interrupts enabled on disconnect or UDC stop.

Use writel() to clear the full 32-bit register, matching the rest of
the driver.

Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
---
 drivers/usb/gadget/udc/cdns2/cdns2-gadget.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
index 8719f1f86..94de83304 100644
--- a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
+++ b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
@@ -2036,7 +2036,7 @@ static void cdns2_quiesce(struct cdns2_device *pdev)
 	/* Disable interrupt. */
 	writeb(0, &pdev->interrupt_regs->extien);
 	writeb(0, &pdev->interrupt_regs->usbien);
-	writew(0, &pdev->adma_regs->ep_ien);
+	writel(0, &pdev->adma_regs->ep_ien);
 
 	/* Clear interrupt line. */
 	writeb(0x0, &pdev->interrupt_regs->usbirq);
-- 
2.43.0

