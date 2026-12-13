Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=WoXWo/oKjjKbpW0//jIeXp9AbHreQgzKUVJ4R5A2a9MyEx1uXv5bfCWf6j0icHU7w6jx
	 Bj505Xj78xaw5kPMRBusOSGUNgyls0MvubOA7R6UuytOPyZqdYuFjKKtsBY1eYJWnQ/9i
	 E42fYq23XBce2kVsfRp+ESUtZ1qcAoWIASPg3uB1e9Oe+BkZmrK+feDVO6MDcixUqddBR
	 NsnMHQhDu0TXAu5Usl3pPcuvu/OSBhyLbo7iNZTC0l1XT6TDPZDVPKLkum70ONA9D+kW1
	 oX443Jvw8D/sDIeYuw1N432bD3IfLcVMBavWDa/hk7MP+hdOciP7LET68fleZRSjClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
	b=iAGoQZw6rKJoXmYSBa61cnLy2I9MIGvXV5G9DOOJGmDZSejhXhVrXxrfuVtaf/ogAPRC
	 A2GIG2Sg45uOexRzsoYKerWGYqLu6WvJpybZfFZ6x3qC0n1PjFlcMMefHMZDqsoz+lR09
	 PL6CpUoXrcupXle2MZJ4IyLBY1A/PL9faiVAJ040V8J6NDNgRULRFVx/9vbUy/YksMvKS
	 ThV11edL9HgtB1LtJpe2xQ49NXYXqpZqyHJifSOzqQ8BF0Te4rXvKqUcpyuDWo6sr2U/Z
	 1zLCv9eJHxcdCpsMh+ujWeuB9DCgGLDeAErKQgZaJaI6jZ9nmq0YIVfZb/peZn58r1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1136160A260B
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1136160A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808322f8f.2
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=gdCY6ZIq9Q73dzzrX446LgIyrfjqj89HBK2EDiK8F01Q1oQzZFMSSuBunuxb7ITJCC
         IfVPHRLrwt+s2B1VLrBOYS/gpWb9vkPr25g0S5DHspivzbpTIkOOTNbtOkfeJhrVJBcR
         xi5OmbHe8clzIPrCxUzWYLjtFmMMHvXMdcWq2FQosiZyS7qQpBMpbxWqwEI5XMxnEMWs
         Cxu1gNe9q3OYZqST3U/Xot7nnr8kQUEL3KBvEs0WGcviWhSULf12TSPl82iovi5r6OOW
         o+qe+F82DH31LN5FWmRhFuVLQhIXOKbqFCBSDhIfJ3MMpspotBI9FmUuNujrxUPWythn
         qqRA==
X-Forwarded-Encrypted: i=1; AL+hErF/byE/z1BIdu+nn4CDAAEOWrVWgZ+T89a/ek/X2ZWukR566GJJkkTbc7ISeCD+/P04TOvqN4/YZYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8/MDmp/ude44Wbh2zpTvrMfYR7zV317ipBuFSN8p4agbfGdRE
	ZKlAtk6TnMmXUTMQ3gU0M3yWCH8hXUiTWOVRInANEc1joo6AxrO7ceOp
X-Gm-Gg: AZFdTZfK20pqzreRIAlA+hnR2NHIyyoES5eKCpkkponkUnwGJx1joj3iJkVEhtv8QP7
	DhiPvenWb2Txf1dLtXHVcKBXmQeuufWWteUdDS8TlRmCTEbTAyW9YcqIJF1DoFk49+hvzlv9G9u
	0lA4QYBM6gIBN53sQl7vcdURfolrdgbV+jMakmnCVNSo0Zuo75kHfZeb5mqcYLfZOETn99kWTB8
	y1sJkka1V4IcAerrkb9rQ6OlxrrKAOjEuOj+aDEVrO9eX3PtlXyByO3bHjwcfzAEod659XpOHc5
	MSHa5kM8/oPa4vawasdDnu39d7sAzgB62G/OlT4pU52xRqpJrAJ1fgtKfzp6REHlfBaclphqYYj
	IMhiXCcqX22KQZshUKJGG2NEx8qiha31T43Qyatk+6QrEJDOE1DbVVH9LLOoFVHISXjANozt4Pb
	KV8zTEMk98TtErcb6tYi8woFEfkFt4TMz6hEHnua5DqUidUuNFmvvMaMhY6bExs7qcQnHEU6odK
	TPgeWZAdn2K5XnPNppEugghREDlBr02uiElVegmq1LINVoBuACb4vUKK8V+X5ToM5UQ4bjV9kQS
	E/CCZsCHE9ALqG7FAc8g7pEGjYArtoTVjJ0vXJmNnQD95VJ1hZbgZi6a5aMxZ0TY8n3ioDeSyia
	FmiJy0iddHGoqLhRWJ9Ym4NOQ
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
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

