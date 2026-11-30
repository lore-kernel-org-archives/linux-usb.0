Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001440;
	b=wyU7OZfUFh2+rZGBKIx3WqGXvcgl4NKG5TWA83MzlAGJ6lN+9xUg0/KizczBvzirA3OW
	 cWzeZCG5Bw4CClL7bNJrfNexL5KYJyEnDPZs2+Hu8ROlEDwSnBTY/B5ti6WyYlEiv+RZ7
	 oRS7XLEAX8nelKfBbw2V9q5aT1+nBzhiId1DZXVBvIZxZbPFC3nqGxIVButO77YkxNAjn
	 eAgBrbRCLWPI3wLI2K/Uw4Utwa93hERRcAC/OI2zfizaqffFXEv8datLcPs5XMVIL3J+C
	 kNM9oFNAcb/+Id0l9rNGWC5R96Lf8TqZn7d5+9X0MCWegrCJFTbb4zmrI2HFLjVp7ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001440;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rpsN2Fu3CrDDsUokQzujsp7sFisfObYrklDpJYxqu4=;
	b=oDXVBabwx1/yUD3h/ZLWexrR2p04GAslEfCVoprsmvLIT3rYl00KaeBrXB1RIygMKPDY
	 dhCFBS36f0yRJnBbAgPEEs0U8hdIkUHQMNZd7uYNJyH5Rpk0bboXPOQe7nIKXPmUFCo8x
	 bZTtT3On2KBXWFQi9j9AM4aQy1NHfMz0FDzh23TgQGKG3MeqnUgtCQen0EH1ff+qe1luE
	 qrPqOSizhkFlpc04bVfHwcFNZazYKUh362ThVb333TsElxgmCdf0CrZwybZ39h6uaXbPt
	 sM+Gi74/qnbEHoR2uJowEDu6ZjO93gnTh+crmKHQnC8oQjc6XsAts2hLiw1cfW4qlow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="hE/yOU59";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCCC606A31C;
	Mon, 30 Nov 2026 01:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCCC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=hE/yOU59
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id AF69245857;
	Mon, 30 Nov 2026 12:17:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7rpsN2Fu3CrDDsUokQzujsp7sFisfObYrklDpJYxqu4=;
	b=hE/yOU59zIcTZ0mHuqvjxKVABbC1K6i54Z0HjsBUS3y6VnObupT/OmR9x527QCPRVf0eb3
	WMYo1wk8Y7EPWZH86BWT+vn4l3NEYwAp//TB+ERqyCCqLgp4KSPvGutPv+g+p+vMQjQlWS
	T3XpM21XOu72WzS+XLvpk6NYEdEls8njPft8peSE2Fli7QX0BvFmP+80m/fYcAojI3ljWh
	lzyU+ia9CBra8epZRykPqeGkfy6DRA9q612JQ0c78vXA5wSrfAnVOAs0SIgOdv7aP03TL3
	mVvvSOS3HUOcD3Pk/jK9Qa9EJEMIKHcqb8yL1ZVLyAY879A+4xrQHcXPsR+ksw==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The message is a standard Linux kernel patch submission from a
	known personal domain (alastair@d-silva.org) to a mailbox
	(alastair@d-silva.org) that matches the sender's identity. The
	content is highly specific to technical hardware configuration
	(Allwinner sun60i-a733-cubie-a7a) and lacks any marketing, urgency,
	or suspicious external links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 7/9] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
Date: Mon, 30 Nov 2026 12:16:21 +1100
Message-ID: <20261130011623.3475209-8-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PL2) and enable usbphy, ehci1, and ohci1 on
the Radxa Cubie A7A.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..c10fe2014e76 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -69,6 +69,17 @@ reg_vcc5v: regulator-5v {
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
 	};
+
+	/* SGM2576 current-limited VBUS switch for the USB-A 3.0 port */
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&reg_vcc5v>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+	};
 };
 
 &cpu0 {
@@ -103,6 +114,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c0_pg_pins>;
@@ -132,6 +147,10 @@ &hosc {
 	clock-frequency = <26000000>;
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	// via VCC-IO
 	vcc-pc-supply = <&reg_cldo5>;
@@ -383,3 +402,8 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	usb1_vbus-supply = <&reg_usb1_vbus>;
+	status = "okay";
+};
-- 
2.53.0

