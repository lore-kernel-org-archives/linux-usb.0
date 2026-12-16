Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458781;
	b=WQJLCHf7iAgni9a328v94ljkjGZLC+c75vcG3mcFrRttZdA/Sg/DnIxS5Txc2E8iNyrl
	 5muV7U/kb7MzwnsIZcVI9IaFdOVadA1kCC8r4eodZG1WP2DVIm0uucjHcjZ+yJqrAmo5F
	 gXiibQf392/b5GQ5ZNpiQghrAAK6ZfBdfkteRutcZTgLYAd+vgE7k5wUF6RQp0cssjuj9
	 ICQQXO6WhoWOViMB98FG/OGag78RoNWJ1UrCARP5fL/O4Lq7Mk5fUNUYkS0u35nHEbLgV
	 gknP/Wdss+rHes9huhCS1dcb8S60cxQi9ZmveI/VOGetR8Zpcvjbk50XFEhxjt5KXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458781;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=kiBi00aqjy4lVkLAeb2tMMN9FDuWLs0pm3lqfJRj5gU=;
	b=YQQJRtLcXfvdcs2tWYypTuOxexeFIukdkMJo3g6l+1rjkGI7rnP8w9vXX5D1kTC6TI5I
	 2T3RRsSHGpOWgB89yLhFrlV+2N8Ss13QB4jqWJffkPzLarpTnGqJvgE/fG8xF/Br2Lxkf
	 5FXh9ulFc6+RvhRrZxBmZ16q1PFZ6C1lQKWJuYPdF38Jd4+qoVrUmt7wszzz3XrCjh7er
	 bwN+phbZsU4jZ55SsO8YJLoH7CbLm68Uf98lSlHMVxR6vKLn2c5rqVFmFRKIqKXCGkRIK
	 cd86gwLlxSkc2fi5uIdnxS5Ys1G1dIu4l11FfAKkdcbEPp/FZYrEboFvcFg4rVUqEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mNwF9CUX;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810B0606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mNwF9CUX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797458773;
	bh=u9riq8K9qujqXRJc+ssyVIB3Qd+PSiKXHKO7keUqNEQ=;
	h=From:Date:Subject:To:Cc:From;
	b=mNwF9CUX5MjcjD4+Z+ZlC368OBQi6uW7ZBhJ1mxCiKciA+9hcGywSUuGSNf2sC9aG
	 MFTzaeivKbw+oaDWQluw9h6K2CI5+X8GPxGcGAOLVw+m6DepjHWc9CqC1l6/OA5bd4
	 hdU0JgY75zNLZML2E6laIieRQ/ii5i9ErilDyp15zK3QqR91gDDReEWSAgXd0RGn04
	 V76mv5tXCeRn4YsUjhhtdEtagBLBsQxIszGkfL8hdMfVsGC3068iHYSklbouArfhZe
	 ry26D1od3051SUIGngWWsLKSyr9IJ3NDBk92B7o41gwrvqH3dWqNBoBYewvbG1ZEfo
	 4vB3I/WkKQYXw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0B62D17E0634;
	Wed, 16 Dec 2026 23:06:13 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id B64B548002C; Wed, 16 Dec 2026 23:06:12 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Wed, 16 Dec 2026 23:06:01 +0100
Subject: [PATCH v2] usb: dwc3: rockchip: fix gadget mode connection post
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
Message-Id: <20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6CMBREr0K69htaChhX3sOwaH8/UEVK2ooaw
 t0teAJ385KXmVlYIG8psHO2ME+zDdaNCcQhY9irsSOwJjETuai44CWYFxbgHd6xtxO09g2dMh1
 FUG0kD55CyrWsDFcksdY5S1WTp2TuM9fmx+Gpb4Rx696M3obo/Gf/MfPN+3Ny5sBB5pL4qeSFV
 uKCbhiUdl4d0T1Ys67rF1BCOu/uAAAA
X-Change-ID: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: Alexey Charkov <alchark@flipper.net>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 kernel@collabora.com, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6242;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=u9riq8K9qujqXRJc+ssyVIB3Qd+PSiKXHKO7keUqNEQ=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsjC1TEtbZtmWnL+2IJR4PqPsCMm5qErbUGH
 lL1261qixesd4kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrIwtUAAoJENju1/PI
 O/qatDIP/35laagE1y2CcVOVsBbltoGUAxJI59TQ7YeIlJ44LPs8Dt4v4p7eVp3KAkr/Plh6T4V
 y6GW1gkxJJnVdfQFfThrDSNgQHdZ6mginHqSAcTXb2LDzyriofgF3z+mY00Z9Ipv6JF4CIR2Kp0
 hzePm8mTO+ZAF8H6mQO9+6yhc9zJQnPHDP9QdDkmA8JDQ6dq4hi4vlbzONWy/9YL57Gk1nAGFyJ
 KxXrsKCRrO+sGC3JmLJMb8PauG4GSA1D4PdtECvuEucAfuBxwc7PBG61qEAgHP1Vjq6+bRWvoIm
 A5rug/w0HZuS9dUaX3gAexDaGBmSHKQisDm/2bKXQSzjFdt+7J2hesbk04shN13oL4xSz+9omlN
 JcR7jVy8LjMqS8V2K2r+L2ENIEA3MBbvONWDvV1UyZDs9T75j3Kf484olccjlqq7KrKuXa19Y6+
 aSKdWIQ2xo09RS5BDiXG03LknL7P7rOlqT2AFPJoUgDSpxzgFAqLiXU9AHNKt5XKpO/cZaxxglE
 E2gHyBdgW/xN/vLXK8O87muL+21GyEG5qmdNV/mcalaS/f7FqvwSdee4UnZBodR5E1AbH2mp2SK
 SDc1M31LiXo7vMQCp1Kc4bMhHOhpUJjJ9pO5Q+DQauXW1TDw/dwrDFnabMcyl5HAicbnyojM66w
 rRqBVbrpdhypSJpFAjlksHw==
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
 drivers/usb/dwc3/dwc3-rockchip.c |  2 ++
 drivers/usb/dwc3/gadget.c        | 20 ++++++++++++++++++++
 drivers/usb/dwc3/glue.h          | 14 ++++++++++++++
 4 files changed, 39 insertions(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..090a7879c6ee 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1715,6 +1715,7 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
 int dwc3_gadget_set_test_mode(struct dwc3 *dwc, int mode);
 int dwc3_gadget_get_link_state(struct dwc3 *dwc);
 int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state);
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
 int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params);
 int dwc3_send_gadget_generic_command(struct dwc3 *dwc, unsigned int cmd,
@@ -1734,6 +1735,8 @@ static inline int dwc3_gadget_get_link_state(struct dwc3 *dwc)
 static inline int dwc3_gadget_set_link_state(struct dwc3 *dwc,
 		enum dwc3_link_state state)
 { return 0; }
+static inline void dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{ }
 
 static inline int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params)
diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
index 25bf2794c1fc..b0cc10d48c56 100644
--- a/drivers/usb/dwc3/dwc3-rockchip.c
+++ b/drivers/usb/dwc3/dwc3-rockchip.c
@@ -66,6 +66,8 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
 			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
 			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
+
+			dwc3_gadget_recover_ss_link(dwc);
 		}
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..0168fe3b8ff5 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -140,6 +140,26 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
 	return -ETIMEDOUT;
 }
 
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{
+	u32 reg;
+
+	lockdep_assert_held(&dwc->lock);
+
+	if (!dwc->pullups_connected)
+		return;
+
+	reg = dwc3_readl(dwc, DWC3_GSTS);
+	if (DWC3_GSTS_CURMOD(reg) != DWC3_GSTS_CURMOD_DEVICE)
+		return;
+
+	if (dwc3_gadget_get_link_state(dwc) != DWC3_LINK_STATE_SS_DIS)
+		return;
+
+	dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
+}
+EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);
+
 static void dwc3_ep0_reset_state(struct dwc3 *dwc)
 {
 	unsigned int	dir;
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index 6c27cedadf66..c2809bce223a 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -151,6 +151,20 @@ int dwc3_gadget_init(struct dwc3 *dwc);
  */
 void dwc3_gadget_exit(struct dwc3 *dwc);
 
+/**
+ * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
+ * @dwc: Pointer to DWC3 controller context
+ *
+ * Moves the link from SS.Disabled back to Rx.Detect, if the controller
+ * operates in device mode with the pull-ups connected. Otherwise this is
+ * a no-op. Glue drivers can use this to recover the link after the USB3
+ * PHY has been reset externally, which may leave the link in SS.Disabled
+ * without the controller ever leaving that state on its own.
+ *
+ * Must be called with dwc->lock held.
+ */
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
+
 /**
  * dwc3_enable_susphy - Control SUSPHY status for all USB ports
  * @dwc: Pointer to DWC3 controller context

---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>

