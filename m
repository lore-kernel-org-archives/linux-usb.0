Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806041;
	b=VR+UW58PsF1poJXSgmMlAPkcPBXmkBLOIBlnUZ3enbpWkUR3EXVelSPwS5uWzjZ+N2hd
	 CM5wEL7NC78W1PzcOFS+hkhQbgT4cDXyq7z2HIXPw9lYkqvSlWly5VVXjEoTFieu0P0QC
	 8HqWQ11NYmosE9Ycz57l7P7oNWQKUmvyx7VTgr0To5S3JCnpka2tu/oSkaXEFDDrIIbex
	 IBCNLknRF+XruR+sFZda2D9n1RR9+RjYMx0ZjZy4IMMTjuRgQ58L9rqtYUH8vfCbvPeZ3
	 5kKX9FrAnpHTwymDRQJd6Boo153wunfXvf0+zqf2GQs0EVNgu3TerJ9Mj78KtIEml9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806041;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=;
	b=01uGxdtxlXTgA2RS4EHbuto/EjLQ4Oi+gIZoB1FoKH9SF/b8YrvMHciSRKkHTIp8yi3g
	 kSur0648tEtgbnah7CRp0JzZdscdHmTDsZ4jO42Tx6XDymSh9BVVrd6l7oZFeXnJj0Gp3
	 x8PHjMg5bewvgi11fnxykDLvvKcainOPlV7IEDRrtI/t/xsZ6XJg2vi0AKQ+gqAxp17Ne
	 cKHcY6x4OynGNUszPEnDAysuAlWH+1h0p/RNJ4Hcn48c6iiYb6tG9r43eDxk0njhYduF+
	 UQTsihG1drR/g6vWbw8w8l4iKhydxuL3kXf+fwbLuHO47u/kWjvnCDtOpWGI091ByZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=AOmwi8FL;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8D3606A31A;
	Sun, 20 Dec 2026 22:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=AOmwi8FL
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E5A3F44A23;
	Mon, 21 Dec 2026 09:33:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806030;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=;
	b=AOmwi8FLHBOZ6cVXiPRAtes95WmCq6R6Z1vDhjB1Vq7PkN2uIghgkX0PkUpswyx82eOmBC
	rlQDZJqVz87DaBxlBdVDNpNSOmfee8VY9IPXSr2+O7ciDz9DoZH9WSTMcWKw2Wp9QDl4mK
	cBw+Vce/NNLR8H2Gqfe33712cKc+0ch+sru3I1IHJyCqZhWuQ947rBVgmjVbWzw4yLzJ01
	VdY2z0bXCO1GQlh0F7CRCpOpNlV8H+DPiu8wkhyX/GYWyoS18TDp0WMQ8c5fejZ64q9whG
	n5xPvcj+g0sSfa6VZl0unM5aPRF9RdSq1uIF1nD2S5uLvU+g0DVBmfs8jtBcvw==
X-GPT-Reason: Legitimate technical email: the message is a kernel
	patch submission ("[PATCH v4 8/8] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host")
	with a Signed-off-by trailer, which is typical developer/mailing-list
	traffic rather than marketing. The sender domain d-silva.org matches
	the listed personal addresses (alastair@d-silva.org is one of
	them), and From and the sign-off identity are consistent with no
	brand impersonation. There are no URLs at all, so no link-domain
	mismatch or shortener can be flagged, and there are no credential,
	payment, or bank-detail requests. No urgency, countdown, or fear-tactic
	language ("act now", "device infected", "subscription expiring")
	appears, and no marketing copy about health, supplements, crypto,
	or gambling. Authentication results (SPF/DKIM/DMARC) are not shown
	in the provided headers, but nothing in the content suggests a
	spoofed or low-reputation promotional send, so spam probability
	is very low.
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
Subject: [PATCH v4 8/8] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host
Date: Mon, 21 Dec 2026 09:32:54 +1100
Message-ID: <20261220223254.3478569-9-alastair@d-silva.org>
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

Enable usbphy, ehci1, and ohci1 for the onboard USB Wi-Fi/BT bus on the
Radxa Cubie A7Z.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 7db69cb83ddc..eba5d0d49631 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -99,6 +99,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -114,6 +118,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
@@ -338,3 +346,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	status = "okay";
+};
-- 
2.53.0

