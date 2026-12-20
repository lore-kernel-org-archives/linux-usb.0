Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806020;
	b=hTABuWUsHF2ioMgKrkt7jgEfKaP2+FWcs9LiRdbFx96JlhjI78Xh3hqu9F4R4lEnL4U8
	 3B5PLkU4N1t02K6AA6dPFUIQGK9ueX8O4G0c3zh/wwd3ItyKMwxiMxBO4J2ZuP5MNZKrY
	 EOJHBUJb2PaXR4AO0zqRUrgqR5Bh0+UF1TbM8eU/pOMd4vmhGPTZnWCNw9hDOaA4A0CHs
	 MP6ZBc4aKQ2ueI+KH34fXJXhxSsMeFTtwKQ+BobU19v5bw9ibsFl7UP3TIgoutem7QaC1
	 iPzJtUL8trZR4gilNy+RRdBgtr1y1mPi4ZIfAFqJLhqARq9OJOyBzxOCyGWnD9+BdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806020;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HzoicD9uBfwMBw/bWFaQyERDwPYu9Vweyh2BI9GDJ6Q=;
	b=iL4ee94w4pd42wL17O+o3Sbnb31YE7kAnUBR+qOTQIBCYLywm5WdIaO2Z2neE1flwZ7h
	 KXioRDOKRc2FjTrL5IV4SkTS5nSK1++Kq54E3ikT/DJSvTPE+FAvH224tTpvqQumWH3Eg
	 U28aUxYUDvYq9WqjrvqTj8vRJ3yTdu4Y5qOWnc64cloq8pjj3fEwtEGU9Jtm2s4n8XQYA
	 q3pKjIyPE4tRGrQKowS3ZVi3B+Jg2U9fQqPWY7W2dbm90v8EDDEqH7cNDPi8mNeqmIiOA
	 oEgEcj4/e9Nz5zOp+T46EcNHBE9qGFmwW2kO2nyP9/IrW/Dn8U4JZ5V9Zg2mJ6aNilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="eBF/PUrK";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FAF606A31A;
	Sun, 20 Dec 2026 22:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4FAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=eBF/PUrK
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 196394494C;
	Mon, 21 Dec 2026 09:33:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806011;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HzoicD9uBfwMBw/bWFaQyERDwPYu9Vweyh2BI9GDJ6Q=;
	b=eBF/PUrKzc7jpoGbQBCM5ZmCWxmGrotyd76E6uHs97UKPxsP0G6Q/dnHfFXnoW+hZhTRbm
	JcVQPW0gJLI0QyU2Bpj+LRgSW+utkmtSldGYj8QiDbIUKK8Ci3tima82/MYOcnKwWK7LUO
	3YVRsk8oOhPdNvIeXysF3t/UFHnVBFHsg/bLW2tesdTJ7DVV1fuV4EtdHr8kE7tXE4nQi7
	nsuonOOe3I3BADS2AFTBwPHeyIuB4HLFc33TgMckZBO2yWAY2OAdGezYH8zuwLSEquxV92
	Bp6YDkUwUMIEUKBT0LezyGzLvZFX/VVUtgDkUiFDK61rGSnMTrfquWkpS7giNQ==
X-GPT-Reason: Legitimate technical email — a Linux kernel patch
	submission, not marketing. The message is a "[PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host" patch
	description describing adding a USB1 VBUS regulator (PB8) and
	enabling usbphy/ehci1/ohci1, with a Signed-off-by trailer matching
	the From address alastair@d-silva.org, which is one of the listed
	personal mailboxes on this domain. No URLs at all are present
	("no urls found"), so there is no link-domain mismatch or shortener
	to worry about. There is no urgency/scareware language, no credential,
	bank-detail or payment-card request, and no promotional/marketing
	copy or brand impersonation. Authentication results and Return-Path/Reply-To
	anomalies are not shown in the provided headers, so they are treated
	as neutral rather than as evidence either way.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 21 Dec 2026 09:32:51 +1100
Message-ID: <20261220223254.3478569-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PB8) and enable usbphy, ehci1, and ohci1 on
the Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 66c09d04f447..0824eab09ac9 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -46,6 +46,16 @@ reg_vcc5v: regulator-5v {
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 	};
+
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&reg_vcc5v>;
+		gpios = <&pio 1 8 GPIO_ACTIVE_HIGH>; /* PB8 */
+		enable-active-high;
+	};
 };
 
 &cpu0 {
@@ -80,6 +90,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -94,6 +108,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
@@ -357,3 +375,8 @@ &uart0 {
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

