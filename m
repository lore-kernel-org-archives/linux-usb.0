Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071463;
	b=0Vg7Ri8sSS8USbILy/oNJbqwKeXsfu3POtDEFvnPigQV6F/MyvBcX44ZJuKAKCwqpVA8
	 yd9cCzZT2KORvduWlOjA9AbzCPE1dZcMwDdYTbGh2vbM3fCG2eOU8h35XWerAPFjXdPE/
	 nodl/RiH/9tOgLKJsz9IWyjXunCC0m6H0IK/EeO+0bngz/IC9OgPfgo0Rj/8jQac52Rzv
	 lfJPWJ+crOeQibdtXLKHdmIxJWCMUuAPmwj5RExXArqYhtFGIU38IN9rJt0pofL3gPy1A
	 2cLPWzWHPbSRsIdoyJ9OcR6htKw/9IOjienV+5OmOHL+T8+6iTILPLy+Ew1KPXD7HLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071463;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
	b=eYywUIP0U2gF2dltJ102YOOZiXwZhBVZL/BJAECSwyOrxD1iSUUDLWPXFmCBNSXca+A+
	 gRnmw5thlLJlZHftDgeCwJxFbYhwWYlf67BmeVEbuJjHaI8zQPeW+dy0X2ltrRgS2O5th
	 R9a8WhnbAaydu85ceNu3g/ozRHdRsSQZIhdOsDPSJzZvyKzQIrAmne57u0JWw6uepjn9q
	 kgTna47XcTB5TQwFex97suamTM6MT3ulMPedVuUBPtGmDAHER4SLV1htaaYLR/gdA8xAY
	 wuOffNvdey5NPrDc2C9wowz/7qiVwRgvOo3isYluqun0UjDXee80TsVQkl00kDcPqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1036B606A33B
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1036B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so1385095e9.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=ffQ8QNTF1Y7vVMQxQAggd3AusNN3tjEx095aFd6B/cOw4DC43GVMc+pfmEQGo/kuSg
         0MBvQJQKRBuP1ukL+DqS7klQWD6VTMaENv9BKEQEbi7+4hmXsjd5AdZIVlztH+bwEb7A
         aJoMTfny3AzyeJUBSRu2qu6GMdo/UBq9MDQxTIdPvAXhhY7GmeQFJ0+/x1XGkW7RIvnQ
         JJsNXBj3oKL8H642Oer6qi2xDAxZ9xUvyvrptSCv67mi2qz2GOcZk0Qw8L7CP5nN349c
         s5UTXxz5/vCnG76b0eLcKJ1L4Wz4fxuLfdD9Rtti0X9hQFntUN9B0W82vUxb/qrmiv3N
         yXPQ==
X-Forwarded-Encrypted: i=1; AL+hErGeiuBuBudjL0F14fVLJl7hUqddZZMoLVWUDKDE5/oq4G67AwC+rdI+aKr/ZqczMg+SMVFgXxh8PJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CW/g1CeUSJ8LEGmAl+sSJAiOzJUK4qata9I58moIGEFmo4c32
	c/bbCg+9KNtoViO1NuFXaABv9HHTuf51kriFGIaJLjfBq9ww9cmufAyU
X-Gm-Gg: AZFdTZcAaJa0fKKlAqDgTa0jMI+GhdE3Q5S1MSreC3TeQ9XWJeyzZp82DhgtXfwQkRj
	DRqQfguHpfp6mjTvR5VnnYAf2fLKquNN02FNieS4lDcV/POmALFBhTZFKVQBr2R2aqvlCgj1eTT
	UDJPzAZrjR9FHxpfnWonjzOAUKtpSOsJzksmMtXbN7xZotiVgC6bSomvO7M38ADmrsLBZAhLrv0
	Gi+6sfw6CFSpo9ncFDtUNBCMGGisvAsIx481sDbGG2gRY7r8RbVulEH1XT8NsBwXEMpS7P+WWfq
	kbKMoG/M2fM/4KzWsLEbp7uUnc6jsCnJ4qPfqTc4jT8rlb+U+qNE4c2xlwjZZNEL5l3Gtin5/6v
	mhas/9GZQ26+JSF7CEASTFM5NgCrDuSjBhYPvlSKXloLyVl8IZjxcPCpPaz9BOVW+c8XyvAn76U
	QUC+SOQcdT+wDWX3pB9jcGIt055iZKJbnU/cqt6taVSrbrAwbbv5Df7enSRvr/+NJuWvUIqMOr2
	NBD+H3dgxVLqR5kBvnsU88og1DKbAiUxOuhwLzuQk/bffAD56tfp6w4UaHo6WUbZ+UNdM90AHV1
	gc7E/l7S7FKUIN/2FeHJNls1xIFDQ0grl1IXPtJdTxgXE1e20d9VAoLGfXUsARvBGxlv27emaiv
	+0QxMZr3JgjiImokL0/Zz66Kh
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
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
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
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
index 000000000000..a84e1218d1c7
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

