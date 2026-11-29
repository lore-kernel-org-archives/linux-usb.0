Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944500;
	b=T35UCG0OauewZuuE5VWPo+bVPl7yhqVnrQuDiFibxPU1K2J63WzIm6tT6pUgTgfjuP2h
	 9Gd2aZHyf/65Tx9xYwHSFlJDyttYWQ1X9QxDqx1mCjS+X4iO5lupOtTmqIY4dgow0uvvN
	 xSnTkN/WGrzO6N/AmYRkgSflg9LKEysExOLFeH2S/3nKbDJDQDexAmLtolrHCWKx2Qxs7
	 VJDR8u0e+DmelvTCvv9gD8eMGVJs76wo7O4HIp50ZsRzmJ3zNLbvtDH+WmwCmK0dVWk0T
	 KVyYYdWslkfTBtlBSr3U6/UaXv7R/7/gEy9Nk/hpKCnnSUgb2Bd2XR5GV36WNoq8MRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944500;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
	b=22RmSkEtRX8vn7EvoaVfsmdXhyjPwvuzQ0TBGLVQKeUVoaZXuxfVI7OB30vhPClHfL61
	 XgCPXZ1UGBNQjEYQA0PWDohMs50naQFDEms1gpVGLlQ/aivxA/Q5bB4L4JkN3RMJgiEsw
	 q/Z9FMA78+NjGfk8BXb2hBx+js63tfx4tlqLOzVlsVbP15g0BqcsoZdqQENG5paI2JKYK
	 mWS9tw6L5YPbhlaJBYEeWOsth0ssCjEAD8Au2Sl5B4sXh3RfVsL8ZDmXK/dqLgfUOZhpg
	 NvliR6aiPpKJNucDJa4Avbrh+mNvf8i/YGqCBkmrlnkaokQXLJoxeK19LfLEOnad/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA6A60A3808
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA6A60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso146525f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944498; x=1796549298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TyO9YTky0Saexf45ZCVHLqcGFDw33dibBGDMnFRcf40=;
        b=0YhaG/rJdVt43CmcqYRmlU825RbpsQp6Y7axPS854YYekTCyViPJ4nBTaPd7tFl9kF
         JIqRmMLdiYIvemWlngJKrYFTpV6R15mAitM5MwLMbb/H0J+skU+LpRddeqg4fNNLL2G+
         pJy81X0jQlVeuDA70oTSMW0KN5/VL11DNGjUvTzlZrOv5BX4iBsMZs1A2/y46e2MjtFN
         T9d5PjjdBmz+QjGjiKfw6sA2YGdVKbUG5/tcFXGK/t514TpkCkjoZFXXhW38UcboUJG2
         I+FZp/W9L63oZ105ZwtM4T8J07kEUZc9YVn5b9ZlWqbXWwMyK8X5NWUBgrncZRwMChDP
         sKDA==
X-Forwarded-Encrypted: i=1; AL+hErHv2iJev6k21Ohl+9aEwU8oe2zuCsR1+G8bBCMFICSdAfKX90LkjqevI092wVRT6bDOGjmlXlKhKOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1hjP97rYHLTpI4bjks6JFp0FA1mYHAE7Hw1TJ00vAzy0OSyTk
	xZzzgHrckE4bFoevgZL5a3KoDcAYWabjAZMt7MJkny1SKGxWZI7TVeXF
X-Gm-Gg: AZFdTZfiilwyC9cMsxCSDygmRL56BIZbxiQL7335B9+XyPg4KEE/+ZuaIZYI54LuNiu
	D7CACbaMArOW2fYV7xRF4qqgTjjeU9kVRmdkNbByEnzmMIko3nmEqhBTVydxNtkC/O8a/kkNQqT
	ygPMpgErHFk5Nr++5QQ75AKnv+pl7p8J8kb5zY9JWquuVMcmcukelElzgRdvU8WE9uVCxTUDiew
	oaXALxCcwtfQ1AIZtDIHdTUl9H+cFsqL8JrEsQWnySUmoDFMY+PkrS92kEJKRaBnVGP5Vvc95yz
	zry5yTAPKyZUliHPaXabN0eMxJp9w+lOmtKhlBsXGDUq8fBueLbwbWy6/I9kx0khHogvZBcrjYr
	DP3AX/AKtV4aKHn+KO9ZsQdvYiGofxV3vgO5dwnOkDj0TVXute4HhmpKyeBY5p5i5n4KcFtnTHg
	ew5Ivq1mvAzLmggEFGgiEDWwRVVigwtKSEtJufXsslHvon4OaIRz5wvQPKnOepO529b6M7u6+UM
	j+gZVGZMowk3lmOVa1Bt2apBRE5T7Xv1+daRtMuKYbhba+C5Z43Zmgxt9HZDoCE5LUJYVBtDiCp
	C8H7Hsh5ebJ7hYSK5eZ/w+1X1KlyeGlaH7cibXN55TN2lgq0Uy/vSeZz1afpfDWiyFCcY301EpA
	OTXM6t5pPhvWotI/mVsrASIapoxZ9lhREPnFmkwIHNdEllQ==
X-Received: by 2002:a05:6000:2c13:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4abb86ed79amr56734059f8f.43.1795944498511;
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:18 -0800 (PST)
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
Subject: [PATCH 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 29 Nov 2026 09:28:10 +0000
Message-ID: <20261129092810.146043-10-tanure@linux.com>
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
index 72bfcf77afcb..46e5f380a272 100644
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
 			clocks = <&clkc_periphs CLKID_SYS_USB>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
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

