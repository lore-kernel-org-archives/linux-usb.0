Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161122;
	b=R2g8M+FiZsnC2GtsNH8gg5dnsBQHYEOdTxwoOhT+NlFPgHlWRO3I2qcK8hvsYK7uSoN+
	 fVUOKxO5KiIBP7pyrd3f6SAhbvDuwBig63nRR6FU5HRX/8amXVRKF9PexbGBcJ0Lh3hf6
	 bBu7jZ4p1EdLmDM1Ebh49K3YDfyJEJsB9kkS1kwyemwLuIdKA/hjWM413ilyerxdJ5bO1
	 UgEHBUVV2iApvneDa61WFvztszp3xOcmuHp1s5EgEgeGeKMCwjAi8zE9f4AzLlvgCep9s
	 g+em8a34OvTPdEWsc6QoBkXdAECY7suMHp/4W/p6Uz5V9bBIU+TpGsC2WjvMZ936hNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161122;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
	b=cXTGUC6CBS0u7XCR0Ma6xKGSic069O/hDCfZAPNNL2b+gTqWs5dW2zsG9W/CtcOJvFQg
	 0oL8gR/VqUtmCOKHTr8weNMTVzPpppTP6LcNixTex7B6fCmcpKzjjhOfWZMaysG5NwAwA
	 vVyWepOt6nNXjC1WyYDXAFrBf4GCRKbFzLLSSVqwi0HGV00tgdDXK04zabYaaiAlGy24K
	 lEGWDulAMPI6R9t7+gohRKyQ+GM0sbWNDk/WSrEdesB+sqfaYXKm0YeYyEOLHmTiTnNZv
	 YanBTfxGQ2fh1dst8NRVgsubpEwe98PLF88zVzh3+aGcwyO7PAQVDMRqU7jl9G/BMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E45606A6BF
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E45606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1396976f8f.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=V/BoODBvSvLWzbxHM/DzcWISW3tA0MBcm5f2yvNwU8BpWQVGFuZR663jwMzMYCwSEN
         Dgdk/DcbryksoBnN4HGxbl0jifakH2yYLbLkU2kxe98QwrOjm90K6KdcO591yISnCSws
         u1886Z7Muly4hIg1MGPivNtbpu6WxsqzDa559CJl0TN9TW+KfzbVEy/mIjMix+cR5XMC
         G3i6bIyvf2eN43kbm2ali8xbMsSryNSm/7ecOKJKNM3ngPwe6elysPTccHYanYpCX3on
         QFthROrhgZnsDagjm2y3ApXXYtnnkHxu0wPSIV04FD3AG7RelNh3cRgr7+YPQPxmNwnz
         jBtg==
X-Forwarded-Encrypted: i=1; AL+hErHEp3K7G1q8UQ+TW4dTYdC0ZI5GYFJUTnceXnNS98AO6yd0TTe0j7daXLCy6AEbBtZxZJ402ET+Cg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gsEMhcxz4Kb0YR4GedDtocB0EkMyedoNoYFW4lIF0PvBn6ETL
	AN5FoDXgDx/GhI75FkHonxx6lhxRx1hF8RKJYBMUqvBW63TWOcr03xcl
X-Gm-Gg: AZFdTZdH3jXcbV6yZmjt7QPnKiBaTLaQOVm2T6Tt7Ln0suJPMqgroZh9paX43fbDmDp
	Bt5ddssviD6ufHiStZJgi6AUCMoPwS8+kRysKbAF4KEl3UQCseLkpn0B3i5WAy1DGW2Eo2SH2s7
	TfXls2zg8OFgnEWPRIZGDS6giZjc2goyuAA22kp+eAH4XISG8iapzZrlYZc0l2c/CpI7NgJb4T9
	T8BqAFoS+0cBiymTDT/ES3M3v+7NGWejg5af/1492oipgjoYLLn0WxIXdDvcbA7YemigQGIUSBE
	24sjjuDPHOoEhheeCpGXWw5dASk+L2ij1IWaNKtxzzb1inFABECfosme8mN/5LrQGMdCo/zExlg
	oTQvLfZ74ULoppuN4uEhQg8MA+R7pY8y6aHLF90MJCafQEfefQY0PAbdySFM1OUl/480INsZVgc
	KAL7g/DnYYfPa8tq+ZRYJBjpuSVZ9+gK54S1JVfFLaO+LWw0o19DyfaCvX7TY78Haq/e+xZBeju
	AxsTBUYAnuAQDbqG9BKCHKkij1mBTgGpL1Nx7fo8crr/3x0lCjbkgXoteyiWpwMmmq/usq0ynGi
	vFTA4r7tFfiE5yLEMCWIz0AC5WgfKU0aRzBcH5Ioxhrrd0cz365xrjVEu7iQmBTCfX3c+6aZCs6
	F3qH9R6KzOhfGB4fjf7bJc49q
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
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
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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

