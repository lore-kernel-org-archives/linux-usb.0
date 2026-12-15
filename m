Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359705;
	b=julgSLEIpX/b904FSM/1OAjEYhRg422AVhRl4k9XDsmV4ODZjHskhxnBzyM9ZTu3/joL
	 Tu4ZOiZn/5JrDx6vObA6iLZsG9PWZuigOb0V2NFPdpvcgrN4bvFxLjaztbIbd6dj92ov4
	 N1R7Eu2axRE9wySsJUqCSCyROJ3m4M30pS5Xe3Og+zqmuf1vjhKWgEr0yJuZRPyMDvM7/
	 d/vxs9kvNZIyvHnpIoJF2x2+bcEq8QmKTmvSSNOMFmeCOrge65UJdqVIFjVv+n/PXm3ew
	 A7+o8yIp71AS8SrbBPFr25TY2PV7l80lT8snigKkZbe++fkmhJH24207sgiLAONgzGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359705;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=K6Y9+lcqo2U9jSwZE8sY4MshiiujwNw4pmx2jHOHEBI=;
	b=TyTgYmIiJ8rn4BV4FcyhEFyPgwLH+fdC+JDZGnbzCY6/BLcQFzdUlDQUwU/b9kKd/kqw
	 7VM1xeCKxva/ZEwk9y0q4mT17KKHTs2+QgAUgxuzDpxV+pJzeyQY8Sg43r4le172GooF3
	 H54gmYkxd6IHah66C/DFv8FuF7v/neVFmrv9ONrGy8TfWXcchjLdRhoByg3lIyPsKCOlL
	 8dXD8lNf6+gTP2kOrNy8fXdAVh46ef0NP3f/UpDAGGbE8V26ShUjmFcCHLJr9R07lKgIz
	 ljEaTfiIr7xn53SgRoxTrJhOHrvNsap5VlZzeaQqpEY3LmvSmKom7eGPSCG7WoZuP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=GOU6bn2L;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C65A606A31D;
	Tue, 15 Dec 2026 18:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C65A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=GOU6bn2L
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpm1c5f5ZzKw4G;
	Tue, 15 Dec 2026 19:35:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797359700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=K6Y9+lcqo2U9jSwZE8sY4MshiiujwNw4pmx2jHOHEBI=;
	b=GOU6bn2LwLUdgcTzlK2qJ9SW0J2k7xTsuq+p5KOIl3XaWu/RVcWkCztUCzxQzcv6akmf+w
	8MlGU+752jPsQyVdDvk0jY/A4u6lw2TU0ycMJeuT5Vo7GxoAYIUg3IOM2Irckl2EAyw9cF
	oPnMFQEh9jtIWdDIyM6RUC51otImlq93X/Zh/UXyJOE5yCjNhqEwdZtuTxMaaFY2YghBOZ
	bvZBEXXkxpEX3CZ0u8C45f9xq1qsaYQJ8rhnIO8g0Q1IxfXLnIDFUEbqUZLAewyTiuw4oB
	NGQbcu1Qd+J3mjnkpWTuP9eAVi/IE9WG98laqviuTjPT/MlPvS8YeIgtPWcABQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Thanh Quan <thanh.quan.xn@renesas.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v10] usb: dwc3: dwc3-generic-plat: Add Renesas R-Car Gen5 DWC3 xHCI USB controller glue
Date: Tue, 15 Dec 2026 19:34:38 +0100
Message-ID: <20261215183457.326518-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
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
X-MBO-RS-META: y18sssmqgcp35nrfbao31c4qkn3dyaet
X-MBO-RS-ID: 75796141afb7e22e9f4

From: Thanh Quan <thanh.quan.xn@renesas.com>

The Renesas R-Car Gen5 SoC contains multiple instances of DWC3 USB
controller with glue logic wrapper around them. Extend the generic
DWC3 platform driver with Renesas R-Car Gen5 glue logic specifics.

Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Thanh Quan <thanh.quan.xn@renesas.com>
Co-developed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: linux-usb@vger.kernel.org
---
V2: Extend dwc3-generic-plat driver instead
V3: Handle maximum-speed as optional property, test for USB 3 PHY
    non-presence to determine whether the controller is USB 2 only,
    consider optional maximum-speed DT property, but if it is missing
    then default to maximum controller capabilities based on the
    presence of PHY phandles.
V4: No change
V5: - Drop superfluous code comment
    - Drop duplicate speed >= USB_SPEED_LOW test
V6: Reinstate speed >= USB_SPEED_LOW test to avoid triggering on USB_SPEED_UNKNOWN
V7: Drop wireless USB check
V8: - Add AB from Thinh
    - Limit PHY programming to USB 2.0 mode only
V9: Rebase on next-20261211
V10: Rebase on next-20261215, drop DWC3_DEFAULT_PROPERTIES
---
 drivers/usb/dwc3/dwc3-generic-plat.c | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 74867ba6d812a..cc927e58f1be1 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -81,6 +81,51 @@ static int dwc3_eic7700_init(struct dwc3_generic *dwc3g)
 	return 0;
 }
 
+static int dwc3_renesas_rcar_gen5_init(struct dwc3_generic *dwc3g)
+{
+	struct device *dev = dwc3g->dev;
+	struct platform_device *pdev = to_platform_device(dev);
+	enum usb_device_speed speed = usb_get_maximum_speed(dev);
+	bool usb2only = false;
+	void __iomem *glue;
+
+	/* No USB 3 PHY in DT means this is surely USB 2 controller */
+	if (device_property_match_string(dev, "phy-names", "usb3-phy") < 0)
+		usb2only = true;
+
+	if (speed >= USB_SPEED_LOW && speed <= USB_SPEED_HIGH)
+		usb2only = true;
+
+	/* USB2 does need additional register programming. */
+	if (!usb2only)
+		return 0;
+
+	glue = devm_platform_ioremap_resource_byname(pdev, "glue");
+	if (IS_ERR(glue))
+		return PTR_ERR(glue);
+
+	/*
+	 * The datasheet describes initialization procedure without full
+	 * information about the registers. Therefore, the source code is
+	 * based on the bare metal code shared by the board team.
+	 */
+	writew(0x201, glue + 0x26);
+
+	writew(0x11, glue + 0x81c);
+	writew(0x0, glue + 0x81a);
+	writew(0x1, glue + 0x802);
+
+	usleep_range(10000, 20000);
+
+	writew(0x0, glue + 0x802);
+	writew(0x1, glue + 0x2a);
+	writew(0x1, glue + 0x81a);
+
+	usleep_range(10000, 20000);
+
+	return 0;
+}
+
 static int dwc3_spacemit_k1_init(struct dwc3_generic *dwc3g)
 {
 	struct device *dev = dwc3g->dev;
@@ -302,6 +347,10 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
 	.init = dwc3_eic7700_init,
 };
 
+static const struct dwc3_generic_config renesas_rcar_gen5_dwc3 = {
+	.init = dwc3_renesas_rcar_gen5_init,
+};
+
 static const struct dwc3_generic_config stm32mp25_dwc3 =  {
 	.init = dwc3_stm32mp25_init,
 };
@@ -312,6 +361,7 @@ static const struct of_device_id dwc3_generic_of_match[] = {
 	{ .compatible = "spacemit,k3-dwc3", },
 	{ .compatible = "fsl,ls1028a-dwc3", &fsl_ls1028_dwc3},
 	{ .compatible = "eswin,eic7700-dwc3", &eic7700_dwc3},
+	{ .compatible = "renesas,rcar-gen5-dwc3", &renesas_rcar_gen5_dwc3},
 	{ .compatible = "samsung,exynos8855-dwc3", },
 	{ .compatible = "starfive,jhb100-dwc3", },
 	{ .compatible = "st,stm32mp25-dwc3", &stm32mp25_dwc3 },
-- 
2.53.0

