Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125546;
	b=O/85D4yEaSawoo5ryMKxq026iHdwJqQptd/+3RC/dTq+g6l8BD7O/kSxtv6AlqGtpT7L
	 LnjaD3zRH7PtKDN1J5ZQuRBUvpOJcooY2UUKwzEUOFd97Oa2D9QtFF/UlOLNd7wuh45xR
	 SLc3cu6pMUMxWavayhQt2uyJbTtsYx4W64C9MR+5R7uVHekf+FMxKiUpEpAO9a5JcLAGT
	 TVPG0sTWXUvWBZWS7cSthyNczli5aLl+OJ5TetPYzr68ox3vH9EbX+mdVPUSI+uJ+4xVK
	 IhQEdD3aD1K5e2F0e/nLTh+VwSyYqxKxDJxyYNhDdYHddzANk7hiL/0sL0z9Cevfzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125546;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gla9NZSvagRER1fjU0UzioFZwW5SSY7nk1TofWXyOj0=;
	b=XcqNOoCcjPJsGl9zxS6YmHI//BvQilCWLr7fdcgkSznrAfRM2JtJ+6ZfDQITqogFmBDE
	 pPHc5xPMiYrtXFgKkoXIm//ViGUXdpj/zjT6MndHwPngRF3hbt00w7kKmQs1PCsH+iMF/
	 XHJ1ESgSN+yPeBnOFE5IUmld+zXPH4o3Q9sJuM+zXk9A7TkWnJoysCYaI8auA8bS3Y36E
	 r01tUC7U3pwqwLTOY6DIzLkxOIshMGWIYDOcz1ZnAaF7uOE4ljIIPdZaUI8291vnHPfGu
	 yET3Rq68ibepfU25uWJJHjdZ0THOBOcwzup9SxTJSVEgUktfVdPlATHcMKfEQcBiW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=F53N2CIf;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65345606A325;
	Sun, 13 Dec 2026 01:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65345606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=F53N2CIf
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 530A24036F;
	Sun, 13 Dec 2026 12:32:16 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gla9NZSvagRER1fjU0UzioFZwW5SSY7nk1TofWXyOj0=;
	b=F53N2CIfb7BXXQyNtXomY7TNKCgAY48CTI8IcaVmbchmtfmN8hmLEfDsA3AnjsmuDtxbc7
	ZaXorIvru5sQweth33Vf91T7SVCIDWZJbnEfQY0UW7O/itraaJewzt6QnEIYbpIUz9aNrC
	jgu9ctzs1sDSb4KPG8d2Aogd2VqsnU5JY++EJ+61TsL17d0fHalXwqF4qAyRZWJPHulaCk
	G5oZ3uoEanUym4gsrpspDvVze0U6T7UGJkQC+IJNFabeo9EziTLw3h1gNIP9At1dE6SRqR
	XmXt4Vs7VO9jCJ1Rl40mUJob3NimkLWuCoxkxZGeRLfOwY11RJplIqQA16IzdA==
X-GPT-Reason: legitimate; the email is a technical software patch
	notice that aligns perfectly with the personal mailbox of
	alastair@d-silva.org; the sender "alastair@d-silva.org" matches
	the recipient domain and identity, indicating a personal or professional
	correspondence; the subject line and body describe specific hardware/kernel
	changes (USB 2.0 host, Radxa Cubie A7A) consistent with developer
	activity; there are no phishing indicators, urgency tactics, or suspicious
	external links.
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
Subject: [PATCH v3 6/8] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
Date: Sun, 13 Dec 2026 12:31:25 +1100
Message-ID: <20261213013127.3204917-7-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PL2) and enable usbphy, ehci1, and ohci1 on
the Radxa Cubie A7A.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index e1e1db00bada..981a26c083dc 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -67,6 +67,17 @@ reg_vcc5v: regulator-5v {
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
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
@@ -101,6 +112,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -129,6 +144,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
@@ -376,3 +395,8 @@ &uart0 {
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

