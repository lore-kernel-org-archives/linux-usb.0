Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372949;
	b=pamTZpo1N5rxn81ZZOEmIkwrdmD6vuMFMIXUfkfmtB8Ck46nyZOsz/f3RgVK0IobN89m
	 V+sdl40J1tbWqhN6KSf86pp/IWnJkOzjMnuCMm42wle2f9jbRatfa+yEsyLBfviZyS5Tm
	 HL2wMgwQKRLe6N6GV4A2ikXeoyKhinInNVbQAWGNJO5v7mJDsDjk8ZkcoNFk8g/3O8PLK
	 d+4NUHvRnZOHNa9kFFSMWl6Z9RJCcv8QHxkofuEMvdKyt2PiR411Tt/XSBCx/qp50fraF
	 ruiN12tlzF/8yt5M23ARTBZ6lwFqMc8eHyFP+MuFpH2Qbbn4nBEs55S0kWTJPwBevug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372949;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dUZjN4FC+ZFAzbN24QPKsqroZF+Dnszi0alHmURaXuA=;
	b=QWhR7nuEft33ZWngNfgZ73Nb3RL8pWxswTL9jt7VEzQUmrcDeoxQR2IPB+rFiF67vHdE
	 UXI5uG2Mm4Ev9lCKKh/zXIhRYo7a6rJYlni3Pr60kTUWNrCC7SukT7FonEekuByYD/7WP
	 h3HJg1xCwcoMZd6IuMFov89lvxls4qIH1bPPrigfJBpNKe2cncr3K9QZmblCewi1r+T7M
	 u0sHwPnkt7u8IP8KW+dssVPp+5jAioaUgO/hr+EHCnYWc8gyciMNCKPYJonAE8+RgXzam
	 jg9rYBl5dqdi7Mt+NOdlr8qmlKnoN6yiYE5odE1iEHN9MvcreKsPLvE6Ws24AKxmCug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E002606A322;
	Fri,  4 Dec 2026 08:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E002606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: bf423bc8efbc11f19a56ed5b684f684d-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:abea9ed1-15dc-44fd-995f-3d91a39bb06b,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:f620c129e61ddfbe43b1ad9a9927a5f6,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: bf423bc8efbc11f19a56ed5b684f684d-20261204
X-User: huyuming@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huyuming@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 872861609; Fri, 04 Dec 2026 16:28:56 +0800
From: Yuming Hu <huyuming@kylinos.cn>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thinh.Nguyen@synopsys.com,
	Yuming Hu <huyuming@kylinos.cn>
Subject: [PATCH v2] USB: dwc2: shut down the wakeup timer before removing the HCD
Date: Fri,  4 Dec 2026 16:28:01 +0800
Message-Id: <20261204082801.1382976-1-huyuming@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261124024516.2621743-1-huyuming@kylinos.cn>
References: <20261124024516.2621743-1-huyuming@kylinos.cn>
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

The wakeup timer is armed from hardirq context (WKUPINT, 71 ms) and its
callback dwc2_wakeup_detected() ends up calling
usb_hcd_resume_root_hub(hsotg->priv) when the port is suspended.

dwc2_hcd_remove() invokes usb_remove_hcd() and clears hsotg->priv before
it reaches dwc2_hcd_release(), where fd772af9512c ("USB: dwc2: shut down
wakeup timer before freeing HCD state") performs the
timer_shutdown_sync().  If the timer expires inside that window, or its
callback is in flight while hsotg->priv is being cleared,
dwc2_hcd_rem_wakeup() passes the NULL hcd to
usb_hcd_resume_root_hub(), which dereferences it without a NULL check
and oopses in softirq context.

Shut the timer down before usb_remove_hcd(), so that an in-flight
callback always observes a valid hsotg->priv and any later rearm attempt
is ignored by the timer core.  The timer_shutdown_sync() call in
dwc2_hcd_release() is idempotent and keeps covering the probe error
path.

Fixes: 7359d482eb4d ("staging: HCD files for the DWC2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuming Hu <huyuming@kylinos.cn>
---
Changes in v2:
- drop the comment above timer_shutdown_sync() (gregkh)
 drivers/usb/dwc2/hcd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 2e1927dfa..fcfc2ec5d 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -5377,6 +5377,8 @@ void dwc2_hcd_remove(struct dwc2_hsotg *hsotg)
 	if (!IS_ERR_OR_NULL(hsotg->uphy))
 		otg_set_host(hsotg->uphy->otg, NULL);
 
+	timer_shutdown_sync(&hsotg->wkp_timer);
+
 	usb_remove_hcd(hcd);
 	hsotg->priv = NULL;
 
-- 
2.25.1

