Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.129.254.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290110;
	b=ZmmOkdDBxWFU4J6dZeOJ/isY5dvfKcR2aZ9HHwbIyhtnhYNwrIsRiWAl5nsHk6J9LTfm
	 uKuf6E/DOUz8GoN25KZ8oCDOq3LXGCh6R7P/sBjUhfRgEM17vvshM4qrYN60Mdl+XWHrT
	 CL9yVpG9lD/6dDirLmY/ZrbqY9184hDkLREPEUJ3lUiAD4u1QYTNvASB5f6Vj74RMn6bF
	 3jGS1pj9Bk8zfmy50KHrR7mz0Viqt1/3eijvbT9wlcxpJ1ZmQtv3r3bAhZ8ure7uNnLsu
	 zM7bF3eot5vJtM21s/gFHB6eYXC6SiC1asExwv9v1FdZhz+b+U6KEaIi3tCjwYkX3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290110;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=VCbpsd2Bc08opF2p+hTuxKgImXBkuIxTKIPGH5aUKx8=;
	b=XIgJm4wDgjngDz0i9XnCUHDOjWujmGWbbEQ9o1lri0i/1bcDyPg7ostYI1vo3sSy/ULs
	 WzhiZoPz1maxXSxUbih1vbIOzSn/M4eKcA/jjJuxmx+VI6pbhH2BQFKMu0w0rYhedPUUh
	 UggGhuM+AE0rBsnV+710UMgblkxolpGz5etfyGW8K8fd3L87qibRKr5MXskFHZqMx26kd
	 zDOgtVFNcmJeIqk6Pz6o6kC2JsrGFREYnLZo/QItxyaslT8GfS2lHv8u/TT9lfWzw1rvf
	 gwyv0RSVkjcjukKZEDYCLoUblD7s8Gp6G0w6O472q4vx7FA4gnhOqySss6ca82HTx4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=103.129.254.126
Received: from mail-m254126.xmail.netease.com (mail-m254126.xmail.netease.com [103.129.254.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7973606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 13:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7973606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725201208;
	Sat, 26 Dec 2026 21:01:38 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Pawel Laszczak <pawell@cadence.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH] usb: cdns2: use 32-bit write to disable ep_ien in cdns2_quiesce()
Date: Sat, 26 Dec 2026 21:01:32 +0800
Message-ID: <20261226130132.1271043-1-yongchao.wu@autochips.com>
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
X-HM-Tid: 0aa2b271494203a8kunme0953cf34f6ca1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGkJPVh1PSx9NS0pLSx8ZHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkxNTVVKS0tVSkJLS1kG

ep_ien is a 32-bit register where bits 0-15 control OUT endpoints and
bits 16-31 control IN endpoints. A 16-bit writew() in cdns2_quiesce()
leaves IN endpoint interrupts enabled on disconnect or UDC stop.

Use writel() to clear the full 32-bit register, matching the rest of
the driver.

Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
Cc: stable@vger.kernel.org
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

