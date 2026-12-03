Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.195.24.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312996;
	b=dFnYYocrYB5/vmqdGrAAPf7Adq9i5axwLt4XuCFlVB5tOyE6ZhODgXqsme7iWosytQni
	 M9T0AaKIlnYN62KQ05Krf5TrEbli6ng9GHjDR+AJyYhSKFq/Rx9sSwZ5p1mifGJygtymh
	 VVYQOdTx1bONpjUkvK1lVRu1VKfuZxT/ApuEH3W1CsJd7DPY8ODmhH79TagXFMKr5YCZE
	 Zfs02DIr9pzFwAwzO4D/IE99KC7TeNQta/0eFW4wGLK7cRvqj2we4DWWiuVcWpPTmT8sd
	 KbRlbi06kQQVKOZADFsL96MGlm0dkk5YTZkhO6PVygq84W/AdRazRk+bixGAwcs2dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312996;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=Z1M+9pGdhZlvYfcjp4jtoH3FnNR7tq7ayZP+qG98RqI=;
	b=FV4uIZEJys1zkmC+eJKl5+g4UBQEuk+S8dCgA/9pjB8coDrRqf8Wm8UXQ5le0xMgMHOP
	 Cbo6AVzZvLhdYxNPSqTwLzjk1W7l7A5jxrz3ycvGek0ooP5uVQ8+N7cADgjbOtIwUfaVt
	 TpFe2Oi0a/li5sxPvTECHfjPM1/LXUWMikTbtj66dAyhrOQ+jz4Vr3hOb98lt1tCDswaz
	 sWYJxN7cugZESNO5KZWZ2XtOKS0ubpiQFJ+OonBwly40fdFzzjAro1KOjIXPkzfSFsHym
	 iXukDBSNikBlWM1snNGfoes4v+crXJxR+dVZbSkUlo67V1XaqubkLacqJ5V/rUbAI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=45.195.24.36
Received: from mail-m2436.xmail.ntesmail.com (mail-m2436.xmail.ntesmail.com [45.195.24.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CD9606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 15:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 57009df73;
	Thu, 3 Dec 2026 23:49:44 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	linux-usb@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH] usb: cdns3: gadget: fix missing ZLP for ep0 data transfer
Date: Thu,  3 Dec 2026 23:49:39 +0800
Message-ID: <20261203154939.1039614-1-yongchao.wu@autochips.com>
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
X-HM-Tid: 0aa23c98ec5f03a8kunm94de82d71cc27
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGh8ZVktLTUNPTEhPGhgdTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tJT09PSFVKS0tVSkJLS1kG

When an ep0 data stage IN response is an exact multiple of maxpacket
and shorter than wLength, the queued zero-length TRB is never processed
because the data TRB lacks TRB_CHAIN, causing continuous IN-NAK until
the host times out. Set TRB_CHAIN on the data TRB to chain it with the
following ZLP TRB.

Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
---
 drivers/usb/cdns3/cdns3-ep0.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-ep0.c b/drivers/usb/cdns3/cdns3-ep0.c
index e29989d57..23ca1bb1f 100644
--- a/drivers/usb/cdns3/cdns3-ep0.c
+++ b/drivers/usb/cdns3/cdns3-ep0.c
@@ -42,7 +42,8 @@ static void cdns3_ep0_run_transfer(struct cdns3_device *priv_dev,
 	priv_ep->trb_pool[0].length = cpu_to_le32(TRB_LEN(length));
 
 	if (zlp) {
-		priv_ep->trb_pool[0].control = cpu_to_le32(TRB_CYCLE | TRB_TYPE(TRB_NORMAL));
+		priv_ep->trb_pool[0].control = cpu_to_le32(TRB_CYCLE | TRB_CHAIN |
+		    TRB_TYPE(TRB_NORMAL));
 		priv_ep->trb_pool[1].buffer = cpu_to_le32(TRB_BUFFER(dma_addr));
 		priv_ep->trb_pool[1].length = cpu_to_le32(TRB_LEN(0));
 		priv_ep->trb_pool[1].control = cpu_to_le32(TRB_CYCLE | TRB_IOC |

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

