Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806033;
	b=hxVAjEWePTEa2yNbwqqdJFsVfbk/BfE8rY6VheUyozJ8ZMNd4GqTIujWfhyewjtLvuj6
	 Rojd5qqZlpxC6GRG9F75JezuAUCBNmBuYA9tSqqwYPXrdrDkG5LBG4ajUL51TuOQj8M9q
	 iHrkzZXN7bmtJu/Al3lRqMAD7HP/YTPlmbEN31L7qDokm+MqmLtdeOqA0oInfwlHQlk9P
	 wsBh1p0rgm8T5VzcGe4HPV6vxYEkWkxrHoOdMmdHQOrwvpfwWrhLwaXZRaAY5ivjRS9K9
	 xwJwLc6SyE3u8iivcgOpO6WSZrCMRbw9Iwr998cto14sEnEfvEB2fJqq5Qy3JLScT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806033;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KFiuUW+Rv0R2dB/Qa+93TACMCtvwBtfqqn5STcP5U4=;
	b=N5Ay8/BaWOs9puPh1zJJmvTKIxL7bD4AfMWX69PrUeIq0tiV1ISn9J9f6xr2q2TSQiUW
	 wG1//RS2+yDekKHmAMF9l8M6D5jfXji9WQQZZhrfAl0NPc+Et3HAyICOr0b1jwD2HQ86U
	 e2eWH0HUkKmW3/sLN7qZYBEC0dU0gg3s+OUmm/q7TCJLfltPoOGx/WkBKqj7ZGcijcWAp
	 dvBDjE8QU3nh2kwhV/jTsJEYE2LXdwg0ls6ma+AufmkLssymb5WNlnHEM7PLMbLjA8ory
	 dn/Y2fJQYF/NKgSq293/Nhc59/XK6UlPdLJmel1+o7XpRRLuQcbGi0JiHLN8Jwl1z3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=dYGL3D3i;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894DF606A31A;
	Sun, 20 Dec 2026 22:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=dYGL3D3i
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id CB0F84467A;
	Mon, 21 Dec 2026 09:33:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806024;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0KFiuUW+Rv0R2dB/Qa+93TACMCtvwBtfqqn5STcP5U4=;
	b=dYGL3D3irC7YAtSfpBE/ATKJO1gbRuuCtFydSuobaZua+XRvSUIqFrDXI/mkQYo9zgUtLz
	K5WXv3KItAGIwu0tYiIoy3w8Si1byBWM2Lm1fRLhhwpOI97ywXSHbVsKNZWVDskrsnqGgN
	I58R1sLmw3vX2PkryotCjK6x8fTMFZdNQHMnx/rymsH1gCoXWOiIFAEYH13RrdiD2wUKYn
	dCvmrWhM8x4w1eOr8hk0diXXFXj8UHbFKt81+N0HRCkj+1Kj09pDM2JFlP+j3XYJtyYDIU
	CLB4yZeh5UM6jD9WZPSpDUx9sju2Np7jyyjaW55figusWq33xcuQYja+qnxaRw==
X-GPT-Reason: Legitimate personal/development mail: a kernel patch
	"[PATCH v4 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host" sent
	by/from alastair@d-silva.org, which is one of the listed personal
	mailboxes and matches the sender identity exactly (From and the
	Signed-off-by line agree). The body is terse technical content
	(adding a USB1 VBUS PM5 regulator and enabling usbphy/ehci1/ohci1
	on a Radxa Cubie A7S) with no marketing copy, no credential or
	payment request, and no URLs at all, so there is no link-domain
	mismatch to evaluate. No urgency or fear tactics, no branding claims
	needing verification, and no Reply-To anomaly shown.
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
Subject: [PATCH v4 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 21 Dec 2026 09:32:53 +1100
Message-ID: <20261220223254.3478569-8-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
the Radxa Cubie A7S.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 9f7100617038..b26b0b9289dd 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -56,6 +56,17 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0_sys>;
 	};
 
+	/* SGM2576 current-limited VBUS switch for the USB-A 2.0 port */
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&reg_vcc5v0_sys>;
+		gpios = <&r_pio 1 5 GPIO_ACTIVE_HIGH>; /* PM5 */
+		enable-active-high;
+	};
+
 	reg_vcc5v0_sys: regulator-vcc5v0-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc5v0-sys";
@@ -96,6 +107,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -125,6 +140,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
@@ -326,3 +345,8 @@ &uart0 {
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

