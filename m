Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469614;
	b=aI2zgc7irpXzCc0RlQcTKupDhbpykmObNRadr3N8qYpPNT35HKzCqMQr1Ac823DKl2YV
	 IdH3Umap7ekSKTWz3xSGrIDf4wfEUQfljM/9XFrgnToqc19zRJUlOnNQH9lxvrhPKJT0q
	 AmzFTy3PWOwLAcBHJ//0AhSJh+WMjngNq0w5+6s0TeuxKg+EQuiGdoTj6gzzHCKzhaWCJ
	 bYWyRC5h8gjf7Ui8qeOXaVHNmSUvP7Iy8hqyIeid05YP/apBuxAAjRe2XNnbxuesG/Q8g
	 reiv0eqkVQAxA41T5BOUVhSnjlE3BnVMMME5ytMdSnYB6qF/stdi7d3C9lJIBydw42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469614;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=cOuFYldg+0nwu+9eCozrrXcTVknwerc5QR6w5qXHDME=;
	b=daxmYZRzF/iP/d+K3ogwV4kxVRvAM79yZuoCLS77YdalRK8xih6bdtPYrUHs89Xv3U+V
	 tKFrKca2TWRscKSH++fIymhPin8xLpfPDio3urYXDZeF33a6i7Db67F9D7BQRrNSt+GSQ
	 swPA73xI1BaVpmUXO6gflo2HPdRTOQshQgI47fi2HxZAtLgxjVhHneH/u/E7eVpIaGSWp
	 cWNrbtV8U9bTvpI4Ohug2BKEybd4y6QnZJT1CRc1cIxeZfU0Ah+HN4CePZtuP0IWPvbZZ
	 vl6CDhQZFDrqD07IUwyZ6/doaGuZv4Sr5PScP4/eZIKBaIoBGXGU0KzCg20Kvp+DXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=160.236.53.25
Received: from mail-m1602365325.xmail.ntesmail.com (mail-m1602365325.xmail.ntesmail.com [160.236.53.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A4B606A687;
	Mon, 28 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A4B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 727d9ec41;
	Mon, 28 Dec 2026 22:53:18 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Pawel Laszczak <pawell@cadence.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH] usb: gadget: cdns2: fix DMA leaks on start failure and remove
Date: Mon, 28 Dec 2026 22:53:11 +0800
Message-ID: <20261228145312.184861-1-yongchao.wu@autochips.com>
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
X-HM-Tid: 0aa2bd243d6b03a8kunmf2c82d96603423
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTExMVklMS0hCQhkfGE5LHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkxNTVVKS0tVSkJLS1kG

In cdns2_gadget_start(), error paths after cdns2_init_eps() skip
cdns2_free_all_eps(), leaving the EP0 TRB segment allocated when
dma_pool_destroy() runs and leaking the DMA pool memory. Add a
free_eps label to release endpoint TRBs on those error paths.

In cdns2_gadget_remove(), free the 8-byte coherent EP0 buffer
allocated in cdns2_gadget_start() with dma_free_coherent(), covering
both device removal and IRQ request failure in cdns2_gadget_init().

Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
---
 drivers/usb/gadget/udc/cdns2/cdns2-gadget.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
index 8719f1f86..b23f320c2 100644
--- a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
+++ b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
@@ -2336,7 +2336,7 @@ static int cdns2_gadget_start(struct cdns2_device *pdev)
 	pdev->zlp_buf = kzalloc(CDNS2_EP_ZLP_BUF_SIZE, GFP_KERNEL);
 	if (!pdev->zlp_buf) {
 		ret = -ENOMEM;
-		goto destroy_dma_pool;
+		goto free_eps;
 	}
 
 	/* Allocate memory for setup packet buffer. */
@@ -2363,6 +2363,8 @@ static int cdns2_gadget_start(struct cdns2_device *pdev)
 			  pdev->ep0_preq.request.dma);
 free_zlp_buf:
 	kfree(pdev->zlp_buf);
+free_eps:
+	cdns2_free_all_eps(pdev);
 destroy_dma_pool:
 	dma_pool_destroy(pdev->eps_dma_pool);
 put_gadget:
@@ -2418,6 +2420,8 @@ void cdns2_gadget_remove(struct cdns2_device *pdev)
 	pm_runtime_put_autosuspend(pdev->dev);
 
 	usb_del_gadget(&pdev->gadget);
+	dma_free_coherent(pdev->dev, 8, pdev->ep0_preq.request.buf,
+			  pdev->ep0_preq.request.dma);
 	cdns2_free_all_eps(pdev);
 
 	dma_pool_destroy(pdev->eps_dma_pool);
-- 
2.43.0

