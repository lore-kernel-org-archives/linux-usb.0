Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336871;
	b=U+ldGTIy4DbdJWodi6DiUHR8RfBpciRc4WE2bAEgt+2jprupte5oONvvORsLdsXOmrqW
	 GW6QpEKhTvowav9dYLJiUlyZSCANTWnJ49oamHLqf9RPGmzo3BBBlp6H+McIT/7aqT4d3
	 LkzZeoQKsWncRosmYp1IZ/3bjeNh3BeiDRxFyNJeaW6FQxhWm9Gv3l+UJvWc+IFVrEDAC
	 ZppE5n/AmF8/8CgyIPgIpxVT0mU50uxKL1PcyZ1TTO/DfO/bKvzQpFIU/BvyWLYByrEXX
	 7t61fujM4qARZjTn5RrI+S9k3paPsBVVZuEjR5Ubkbv2eb9aAnhcXZfHnrLad5F6E4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bu1bYIIibhD1iFHGEdINN0tRNVJjXef0nTKDGcx2d0o=;
	b=wdcDC5gpKDECCxMumZfk3BNQ4yLxpDnK9ZaczlHWRWGveCcJMmIQk9DhMpdJc4h0D2en
	 umR1D51+kUXsV0awZzAtgIrVC6Im4gNRwkt3z0eywOGkMPqSUfRuNJiPoBhiFU8I0kAp3
	 dgMmW7dHGHVw4cx8iFjAGtdACXDfLwyTyxhR/AfPLxbcwCt+mdmM3wWTgDh2Krksxwfp6
	 DO01GY7Nr7wFNPsuR8hcELF5AvpORXWptfLad4xVSMBZtgbXutBFOCs1TYSzewg0J6KFb
	 6lvcI99Ovbnwzgyk9UJVPpYH7NdygcwXFJa+U1nNaBxJwE9RY2DKcHBCMyO3EmdlvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Y3pW3BxL;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13E1C606A31F;
	Sun, 27 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Y3pW3BxL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=bu1bYIIibhD1iFHGEdINN0tRNVJjXef0nT
	KDGcx2d0o=; b=Y3pW3BxLou4DC09FK6razHKv4pBp1LRvzbMUUDNIM+PSDwF1kk
	MWRoLLGNk6gyO+iMtGkMvC6l+xweJVqhn8sqwELyzQUQbs4eI1iasMii+HOdMxVh
	ElwObZUarGFy3+VjXIa0rMxXnmTghvZVGvVbPWQp6OwMRq+eVqMVclctM=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXCC1ScTBreXWgAQ--.966S3;
	Sun, 27 Dec 2026 10:00:53 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	balbi@kernel.org,
	heikki.krogerus@linux.intel.com
Subject: [PATCH v18 1/3] dt-bindings: usb: add USB HS connector mux binding
Date: Sun, 27 Dec 2026 10:00:48 +0800
Message-ID: <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXCC1ScTBreXWgAQ--.966S3
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4kZr43AF43tr1rCF4rXwb_yoWrZrW8pF
	97GF4xJr40gF13Xw4Ik3W8Cw1FgF4kJrnrtF9rXw1UAFW3Wa4FvF43Kwn8Wa4UCrn7WFy3
	uayDW347K3W7ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU0co7tUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2su-KcOKQBWs1

Describe a USB High Speed data-line multiplexer that selects which of two
connectors connects to one controller. The mux and both connector endpoints
live in their own node, separate from the USB controller, and the node
points to the controller whose role switch receives the selected role.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../devicetree/bindings/usb/usb-hs-mux.yaml   | 120 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 126 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/usb-hs-mux.yaml

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and takes full responsibility for the content.

diff --git a/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
new file mode 100644
index 000000000..8497eaa31
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/usb-hs-mux.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: USB High Speed connector multiplexer
+
+maintainers:
+  - Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
+
+description:
+  A multiplexer that selects which of two USB connectors is connected to the
+  shared High Speed D+/D- pair of one USB controller.  The driver exposes one
+  USB role switch per connector and forwards the selected role to the USB
+  controller's role switch.
+
+properties:
+  compatible:
+    const: usb-hs-mux
+
+  mux-controls:
+    maxItems: 1
+    description:
+      Phandle to the multiplexer controller, for example a "gpio-mux"
+      controller.
+
+  usb-controller:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the USB controller whose role switch receives the selected
+      role.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description:
+      The two connector ports, each with one endpoint on the connector side.
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: First connector.
+        required:
+          - endpoint
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+            required:
+              - mux-state
+              - usb-role-switch
+            properties:
+              mux-state:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                enum: [0, 1]
+                description: Multiplexer state selecting this connector.
+              usb-role-switch:
+                $ref: /schemas/types.yaml#/definitions/flag
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: Second connector.
+        required:
+          - endpoint
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+            required:
+              - mux-state
+              - usb-role-switch
+            properties:
+              mux-state:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                enum: [0, 1]
+                description: Multiplexer state selecting this connector.
+              usb-role-switch:
+                $ref: /schemas/types.yaml#/definitions/flag
+
+required:
+  - compatible
+  - mux-controls
+  - usb-controller
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    usb-hs-mux {
+        compatible = "usb-hs-mux";
+        mux-controls = <&usb_hs_mux_ctrl>;
+        usb-controller = <&usb>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+                endpoint {
+                    remote-endpoint = <&connector0_hs>;
+                    usb-role-switch;
+                    mux-state = <0>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+                endpoint {
+                    remote-endpoint = <&connector1_hs>;
+                    usb-role-switch;
+                    mux-state = <1>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 3839407e8..5f6195165 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29152,6 +29152,12 @@ L:	netdev@vger.kernel.org
 S:	Maintained
 F:	drivers/net/usb/smsc95xx.*
 
+USB HIGH SPEED CONNECTOR MULTIPLEXER
+M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
+L:	linux-usb@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
+
 USB SUBSYSTEM
 M:	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
 L:	linux-usb@vger.kernel.org

