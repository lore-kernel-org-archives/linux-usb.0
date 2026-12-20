Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805990;
	b=fl4Oa/Cbp6gX3NpQJF5oIeHrPxsWIIxP0zSCMajCw1yeR6FvIlpKEo/csCkZS8jMj1O7
	 lBsSaYTJsbEXr2BNzR4IiklV0CXjQplszfrxtnNMuzhs12YMiDcMiQi1V6amDAXtkSG1I
	 LBG2BJM4PibUoTIxfzyC0zP3QdbJF02kc9KClbIW8BtrreqooBduVyJr3qptS5jVeJ6mH
	 JdxNf6ab1KgVBSRnxRTUFdPgEDBmxSTpRe1X0hzo/lrkFyHCWa0AZ1jtNeV86O1w8ZMiE
	 QMQp3vkPpLNEM83bb6hcd78wPec89a/JJfBjMmm0DyMXyWdGyFdh++EbaRL/8vt/5Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805990;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ADEu73MAoB5sVRpy53tl7smW5RNcLNgpAqP+HuweseE=;
	b=cOWELmmJiESKoCSWd5rWrZOH0QTni8DwpBANrF4CmcXzehpM8begyCuUHn0w9rfXFDiY
	 BpOovLXDKkG6KEqv+OalPLRd4qhJaUqUcIZHytlJfdMszoTNEsSpg8aDOk85vF+C/itEY
	 NtrHKzM/lWHfvctnVYuYtuG35ENtb4kTSxK/ruytI6Jw1KT1riW6w/udM/bEgSOiiBb/5
	 2Hjpue20pVFzEy/fkSBGne9YO3OHvDZlMdoKKN4Zl8S3CqauxpQ7g76czOcgP4yeWu+yv
	 /O5Jx5fYAOD+Y4pKJygnkQFYID8rY+1vDSgL9WFgfU9OBKE++C8QAPGfOMWUvUjDBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=pS1BBHjl;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D78C606A335;
	Sun, 20 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D78C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=pS1BBHjl
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id CF803405B6;
	Mon, 21 Dec 2026 09:33:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ADEu73MAoB5sVRpy53tl7smW5RNcLNgpAqP+HuweseE=;
	b=pS1BBHjlrsfyNGYKbBOtA9kYgarR2QUFHYb4aXpTDKw9Mdh4ZMW9WEJGaD82HziIsEjBgs
	T1GtMlsm3NyGQC+ldF6Aj7gwWUrdqaDSj9yejSgVATVmMvKXH21OJmYowxYFJ2Y8W+S9iW
	Cu90qIQLBQYlSwPTsttoxoRdmF2gwmS7g5ScJbtRnm8t+Bg3plKl1Z6lGtOV9VMI/f1axY
	UNIPBDKya+GqWSYqDCt91VMv3NtJFHLaLRQrP/x3dx01R/n3GSu1W9k1JKEK6wAYvOJGda
	+m9St8YrtcOyUlJ7HlEy5zBdBoxaX4CVceRExCGHtFOqK8Uw8MqMeTvvhdz8Bg==
X-GPT-Reason: Legitimate technical mailing-list email: a Linux
	kernel devicetree patch "[PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI" sent
	by Alastair D'Silva <alastair@d-silva.org>, which matches the personal
	address alastair@d-silva.org on this server. The only URL domain
	shown is devicetree.org, the expected destination for DT-binding
	patches, and there are no marketing, urgency, credential-request,
	or brand-impersonation signals. Body is plain technical description
	of EHCI/OHCI controller clocks, resets, PHY and MSI-Lite2 power
	domain, with a Signed-off-by trailer matching the From address,
	consistent with normal kernel development traffic rather than
	unsolicited mail.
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
Subject: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Date: Mon, 21 Dec 2026 09:32:47 +1100
Message-ID: <20261220223254.3478569-2-alastair@d-silva.org>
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

Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
controllers.

Each controller uses its peripheral clocks, resets, PHY, and the
MSI-Lite2 power domain for MBUS DMA access.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../usb/allwinner,sun60i-a733-ehci.yaml       | 78 +++++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 73 +++++++++++++++++
 2 files changed, 151 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml

diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
new file mode 100644
index 000000000000..51d46b576b2c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB EHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ehci
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Companion OHCI AHB bus clock
+      - description: EHCI AHB bus clock
+      - description: Companion OHCI 12 MHz module clock
+
+  resets:
+    items:
+      - description: Companion OHCI AHB bus reset
+      - description: EHCI AHB bus reset
+
+  interrupts:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+  - interrupts
+  - phys
+  - phy-names
+  - power-domains
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200000 {
+        compatible = "allwinner,sun60i-a733-ehci";
+        reg = <0x04200000 0x100>;
+        clocks = <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_BUS_EHCI1>,
+                 <&ccu CLK_USB_OHCI1>;
+        resets = <&ccu RST_BUS_OHCI1>,
+                 <&ccu RST_BUS_EHCI1>;
+        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+        power-domains = <&msi_lite2>;
+    };
diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
new file mode 100644
index 000000000000..b8f23e8e532c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ohci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB OHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ohci
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: OHCI AHB bus clock
+      - description: OHCI 12 MHz module clock
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+  - interrupts
+  - phys
+  - phy-names
+  - power-domains
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200400 {
+        compatible = "allwinner,sun60i-a733-ohci";
+        reg = <0x04200400 0x100>;
+        clocks = <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_USB_OHCI1>;
+        resets = <&ccu RST_BUS_OHCI1>;
+        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+        power-domains = <&msi_lite2>;
+    };
-- 
2.53.0

