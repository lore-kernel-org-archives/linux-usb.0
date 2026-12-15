Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348057;
	b=vu2kuZEGo6ZgbxXyn2VukM0wweHU7tgOlRFV0vL9hI9sKN3J5sw/jldXprUGNL9jO0L/
	 esdE2yrOvdm8L31f5VUeZhH1F71TrgTCL34sqLoZCmCOj5c9mbbW3CKj73wCqGWuR0dUM
	 T8qD3jML7lW/ARZaVMy8ddVplToyqEgEYAonMh+wdpUTjKA11hhhA2tGaKwCRbWAVg0ea
	 v86oh+Il3XUIz0x5zhbYexAeva+1Heu0VhI+L92GOzpRJ5ZQLmTQnZV6n5mQEcrcqxUdy
	 Gpu5jBTjFVXzapjCVMgyaY0jN69fzOuuWbjB0OYl+Bmx5P8Xgyk2Pn7jmWoQraN07cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
	b=UF04k4+AMSO/E2zg08yvCy6YysLFWCFcfQ0nXzdhdu4jR+x15EdTLlFdcm/t+eqHzQNI
	 62kDu3hRQrD685++Y/L3R/wf8quRQtPOZUI/k9IOtBgKyk9cL/P873FrFLGYXaJQ0jra6
	 hfH2D3yRmTIRply5YsURxrxydFsBurkK3hrVA1RR1g1r/0Im/xbbO6oP1u5z6wCOwzs4f
	 csuJ6lsh90h2GBRa64K/D47UG1XbWRZLx5NSk3Q7lOhXS4o/NYSLaVw/23A7QFuPo0643
	 BdkdB0HHK5wemQel9WOeQM3Y+CqPnaOC2hxRl57sxnfUeI8BB1ygkA9IOsQQo+VqjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IIU9YG4A;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C15606A334
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IIU9YG4A
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so12929421fa.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348056; x=1797952856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
        b=IIU9YG4AemPnOvmeM9rVF0WB+74R4qlDBdJr/Y2CSGNe4C99DWnxX3FviZCLyGmE+U
         8Jy+aqgbo1e5XtxkQrmBDf3RUqTWAVPJGIEiy512HYa72SZodb2dnfE81nCqHZLz1uSd
         aBNv85vmXWtSQxxxrADnNgWFdlLi1dxr7YTas=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348056; x=1797952856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
        b=o5oSW1ifU7JZZbOIqXuEaJBojCan8ZFv2+t8QHo3Owcy/GKQa1sK8s2pj14bmdVbEe
         CrV9Pe5N2ODZa+jOPXnHjk8LZLvnUZNMpqRKbkXcRdNTrHbNcPDP4Kene/fvoAvM2V1j
         d69gVlZ7l1GPC7guHvtCFMzO+A1hNOMF2QeYV7ncBS87u14ZXICSWiSQUgyUp9ozZ6wp
         z/k6mS4eQh7BjMEkjdystT+HabnHs6dkWl1u0cNsUfOBfWmHQR9dC/zgKmZPy7znWuUB
         abXDayQDJ88RUkLtfkghHCVgJv2HKMZPDxZK/LEtURYMIVWEOVNwmTBRMByIcP6XIQEj
         he7A==
X-Gm-Message-State: AB4q+uFAWpgp8a5L+kJUfiKYWmYqkP1qPN8qA40v9333KfPvACzsCxk9
	nPhub/uSBrtk3bpU0DBUJGBu8WCszSbtU+GnTiMuKGG4ST/OzC1eOYUWF1p8Q/eCYg==
X-Gm-Gg: AZFdTZfHNUBTJmM19zv4SVtBoNBFG9wAs4vWNaq3ZgWZEfoQQwo2QBl1QlIWwVBdhVj
	jtpHN46GWxgm8F9/0ocWKMCiI+rkiT3D/uC+rFTttIuu1RDmJYaBEeduRjYwxHEUKRYjAOj6AmB
	b4aYX8wSz31rNcC4t/MY9hZ0je4gl3+v8xWbzFdW9XEW/JRt5THg/RiuKWvTEATlYIx+2PhY87N
	GqyCoAmU1FB05ej81ea7qtEJtpiwUEfZrKa9UUEpiRSV3F4dnz4IkOvpuE5cPeC7B/bQNXWmr5I
	KmyNW70/HK7f9ENwAIE6h1stjVvGU8vt1ylmwq0ZXrgZVYtfCYu0R3gIcUXBLa4MSf7acQjwr+B
	JFiHjtxZlRcQ3O1BBd7YwKli/u5JS1IWw224hgFliLS6mM4LACJ4GiZrgmdFsJ7TJqYr2vfcS/q
	er3znVJfagxUuMKoZtaAFiN0a8KW7xBFelw5Yl9mdmcNw/nN1Co0TfqChAyFrZQOJuEb/aJsQmV
	RQ5whsF/OuSg3//4OtRh6xrK9k+372XojgvkcgYfUuRPeM0FxPpwADNeKK2Bl9XanWkD/9NDs3d
	qqFUVs+VijwVsVwm1C0OyV+Aa7iHGQyE3DAvfPnDRgEcwEB7VCd9eBkFkwwwpXTSLx1+LOjNio6
	YtIuvVp4GOQ==
X-Received: by 2002:a05:651c:3612:b0:3ae:28ac:6df with SMTP id 38308e7fff4ca-3b877cb7344mr7860671fa.5.1797348055653;
        Tue, 15 Dec 2026 07:20:55 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8db105bf3sm5263641fa.37.2026.12.15.07.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:20:55 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 15 Dec 2026 15:20:49 +0000
Subject: [PATCH 1/2] usb: common: move of_usb_get_phy_mode() into
 usb-common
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
Message-Id: <20261215-usb-common-v1-1-b8cf586ae8a2@chromium.org>
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
In-Reply-To: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.15.2

Currently drivers/usb/phy/of.c is built into the kernel image when
CONFIG_USB_SUPPORT and CONFIG_OF are enabled. Since CONFIG_USB_SUPPORT
defaults to y whenever HAS_IOMEM is enabled, drivers/usb/phy/of.c is
built in unconditionally by default on every DT-enabled kernel, even
when the USB stack is disabled or built as modules.

Move the file to drivers/usb/common/of.c and build it as part of the
CONFIG_USB_COMMON tristate, like the other of_usb_*() helpers. Fold
of_usb_get_phy_mode() into the main CONFIG_OF guard in
include/linux/usb/of.h alongside the other usb-common OF helpers, and
drop the now-obsolete obj-$(CONFIG_OF) += usb/ entry from
drivers/Makefile that commit 3d6159640da9 ("usb: Make sure usb/phy/of
gets built-in") added specifically for drivers/usb/phy/of.c.

Every caller of of_usb_get_phy_mode() already selects CONFIG_USB_COMMON
or depends on USB or USB_GADGET (which select it).

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/Makefile                 |  1 -
 drivers/usb/common/Makefile      |  1 +
 drivers/usb/{phy => common}/of.c |  0
 drivers/usb/phy/Makefile         |  1 -
 include/linux/usb/of.h           | 15 +++++----------
 5 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/Makefile b/drivers/Makefile
index 0841ea851847..129f7eb8bbc0 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -108,7 +108,6 @@ obj-$(CONFIG_USB)		+= usb/
 obj-$(CONFIG_USB_SUPPORT)	+= usb/
 obj-$(CONFIG_PCI)		+= usb/
 obj-$(CONFIG_USB_GADGET)	+= usb/
-obj-$(CONFIG_OF)		+= usb/
 obj-$(CONFIG_SERIO)		+= input/serio/
 obj-$(CONFIG_GAMEPORT)		+= input/gameport/
 obj-$(CONFIG_INPUT)		+= input/
diff --git a/drivers/usb/common/Makefile b/drivers/usb/common/Makefile
index 8ac4d21ef5c8..99f2c6932ac7 100644
--- a/drivers/usb/common/Makefile
+++ b/drivers/usb/common/Makefile
@@ -5,6 +5,7 @@
 
 obj-$(CONFIG_USB_COMMON)	  += usb-common.o
 usb-common-y			  += common.o
+usb-common-$(CONFIG_OF)		  += of.o
 usb-common-$(CONFIG_TRACING)	  += debug.o
 usb-common-$(CONFIG_USB_LED_TRIG) += led.o
 
diff --git a/drivers/usb/phy/of.c b/drivers/usb/common/of.c
similarity index 100%
rename from drivers/usb/phy/of.c
rename to drivers/usb/common/of.c
diff --git a/drivers/usb/phy/Makefile b/drivers/usb/phy/Makefile
index ceae46c5341d..b6fe807970a7 100644
--- a/drivers/usb/phy/Makefile
+++ b/drivers/usb/phy/Makefile
@@ -3,7 +3,6 @@
 # Makefile for physical layer USB drivers
 #
 obj-$(CONFIG_USB_PHY)			+= phy.o
-obj-$(CONFIG_OF)			+= of.o
 
 # transceiver drivers, keep the list sorted
 
diff --git a/include/linux/usb/of.h b/include/linux/usb/of.h
index de42f14bd280..510aeb96db06 100644
--- a/include/linux/usb/of.h
+++ b/include/linux/usb/of.h
@@ -15,6 +15,7 @@ struct usb_device;
 
 #if IS_ENABLED(CONFIG_OF)
 enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0);
+enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
 bool of_usb_host_tpl_support(struct device_node *np);
 int of_usb_update_otg_caps(struct device_node *np,
 			struct usb_otg_caps *otg_caps);
@@ -30,6 +31,10 @@ of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0)
 {
 	return USB_DR_MODE_UNKNOWN;
 }
+static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
+{
+	return USBPHY_INTERFACE_MODE_UNKNOWN;
+}
 static inline bool of_usb_host_tpl_support(struct device_node *np)
 {
 	return false;
@@ -64,14 +69,4 @@ static inline struct device *usb_of_get_companion_dev(struct device *dev)
 }
 #endif
 
-#if IS_ENABLED(CONFIG_OF) && IS_ENABLED(CONFIG_USB_SUPPORT)
-enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
-#else
-static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
-{
-	return USBPHY_INTERFACE_MODE_UNKNOWN;
-}
-
-#endif
-
 #endif /* __LINUX_USB_OF_H */

-- 
2.56.1.987.g2ec0ab4260-goog

