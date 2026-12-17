Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536867;
	b=C1rgulq2FdhhLqEUh6h5bUZ47C1Isbl6E5n3qc/FFBGThT8ny48zwT7Xp9KoKtkd4r3B
	 GPB3Fr733WzESiXg9jvcCVdTI0sJwL0A3FsADotk0hKjHygydUD0wC2kCgySgjT2THaFC
	 c0zwEvKinDnXf5s9Y7wkHy1/svNN3ib5PH6V+9/p0Nyf+agTmuwVYpnGKxlF2JaAoForU
	 kEk59oN1knCEwe85clp1Ksn0T4U0thO9iXpjdxce/KmS/TWhPVWcxCP/yN/zaIPASblNI
	 08vP85eV5RZARi3oBl2L21g8gg1ZGlsXWnoSK3PzM4KO2C+mjwVXByihKkByxeb8PKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536867;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8u32M1NmIGQvS4+A6Gb2pm6pCR5JiMhUISCAbMdReqI=;
	b=e1q2vW5Ur5QsRML1N48ADDEgNqw6xBwxLkqk7u7hBl8uBWJB29Jl+LdnpLm26wRwEtzS
	 rO2roJMax/WeS3UTqvjU3cV6w17opHwVLD6CpLGgL+CShGZOGEci0F1zFSNpN0iE1Zcjp
	 fKiiCH6ZQIn7QJ+9lWMOd7pejIyzxXVjxmBoGbHAsLdZyBufgXXKSApHYY/Y2rnmtPZTp
	 3NmPJLubIY36+O2pxURJ13s2WYYA2QUKtLnLh9F5Nbm8wTgfjgEZaGGWn8yzQA8RcpRP9
	 mB72ti6mBYR9/7lxCt4DeFtvQXiITPT6RjscLykNNMRWHjTOw1fxnz3cC9W0uwHatQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DXx5exwZ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774FD606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DXx5exwZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797536864;
	bh=K3NgaKlwEEo3g80Zb/qtdj4fNhBfjHjxBxOwbfyNULw=;
	h=From:Date:Subject:To:Cc:From;
	b=DXx5exwZy0kW+f9ihdmvFzSUoZdFs8fXZW67sPs1dJ6yG4Zt672YR6aRDRRQ7irld
	 yHwbz6sWv9FdDOSG50HmxlA0EQN/wAFCJWOPIvKqBVUFrEmQjnvTGchYPg2T/dcUvR
	 y61mnaZxx8zLGwh6VkK2bi9ZchN0BKTNwR4qVrfcFQ2gTGmx8H7GOJOR1Ljc2v9lTM
	 6weud7i7nTBGEHNGzpvQkPF+BklKOW7MCeOrVkD+MTn4DSX0XRY9cPmuMEbCzQfAgU
	 jvgfe2AXORtUr2Z6Twte/m6Cqtv+qaSZ8nboKjMgKBK3m7jTUAWdf4n0nDR6G/e44y
	 0rbs/kQJOTd7A==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9866717E0183;
	Thu, 17 Dec 2026 20:47:44 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 516FC48002C; Thu, 17 Dec 2026 20:47:44 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Thu, 17 Dec 2026 20:47:41 +0100
Subject: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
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
Message-Id: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOyw7CIBBFf6Vh7ZgCfbryP4wLCtMWH6WBipqm/
 y7UjXGluznJybkzE4dWoyO7ZCYWvXbaDAH4JiGyF0OHoFVgwlJWUEZzUHfJwRp5lr0eodUP6IT
 qcALRTmjBogt3mRWKCsxk2aQkpEaLwVxnDsc3u1tzQjnFdjR67SZjn+sfnkbvz0lPgUKWZkirn
 PJGsL00l4tojBVbaa4kznr2GS5+DLMYZqpsq6quS15/h5dleQECBTXuRwEAAA==
X-Change-ID: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: Alexey Charkov <alchark@flipper.net>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 kernel@collabora.com, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7649;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=K3NgaKlwEEo3g80Zb/qtdj4fNhBfjHjxBxOwbfyNULw=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGskPGCB000W0zEwmQ4VweQ+CMsQe8NgLst2D
 dxYJWvP0tI4CIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrJDxgAAoJENju1/PI
 O/qab7EQAIidhD1oRTHRoh64nnQOd85+S1d9nYzUYMKuoMtVs8Bye0e/cfqPHLONvYqeKSgx7Fm
 npiYvHW2MEF38agt1r0LGopKAiJ22Vrg68MXp7qwnop40wYKMs43HSLP+0T2+oVIKzmstrYs5eR
 /1jy6A3VNxBIB9LzsPkSKtM24p+rAaEpp0XMNQVq6LVhz62WsdshZ23Fwe2h4kowJi1KUdQXhWy
 BALAzyl5SuSuHGpxrAd07dBwdhnjWU/NdFu6wipOxfwUCmjkv6KHxLVMhsqWjYHZKr1I9OLQkjQ
 E80CO5L53wTUDV30HscQP+v/rQ36mlY6sdppATzfkWRVFEBrJKSRRTT8w8h++qN5N+KIQDtSqgk
 hoj4DSMi18Xgbw4kMH1palLRpZsQXph+hX/7dUoFJ1CdsoGu5KjzsogvM30OJn5W3MTYgecRHiM
 O2B60DV95rKjwNKbq+KB2e9+Sc1h50sW5sJXworM5fzap3Z5ADld6RYH87i/tAEriu5ZUYchuH0
 RXIBBhu1EBcYI5xmPDMYlPkMHZ2VsPvS+eb+CClaNet3c7y0CmFHjTp00MCwdJlsPA8XST54iek
 D9klc57ycZA3gXp+2KalT0kuDAdl68oPecwV95O2oJwEKBAGVIc9LdUDbknreCGgZBwzHH1gJgy
 mDzlwC/1xeM8n3UD2XA0fzg==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

Gadget mode does not come back automatically when replugging the USB-C
cable in swapped orientation due to the involved PHY reset.

The problem is that the port ends up in SS.Disabled during the reset and
does not recover from that. A falling VBUS edge generates a disconnect
event and dwc3's disconnect handler then moves it back to Rx.Detect.
Such an edge can for example be generated by forcing the software
controlled PHY VBUS signal.

But having to force VBUS on, then off and then back on again makes no
sense when we can just bring the state machine into a good state
manually. This also avoids the necessary wait times for the VBUS
changes.

Add a new helper function to the dwc3 core for this, so that the glue
code does not need to poke into dwc3 gadget internals and the
requirements are documented.

Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
speed up processing of the main problem fix. The gadget mode fix
contained in [v18] was completely different from this fix, as I figured
out the actual root cause in the meantime (see patch description).

[v18] https://lore.kernel.org/all/20261021-b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/

Considering the patch is different I started at PATCHv1 again. IMHO it
is something for the 7.5 cycle (i.e. fixes branch)

I will work on the other comments on v19 post-work separately, as these
are fine for the normal (for-next branch) and independent of this fix.
But the Sashiko feedback nicely shows it would be good to have the
__must_hold annotations for some better locking analysis :)

Testing was done on ArmSom Sige 5 with USB gadget network exposed. I've
tried USB3 cable in both directions, USB2 cables in both directions,
back to USB3 and all work at the expected speed. I also tested adding
with 'maximum-speed = "high-speed";' added in DT and that also works.

Changes in v3:
- Link to v2: https://patch.msgid.link/20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com
- Check DCFG for SuperSpeed, as link state 4 means Disconnected in
  HS/FS (Sashiko)
- Return set_link_state() error and warn in the glue driver (Sashiko)
- Move glue.h declaration out of the skip_core_init_mode section
  (Sashiko)
- For the Sashiko race condition, see last point from v2 changes

Changes in v2:
- Link to v1: https://patch.msgid.link/20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com
- Check DWC3_GSTS register instead of current_dr_role (Sashiko)
- Check that state is DWC3_LINK_STATE_SS_DIS (Sashiko)
- Create a dwc3 helper function for the state recovery (Sashiko)
- No special handling for disabled/failed PHY (Sashiko), as the
  SS.Disabled check limits this to links that are already stuck
- Do not fix race condition reported by Sashiko, this is a pre-existing
  issue in dwc3_gadget_run_stop(), that should be fixed separately
---
 drivers/usb/dwc3/core.h          |  3 +++
 drivers/usb/dwc3/dwc3-rockchip.c |  5 +++++
 drivers/usb/dwc3/gadget.c        | 24 ++++++++++++++++++++++++
 drivers/usb/dwc3/glue.h          | 17 +++++++++++++++++
 4 files changed, 49 insertions(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..c600e27024e3 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1715,6 +1715,7 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
 int dwc3_gadget_set_test_mode(struct dwc3 *dwc, int mode);
 int dwc3_gadget_get_link_state(struct dwc3 *dwc);
 int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state);
+int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
 int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params);
 int dwc3_send_gadget_generic_command(struct dwc3 *dwc, unsigned int cmd,
@@ -1734,6 +1735,8 @@ static inline int dwc3_gadget_get_link_state(struct dwc3 *dwc)
 static inline int dwc3_gadget_set_link_state(struct dwc3 *dwc,
 		enum dwc3_link_state state)
 { return 0; }
+static inline int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{ return 0; }
 
 static inline int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params)
diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
index 25bf2794c1fc..e7776dfedebd 100644
--- a/drivers/usb/dwc3/dwc3-rockchip.c
+++ b/drivers/usb/dwc3/dwc3-rockchip.c
@@ -58,6 +58,7 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 {
 	struct dwc3 *dwc = &dwc_rk->dwc;
 	u32 reg;
+	int ret;
 
 	scoped_guard(spinlock_irqsave, &dwc->lock) {
 		dwc_rk->phy_reset_active &= ~BIT(port);
@@ -66,6 +67,10 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
 			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
 			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
+
+			ret = dwc3_gadget_recover_ss_link(dwc);
+			if (ret)
+				dev_warn(dwc->dev, "failed to recover SS link: %d\n", ret);
 		}
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..88188f4d29ff 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -140,6 +140,30 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
 	return -ETIMEDOUT;
 }
 
+int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{
+	u32 reg;
+
+	lockdep_assert_held(&dwc->lock);
+
+	if (!dwc->pullups_connected)
+		return 0;
+
+	reg = dwc3_readl(dwc, DWC3_GSTS);
+	if (DWC3_GSTS_CURMOD(reg) != DWC3_GSTS_CURMOD_DEVICE)
+		return 0;
+
+	reg = dwc3_readl(dwc, DWC3_DCFG);
+	if ((reg & DWC3_DCFG_SPEED_MASK) < DWC3_DCFG_SUPERSPEED)
+		return 0;
+
+	if (dwc3_gadget_get_link_state(dwc) != DWC3_LINK_STATE_SS_DIS)
+		return 0;
+
+	return dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
+}
+EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);
+
 static void dwc3_ep0_reset_state(struct dwc3 *dwc)
 {
 	unsigned int	dir;
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index 6c27cedadf66..c7767a73d8c7 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -69,6 +69,23 @@ int dwc3_pm_resume(struct dwc3 *dwc);
 void dwc3_pm_complete(struct dwc3 *dwc);
 int dwc3_pm_prepare(struct dwc3 *dwc);
 
+/**
+ * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
+ * @dwc: Pointer to DWC3 controller context
+ *
+ * Moves the link from SS.Disabled back to Rx.Detect, if the controller
+ * operates in device mode configured for SuperSpeed (or faster) with the
+ * pull-ups connected. Otherwise this is a no-op. Glue drivers can use this
+ * to recover the link after the USB3 PHY has been reset externally, which
+ * may leave the link in SS.Disabled without the controller ever leaving
+ * that state on its own.
+ *
+ * Must be called with dwc->lock held.
+ *
+ * Return: 0 on success or if nothing had to be done, -ETIMEDOUT if the
+ * controller did not become ready for the link state change request.
+ */
+int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
 
 /* All of the following functions must only be used with skip_core_init_mode */
 

---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>

