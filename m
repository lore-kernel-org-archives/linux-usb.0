Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294113;
	b=lVkz/KQkkH5/MFnaQKsG3xY4gY1El25ciDWkYvWqzOVcU7oIRLkI7rwC+RX109DPCmuU
	 jGDAecUHH1uMWbzJxxf4rHnL1TEg7pELvCmH6noaMO+1TnlJtq3hoQNhqjufeR8Rc6Qyy
	 8OU+JEjXNARpqBmo+yw16CKi6GWcjP+/uYWEejb0uSkiiBcm9LfnEpLRPtN7lH1oc+8Nq
	 pEHoAaef3qhN+ZNJO3f8FZ9SxVQ6dskGTIEn4PSmxpfGaQCBeF8VFWj4skcZ9BSTDrVcS
	 bVbagKrBkEtJzNfrzyGYrmXbPwxY128c1FVpO5LPyq6DUjGNjlM0A08VWG6/dYd/JUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+4+AtAYDw78gJ/88NuJwXFxBe8EgWvzNtjScz/Wi2mQ=;
	b=0/4GcLASNZNvjb/9ZB4W4H25ixnT2qj7eyLPxFH41AGd5y7jGvbK8esSWSFp2qO1+Vyw
	 MJifzdqfAPQLaQiv8OETsVDgZZalfl4YfI4Eb+m0lo7RfrzwT+4+Z0hXJQq95Bvou9DUb
	 nQN87SnvItNEXVXdTR26ACydgERlz+JBgwX1UztChG2sIckwsot9DrQVBj9oXKQFBo5lI
	 EcpmUOh4uPsJ1ynvF4yFdGCUDCkunKU6OlPa98tQWHILCmKUtOwASme1AxGSYOpVDEW3l
	 8Jlc/jTA87veiSHQBlEbvbdb3dpXqzIp7qHt4kRxZM+XkbVWbO4IDIoecByOtdVcilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=huNEQ8nd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334E1606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 00:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=huNEQ8nd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797294110;
	bh=PhiSDHX2lS2N6UggWNTx/blX0d/Zvoyj5bNBfmokI0I=;
	h=From:Date:Subject:To:Cc:From;
	b=huNEQ8ndD22zMHVeG60tACkgLnDgllCkieyKw+qBkl/Akyg4e0AaGtZVTyv+5yadU
	 Cbm8dvm7MtjnkeWjQZQFxS/tgLmMhBRpKLKE5L8gIBsPE1n3JskcHhIa44ZFDLJYmd
	 dAt3sYUpBYJwZoHWUTpWK5qxYkquwGK33/MHp+eVwQCt59VMCL3zLptjEQX1MfeZMQ
	 eqCkJaXFePzdURot8yyf0POOvQ0XPSTcCag9kDWVJTYdm00Vl0P8SMJicBdOO2qZq+
	 /4yOUdgmVfQdS4749FpOJn6RrPJDSM3XkbXhbHeoWwMKlwoG3TP2Mg+rD5eTK7V1Db
	 vSpMki274qRyA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2CBE017E0183;
	Tue, 15 Dec 2026 01:21:50 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id DB32948002C; Tue, 15 Dec 2026 01:21:49 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Tue, 15 Dec 2026 01:21:43 +0100
Subject: [PATCH] usb: dwc3: rockchip: fix gadget mode connection post PHY
 reset
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN0QqDMAxFf0XyvIDtnMJ+ZeyhprFmA5Wk2wTx3
 +22t3vgcs4GxipscK02UH6LyTwVcKcKaAxTYpRYGHztW+fdBeOHzqgzPWmUBQdZMYWYOGMYMis
 qW9ld00YXuKGur6GoFuXy/GVu9z/bq38w5a8b9v0AN7XGfYgAAAA=
X-Change-ID: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: Alexey Charkov <alchark@flipper.net>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 kernel@collabora.com, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2826;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=PhiSDHX2lS2N6UggWNTx/blX0d/Zvoyj5bNBfmokI0I=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsgiB2/E1Cpy566+PZ4fnSbHHo1RL0pruK45
 uFvIzkNSjrHIIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrIIgdAAoJENju1/PI
 O/qaODwQAKPzdn85RZXII0nnjDpYcpq+Ic4+4HmSHqdaYSwepnORwZBUXXl5ZwXZL4liNNYk0sB
 ukybvN3PVrZQGwTvwlim8kBPmX+7NCDLBLveQvfX7JB6RT7VV6On3bPR8ADhQAVEer6qmPB4C5y
 Qo0S0bksTqMs7SkLqNNEMcCmWKKA33yBmcHCDekOPuFlDSOxkYOxu7QEvQRTWMn5iCrk+2SMQ0O
 zmYnSxpQ39/jN302T7Hj/CFAaAsD/cnSDwO1TT6IEpBbNwWYr19cE9jZS473n6nKIrj4ecmYuDu
 N8kIqoIU/V/5nQG3cc0indhW/ZFBduX2GvmlgLOeBZxqpK1fb7Ro2JNh73zWoPaN8pzIn0YgluJ
 N+T5LBgwzrDfM21OmrWxPoABmLp4jzF1avzr/6yHy+026RrL724yzFU/fY8/8bvMIO0O3ATErnv
 3NuxpwVECsDWvXkrko05auKvO8v5pS7QKK4LVS9S8Sv9dHvXkX80e4L97qCsaU2TTu2MVNRQLYu
 nns8uqB4CrCwPyhgXN1prOck0nmemiMb8oFRP1dczO6BNBHG3qQaMzyEECWUcw06w3It4GHQ0i3
 PUDNC475JmhP+zlBz1z13jxciXy8cyBCjE6WimLKw/MfuzsWOc69GoQjEB2ufbeviwVMDcY4TsL
 HkPa7gyj+JnX66AaZ3WkvgA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

Gadget mode does not come back automatically when replugging the USB-C
cable in swapped orientation due to the involved PHY reset.

After some debugging it turns out, that this can be worked around by
forcing the software controlled PHY VBUS signal in the following order:
high -> low -> high after the reset (initial falling edge is important).

After closer inspection the problem is that the port ends up in
SS.Disabled during the reset and does not recover from that. The falling
VBUS edge generates a disconnect event and dwc3's disconnect handler
then moves it back to Rx.Detect.

Instead of doing the VBUS trickery, which would require some wait
times, just directly reset the state back to Rx.Detect after the
reset when necessary.

Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
speed up processing of the main problem fix. The gadget mode fix
contained in [v18] was completely different from this fix, as I figured
out the actual root cause in the mean time (see patch description).

[v18] https://lore.kernel.org/all/20261021-b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/

Considering the patch is different I start at PATCHv1 again.

I will work on the other comments on v19 post-work separately.
---
 drivers/usb/dwc3/dwc3-rockchip.c | 7 +++++++
 drivers/usb/dwc3/gadget.c        | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
index 25bf2794c1fc..2c860ca67881 100644
--- a/drivers/usb/dwc3/dwc3-rockchip.c
+++ b/drivers/usb/dwc3/dwc3-rockchip.c
@@ -66,6 +66,13 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
 			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
 			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
+
+			if (dwc->current_dr_role != DWC3_GCTL_PRTCAP_DEVICE)
+				break;
+			if (!dwc->pullups_connected)
+				break;
+
+			dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
 		}
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..6fe27b654098 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -139,6 +139,7 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
 
 	return -ETIMEDOUT;
 }
+EXPORT_SYMBOL_GPL(dwc3_gadget_set_link_state);
 
 static void dwc3_ep0_reset_state(struct dwc3 *dwc)
 {

---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>

