Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514964;
	b=yXRbcGNtBHCyEFfxPu/OwDgmDiQFlTSE+U5DG3lYWb+xLd+P1Kv/vmLK0Dx92ei8eGQW
	 YsoA2cki07gBqnMVi9mhBigg5LkVG3j+QzlE0iCkduuEjSgY+qYsXWTRTii7bOu396VdL
	 B6kMB99A3QCUzHC9AzCIIDDGLO4i+rzLvhsdUgqfwtuPozt8EyyMvUmw1iruRS1WbwvY6
	 7SxpiKGNGejLYbDiECRHMwKGsplh2VSgxWeawAiHuB8OYs7Bl2pElw8iy4kg8NNAvDXFw
	 F9ZylQ6l1M54AqNC+gtHuegzUULlOkQKrHLM7pMFB4+i6kGXpjrCJhuY7Lm4Wh8JbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uKVTDQRWBWM9SpY2KOElQhw49nXH9E5u3QtMA3iwBjY=;
	b=q5y/buohQqJ5uRJEmZdLtui4oHHa4bRnwP/SUX9E2IPgvMxSjKXhqgcsJz+gwkXCGs/u
	 ExirFbRmjqYZ47l9EAe1U2D8PS9nxVXT04+zmkjsKaYxbF/u4gXF3P0k7aFxbO9IxDy5N
	 mRdZUHtXXDe4OZvRuVjGxaRX4hYJAwia2nV+Bue5yD9R5IcQdgB3N0FXZLIUnwfgoOstl
	 y75clWnhlHXaDikaNEsiESXyarPHC3RNfKZjeKPtcQxNl09hMplMfUeFG5cjYXSzNRW/2
	 oQ3wZMNIiuCQV7vug2kZm4+y3vwGl8HFTXSijUcTDYULbEqcLaB+vgHAdzng5cYfOJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pIHl2TAW;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66D26606A335;
	Tue, 29 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D26606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pIHl2TAW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=uKVTDQRWBWM9SpY2KOElQhw49nXH9E5u3Q
	tMA3iwBjY=; b=pIHl2TAWcgv6LARt50VZ4Sja78ch/bSZ42A7yEtkNzOfFgRSzm
	wCoXqvSIoB/o4HEXSK/aZMq+b1yiso803FZbbrj9ymFx9UNfKI8qWRqYhnO1xTp1
	vPPsWqmyZMNNFZfiL8VnKaZhvTSoEeuZYNpagOxcOvJ2TscFNvA67w+Vo=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_TEFKTNr7c2oAQ--.132S3;
	Tue, 29 Dec 2026 11:29:11 +0800 (CST)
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
Subject: [PATCH v19 1/3] dt-bindings: usb: add USB HS connector mux
Date: Tue, 29 Dec 2026 11:29:06 +0800
Message-ID: <20261229032908.1239380-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_TEFKTNr7c2oAQ--.132S3
X-Coremail-Antispam: 1UD129KBjvJXoWxZw4kZr47Ww1UCF1kZFW5KFg_yoWrtF4fpF
	yIgrZ7JrWrXry3uwsYkF10k3Wrur95GF9Fyr9rAw1UCa9xWasYqa1xtrn8Za4UCF97XrW3
	XrWDWrW7G3W7W3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUxdWrDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6iBKwAtsy

Describe a mux that routes a USB controller's D+/D- pair to one of two
connectors. The reg value of each connector port (port@0 or port@1)
is the mux state that selects it. The controller connects to port@2.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../devicetree/bindings/usb/usb-hs-mux.yaml   | 141 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 147 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/usb-hs-mux.yaml

An AI coding assistant helped draft this patch and commit message.

diff --git a/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
new file mode 100644
index 000000000..76af32371
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
@@ -0,0 +1,141 @@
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
+  shared High Speed D+/D- pair of one USB controller.  It sits in the middle of
+  the OF graph link that exists between the controller and a connector when no
+  multiplexer is present, so the controller and connector nodes keep their
+  usual shape.  The driver exposes one USB role switch per connector and
+  forwards the selected role to the controller's role switch.
+
+properties:
+  compatible:
+    const: usb-hs-mux
+
+  mux-controls:
+    $ref: /schemas/mux/mux-consumer.yaml#/properties/mux-controls
+    maxItems: 1
+    description:
+      Phandle to the multiplexer controller, for example a "gpio-mux"
+      controller.  State N of the multiplexer connects the controller to the
+      connector wired to port@N.
+
+  usb-role-switch:
+    $ref: /schemas/usb/usb-drd.yaml#/properties/usb-role-switch
+    description:
+      The multiplexer assigns the USB data role of each of its connectors,
+      one role switch per connector port.  A connector finds its own role
+      switch through the graph link to the port it is wired to.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description:
+      Three ports.  The two connector ports carry the multiplexer state that
+      selects them in their reg value; the last port connects to the USB
+      controller.
+
+    patternProperties:
+      '^port@[0-9a-f]+$':
+        $ref: /schemas/graph.yaml#/properties/port
+        required:
+          - endpoint
+
+    required:
+      - port@0
+      - port@1
+      - port@2
+
+required:
+  - compatible
+  - mux-controls
+  - usb-role-switch
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    usb-hs-mux {
+        compatible = "usb-hs-mux";
+        mux-controls = <&usb_hs_mux_ctrl>;
+        usb-role-switch;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            /* reg is the multiplexer state that selects this connector */
+            port@0 {
+                reg = <0>;
+                usb_hs_mux_conn0: endpoint {
+                    remote-endpoint = <&connector0_hs>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+                usb_hs_mux_conn1: endpoint {
+                    remote-endpoint = <&connector1_hs>;
+                };
+            };
+
+            port@2 {
+                reg = <2>;
+                usb_hs_mux_ctrl_hs: endpoint {
+                    remote-endpoint = <&usb_hs>;
+                };
+            };
+        };
+    };
+
+    usb_hs_mux_ctrl: mux-controller {
+        compatible = "gpio-mux";
+        #mux-control-cells = <0>;
+        mux-gpios = <&gpio1 15 0>;
+    };
+
+    usb@4a030000 {
+        compatible = "snps,dwc3";
+        reg = <0x4a030000 0xcfff>;
+        interrupts = <0 92 4>;
+        dr_mode = "otg";
+        usb-role-switch;
+
+        port {
+            usb_hs: endpoint {
+                remote-endpoint = <&usb_hs_mux_ctrl_hs>;
+            };
+        };
+    };
+
+    connector0: connector-0 {
+        compatible = "usb-c-connector";
+        data-role = "dual";
+
+        port {
+            connector0_hs: endpoint {
+                remote-endpoint = <&usb_hs_mux_conn0>;
+            };
+        };
+    };
+
+    connector1: connector-1 {
+        compatible = "usb-c-connector";
+        data-role = "dual";
+
+        port {
+            connector1_hs: endpoint {
+                remote-endpoint = <&usb_hs_mux_conn1>;
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 3839407e8..d9d055441 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29001,6 +29001,12 @@ B:	https://github.com/JacKeTUs/universal-pidff/issues
 F:	drivers/hid/usbhid/hid-pidff*
 F:	drivers/hid/hid-universal-pidff.c
 
+USB HIGH SPEED CONNECTOR MULTIPLEXER
+M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
+L:	linux-usb@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
+
 USB INTEL XHCI ROLE MUX DRIVER
 M:	Hans de Goede <hansg@kernel.org>
 L:	linux-usb@vger.kernel.org
-- 
2.53.0

