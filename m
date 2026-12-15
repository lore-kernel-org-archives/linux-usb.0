Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362527;
	b=V90gSIDdvvwYiD7dMG+6HJ3pDYzLxEbvsU5rZB9Rasb3MG9MPa1gOqZ5fzSc+1834Okn
	 QSbzzWLxoUlR3GIyjd2Q8l7o6jOtIm7/FRhHuc2NqxeK55iiGYswuipasCSLmtLnoRrPj
	 HPteQ7bv84Uvv6ydUZKI6AG/8EFnFfDmg9gnwF0QZ2kOVL0CyctnvKIgUIxWIf7n/596S
	 zG3LKPwOzI9XqUC4P8yu4TtbqDNieDvFtDdrnI7B80ZYO7Waqio8rwaXgfgXfmbdiY3TH
	 QPb5LapiWM+0Ln1OvZ8hcyi/pqD7mxVYWBEiIbHCi9eTYlRCtTiAnvbi+hCyklf1+RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1JyQ9ykCxjPDhlxGbE1DZylLA0u+3M/EpDSqrIhjrbU=;
	b=rVE5hvnwcAajGAHmsUVCqwvaSgO/V3Boeq8WwTpIsAruQfqDeRfjhXAWNhGTc2/Yoo4o
	 rgCdGXAZsTCsosCDJqEj4dgtvmib1C3skl79dEn/drMKF3Ro9q7Ysw2r0ScLm/fVgAJ6Q
	 siNJCFqB9dwVoCRt5JTsitIk68hSUQO5bYpoN0fKI2k6llDyKK+Mpo1ys5y89eiHDuMRH
	 d1ommSWwNaD1o8CnrB6IWE8Kh+pEdKSkgJB0OVV6WGaJhw2OETtZ20Trvm2KbSI+L5vgP
	 xvAzTSzae7O+U0UUTAhzEwtDbcLE2P/+ZnqWty3wYltGPHo+WyOFzcc/Q8IQWv0z7Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU7Pa0l1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734B7606A33D;
	Tue, 15 Dec 2026 19:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oU7Pa0l1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362527;
	b=u4LBXltG7ZTeQm/o0WDMQjqiy1kN9yMN7omD9QdpZZoDbcMGAOYsyHhEuAheRdOcMetW
	 UzZ5LbVU+tCekFpAcCCu2TjaNQCLOJvpTptuUNEgUkVf9B4H11ZlaDK46x6JHPU6qziS+
	 ss8DyUjptMMnfTHaFWNKrHrI5ua2t9pYRhPj0xGtLb8dukdae6AI++Tz45g/92gFjlzLv
	 Syn8SO363wgcXxBFQeR1+5NfBl05Ywo4y7gWj4rqYTtCg44GdjUlylYrN6al6SORaSHZX
	 NdDa43atxOgeCt+1q5/QqDSfwZsBU9zdoCKT1BzSAS+whDJrPwzpYgQbuJPaCubM1Ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1JyQ9ykCxjPDhlxGbE1DZylLA0u+3M/EpDSqrIhjrbU=;
	b=m1DIP7j0wlzEXNiK58HUGGc6Hb2pSF2KJYdQYvsy6oozhlRTUreRfUlAqytr7mjuY47+
	 wwPNbusCbZdFQ8O0ubFW3oIOutWfIGeQ1FIRKfwYaP7LJrjyMnXgu1cNRvyOFGaEB0APN
	 GO8Q73x28EvR8rzQp1buQmfKykMXUYx0WdDOYt2E+UigeJJS8Ug2XPsUL7kl5d9AvFfnP
	 F+0U1JfAdeP2PRdkJKKgt7IKT0o35/cLmkKPIws61OAIUiVqCRXPukmwpSXurNdcJt0dg
	 vwu1+49mMG0bSskKAvUnBU1vfd5IS0LkF2yGbZ5NqtgsHD1cCMamU4JDoL+q6BNz5Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 946EF1F00936;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362527;
	bh=1JyQ9ykCxjPDhlxGbE1DZylLA0u+3M/EpDSqrIhjrbU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oU7Pa0l16E/AYit/ebtQFsRaaEuaNsDfdXnYG6G5ZVHa7YUnxjZKZMZgoUJCHYLyH
	 FRjFZJ6c+RMJuzF4cTUGqPZIF/d2YIL9Fq/Q0KODHAE8niDfHjB+760ezmi6kliPI0
	 RJCnaIx4OpFavPSfC2Ls7VF3WCao/naTrrixe9tOzKd0FsmMnvKGgfQZW7LeKJbjC8
	 9IoZAqoNol1zOPA9sUbcvq0HfbFUOqsNj81S8GrEosDgwRiTTOZIqPfzpAMx9nTGGr
	 SOdpNUstM539OhtP22UcM02KRZGc2FoIYnjyzGjF0pj6/3EIcgqTfgyC/OQI7ua+vK
	 kLJrVjac/UR+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2256B54317;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:22:01 +0000
Subject: [PATCH v2 3/4] arm64: dts: rockchip: Fix the USB hub description
 on Kobol Helios64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-h64-usb-fault-leds-v2-3-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5176; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Ek7Gcc+gIx9fpNfpyCVRs9tfpRcaWK4MiXtXOvphfGw=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6Prz1U2y/7p4tWby7HaOv/1Sga5Hh324+es/ny6u
 CTfp7+3o5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEzEdAEjw69HJ9cUiZzd4TSB
 zetn0N3Iksg57B2Xvc8ItulcDfaO6GZk2NmpPvftirZ+ax7JDP0M7355zZoVfI9+bCo9uKG3gbu
 UGwA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The xHCI controller has one USB 2.0 and one SuperSpeed root port,
numbered 1 and 2. The VL815 hub shows up as a USB 2.0 hub (2109:2815)
on the first and as a SuperSpeed hub (2109:0815) on the second. hub@1
matches the USB 2.0 hub, but carries the SuperSpeed ID with a leading
zero. The RTL8156 Ethernet adapter, wired to port 4 of both hubs,
connects at SuperSpeed, so its node under hub@1 stays unused.

hub@1 also has child nodes for ports 1 to 3. Since commit 82e82130a78b
("usb: core: Set connect_type of ports based on DT node") the USB core
takes such a node for a hard-wired device and reports USB 2.0 devices
plugged into these connectors as fixed.

Fix the ID of hub@1, add hub@2 for the SuperSpeed hub and describe the
adapter under both hubs. Replace the port child nodes with an OF graph
that links ports 1 to 3 of both hubs to the USB-A connectors J13 top,
J13 bottom and J1. The hubs and the connectors take power from
vcc5v0_usb.

Fixes: e92df2c61c10 ("arm64: dts: rockchip: define usb hub and 2.5GbE nic on helios64")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    | 171 +++++++++++++++++++--
 1 file changed, 160 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
index 05fd6e3696eb..f89be11ff0f1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
@@ -383,6 +383,87 @@ vdd_log: regulator-vdd-log {
 		regulator-min-microvolt = <830000>;
 		regulator-max-microvolt = <1400000>;
 	};
+
+	usb_a_j13_top: usb-a-connector-0 {
+		compatible = "usb-a-connector";
+		label = "J13 top";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j13_top_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port1>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j13_top_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port1>;
+				};
+			};
+		};
+	};
+
+	usb_a_j13_bottom: usb-a-connector-1 {
+		compatible = "usb-a-connector";
+		label = "J13 bottom";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j13_bottom_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port2>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j13_bottom_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port2>;
+				};
+			};
+		};
+	};
+
+	usb_a_j1: usb-a-connector-2 {
+		compatible = "usb-a-connector";
+		label = "J1";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j1_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port3>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j1_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port3>;
+				};
+			};
+		};
+	};
 };
 
 &cpu_b0 {
@@ -977,25 +1058,93 @@ usb@fe900000 {
 		#address-cells = <1>;
 		#size-cells = <0>;
 
-		hub@1 {
-			compatible = "usb2109,0815";
+		/* USB 2.0 half of the VL815 hub */
+		hub_2_0: hub@1 {
+			compatible = "usb2109,2815";
 			reg = <1>;
+			peer-hub = <&hub_3_0>;
+			vdd-supply = <&vcc5v0_usb>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 
-			port@1 {
-				reg = <1>;
-				#trigger-source-cells = <0>;
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					hub_2_0_port1: endpoint {
+						remote-endpoint = <&usb_a_j13_top_hs>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					hub_2_0_port2: endpoint {
+						remote-endpoint = <&usb_a_j13_bottom_hs>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					hub_2_0_port3: endpoint {
+						remote-endpoint = <&usb_a_j1_hs>;
+					};
+				};
 			};
 
-			port@2 {
-				reg = <2>;
-				#trigger-source-cells = <0>;
+			device@4 {
+				compatible = "usbbda,8156";
+				reg = <4>;
+				#address-cells = <2>;
+				#size-cells = <0>;
+
+				interface@0 {	/* interface 0 of configuration 1 */
+					compatible = "usbifbda,8156.config1.0";
+					reg = <0 1>;
+				};
 			};
+		};
+
+		/* SuperSpeed half of the VL815 hub */
+		hub_3_0: hub@2 {
+			compatible = "usb2109,815";
+			reg = <2>;
+			peer-hub = <&hub_2_0>;
+			vdd-supply = <&vcc5v0_usb>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 
-			port@3 {
-				reg = <3>;
-				#trigger-source-cells = <0>;
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					hub_3_0_port1: endpoint {
+						remote-endpoint = <&usb_a_j13_top_ss>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					hub_3_0_port2: endpoint {
+						remote-endpoint = <&usb_a_j13_bottom_ss>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					hub_3_0_port3: endpoint {
+						remote-endpoint = <&usb_a_j1_ss>;
+					};
+				};
 			};
 
 			device@4 {

-- 
2.53.0


