Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001455;
	b=rJGyHbA2cTS96Jwwqg121Kpa9YAKrvzhrJ7Up+hF0pkQHsQ1g84Iq4PQ3zHxuTnUiR31
	 YpEbjcORdqo5FEfX6owUos/4hxegwTlgRKTmlJnscvm74pT5SowcXXxlFQjBpPOk1W5rk
	 wusI6LYEMHaNtXcahLS4vIr3T0WK8Bejed/RLY/aBNzjMSmY+i9cRbw1rxszvdnvv+b8u
	 vLSzaIRL46HLtA759ZapbvyUk1hCn+QkA58QxragmRipZCCcRjRE0dTZjEnASoDwAypW0
	 QgCKjKbnYPb/9VroeGncpR2AtNosV2JjdKmSiqRgSr3rPutli+rt84RWQxQTdU5i0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001455;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eII4VEZd1DBzTvl/ECZlU9GtaeX0+mdZLvF2NPQgbdw=;
	b=VTVf0zvKYGykj19DW860vk3dXUqf+MvovCZ7p0D26pbpv03HQ/4LdbpOlHWpLnEoMmuE
	 qyFeYqn43qkWJP3YWWgGQi5muSW84/H6bQRH+u3S4c0OwPXj+fBAmQcnjevsXzJNeyp0R
	 NRaA8EChNWZT/vm8zgv+iuro1UOXwGw4EuRddzQ/3an+jYL8MqmzgiC0kMBZBlM+1HLo6
	 at9b8j/4PgxmznglC6T/7E/AFi88IYGBGRVeoDye7aD8I44NIxtmwlS1/PaYrM1Wm1vWy
	 GRS22oS7FiyY64qkp+e1qFvPUl7jIA8ohZjsS5nyi4Q30XjomK/hpkO8gsLXDIfSHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=MjCFQwxX;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810F3606A32F;
	Mon, 30 Nov 2026 01:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=MjCFQwxX
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5546444BB3;
	Mon, 30 Nov 2026 12:17:24 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eII4VEZd1DBzTvl/ECZlU9GtaeX0+mdZLvF2NPQgbdw=;
	b=MjCFQwxX1bg/ikXAlyzUEBj/jdqcy5gyIbnnpkF8Ym87fFrIPR0Oq2AKAJcKwDf1jdRHYm
	iTmySSxmKnyV3DVXK3sfOyIzNCog99wboNAlOc1APuFfAYBJmOZ0QGY+hm45Ixl9vBK31I
	bvGL6UnZ6PNN/Ah60zhnHvPG0HV0OcuoCoqbCqr0DbVOYaJjwJ7jihtxvpOmAD2xkbHvn9
	PE510XSTfNUABcblVfv7FwommyFKOFPpqNpfBmXVK4BxFfgQ0djZ2yvhVabQxIRcoYH8cr
	kG3sMgP07Ph1SITtch7QzxJ5TDh0jGOkLZnrua2Dp43yUOZrzZnF+Zk8nln4Mg==
X-GPT-Reason: legitimate; the email is a technical patch submission
	for a Linux kernel (arm64: dts: allwinner) which aligns perfectly
	with the personal/professional mailbox of alastair@d-silva.org;
	the sender domain (d-silva.org) matches the recipient domain, indicating
	a trusted internal or personal communication; there are no phishing
	indicators, no malicious URLs, and the content is a standard technical
	"Signed-off-by" contribution.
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
Subject: [PATCH v2 9/9] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host
Date: Mon, 30 Nov 2026 12:16:23 +1100
Message-ID: <20261130011623.3475209-10-alastair@d-silva.org>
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

Enable usbphy, ehci1, and ohci1 for the onboard USB Wi-Fi/BT bus on the
Radxa Cubie A7Z.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..b5dd25981a5f 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -102,6 +102,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -117,6 +121,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
@@ -347,3 +355,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	status = "okay";
+};
-- 
2.53.0

