Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944495;
	b=i4hC/TcGn2LDDHvLDkpMJJTnOyjmZyXFCW7iQE1TfkjtsN9AHP0XeeAzN5F3aJMcgGpF
	 7NZYFFfF55ns4vF7/vW6OEX1Lhjf7v+uy2A1C1srTyQX8GXuQFDuWbJdf+yWG4EPEq1da
	 xm7p1Rxrs9hqvTFUdsbyHw8hV6tvltYpMmAlK9Ny8BAyhxvbU5HSNX6AS1UqGmAE8VvMH
	 hNcDQNWeYVE2zLa3g5hV2eTBmBnzk2QFUfPJNwBRQxYYS/pNgEGm7tnNWYjZ0aKAjZz2C
	 4OV0iG0WSEOZqN2te0b1zFKeIanpUBjLnV1CHE0NpPle3iCatq3dyyEuB6i0OPETnIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944495;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=;
	b=dsK+Gg6D6WmDqkO5RDDAkKknYv7E8WTMKXT63zWvPuUB0OlSLtBRqGKDhu05Z/0O61oh
	 ttw+5q9UyT8fO64PpXneKiw6q8hmlAIYoHX2/2otVXX3tyh8TPk4A1/sWMZhyaCr2vPMB
	 SkOJX4oDrlrFfulX8Aah8QzGcjq4+tVfkdrZIJrYcrQw8wnB6FbH2sOppwTafB7pLnyfa
	 oSfyG1hKMc5u3nH+0Cn34TtHE4HoeceANsIAOqfmWXieI5yVwG4oUt1U9Tbs5xhC9RJDN
	 c/Ab5/DCfRH0UXnKZsbkWD1LFsBgSAatBO0UJhCj3/qKpEnsXoc6aWhj8ZvcnO7PzRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA7D606A68B
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA7D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so96365355e9.3
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944494; x=1796549294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54x/lpLAezvPi+SG+SqQKgrnjqyP4wST3E/buVQaPOw=;
        b=Hi4NpxXPbN9UYkJHtxCBvx0v2VjcPS1JOLAhVYlcX2SCMr/vjZMf5cuKoN4SSwyzZ7
         NoFhzlPutHJby0pnODqm6MvdcdqQsBn78/C5/tXTAmN9C03hcnTZ23hcb8xTgq6Ej6W0
         elAcinibYyuUoBtWM6ZKs5CqsIuO4dhxVA8KLJJdpDuQdfON79KzDwiPCoOCh4VbYt7P
         PKNSUjrTcpD4+P0fX5q0EOini2dGi1nIVAlRI5wIm+shKKFNYFp6Ziu1vXOpmuCgEan/
         uWQI5ezMTCUt3XBc9BA1+EwkrNI+A59mPMSD7tdlzvrTVUEBdAKCaUvnVm/MDjO2dv1f
         jxvA==
X-Forwarded-Encrypted: i=1; AL+hErF/UidhPXYWnft/mfdgY2DzRY9cf2XVdbwxFHusyEhidByoSL009ER/eqj1w/KUbFq+Lnl/JWXTT6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L33R2/sQIzcY7DVRXva1yV8JAj3vd2orWWQjJiH9G7pW8WlRB
	LQLekaHj8OyHzUsWY5lMPPB5CSBi5ZdM4qMc+rxaKf/m3cEz3vmNmI6A
X-Gm-Gg: AZFdTZeKdzBQMpMLZFpKMyJn+eqLwc+5vJ/1cVFe2/7enEvdaKGMYza8EbRK8Oh9n2u
	kdrchb88QYfs7rwWyyVKiRdy7Nv0d7o4UCouBfw5tz0d/N8IXwkOU625rD+MyJfnUX5j8sxJp+e
	nllP1N3bbvDPUgWapYMO8yWDGIygB/W313LXET5Rxc/Kc3WGdfBas6wYMt5yh37gZS5s2nh0006
	pdh8xu0zawzTCz94HH8/RbGgeADwe6k288LgK4HEiTyqlUssGDUnRo5fS79XjJqQHEBftJ72Z+m
	BHtpB3a5cNWKa3Y6Y1C0oMKSqkA9XaX6xgA1WCtz4sbK21PQ7fnQvvVPoohpwxG4fx9p78dgkik
	vWMF5gCi3sppmJ4aKEBNhP4Bg8Hvesk9RbdMdWSyWUhWAmY2guCWVxFoQP1tBM9P9K/HrXEz/N+
	IQ4x1FiCAfstx9RuQbm2nbOmOrx4VR4qjZdEy+PcSdE5jBneX7OzpJ8CIZ7+/G2IIJBB6Oqmvbs
	WcQ7DjSh0S1lCXXGozVruw8XQCbSYyAf4aCYDuSLRceh6reSkB4oLVlGVaVVl6XpGmsa13elJEr
	2FvsDdLN6uAO6CCReyWt4CkZZ6dSuV9RaSb8hYYnWU/7cYTp6QE1v3cPb2hknhSE9ZQL8UfGxzY
	ecU+t/gGL5Pfop73MYdUASd2N
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr610434085e9.11.1795944493835;
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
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
Subject: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 29 Nov 2026 09:28:04 +0000
Message-ID: <20261129092810.146043-4-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..3eb56fb5fa6c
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
+  interrupts:
+    maxItems: 1
+
+  clocks:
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
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - power-domains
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        resets = <&reset 4>, <&reset 6>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

