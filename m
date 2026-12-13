Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125538;
	b=eJAPL8418OL6I+rSXuFoqIL5kAW5bMifLN//YRtFEgOPaI4V20PhOjeh27c+iv1PGE8I
	 JfcMjPQt4w+S2dHFoYNondgmMppJKmOx+BW6qbOqV6naLgBoEacb2MJCMVjxpbd0wegm5
	 cp/F4gjQEXqtiLwTQxDDEjbE+HlYRv52xTCcLNv/OJ+saRHaHcab2EoeBNeBMY5H8ECCN
	 qIxeZYXUt7hi2WKvfBGUE/8vKVnVy/TCly7lVM3l/PmC1pnwcCBBFrRpAIkejA74taVEE
	 aDckrfplvAb2MHoJtIhEA2F40kLNmditgZIqWB2kmPTI2Hk+8ouzW476JBN00sA8ymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125538;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IM4Ce7ftx96HmPZrbrAoJS+23145CshYhs7nEkRg2c=;
	b=ueblyUQ4JaE15WP3KsTd51Wtc0w7uyy9+SCzr0QiT8cbVWLJLXcbunTSf7wK/0WmgpoE
	 iSLUKF7akoLAtwxIv2l3DSen84HJdVUgOul2VtMnUFPYIQESyOQDs2H5WU5OFTLLN2Zy2
	 Fu0vsd8mm1v9sKGjzrkuh03GbrxyMmJ2k8PG7n7sMtxGAqPSxhKc6LC7iSiOSxLnQGXWO
	 JL7U/SxMzBkpJunEE0BXIOS9i9bTsBcE6FWfj23PcPKX3a3iuh60+xUfZwgx25PcKdPL8
	 N1I50Pyqbf7TUcwpy2Zb/8TNez98D7p9ymI0+wgi5mN7V7hLTDukdNL67L1GX6mEsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=lmQS58MB;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB001606A33F;
	Sun, 13 Dec 2026 01:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB001606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=lmQS58MB
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 46AC440A9B;
	Sun, 13 Dec 2026 12:32:08 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125528;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3IM4Ce7ftx96HmPZrbrAoJS+23145CshYhs7nEkRg2c=;
	b=lmQS58MBhr2ulzXMSyqjJxx91oL22GcNw7dx2u8o7wVRif9spYGfvhbhBNKpy1878mujX0
	0D9WkLAZwYRZrT8FTfrYDA7rXkNVGxpizPOj8OpbE9tjFc6LIwFvHjrmsjhm4Ete05UKkk
	ItFvmoQL4+yRG2oK8QnzumPB0QBIMg4A8rwlv5AXsRh2/oHZn57ILyuQJZQCiSSZgeH0Hx
	um/Li8OM5tTWX4IBBAM10DRXkHRc0BLLpMLH8xtgexgwtCvfEV7jhB4JLwvLdfdFjVLkWe
	9HzWZmNTtyR5Tl1aGM5xb82LrGpcAByCTIDI7FDDJEBRRL5i5nOpm+gDaGfjeQ==
X-GPT-Reason: The classification is legitimate personal/technical
	correspondence. The intended mailbox (alastair@d-silva.org) perfectly
	aligns with the sender's identity (alastair@d-silva.org), and the
	content is a technical patch for an ARM64 kernel. There are no
	signs of phishing, urgency, or marketing; the message contains a
	specific technical description regarding USB regulators and `usbphy`
	configurations without any suspicious links or external requests.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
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
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Sun, 13 Dec 2026 12:31:24 +1100
Message-ID: <20261213013127.3204917-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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
index 1af2c4370eaa..9f83f609fbdb 100644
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
@@ -369,3 +387,8 @@ &uart0 {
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

