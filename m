Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883610;
	b=Mbm/RAGWNt6sMQojrXvu/hZvkTE2ZhLcCsibqXMwGJSdsprRU20L7K7pKptP3ILVDoSf
	 skSnNS+rZ16FSNjmDIWrlFAsvX266JhZ6eYkfke/cvinOIqS3PY70RAi3AbUTu1HWzm2V
	 cAhOOy0ND76zjjswavRhaLiEl0fCavLDYJsDsMD8IORrwvd6GY9Jkc02xmAZ1MXvLcGCZ
	 ZWhique4PTkrnBynU39C/sNQHrpmO4qIEW14CsLszF4xjgtajO3pOXCE8qHVQEY3J2Iw8
	 64vNbiTRy5jdMPcxKjEBog1wxeMR/1dV1frgDgyaI0OyfCCUvne8AflHJ8aYm+9KUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bFwrs8fCPplqDlXY18IRfevd8WIb0SsludSCaMFvNIM=;
	b=WKxuyk6UbhgAC2ZhgqSXX1w6QpfoX1pbC1UoENA5K5MsTKOpNQwGOK1QjnY4ePuFNyt4
	 6/JdCpiPk+QSkx1rHzs6K0hnAZYeDTUrID240GEfuKg2lh9GrZ6d66IYdLOF0uAWMVbe/
	 /W3n2sT+6c+r2JsVzliTnkr5JvEuo9fMWqXiQHkfFv9w0slwWzAU2f8DJdGXrL7vMo6E4
	 D1dRmFYAoAIVWG9YxCXk1YtnMg02Sjul5hDs+QTlfkKKw/9SWVpcsq5SLusMr0no09xIw
	 DVt2MECkiweK+FIbudcNDKW33zwA/iO5/CXF7QfRFJZmbtJx/jLZSy+WNZk/UByWY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taLyT+8v;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB9606A684
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 09:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFB9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taLyT+8v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3381396f8f.2
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 01:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883608; x=1799488408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFwrs8fCPplqDlXY18IRfevd8WIb0SsludSCaMFvNIM=;
        b=taLyT+8vzPKTM8woGyHQo74E9YGz9SipByFnvDp+42iwkbq6odwIl01Bax2LN8R5yo
         dMA1iRKEi8VunJTfQFCJz8Gstvae1r3AV9knv8YucCzAh0b0k4SozPt03JBbiAAxzb3H
         K73PNXW4nrbqsAJyz9PSP/QwmJoC+hCXbCsJw/KOlpTniLPuXmqKJkrTS5QHBtBhziHb
         ZCbs3XcBjXf/Z/4LqcpklEA1F8gd3sc7i/pvYIXibgjdKBOYcIXTtYjLfDd2UxXl7Y3r
         9l5hqKZwH7LIcR6TUqGSUfRN40TVmzv0RscvOJkxHTJLYXfb5IMuHlWDyQbhcAZoQsny
         DdTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883608; x=1799488408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFwrs8fCPplqDlXY18IRfevd8WIb0SsludSCaMFvNIM=;
        b=nNeZ45RdfmfuVoxYY0ugrbMBaAuVCAYOtUIvB6JIv29/PIc+BIC0c5Ul+EVgcGjThI
         cUMpAC76U2oknFdaQ8qwUGRvUKPky8WnyF3uxq4ZSRtiL8J1ZHcaABQkBK++9HMfG3t3
         jiak4ZYiDwWUOX87HZLLw8HIzCPmyu0hXT7sdwtHdEsBVVw6bScUBvsuswbpfAokZ0S7
         rd/hELHuCG36QEY1xsMyQIXgtuDksxtQ/twiSQDZVKY6nHJT0pYOiEE8eDkkH/Y/iIvq
         alVgCuKiOa9BCHh5DVy1x2BOmCQYHK6dgHrQiuL8o6sqC3or7e4BvPq1LFm3fQkrdjPb
         Q/jQ==
X-Forwarded-Encrypted: i=1; AL+hErEIMIO2c6WDDXw3vaNijXPBi88p9fIhZ1J7XW9dpT3AoHyMgzmQrAOx4F871K3K7ybHy0JGvbcRhHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+OzVss79YJ+iPkl69bpHn1CFSe88FbMtwu/TaXBLL9UiIqoES
	ZhYl/rNwY7j9hGe7OEFwbYsLBv0oL9b/MDL3VX0E2yCaTmmLIB/G2eER
X-Gm-Gg: AZFdTZdjq1x6OMGCvtRtrnoKLLcn4iTSF9y8QW9IHiAqtikLlZTWeNRvrY4URxvOy4T
	sbVJtGsmKNFJxuy1C+6pVSVkm4qadxsYPlyjrQuvnKB8ChOZeAPMXrWnQdhE+g7HMzsPToNgEvC
	/K0sOyRavJjc7P/YT5p0YuodleiWPVSmoqIprpRbifjuVBUS9zXtJlIjSQ3hDWkfAgBKTnPsi3u
	mb1ajC48PVqFu/LNcSjwVSJEEW+5PmhTVN6OjCetkvJSEpacA6ZQNNxbIwe9EnxJpaSJhMcHlFN
	tR+vLpYPnwLPJyiVLhefBgdjvfO82c65e1akG4AWInIwN5x1ZCIQgNaF6z8y/Llbp/YJ4zODYZj
	MVsY34K27SoPNxDnTq4lDDhgY+Ay97v1jCSyuVA1MeHTUzrSI46mTevq63//ENS/T5NxuQ0YTkT
	zVlmUiJVaDR2qQP+Aih+JuDi9NPF3StrE6FWJOhBziMvkJlKQRvc8bJchoykgHTVJgV3zUSqg48
	rd+rP6GOp866A+cvfMdNiqpC95sv1xppYnLm/LQ9nKrkRtosYV1IeIfdcC5U/u5KF1nbm2aHRj2
	MgJDwVjnlWxMP2CcCNpPfoRxFUVoKf/d8Q3zLKKWDEiy1OKJ4umcW0B2WW3p
X-Received: by 2002:a5d:5f83:0:b0:4ef:ec52:5226 with SMTP id ffacd0b85a97d-4effbcca239mr60199533f8f.39.1798883607751;
        Sat, 02 Jan 2027 01:53:27 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:27 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:29 +0300
Subject: [PATCH v3 3/6] phy: zte: Add a zx29 USB PHY driver.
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-3-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9469;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=hiF3MNtQmoNZE5XzUkkeWPFZlle5IpcgTw6gliNZ9RM=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1EKs4i8epzTP1yJXMWDUO1iqVWd5JHZTzD
 0efbwaIc/iJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJj0BAAnnaBBNigITGNY/p+AvX/Kbam0FRXDAj
 n7r9PX7WSV8pkxAiSvWaoPaBPaz2nZMcqIZqzYVGjyxDRPZOi8lqkDpOftGa3thlLst9BKKBS3N
 1UizFwERZvqCjJVs6KI5kxcy2GXhI4/aKDmGZ44CHlig8JJo3d8jsjcm/q8xYoAM8B83tCZKvY5
 lqo1R1at5Uq6bY5Ag+w1KX7qH59jfVuZAqAnkY2ZRL7+PKR1PdRYU6kCUEpWDXH6PtqyEcChO14
 oCr0xZOH656cGuMcUncB7GVG6imMlY8FB0wgHq4zTknKwskffBn3eRdqTFU2Re5DuoOxsge7Sby
 m8vcmHhdYkaHx5MoYsL3e+AgBW+3GW/8dnKCLdXwv92aKRzi3wyqs20qftFbk2dBoiJA2K1/W80
 cdMJe9+uYHAo5PcksFh5lK30/1HRTrU2hPkNLQ9IgkmsD5y+IfjZLfPS8tRCTlPfR6j3i+u5x46
 C0EQ6lXEhO8zRsQ762Z4oDSKxEis0D1m7LgpeURcYEQ+pu+a593BG7T8UxC62oKYO9PA3hRnwxJ
 U2crIQ3WOEVDaAPpB6bfDLg1pSLLiPKdAFM9QoALAP7XLPFWSRFMK3oDldIyBMA6GmA7R7E3cxP
 dtuJeZpLoPWVUMKsnEvW1TWcXCQl9HnSZGRXonv65IiZj54WmNyk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This driver's responsibility is the correct reset sequencing of the USB
and HSIC PHYs. Before the ready flag is set in topcrm+0x84, the dwc2
controller mmio space reads zeroes. Waiting for them is therefore
necessary to avoid race conditions on boot.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v2->v3:
Use device_node_to_regmap instead of syscon_node_to_regmap (Sashiko).
This matches the sibling clk and reset drivers.

Changes v1->v2:
- Use platform_device_set_of_node_from_dev (Sashiko)

Possible future features are host mode support and adjusting the USB PHY
to mpll over/underclocking. But both are unlikely to have productive use
on this platform. None of the zx29 boards I have seen so far can provide
power on VBUS.

The PHY driver reuses the topcrm node for the MFD child device because
the PHY subsystem enforces that the device either matches the of_node or
is a parent of the of_node (__of_phy_provider_register). Krzysztof
rejected a PHY child node [0] for the purpose of satisfying the check.

One issue - and that's possibly the reason for the PHY subsystem's
behavior - is that nothing prevents the PHY driver from being unbound
because the DT producer-consumer relationship targets the MFD parent. I
have set suppress_bind_attrs = true, but that feels ugly. Because the
PHY subsystem holds a reference to the module while the PHY is in use,
unloading the driver while USB is in use is prevented and doesn't cause
dangling pointers.

0:
https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
---
 MAINTAINERS                |   1 +
 drivers/phy/Kconfig        |  12 +++
 drivers/phy/Makefile       |   1 +
 drivers/phy/phy-zx29-usb.c | 183 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 197 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ee18efbfd876..5f9bd0a16f4e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4067,6 +4067,7 @@ F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
+F:	drivers/phy/phy-zx29-usb.c
 F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index d3c879ceb82d..3ac6698597bf 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -159,6 +159,18 @@ config PHY_XGENE
 	help
 	  This option enables support for APM X-Gene SoC multi-purpose PHY.
 
+config PHY_ZTE_ZX29_USB
+	tristate "ZTE zx29 USB phy"
+	depends on HAS_IOMEM && OF && (ARCH_ZTE || COMPILE_TEST)
+	select MFD_SYSCON
+	select GENERIC_PHY
+	help
+	  This option enables support for ZTE zx29 USB PHYs. You will need this
+	  if you have a ZTE zx29 board and want to use its external USB
+	  connector for data transfer. This driver is not required purely for
+	  providing power to the board. If M is selected, the module will be
+	  called phy-zx29-usb.
+
 source "drivers/phy/airoha/Kconfig"
 source "drivers/phy/allwinner/Kconfig"
 source "drivers/phy/amlogic/Kconfig"
diff --git a/drivers/phy/Makefile b/drivers/phy/Makefile
index 57f26b1a43f8..1cf5737bbdea 100644
--- a/drivers/phy/Makefile
+++ b/drivers/phy/Makefile
@@ -18,6 +18,7 @@ obj-$(CONFIG_PHY_NXP_TJA1145)		+= phy-nxp-tja1145.o
 obj-$(CONFIG_PHY_PISTACHIO_USB)		+= phy-pistachio-usb.o
 obj-$(CONFIG_PHY_SNPS_EUSB2)		+= phy-snps-eusb2.o
 obj-$(CONFIG_PHY_XGENE)			+= phy-xgene.o
+obj-$(CONFIG_PHY_ZTE_ZX29_USB)		+= phy-zx29-usb.o
 
 obj-$(CONFIG_GENERIC_PHY)		+= airoha/	\
 					   allwinner/	\
diff --git a/drivers/phy/phy-zx29-usb.c b/drivers/phy/phy-zx29-usb.c
new file mode 100644
index 000000000000..1ce5c79409d2
--- /dev/null
+++ b/drivers/phy/phy-zx29-usb.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ZTE zx29 USB2 PHY driver
+ *
+ * Copyright (C) 2026 Stefan Dösinger <stefandoesinger@gmail.com>
+ */
+
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+/* This driver controls the PHY reset bits found in zx297520v3-topcrm register 0x80 and waits for
+ * the ready bits in 0x84.
+ *
+ * More USB related controls can be found in zx297520v3-socsys+0x20 and 0x24:
+ *
+ * Bit 0: Limits the PHY to USB 1
+ * Bit 1: Unknown
+ * Bit 2: DWC2 controller endianness
+ * Bit 3: DWC2 DMA endianness
+ * Bits 7:4: PHY clock adjustments. Adjusting these is necessary if mpll is changed from its default
+ *           624 MHz.
+ * Bits 9:8: PHY electrical configuration. Setting them both to 1 allows operating in host mode.
+ *
+ * They are a fairly useless curiosity though. So far no zx297520v3 based device has a working 5v
+ * VBUS supply, so host mode only works when injecting power externally. The clock bits are too
+ * coarse to be of much use. The default value is 2 (0b0010). Setting it to 1 allows lowering mpll
+ * from 624 to about 530 MHz. The next higher setting might be around mpll=718 MHz, but the SoC is
+ * not able to operate stably at that frequency anyway.
+ */
+
+struct phy_zx29_drv_priv;
+
+struct phy_zx29_phy_priv {
+	struct phy_zx29_drv_priv	*drv;
+	struct phy			*phy;
+	u32				resetflag;
+	u32				waitflag;
+};
+
+struct phy_zx29_drv_priv {
+	struct regmap			*regmap;
+	struct phy_zx29_phy_priv	phy[2];
+};
+
+static const struct {
+	const char			*name;
+	u32				resetflag;
+	u32				waitflag;
+} phy_data[] = {
+	{"usb",		0x8, 0x2},
+	{"hsic",	0x1, 0x1},
+};
+
+#define PHY_ADDR_ZX297520V3		0x80
+
+static int phy_zx29_init(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+	int res;
+	u32 val;
+
+	dev_dbg(&phy->dev, "Initializing, reset 0x%x, wait 0x%x\n",
+		phypriv->resetflag, phypriv->waitflag);
+
+	/* If the bootloader used the USB device it sometimes fails to re-initialize without a
+	 * reset.
+	 */
+	res = regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	fsleep(10);
+
+	res = regmap_set_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	/* The wait time is usually in the single digit microsecond range, but it can be
+	 * considerably longer in some situations. The upper ceiling isn't clear though - 50 us is
+	 * not reliably enough, but every time I add timing, the usb wakeup time goes back below 10
+	 * us.
+	 */
+	res = regmap_read_poll_timeout(priv->regmap, PHY_ADDR_ZX297520V3 + 0x4, val,
+				       val & phypriv->waitflag, 10, 500);
+	if (res) {
+		dev_err(&phy->dev, "PHY reset failed: %d\n", res);
+		regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	}
+
+	return res;
+}
+
+static int phy_zx29_exit(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+
+	return regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+}
+
+static const struct phy_ops phy_zx29_ops = {
+	.init		= phy_zx29_init,
+	.exit		= phy_zx29_exit,
+	.owner		= THIS_MODULE,
+};
+
+static struct phy *phy_zx29_xlate(struct device *dev,
+				const struct of_phandle_args *args)
+{
+	struct phy_zx29_drv_priv *priv = dev_get_drvdata(dev);
+
+	if (args->args_count != 1)
+		return ERR_PTR(-EINVAL);
+	if (args->args[0] >= ARRAY_SIZE(priv->phy))
+		return ERR_PTR(-EINVAL);
+
+	return priv->phy[args->args[0]].phy;
+}
+
+static int phy_zx29_probe(struct platform_device *pdev)
+{
+	struct phy_provider *phy_provider;
+	struct device *dev = &pdev->dev;
+	struct phy_zx29_drv_priv *priv;
+	unsigned int i;
+
+	platform_device_set_of_node_from_dev(pdev, dev->parent);
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	platform_set_drvdata(pdev, priv);
+
+	priv->regmap = device_node_to_regmap(dev->of_node);
+	if (IS_ERR(priv->regmap)) {
+		return dev_err_probe(dev, PTR_ERR(priv->regmap),
+				     "Failed to get regmap\n");
+	}
+
+	for (i = 0; i < ARRAY_SIZE(phy_data); ++i) {
+		priv->phy[i].drv = priv;
+		priv->phy[i].waitflag = phy_data[i].waitflag;
+		priv->phy[i].resetflag = phy_data[i].resetflag;
+
+		priv->phy[i].phy = devm_phy_create(dev, NULL, &phy_zx29_ops);
+		if (IS_ERR(priv->phy[i].phy))
+			return dev_err_probe(dev, PTR_ERR(priv->phy[i].phy),
+					"failed to create %s PHY\n", phy_data[i].name);
+
+		phy_set_drvdata(priv->phy[i].phy, &priv->phy[i]);
+	}
+
+	phy_provider = devm_of_phy_provider_register(dev, phy_zx29_xlate);
+	return PTR_ERR_OR_ZERO(phy_provider);
+}
+
+static const struct platform_device_id phy_zx29_ids[] = {
+	{
+		.name = "zx297520v3-usb-phy",
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, phy_zx29_ids);
+
+static struct platform_driver phy_zx29_driver = {
+	.probe	= phy_zx29_probe,
+	.driver	= {
+		.name		= "zx297520v3-usb-phy",
+		.suppress_bind_attrs = true,
+	},
+	.id_table = phy_zx29_ids,
+};
+module_platform_driver(phy_zx29_driver);
+
+MODULE_AUTHOR("Stefan Dösinger <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx29 USB2 PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

