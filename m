Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071469;
	b=eXZDfIc0icACdFyJ1UbgrC5znkbaaGCNUk5dfp4Ps+o76DOrX44ERRhzO8DUfKxfwNC8
	 fYkySe8GXtsh+wFrm8e3iLZYPs3rzV2Wmc2EUUl1edP3ANRnLe+kgNY7HPIMG3eiccRys
	 eQlSED65FbBWSiyB+E47N0JFLW0p1t0n33JbWPJ/u+a86glzBrSmeY5LE+ZecHhsOL5Vo
	 Cd4FfdWPxuw6fvBOeKVbltrC2114IrUzxllRnN3skPA8YwKJat+4GMEBs5CNSh5HrGKF9
	 cO5nWeyPyCpv5XXFigZNVZxt7QHLZRXFW+6zxlHqhCdXx7vDYIljA5aKHO4IchC28jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071469;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
	b=xSrQRhxWJkdUTJJQUf/pQF62edhPpyn9hQmm2aLDlaGaesNv8CJ1+EWb7e20XG4atbI/
	 nJZ66PKC9LibiqjJqFzuXibvNYrh643TgXUzIlpNJeaM21OqNUgda3lXvjWX6lpA6ZuPG
	 NWH1+UU88IpSkAJX0YCJ2TYss/r+KTr1wDdbx/05zdgtcLcx3vYv9MDrfHhc+eRWD4XCa
	 4oaSx+QQXJqqkB8ZTWOXoYjkM1GN1Q65Uol1yDM26B4QuFZRzRu9AbOlIzm2lNHhOS1V3
	 WrjGPnuyBaFjH1+Ot6xSM6wVJNv2uZB7qvN8RwlO3dX4oI/1aqgvAZIOHKDDql3nwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC9A606A6A5
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC9A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1922165e9.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071468; x=1797676268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
        b=Bb1jivr2+Kby3YRx5RrzxDi1NQ/ya4DPGV/XsQshfjzN/b+eHRdxmb7tPrpxghwiGW
         69vWsZO6o2UTVcvwSyEMmr/mbGQhRDBZ3q9rWgy/FV1rLRbP60qfLbvC7cDf8heXlIcZ
         zlHom3dSlk7YLQZJfULvxUe8X11QkLmyPtRAFTlvf6xJC9LL0WhZJczwPLx/WEcvaLpD
         qI5UrLd1mqoPTLinmzi8fm1RwpmbjVA0Mu8qmQVlNxzN7zx5fOuC53AlhZYDyq8n+pnZ
         +CF8a2yrL3CspoFgTSIT6FUcjkZt/RrH9TDviJvlL47D134KCcTltxY+KKUjVrHLyFSf
         X6aQ==
X-Forwarded-Encrypted: i=1; AL+hErEMneuiObymjj7dGCdGpQyhvYWHnifWz4H/wFcRv27hIYi2N/shkP4xTFcQ9+YJdXKlFMZLPjfHgL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hsTQw/qOnilkYwhiT3EWkGxGZW6/iHa6iqfl+2NAFTSoFkVR1
	0nHUNolzsc0LNArq10uZ29Q645Uy6zLi/PcJe9x3YjdHckljWwKHpUPm
X-Gm-Gg: AZFdTZfFtDVSFQrfK3w955STxPLfqOvpQxGTfXPCAfVAI0+l7utO2lQwHHxm+kFkhZ9
	G9yj5cFA1AbGbd+nwgMX3vzlDx38n9TjqRzwULgI8cYMdW1ukn8RsfGO3O/bn/hua4fT8xi3l41
	3B/P8whU0d9avPFVqmdNkI6aaj1RldIBEQxwZGWspaICSF9G1AkkCGGrik9jTCgTXbUk/k3sspL
	fGbru+LDOvyb0dwh8cJNBRjxfIDVyl19BAduDsZMWqY8RAvLodRTc+jKDvEiarqgSJIvNS4Jy/I
	Z2YG3uaFTYsDA+bFvY0aRWXDl6lfjSbyFePhFP7jiNnKqTOacHxuDXQSiSOGCYtV/16jJvzFdpV
	SKwWDsFEBW4h5zU26+t07v+T4VZbRjAMwSZ5i8DDAgFDjlpBTONcS2Y2h+b8J66Y5a6kDR7PZ+x
	p4MDlLB9Lm2pE83TuPhhc3gRAEhpDFYIQEvpqDhS+J0vtjigt84T18GBF3cZz7AusNxjPN2Ix3t
	dRNlnIVuZgb4+IMXf2SQPECNHHVzGElovL/uh2KDAik/DgbD8IXYtxHsOyq3vzwaDYpevix6ov+
	6w9AQdINtmwyHTPCOwIy7+FEMyNKPhGmS0CjH/lHXsnT38IVCRE58buezRQpuuxHTaxpLHl4Pbt
	6l1PRl5SMfkQxfAQ5UZVqypvA
X-Received: by 2002:a05:600c:4e48:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc34d6cb30mr20829225e9.19.1797071467556;
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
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
Subject: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sat, 12 Dec 2026 10:30:55 +0000
Message-ID: <20261212103055.170862-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 28c98ce13526..1d18db52fbd4 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

