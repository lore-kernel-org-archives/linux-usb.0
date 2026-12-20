Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806013;
	b=nJ+neFRpoQ8xFbxh3T8jAU6M5x0E9SwFvegnvmbLI2OMCBDZ+ZaIO/y9rmIB1f/LZfpA
	 EbIv3KzjTVMzjNHo2+eJu8KK5NNrE5ZdnDgX5WI5ac0Ey/zqhboteLXw8erLqyH5Kxi+Y
	 fBX/kvF1X3fJ99ne5pyQIwGyUlooedywrxCcS/3g6AydtbcolP5ZEk1+K3lDVflab02ZM
	 c0shlKdwwZoKRn3KBYA1YoGZUd5UWuAuc0Dcs5/JYEmYPLXPh0y/aNNB1E6JwoEgtjC+8
	 pP8NpNjbwgXSg2rbXq+fSN2CftlNH5DauDTR6kwv531SW2JgjyyYsdauUVNT1/AqElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806013;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=;
	b=FCz1bbb9AMeNJczKyW610VE9+Rg7qpfz7V19Kq/8cXtD8ZjjCXL1D/kXGvdPISVqgl5H
	 bi5gd84f2kpmkoB6G4KThYWHCFxjVRfOv6KlzBnY9ibxSiKgLgZmKhH7VZwLwqDSRRChk
	 Y0YQCNDs/UKJD3AuW9+Dic/zo6ZEdXMfA1H5Q5KhQSBCBOJWur4D7VrCMuN0A6sg6qQl2
	 Q8QuhC4lgaF0Jr1rEWKoe1dAVlj5ylsOvMLFrG3MnEvUs+vrcobDkUz0ALlssj4lQp9wW
	 mH4f7iPQLUeb3OvoUk2eaPFTq2RAJFkaXzr77uP4huDcKaIPmFzd8NI4D6Z2+zYk/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="HiChozF/";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE513606A32F;
	Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE513606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HiChozF/
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5891D4467B;
	Mon, 21 Dec 2026 09:33:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=;
	b=HiChozF/OIgg4w2tovC0HN7qVm3XmsmNrewxHkGjOvU0h0qALDVIdgmlXWPVUkLqCMvvWo
	lBnbZ/ZR3Hu3+UWbJ1HhDOMM4kesXy2pG12RhizgP1Qku67gfkuJPOpzi1ZuIHpSgXbM8u
	c1AWvRun48pA8BAhTjSCntFQDO0I32Y1E8D+6I2fNuCULYdYYefnvPLaqIJ9SyddDtEK3C
	J/oZ++lqT1J3ULr1pRmjYPlq6A9kHZtKG+hDtFrUEkGiBy7uMcSoKM2jK8r2kEc3ezpFve
	Y0ghvpX8WxQEgkIsLW46CCsnAgx0+kcYHnDmd38qL8zVHJJvF3fJ08wNioUcKw==
X-GPT-Reason: Legitimate technical/personal email: this is a Linux
	kernel mailing list patch ("[PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes")
	authored and signed off by Alastair D'Silva <alastair@d-silva.org>,
	who is a listed personal mailbox on this server, so sender and
	mailbox domain match exactly. There are no URLs at all ("no urls found"),
	so no link-domain mismatch or shortener is possible. No credential,
	payment, or MFA request, no urgency/fear or countdown language, and
	no marketing or "miracle cure" boilerplate — the body is pure
	device-tree technical description (usbphy, ehci0/1, ohci0/1 nodes,
	MSI-Lite2 power domain for MBUS DMA). Authentication results are
	not shown in the provided headers, but nothing in the content suggests
	phishing or unsolicited marketing.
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
Subject: [PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Mon, 21 Dec 2026 09:32:50 +1100
Message-ID: <20261220223254.3478569-5-alastair@d-silva.org>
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

Add the usbphy, ehci0, ohci0, ehci1, and ohci1 nodes for the Allwinner
A733 SoC, referencing the MSI-Lite2 power domain for MBUS DMA.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 075ceb98aab0..4e060226ae67 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -558,6 +558,84 @@ msi_lite1: power-controller@4026000 {
 			#power-domain-cells = <0>;
 		};
 
+		usbphy: phy@4100400 {
+			compatible = "allwinner,sun60i-a733-usb-phy";
+			reg = <0x04100400 0x100>,
+			      <0x04101800 0x100>,
+			      <0x04200800 0x100>;
+			reg-names = "phy_ctrl",
+				    "pmu0",
+				    "pmu1";
+			clocks = <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_BUS_OTG>;
+			clock-names = "usb0_phy",
+				      "usb1_phy",
+				      "bus";
+			resets = <&ccu RST_USB_PHY0>,
+				 <&ccu RST_USB_PHY1>;
+			reset-names = "usb0_reset",
+				      "usb1_reset";
+			#phy-cells = <1>;
+			status = "disabled";
+		};
+
+		ehci0: usb@4101000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04101000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_BUS_EHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>,
+				 <&ccu RST_BUS_EHCI0>;
+			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci0: usb@4101400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04101400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>;
+			interrupts = <GIC_SPI 158 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ehci1: usb@4200000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04200000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_BUS_EHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>,
+				 <&ccu RST_BUS_EHCI1>;
+			interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci1: usb@4200400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04200400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>;
+			interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
 		msi_lite2: power-controller@4400000 {
 			compatible = "allwinner,sun60i-a733-msi-lite";
 			reg = <0x04400000 0x1000>;
-- 
2.53.0

