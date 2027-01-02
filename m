Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883605;
	b=ujsHeA9u7DoJhxNLCrkDybpmafq7q1ReXpA886mRwpplSMoKAGkk+JCjwomp8KV95/Ed
	 +2bOJOCH7ESiI1tuo43+0MZqnsjptw9f1FFsoMFRCCeLi8o/GmlhugqUHQvHHq33gE2uy
	 1g/S/XrApgma7w6f6/CTCjnYSGl1AMTg3OjeoQQJYBwiHhDca3fqA6nqZ9w2pboUTLElm
	 ugr1x+t1lIcNtdbC8ixSb302BdYwU2TBFoCLyK9Jr3g//vbweSq6c+tIbiUi5WVv4cP/0
	 RZCoteLNrnryBQgZhZy/ccwgtLIh16tv+JCPSOYFf64gKrtY/9EsHrwfq4sMr/HqRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2ul7MqQ/1e/1NS2cQbLiwqpmOSGZ9KvJ3NjN7w03knM=;
	b=zX4wsWGDF7zIkrkI0bMHB4O9fWhs08qHG+7HeE1R2SPElx0ooLtyyeD+wUYE2zmJwQFe
	 nl5wly7OmFpPW1mFIPqEXPECKuktvjcYGpkt+p9s6oRA+G8Zsp8sQW62gGXjdpipExAVw
	 yFeHwQskYjojCKLXYTJbf3Jj3aHlLRrIRTgcYvIOYLfE7vDAVXowDLDaP3qocdzUXbfok
	 ZaSCs2bTTOOXs63LMYxp+MsWSbMbmg6JHgiICQVJvOozPk2AHntPOdSp3y6a7Q21+Yz3p
	 V/OfBtus3Eox6+WUbuCRHnWKbjgg6xTILV6bI/MaQnYsTzMh43UUFVniCMKrS3eXclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBOwHP8E;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA1C606A686
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 09:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA1C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBOwHP8E
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso66040225e9.3
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 01:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883602; x=1799488402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ul7MqQ/1e/1NS2cQbLiwqpmOSGZ9KvJ3NjN7w03knM=;
        b=iBOwHP8EHbR+/OIGO2n/Rq9l109oUOMfobc1290XKS7b3AMdEz49C28oE0JyfeaS5o
         i4L0UpZK/wScR8rRSaPqwiP1WnWOhk15mbEsZpTA1Bf+NbNsuI6REDVtLvVcBk7upUVj
         +TIPIrXZFqNjG8J0N6Y5gv5x1VangSbSMfktOQFjxw5ULheGaiD72TWsbADtE7vJb6fJ
         qQd3J23juWexDSkIy+Z/rU81oXFNZiNaoJcBNDHcXbDP2KbZyAHz2DQemUYHgEL2DdMX
         AwmPDHc3S8SjQyNHR1frxDP2k856Ei08FGBRi6e0fscBdz8EzUOPUnEzvFAtvDAqGeKL
         rjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883602; x=1799488402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ul7MqQ/1e/1NS2cQbLiwqpmOSGZ9KvJ3NjN7w03knM=;
        b=CKfaWgq517fxOQ5Dtpf1ionUs1ZQLvtrqxKhpxIEutAh++AZZUeF8vjR9+ttCtMtDy
         NCprGsP30BMBpluATT9gIeNsSO5tZquQCerfk1O6VnuwLPWiLcnDD5Mis/2cQdVJAzoo
         1zM8BTYTJU5arP9hDTmJdAdYUttX2ZLvFR2ak5U5qD7mvsBzgEVpD6rsKVVxV7s/tZvk
         uCxndALUn5JCd6JuKy/CAsM4qhBRbgi45dwJyoyV9lSsuerKJErMHZp2hVZLRWNSB3b4
         oV6zboFg181PmK8UwR0j41HcQPl0ljeEZcrOuIgllHb5THfSZZSmyV0myANNdl7f2xwX
         p8NQ==
X-Forwarded-Encrypted: i=1; AL+hErFfRPOvB/Vhvb/x+Wi3y6QLBq/LJjJKOq/iC3b2JtfcI43n4+hVQduORa6gnsSCRZHEirw/HTcmeQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWBvde0XZNx2678pSbnnl5YzT6OUhTnTObqQ6VGJvHuwdQOymc
	OcCAZigTJ2gd7yp4Ci3srl4aIE7A7IO0sbEZQBEQzIbix2E8pqvaX90U
X-Gm-Gg: AZFdTZfkHg75fg5yUt0a+YjL+5p8IxKxTjPn6cVLaUvoGhOd47FiJubIGo3oCqa0bu/
	rxicAHaZamyGpwqHyFPLhbI76YfjnsE/5kw4zjsbcmnLs5uZ4APux/vJFtsxsTXnLrL+hRcB7MD
	VDqxB684TImcj/b0XFUUVOaPlnKvdEL9Cku3gGv1Znk6uY/L4olokXHT4OdzEYZ+JhUvyI2rX6I
	ND9hWasSpeQ4838Yjvu5Ec2RcDrUXUcr1VwM8bIs2p6cS+rZaS6MnTN/4gj0CjwCLQHrOaP0cGM
	j6A6DgzpuRoQ0xmO7V5AakAluunndkrAZ4bscOiBKFXVVSxoc6XUAoi0HtW2AN2NHeEVYGPY/Xc
	xrx6pxz6pAJTG5ka4a3HMd+Iird7NXtqiiEhgKwbxrtybjbPVuGkZvjCjkCJO6OBrddkFaIAJrV
	IHnyF/Q1pPjOelQY1FT7sxxMGWyA55ScJ6igoVFiHM5GukeL02PcNok7LFWnvn+ifXOE37QhL6M
	dHu0XpHAHF1Xc/qo5CZ71jFLu3uNoCGtgpR7UVULF0fqgw1RXxfzC2fFVh2VoAXZsZyDZP45H3O
	qWyHmiD+TAhIHFLSLiAH0kEvxNbJX92GXYum1BgnMksCFgfJj5VojHSMFq8F
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr545223235e9.24.1798883602067;
        Sat, 02 Jan 2027 01:53:22 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:20 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:28 +0300
Subject: [PATCH v3 2/6] pmdomain: zte: Add a zx297520v3 power domain driver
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
Message-Id: <20270102-zx29usb-v3-2-2faf7ef5fd8f@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12616;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=4sfKcPv9UClrhhJCh0K28gxP8ObacLPm0LKARFTr7s0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1jM3eVzrWrqducZVdBovcgx/pioSJE7gY/
 VtHQm+4uO2JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLq+Q//c+rCl3ZMaolXuFxnCWER8qXW9ehSHcM
 MwJmLb7uKfqDHIm/4FXvFBmAfVfx8oWG9T6KIZZX4ApSLR9PaYrlyRBT8StKZcYo6h5pCWigA1H
 FB8M+Gpp5Ry4kZIJztTxyoB+VOdEMN+sLSZNK0D5uqVdxhFu7rYPRT9DLqddcQyQGQzr8uj+j9i
 I0ChBApEduqzAHDCidy/sPXM4G2XqA1az/yy4SJ2Rp1fHdbGvTfBKTrqTuc8Izq3jrIIRcFDypD
 n5Nz1y4RD+XDyteB7dPUgi5E7q2NPbakkGOdvPVvF59LVNuFJmSfLRcm/rPalTL2t0yGFwaGO80
 hza/Y3S2K5xxcvyuFqCg66eUdupm9jjFPOqj84DFsRy96OJ0sRmMNsXSHv4fIOSTHXKH0MPmLLr
 hAvSpGdd5E0LmI894L2YrRW+njmo2Ygc22iuVXJZxSWx5wOQ29dJOAYiXaAabPBeLGd3MM1nap8
 sRDXcTer5uOrkJAFQfYPKs9N3vcNBB7JKKwam/l/3hGZokeVBHpwzNr+KyEZNRGdBItSWQH2ied
 aqjJ5eKdAaa3FRlRFvu+TIo6LYOn8bLbNnB44sKYITITJUfLjBstZorpwIlmkMVl4rzu15Rhqw2
 AiP/PZZs62+1aj02dw13yWJ1yMMNaPd9hx+sD6Yvnq4XfIju/wr8=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This controller has bits for USB, HSIC, EDCP (a cryptographic engine)
and GSM. Not all of them work the way one might expect (see comments in
the code), but they are there and can be set.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v2->v3:
- Bind directly to .compatible="zte,zx297520v3-socsys" for now to avoid
the 1-device MFD driver. This also temporarily dodges the mfd parent /
child devlink issues.

It won't stay that way. Once I add support for Ethernet on this SoC, a
sibling driver will drive the reset registers in socsys, so MFD will
come back.

- Remove unused "dev" field from struct zx29_pm_domain. With the custom
device_link_add gone it won't be needed, even once transitioned back to
an MFD child.

Changes v1->v2:
- Remove an incorrect device_link_add that was a leftover from earlier
experiments (Sashiko).
- Remove the genpd attach link. Ulf Hansson considers this an issue
that should be fixed in the pmdomain core rather than worked around in
the driver.

For now this driver can only enable and disable the USB controller. I
expect more LTE related power switches will be added later, but I don't
want to commit to how I expose GSM and EDCP in the bindings just yet.
---
 MAINTAINERS                                 |   1 +
 drivers/pmdomain/Kconfig                    |   1 +
 drivers/pmdomain/Makefile                   |   1 +
 drivers/pmdomain/zte/Kconfig                |  17 ++
 drivers/pmdomain/zte/Makefile               |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c | 269 ++++++++++++++++++++++++++++
 6 files changed, 291 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 59fa7f469530..ee18efbfd876 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4067,6 +4067,7 @@ F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
+F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
 F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
index 20aea5fe94b2..ffdc653d016d 100644
--- a/drivers/pmdomain/Kconfig
+++ b/drivers/pmdomain/Kconfig
@@ -22,5 +22,6 @@ source "drivers/pmdomain/tegra/Kconfig"
 source "drivers/pmdomain/thead/Kconfig"
 source "drivers/pmdomain/ti/Kconfig"
 source "drivers/pmdomain/xilinx/Kconfig"
+source "drivers/pmdomain/zte/Kconfig"
 
 endmenu
diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
index 25238576f8a3..2966f589757d 100644
--- a/drivers/pmdomain/Makefile
+++ b/drivers/pmdomain/Makefile
@@ -20,4 +20,5 @@ obj-y					+= tegra/
 obj-y					+= thead/
 obj-y					+= ti/
 obj-y					+= xilinx/
+obj-y					+= zte/
 obj-y					+= core.o governor.o
diff --git a/drivers/pmdomain/zte/Kconfig b/drivers/pmdomain/zte/Kconfig
new file mode 100644
index 000000000000..847299ae4e88
--- /dev/null
+++ b/drivers/pmdomain/zte/Kconfig
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config ZTE_ZX297520V3_PM_DOMAIN
+	tristate "ZTE zx297520v3 PM Domain"
+	depends on HAS_IOMEM
+	depends on PM
+	depends on ARCH_ZTE || COMPILE_TEST
+	default SOC_ZX297520V3
+	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
+	help
+	  Say y to enable the power domain driver for ZTE zx297520v3 boards.
+	  This driver is necessary to enable the USB hardware found on this
+	  SoC. Say y or m if you are building a kernel for a zx297520v3 based
+	  device and plan to use its USB capabilities.
+
+	  If built as a module, it will be called zx297520v3-pm-domain.
diff --git a/drivers/pmdomain/zte/Makefile b/drivers/pmdomain/zte/Makefile
new file mode 100644
index 000000000000..8a4185f48ff3
--- /dev/null
+++ b/drivers/pmdomain/zte/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_ZTE_ZX297520V3_PM_DOMAIN)	+= zx297520v3-pm-domain.o
diff --git a/drivers/pmdomain/zte/zx297520v3-pm-domain.c b/drivers/pmdomain/zte/zx297520v3-pm-domain.c
new file mode 100644
index 000000000000..550cbb9d488f
--- /dev/null
+++ b/drivers/pmdomain/zte/zx297520v3-pm-domain.c
@@ -0,0 +1,269 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Stefan Dösinger
+ *
+ * This driver controls power domain registers found on the ZTE zx297520v3 board. The USB and GSM
+ * controllers are controlled from here.
+ */
+
+#include <linux/delay.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/regmap.h>
+
+static const struct {
+	const char *name;
+	u32 reg;
+	u32 mask;
+} power_domains[] = {
+	/* ZTE's kernel defines the following power controls in 0x10c-0x114:
+	 *
+	 * Name			Bit
+	 * GSM_RAM		0
+	 * GSM_DSP		1
+	 * EDCP			4
+	 * USB_CTRL		8
+	 * USB_HSIC		9
+	 *
+	 * But the names are wrong/misleading.
+	 *
+	 * For USB, bit 9 appears to control both HSIC and USB, except for the isolation register,
+	 * where setting either bit 8 or bit 9 zeroes both of their address space. So we expose
+	 * one power domain that controls both bits.
+	 *
+	 * Bit 1 isolates and resets the mmio area from 0xf4000000-0xf7000000. The device behind it
+	 * is an Infineon PMB887x GSM controller derivate. The power bit doesn't appear to turn it
+	 * off, and it remains unset by the stock firmware. The reset works and the driver for this
+	 * hardware needs to assert and deassert it to wake it up on boot. The isolation bit 1
+	 * works, but only once the GSM hardware is properly booted - if the GSM chip doesn't
+	 * respond, and isolation is enabled, attempts to access this area nevertheless stall the
+	 * bus.
+	 *
+	 * Bit 0 controls the TeakLite DSP on the PMB887x.
+	 *
+	 * The functionality of bit 4 is not understood yet. The "EDCP" hardware seems to be a
+	 * cryptographic engine implementing PDCP and some hash functions.
+	 */
+
+	{"usb",		0x10c,		BIT(8) | BIT(9)},
+
+	/* There is a separate set of registers in 0x180 - 0x188 that accepts 4 bits (0, 1, 6, 7)
+	 * and is controlled by the cpko.ko blob in the same way as 0x10c-0x114 is controlled by
+	 * the USB driver: LTE on: Set *0x188=0xc3 and the others to 0. LTE off: Set 0x188 to 0 and
+	 * the others to 0xc3. It is therefore likely that up to 4 more devices can be powered on
+	 * and off in these registers.
+	 */
+};
+
+struct zx29_pm_domain {
+	struct generic_pm_domain	gpd;
+	struct regmap			*map;
+	unsigned int			domain;
+};
+
+#define REG_RST		0x0
+#define REG_ISO		0x4
+#define REG_PWR		0x8
+
+static inline struct zx29_pm_domain *to_zte_pm_domain(struct generic_pm_domain *domain)
+{
+	return container_of(domain, struct zx29_pm_domain, gpd);
+}
+
+static int zx29_pd_on(struct generic_pm_domain *domain)
+{
+	const struct zx29_pm_domain *zx29_pd = to_zte_pm_domain(domain);
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+
+	dev_dbg(&domain->dev, "Power on\n");
+
+	res = regmap_set_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res)
+		goto error;
+
+	/* The 10 microsecond delay is from ZTE's dwc2 USB driver integration */
+	udelay(10);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_RST, mask);
+	if (res)
+		goto error;
+
+	udelay(10);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_ISO, mask);
+	if (res)
+		goto error;
+
+	return 0;
+
+error:
+	/* Power the device off and isolate it from the bus (reads from an unpowered, unisolated
+	 * device can stall the CPU), but don't forcefully reset it.
+	 */
+	dev_err(&domain->dev, "%s: Power on failed: %d\n", domain->name, res);
+	regmap_set_bits(zx29_pd->map, reg + REG_ISO, mask);
+	regmap_clear_bits(zx29_pd->map, reg + REG_PWR, mask);
+	return res;
+}
+
+static int zx29_pd_off(struct generic_pm_domain *domain)
+{
+	const struct zx29_pm_domain *zx29_pd = to_zte_pm_domain(domain);
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+
+	dev_dbg(&domain->dev, "Power off\n");
+
+	/* If isolation fails, abort. The device should still be operational as far as the pmdomain
+	 * settings are concerned. If isolation failed, asserting reset or powering it down leaves
+	 * the mmio space in a dangerous state: Attempting to access it will stall the CPU forever.
+	 *
+	 * If later steps fail, consider the device off. It won't work without removing isolation.
+	 */
+	res = regmap_set_bits(zx29_pd->map, reg + REG_ISO, mask);
+	if (res) {
+		dev_err(&domain->dev, "Bus isolation failed: %d\n", res);
+		return res;
+	}
+
+	res = regmap_set_bits(zx29_pd->map, reg + REG_RST, mask);
+	if (res)
+		dev_err(&domain->dev, "Device reset failed: %d\n", res);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res)
+		dev_err(&domain->dev, "Power off failed: %d\n", res);
+
+	return 0;
+}
+
+static int zx29_pd_is_on(const struct zx29_pm_domain *zx29_pd)
+{
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+	unsigned int val;
+
+	/* To consider a domain on, PWR must be set and RST and ISO cleared */
+	res = regmap_test_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res < 0)
+		return res;
+	if (!res)
+		return 0;
+
+	res = regmap_read(zx29_pd->map, reg + REG_ISO, &val);
+	if (res < 0)
+		return res;
+	if (val & mask)
+		return 0;
+
+	res = regmap_read(zx29_pd->map, reg + REG_RST, &val);
+	if (res < 0)
+		return res;
+	if (val & mask)
+		return 0;
+
+	return 1;
+}
+
+static void zx29_pd_release_provider(void *data)
+{
+	struct device_node *of_node = data;
+
+	of_genpd_del_provider(of_node);
+}
+
+static void zx29_pd_remove_domain(void *data)
+{
+	struct generic_pm_domain *genpd = data;
+
+	pm_genpd_remove(genpd);
+}
+
+static int zx29_pd_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *of_node = dev->of_node;
+	struct genpd_onecell_data *zx29_pd_data;
+	struct generic_pm_domain **domains;
+	struct zx29_pm_domain *zx29_pd;
+	struct regmap *map;
+	unsigned int i;
+	int res;
+
+	map = device_node_to_regmap(of_node);
+	if (IS_ERR(map))
+		return dev_err_probe(dev, PTR_ERR(map), "Cannot get regmap\n");
+
+	zx29_pd = devm_kcalloc(dev, ARRAY_SIZE(power_domains), sizeof(*zx29_pd), GFP_KERNEL);
+	if (!zx29_pd)
+		return -ENOMEM;
+
+	domains = devm_kcalloc(dev, ARRAY_SIZE(power_domains), sizeof(*domains), GFP_KERNEL);
+	if (!domains)
+		return -ENOMEM;
+
+	zx29_pd_data = devm_kzalloc(dev, sizeof(*zx29_pd_data), GFP_KERNEL);
+	if (!zx29_pd_data)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(power_domains); i++) {
+		zx29_pd[i].gpd.name = power_domains[i].name;
+		zx29_pd[i].gpd.power_off = zx29_pd_off;
+		zx29_pd[i].gpd.power_on = zx29_pd_on;
+
+		zx29_pd[i].map = map;
+		zx29_pd[i].domain = i;
+
+		domains[i] = &zx29_pd[i].gpd;
+
+		res = zx29_pd_is_on(&zx29_pd[i]);
+		if (res < 0)
+			return dev_err_probe(dev, res, "failed to read initial pmdomain state\n");
+
+		dev_dbg(dev, "%s: %s\n", power_domains[i].name, res ? "on" : "off");
+
+		res = pm_genpd_init(&zx29_pd[i].gpd, NULL, !res);
+		if (res)
+			return dev_err_probe(dev, res, "failed to init power domain\n");
+		res = devm_add_action_or_reset(dev, zx29_pd_remove_domain, &zx29_pd[i].gpd);
+		if (res)
+			return dev_err_probe(dev, res, "failed to add pm_genpd release callback\n");
+	}
+
+	zx29_pd_data->domains = domains;
+	zx29_pd_data->num_domains = ARRAY_SIZE(power_domains);
+
+	res = of_genpd_add_provider_onecell(of_node, zx29_pd_data);
+	if (res)
+		return dev_err_probe(dev, res, "Cannot register power domains\n");
+
+	dev_dbg(dev, "zx297520v3 power domain initialized.\n");
+
+	return devm_add_action_or_reset(dev, zx29_pd_release_provider, of_node);
+}
+
+static const struct of_device_id of_match_zx297520v3_pmdomain[] = {
+	{ .compatible = "zte,zx297520v3-socsys" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, of_match_zx297520v3_pmdomain);
+
+static struct platform_driver zx297520_pd = {
+	.probe = zx29_pd_probe,
+	.driver = {
+		.name = "zx297520v3-power-domain",
+		.of_match_table = of_match_zx297520v3_pmdomain,
+	},
+};
+module_platform_driver(zx297520_pd);
+
+MODULE_AUTHOR("Stefan Dösinger <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx297520v3 power domain driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

