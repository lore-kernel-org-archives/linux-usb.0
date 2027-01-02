Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899532;
	b=ILSs+ZrMoGEW4mVgIlbg+P5QmR8NHdUNuHfz6ZUxlVOUrZcnOt0lNZ58BRpFc4Kyvo1v
	 R/E2w/PDGvzKJnFngqVuzmrsP8w+3MLTrPMRbf7awB7efcalqov+LvUDw5KuUctkoozzr
	 zwh8EFd0WaIOszX19sfah+koyEkljrboDUwjMV4c8Kp3mTYKBfWWXwCuLkCtCp5+H+PYj
	 Ux8inE6DzExaGB65Iw69oYvrFGDRImgnzB3LOoVTvc+1/gNy7TMGIanbccX36DUJm+i2C
	 JCG6UDUF6bJ/Gda9Ava0fMTCrPYmVH7sSYQkqHFd4bEqKAFsggV8pxuqi2lSJESQQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HcxN/jDNG9jaLzeNf2pBiJawKdhfoLh/XB9viJngiD0=;
	b=WNuhXL5MdobKcLLNRDtbL0wH44Z75kYfFRfpr7oNKM7FrFXr2VM0bnR5egQfcDwPV6RG
	 SzkSsToVQ3fVqfn9yODs+ml4oVq493hFGPK8/fjyPIUJwI6oBx0TCiYGAh/M5MJ0lBRvn
	 f3diPXRfh8+zJDQYuxNN9m2L9zLI5J78M999OqFqZjfUeQEfNzZ08ZCwl7C8GxTJHFWUU
	 oy23bVwB0QfeLN0EcZb/e2+g3IP+mLlh1hfD6ERHiQZdWdgmryoRjafvd11yt1jRibBsJ
	 USwN4Y5TqRvKcGHJ5PCTNhtowXH+RlKyahbD2BTaD4TAmy4oNLh9/E/Me56FCFNtdOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWl7aFs8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA46606A685
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 14:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA46606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWl7aFs8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso15934237eec.0
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 06:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899531; x=1799504331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcxN/jDNG9jaLzeNf2pBiJawKdhfoLh/XB9viJngiD0=;
        b=zWl7aFs8owl3HbPzHP4+iX1XCEFYzvp+3G/cIO0CYKwguzFGF3xtxyQxRxLJTOFXu/
         yVFo4VZZGYrfJ4iXAED8IULqZu0EqvXq8KEZPHPBKY7GfJrCgIC8mMcwS9Lb6YFZggBE
         oEr45D8kNmPDgV6TUyqvimMxaSuSumcDhsT+5eVc3EujGxExd+CTcRSupI0vVJy2J3Lo
         bMHAiafOqBBhPkADgw6vIsyq8/jWGSqEREbvmpEkJA8BI8uRrZoZxo523klJ/VxG0fKb
         nb57PadtS+J7VqOUHzGpEbbJaRPSRxvOzHZ2hTdojJg8a4YIaOQRESFbKZyLquJB9mk3
         CsBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899531; x=1799504331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcxN/jDNG9jaLzeNf2pBiJawKdhfoLh/XB9viJngiD0=;
        b=gxQiANJHKRl6zY+IW4i1CQd8fqwsZYb7PCnd3IEY329xYQaTcERIedGCiAfygCHPLB
         mXUZoZqfBCR4cExmAG2k+RvUUPS4QswCevmXGixcRwO/fVSI6/XaVEb4s1H9mg6bLzfW
         GPJR5jOeXiDJH0plidsPl08iGmpS+5baeyqP5Rpu4HQfn7DLtRv09Y//wBTVi7qgr4No
         5YoBbHxoKMWTP3qLFIO+GfisK7ESV5Wb5qg75+PH5MvbWilZ6/w9Nk2P+GMDNnieXtIl
         c6askCZQbd6c/FMH5u9AF81tcdSzypPZFy194xaTz6EYkF425rZ46aUFjws/kmjURxi9
         HtDQ==
X-Forwarded-Encrypted: i=1; AL+hErG+GCtsZp/fR5Vb62dgOBcSQYZ5Etjtz0HkFxWR5wQON7XpEuzd+MbB6QSQmhg1+BcubGNiYi6vmH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uENF7GOW64oY57y4wEVqP+pG/ZhtFbUSSEHgCpzzTNaphC6PQLJ
	QW1aLUnNYjCHe9TUh/XNmmc7dSx4zrnPh/Cf5K4+TbGxv6gad5wn0JcP5LbZC/oR
X-Gm-Gg: AZFdTZeZZXwjtECwPo4uw/AEWJsYfFozA2vuDFWuQFiZcOIZDo1oV3v82RHwTHlVbyR
	1Gp+Q12wR/gdyCBlCK96X+ZQ4yu5JIXX1utR+1mIjQohv9wyVlxrMMoBFBCBDzeIsl5uNgwa32O
	h1zdHjJopMO5gUgWPE2Op4AwIfvSsglKj+fAYbNVjtJCBISnIZL4Td+yyYCqtx+Cd8fIR8W1fN/
	3pL8yjBQTahZn6LXKQap2/wHX0AHMYF4vK3h0N2U52UyOx8kZsHjdjegt2H6/TMOMw4EE1jotm1
	fa9zdkhOqP2gTghpuEdI6bwYmSHMV1ESDQ5qSRQcfOD/wr0sw00HVEjNW+raEJp3KGPdyvdpNp0
	qo/dM6i2JAmrEjwdGwdZGMPRGNbN5QbVWYx6IoI0Hh06tQSb6n9np640ahpdV5TiKMDc2leA0DO
	HqTy7fTIWXGxzJikTHkZ6WpU53yDWCc1Xh7V4p2vg6jBMRAFEN5zPWmh1F6z+wf47zOzqTWUpb3
	iFwwdE1sPuZnETxpd6zKb6h2JXwOVuMExk9D/My57pkuWIy3F8V7RfG8DdDsECIbrBwo1KbHP7h
	6KHfSdCM4YbQ6Co6qTyPzv69g9W0bvQqEgmporYbNtIO4GsDJs5Ea8kfBUDg9jf+KFdqzuC+BBR
	VbtZjrjdJo3WeWPRh7mKJMjOpK9osSRMer+MLjlI=
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id 5a478bee46e88-38b18358707mr52031860eec.16.1798899530928;
        Sat, 02 Jan 2027 06:18:50 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:18:50 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 1/4] regulator: dt-bindings: Add Silergy SY6862C
Date: Sat,  2 Jan 2027 19:48:35 +0530
Message-ID: <20270102141828.dd96a72d4a7d7316@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

The SY6862C is an I2C controlled power path switch for a USB Type-C port.
It connects VBUS either to a 5 V supply or to the input of a charger, one
at a time, protects both paths against over-voltage and over-current and
passes the CC lines of the port controller through.

The path from the 5 V supply is described by the node of the device and the
path to the charger by a vchg node, so that a port controller can use both.

The over-voltage limit of the charger path is an absolute voltage, while
regulator-ov-protection-microvolt is an offset from the voltage of a
regulator, so the chip has a property of its own.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../bindings/regulator/silergy,sy6862c.yaml   | 85 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 90 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
new file mode 100644
index 000000000000..d2b3e157c62f
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
@@ -0,0 +1,85 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/silergy,sy6862c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Silergy SY6862C USB Type-C power path switch
+
+maintainers:
+  - Utsav Balar <utsavbalar1231@gmail.com>
+
+description:
+  The SY6862C has two power paths to the VBUS pin of a USB Type-C port, one
+  from a 5 V supply on V5V and one between VBUS and VCHG, which usually is the
+  input of a battery charger. Only one of them conducts at a time. The CC lines
+  of the port controller pass through the switch as well. The node describes
+  the path from V5V, its vchg node the path between VBUS and VCHG.
+
+allOf:
+  - $ref: regulator.yaml#
+
+properties:
+  compatible:
+    const: silergy,sy6862c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: ALERT output, asserted low on any latched fault.
+
+  enable-gpios:
+    maxItems: 1
+    description: EN input, on boards that do not tie it high.
+
+  vin-supply:
+    description: Supply on the V5V pin.
+
+  vchg:
+    type: object
+    $ref: regulator.yaml#
+    unevaluatedProperties: false
+    description:
+      The path between VBUS and VCHG. The switch powers up with it closed, so
+      that a board can start from VBUS without a battery.
+
+    properties:
+      silergy,ovp-microvolt:
+        description:
+          Voltage at which the path between VBUS and VCHG opens.
+        default: 6000000
+        enum: [6000000, 8400000, 11100000, 12100000,
+               14200000, 17900000, 21600000, 23700000]
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        regulator@40 {
+            compatible = "silergy,sy6862c";
+            reg = <0x40>;
+            enable-gpios = <&gpio3 12 GPIO_ACTIVE_HIGH>;
+            interrupt-parent = <&gpio3>;
+            interrupts = <11 IRQ_TYPE_LEVEL_LOW>;
+            regulator-name = "vbus5v0_typec";
+            vin-supply = <&vcc_sys>;
+
+            vchg {
+                regulator-name = "vchg_typec";
+                silergy,ovp-microvolt = <14200000>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3fecac6f3d..fe12794fe0d8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27761,6 +27761,11 @@ L:	dmaengine@vger.kernel.org
 S:	Maintained
 F:	drivers/dma/switchtec_dma.c
 
+SY6862C REGULATOR DRIVER
+M:	Utsav Balar <utsavbalar1231@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
+
 SY8106A REGULATOR DRIVER
 M:	Icenowy Zheng <icenowy@aosc.io>
 S:	Maintained
-- 
2.98.0

