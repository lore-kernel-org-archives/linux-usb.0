Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944497;
	b=lkkVu+MKhSkgfb5OZ8VBu3TIdDi+PdZrLiW5vvYWAc/ffUAtiE3+rzgyq8AHx0C2jMSu
	 TdZdpLLKvTaTK89LNdZWaHrhDoa80hrSs51wAf2xOGSGqERYf8ZP+gzH8KNRfOUAlS49f
	 6ElkmTVkbQNw6v76R3N1ICt7GisMy99O/1to2wGis4k8YQAwXYS8rPL07r/NL9eZdzfrE
	 EnJ88KSv4goM54ocZS9xl+FlX6uoSh9WGTzms67Ep6K5DILH2dpnsGklcLuLMM40egMa5
	 8a7yeNuBGKzTRQHu7iMLQaajwP1l30PYHvHAN9d3wD4lGWvV1mhtFu8nSoKRnKkrLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944497;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
	b=4ImkLQUt2OaJnLNwfhfBx3a2GEHc8UPH/7vlTDkFf/VPJ2FIvblDpo2ybF4VXfCST1nw
	 qiF2+34fdbzcUwMT/yXI53g79+EE++tuic4edRYN4QNdUWj8sT3HRZiOZ5wO6xxf9QMdY
	 bW4+bRYvXuqsnYztSOkq1k+qa16zplx2BjBq2vv65gNLD5CN643uKb4TFX2x6846f2WKo
	 US6UQbsFbR9+gA75+Q4fNLqTaeB9Pt+GwBxyE1j1baoc98fB1FabiBxq8cat00lrDEuKS
	 u9dfVoz0xGFcRzAy07P8GreaqyltNu7/pBQu5BXUUjG5A+28v5psKKv+6c7dc8BohoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8F7606A327
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5391104f8f.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZO+ku2/6tRunqsouBkSXKwxNJg8N30xGdFPeCWSmPQI=;
        b=NKm3C928JECZ4WrQ7ggmcIu0X29FoKFgYkgDUMdB+GsCBK+RQ88RH7i7pJpdk/WVQw
         AGfsBTqNN4RhYlv5Fbqeo1E2PL1Ik/wksSrp6z3B/LEpnfnZl1YF1iqgInaioURTRpaa
         syEconyS1GnwUY8crl0bllo7sf/fGVdwJyg+V/z3HViXFs/XAlcKnlzVSRgFXxPKpk0+
         5DNBdxoeEoZoUkQXXGRDoLN/Vc2D4rZbIQkZXPAlKCpj6rRSWP5K2ENSNE4H0krFthxH
         KseQkU2L2CcI0NWlNqA0+x3ZjbQCiCPUyjdg2qiDr6Cms0gOqN0dgF+snJguPbXGMLGb
         XJQA==
X-Forwarded-Encrypted: i=1; AL+hErE4qRewFamjTnfsZ0XMRo0J4AzFWQB7O9omZL/86KP2Yt+Dz/hKuiKF2J4/U8Uv/ozdwfsOfSg6tsw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G+wKvFGhylzD61p8uMAU4rF7WIaVNktqryGNxEmKGv83xNQ+M
	imcPHGDLioX0BGIcbV5LOMFBOyqxGUtxu4HY1kP3QOahprpvvVllkio/
X-Gm-Gg: AZFdTZewHs2eG02f/Q56Tqqm80bfl84xWwyQzWG2tVJPTsBik4G/NH775ckucz0bRZM
	3wa70m5Vw++2ScKe3pKD6MilGw3aId4MQUIOYUOJPZZyeU8CQrdjydb3NpFplCVjRpG8DTXrz3M
	J35dwb+I9spIcSrI+GWGH/Zf7/hGXS+aEnqERXr523itubndKmWGkNh+D+VKzmirMllZM58eP3i
	xrHdRQEakA1a6EzH736/IJcWdZLsvJ8jVF963pVNwf9pCfTsBD2ygxODiE+H1ag/R+hdiCggHNI
	KLs0BDY+sXDnPdeOe+kkY9FWIVVMIba8vbJwNKBGxw4o/0Xt4J45fQZUsaop+bMNdbZzMTtWWAb
	AoKH5feM6HMce6CKBVQNmrzxzER3aq5ErJGMdR64NkA4/pwAzTFM9ufLQl4tonvMXIgYwPdWFZn
	Wix2497EqhOIF2Hg5AFavHJ1M92RbzcDPQPCZvEteqi1nC+Ou/xoJll3g8FEJMkU4r3VQ0U/CkP
	feLk8iME2kKpj+X8VOPo9f8zvVsSLQNVlE381P07MvMeK5P11hzD0oaKi14oiIzwtLAdKIYXSlS
	QzSHyKbzEMmu6hVTKOVaq8kbJUXljLvoABwpBZ9atNrifnDqr631WSexcXpNTA70FFLL2cZTZ+f
	C06t2T/yk8hKRjk+yaZD0b68O
X-Received: by 2002:a5d:5d88:0:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4b4510c553amr43477228f8f.11.1795944495403;
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 29 Nov 2026 09:28:06 +0000
Message-ID: <20261129092810.146043-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 52e106d931db..72bfcf77afcb 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

