Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161115;
	b=Xew2BMWBTywb3hrgYkJLZZu5vqYFRUq5bUCDPl2PCvm9Hb86dvCqS6rxA+g+xYD2XEiq
	 /XI2rLChahlox1pryob3PGgpq6ferh4vG756JwY6vxfyUCxulfrtfV8apDGTCeM8Nuuvm
	 l3pegTpSFEpAeduB3bMdO93wWL2Vg/7JWkOuhlDMOh9xV0tGUVBq4i0nluMCXMf2HM+K2
	 BoirAJeli9pcNcJXakOPd1tBTxoLVHCitu10Zb0MgF08/MyVOESCNo7Lm3bYWydeMxUiw
	 fZ65iXwCdaGbF8rtSaBauR9zy28M7lpRmVDW1xMf7gLl83k6xjkRZ0h3N8jhncPkWEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161115;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
	b=JNfIaWaDU9wJs8xmUDLHcOQGtjdQc9kXNwB05J9d1ZSpEFz5lkR3pqW6E5YtvHSzj/mc
	 TxUjbjtdTGnIJxf9smtSrtlq7Dj0t3RRZk/a0BGUxJwAHFZFkmGuNM5f02tryJId7yy9l
	 qkJVmzagafhNRFRhwJQUUA6p6wa9LxAj2h5BBAGO2QC6Jasz1R4gnMCQj2DU01fN5iJpl
	 xOFkBEdDmBaKgbwlDEhhueX4ykyOs7yWtGnMfDkynb+jXk8mDvouAeDDJJmmKkg8+1XRf
	 9uo0/Uaq8Ep4c1drwHZC+UYoNosSLDOaXx6fibB8uguhpoTxWERKWbE6OlHI8ar5Lyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E1606A6AB
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718E1606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so462005e9.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=gMWiqSO02pzZtmcn5VNiq6F+Hak78OT1QYxTAF439skrBVBkvjN3/eHGf3ZRhm6PED
         ts4WRLfnwtTYDBjAr+68hZDWB9XJMkWWRlcHqiYIkeqWrWOfkp/fpCMMkNHL3HJsDgxk
         o+2IYy0oc4YisaXbm2ED0I05ZWw/8Na2nVmCbAN8M4nGnIaqFGZ/GFRbR2pcJrtfXhF8
         +nbFQ6pHGIKO2qhUij+Nk4/D2BjP1BSWyXLFPKWD+puQle21LcY+sufnN4XkJXEnDxxN
         kRzywcfGUvKH+y7r5Ncx3Np4S1ivwRhMxnYLAg7IY/BvhZp09/aG6UPGl8eIhAbQmuSS
         7TdQ==
X-Forwarded-Encrypted: i=1; AL+hErGuLUNTvORcLHYUqKnHYdrgEz/NNpbCKb/8oLfbYIbK5ZGzgyxz0FAmZqHabdYqxmPSyTa+qXogjiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qhjP9jEoAsbgdPFCDJ3aS28qK5w5CChiSAHktPYdxgHYTH6Df
	4eP7CK25D+qnpYlsEHbNnzpVGfoH4kSWrQXz+K0HEbg7jndXS6FkeyIa
X-Gm-Gg: AZFdTZfK8tT6RvcoXcRv5EM26oZVEgRMCJ77pxn6WG82xagyRmTI90BhXoWmxo0xwZX
	ZiQeDWhKFKTfU6vizuu0JiAj24Ci4fxa5ritfn6d3ZvnyhAhuwfqx2YzhoXsZRbLL8RAts5GnCU
	7gvXBNOR+VoNOwtP/hD7foGETKymIbDs+BDDke6F4iW1gykXxgUl8xS4tamtHb5qkzdtFsT0FJT
	EG7eZA281dEUyF7K6YEwfuDLHWHbwIenowFB84XveNFbs1k4x61BBzhSQTzgm9XTkNfrC1J1z6x
	3NUBGqgFCSV+zE77rdzQtVqwY5b9xysTnxHsPzcUTNPGhM2bEeGviAGZnlcKJI9b8vYUkeP9BD+
	oiin49g7teujbT9ejH4zGD5hmMu07x22P3LlCzm+AiYxijKoFkyw3MCxBtYn7Knnzs9/4jQy17n
	20vTAasW0yAj3msdeDvor82iPx2avzH5N6ogmzqVR2pDmTF7VIMvDekcaigU5Zz0vFZf4LQZ/oY
	YFCLDINrX6VIqfMROUiVGVRWeGlqxNiE/CTEek/1Z9yT7mJT7/rPvTPkKQwr5VBdEPRTopldWB+
	zmrm0B8lC5e8ClRfhk8LyiuTEXmAnzvDbH1o+OXTzZPtH2nVIBaBELTm6FRv0spzPPQeJRR6BBi
	+rONAJiEPrUWe9Q742YG2JZJRkg==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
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
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..7fa0e5e784f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

