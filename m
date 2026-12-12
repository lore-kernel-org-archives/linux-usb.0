Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=YYz3IUkl+tdxJ9pE1uSD4jPEkThEGL8pnQ+QCUYP6K8RPUxjFCdPdqm6eQku636iOSMy
	 GnE6TfZIfjLV17pJdON4NzMILujPTY0wk3DAtLlcafNamdJPAhaVu9Bg4fESB9jh6mgnq
	 F2tTxesjPHdDWxNVLFTA8czjAd++kNkYH8AzyI7EtqV8Mu/naX+9GvYlPxBEUXZQI8nT3
	 DdBO4wRuK/XK8bKMHV5o/w2jAQxYxLdALBnU1GhMZvRPjPk9ANq+l4RQb4T8ob2DY1AFy
	 bcMEiBs3ByIgDM7mK0edbHxYZWQhTh3zQB2dULbUWszSgNT5imihxpmemvW6dZ4YJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
	b=Kf3Z8l05R/hHIWH5y/WsHMJ1Z1U9FSVWWiFX4/XBSQ4NPkYKhetjJU0P8DYkNHOT0VSj
	 XV61pL+DndiZpKwJrvBTq8ZLSy2Y+wwjiWIsKV+o6TIMpOL5AoURtkR5Fj2eFUwDhHTis
	 tNKdTPFpb9hSE0NrG5Xs9JgikxmWnZFlAU7NEC994QSvGO8ZicDkxScXzuul7cGz1wClU
	 dozXnxgyOMhI+kAk1OgrqpatMl3sCOcxHckgm+rloatYrN6DfI8h5XwdDlHqIhTETeWjw
	 BO0OshLptZBi0YwSlzKHD/vQlhGBlZdbyEL55KwIqpV1QJyf5idJIejFiRWU/pRDcZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FE5606A689
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FE5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12368915e9.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=qvcUrASO+CAfyu4Gg/KQGEeXZn7J5MwsCCQPZ552vwY8gdUR76iFmqyRobgjkzO7lo
         abBFluPN2nlPhE9n4p+VQxJO1+ZRdoFMqBJXieSq7tPqoQNPAT8FfDg7/CY3vKAl2SG7
         owQRkaYPAuggOcof1b1XZvBEY5s0jmxhu6D/8kbyuuSdXCioDlSfXFQeW6b7JAOohEnY
         CNZS2vE+clvJT8Zh+ve3qbJIqMsbL4nU2mno4NjNRIYqN0pVdeM+TqFc8nGJrNjIdEdQ
         UcUm9mB99JxkpPTTjiIUbaRC4oaZMn9+bVEQt0sBL0m48IaGbtT/wCYrdHEMeEFgprd3
         AiJQ==
X-Forwarded-Encrypted: i=1; AL+hErGDrHy8wvPDUugLpY5eiluR0ceSOd5OlUSS2NAAwzgCNR4FhZ+NoMtVS0g7BLmKqZVJok8/6rzO+LE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G1I9/SQTvWuoLp9rUlTbgmRLH0Wwi/IIU9ukPC2AXvU/n7bWK
	FPQ0jGtiVSo+ReP9qF+Fca1T27CFae0OZqozC/5FHlg+1AHiveBSIZV9
X-Gm-Gg: AZFdTZfV/wZjAXg4QXgSAOYHk7rV+mxNOxRN8/x7mOdvEWu7F3Kb6rPj0m8FNUGLD+q
	g8Le3gP2ZkmjZfhqV5GpKC0/ZWGXJByPzRuUPyMWmYHmv/8O/7yPo6N3lU8zkWrkrjwpLhkvBHu
	YXoRrmH1lJFzzFcbHUlX/vD3khstLGWAPykxJnVQre5ravU9EWtoiDG9IrIAF3qT98iUuWTyl5M
	t2q2ouGATwRKYJbarUDEv5ZObik3J5F8yHqin1Y1EdZokBUGNATgnpjfGkil7Skg1GxXr7bcdpQ
	oBYrjGRzNcQDNLEwOtjR9j40ypAYsG4d8jta7svl1kAeTx28clt0Zi7IHUEu/LrO3giUKVkYJ3I
	/pnFH2MILPzCmGj1idzaEwB9SlI5XoW5/NOXWn6IWAdXQ82v5N6IiRb2BeuILeyZfe764eTuOVu
	DJ/ZhcEoLgNFe48gYCCPOUU3IxhYwI7Hm+zRQ4Dsd83e6151boHLOBPoX+oLnGnAzlprSjAr/yw
	8XDiBivxGf4V+f9rbsQ1Z9Ad3v8GpIC+JSZcS1tYxTo06Wp8buNcM7gXb8FqA/jJVPsQPXQS4nP
	W23JDjRT7bSEiLwYQLGhSaKt0cO7WAtCjisqZJ1vp+QLFicxnXFNtGo9ub61Wryk+346gcV2y1v
	G5eelLcXeKHejusLw0IZ7+orr
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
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
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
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
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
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
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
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

