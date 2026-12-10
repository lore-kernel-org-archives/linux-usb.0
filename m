Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918292;
	b=Ejouih1SszZQsiUTNgYrFthYPw+OP6lsAw6dQchWlnbVPGmnASYAfXEZUHhTQGNB1Pjw
	 MzhL/h2LpPzXYMX2SuKKUagrikQjHhVVnsXPYJ6LTVDmExmqYQ2cCF4yhYsWHAoe/DACV
	 Pd/YPowKdabCHpLQAcPok0xBKAHg9vmJtBgcIG13ekpJbwYmDYUWBX9EUJ6/+su9o0DJO
	 r24lXOuwUf9UAQTFr1qTcEtEsKiMJVEnJNJiB1grfZu+eaZYAnBkhJISyhXqvh813r3Rm
	 LF8Akw25pX8tQ9W4gZDjxGvXvziPGusIAahraF9vPvXmC/Cnh6UCXTd0hcaYL6s3HaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918292;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1MaeCbNvoVfur3jZDT9wfuPJ09HBq2UXBcILqBYGGLE=;
	b=hLAYC0mZSxmSECPZ5IFPyZrh/B9eHX//YiPyUqCRZZgtvQsnCqGTOtPOeHMJCrG0jLJa
	 l6XIEhbrt8F0YuNkuQxH9NO0aJO5+8jpC22SFhke8a+mA7B4iJPZG8h4mCnARkx5DrHEA
	 qQMRvp6MprIIk5NaSdDmhEIEVbKDQTgMowbBCtL4CnsV3UvZAaGJ7G7v85/Eg+xK/9icK
	 jSHo/T0LlopdaqBncgj/l1MxLEMvtaioYJTCtHe4djyS+NHUB1GKHrwp4Rjqs7arkPgRy
	 LuCsBrRE3P7d0vNL+roa71h6k4jQ73EbcJHhauhL1qxKdZVVyp1nexT2OlNDPCgwClw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci8ox2W5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C42606A330;
	Thu, 10 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci8ox2W5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918291;
	b=oyZfa3p+OSMotPI6Y6ztlQH2VG6T7/X86Z/vv2j2L4/hdjBFdj9+/fUccYhexiIk6CSN
	 H2vjV0SSf5uOvr1qQZfRVuJxckNO7VoHQ0Eb6rnpw4LtIIxpu8znFnzcbyMGHihK+5c+1
	 I2fR++5SgXmpeJ0CftBbAy4YCcl+ghhgUH/S+MZ3DnElC6gMDR0unbMQfGfy4t2xS7+re
	 rhTnBF/yrG4GKdpnwsZDCsLXabJj/pVAD5L4N0vBF7cabcArtFvGsQfnzRozO3j2LAq2/
	 s891E869p4Y9wfwVlBMzXGSsghy/YzcANkN4ha+l7gdKCu4eFH/Hl+R8nIS33Yno2iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918291;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1MaeCbNvoVfur3jZDT9wfuPJ09HBq2UXBcILqBYGGLE=;
	b=1FjYxE4zWDfH89+48nXgpGf6DUiERV+zPas3AgrRGlrBLhDOOS0Zp+rRRvZuAN8ZX7k+
	 FJr5uQFesHtvmL1avqW7c6a2HoiZ5ibfO86cmPmBM5ytJko/EnhOU86vyELORHtYrB1kd
	 5zeAyGu6dnwP6rXr4YEybqDk8U/VFGVO1jUy/35z4VlvjrTQYmwoDvgngxmwOt79VdGSK
	 58lxgHJp/EkHdwJU36qUJTY0VnCWL2VQ8XcR3kJb6E7qouemL/FUoCR+VwGQCcuOJTIMn
	 axBZ0CoRh1fLrcfISv5i7F9VwhavvlGTDeHJp2sf9EKZ6DFWR9jOGmYMSNWHq9rnmuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C9B61F00936;
	Thu, 10 Dec 2026 15:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918291;
	bh=1MaeCbNvoVfur3jZDT9wfuPJ09HBq2UXBcILqBYGGLE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ci8ox2W5VTWoQx39DD0ET62Q+SafxAUZLjmaziO+so51WWzYZ23FAKLDXr7tiW7fr
	 dvo4q4XcNp1uqpyxcKYHfDMNiBaz1TmtqE58mD2ug9iXGbvCJ6+WGRJyHGJ+gALWqu
	 BWNhQETa/DTffpdDwXwzB2d/eBVKVRk2UXt7K30RLK/g/PA+L4l7g37DJT5DHqKAiu
	 zfn7VyXcGPng5vR1W5JPKldUYIbwN+ZjW88MJdqySxzmJAKQyk+IPXknSTCtfiPqbO
	 KW+Y9CnQ7OIN5V5ObUHmuBeo6R16YZQOFvvmIXP4zVEWPoRhrYvPAz565YCqp2KJO2
	 Ha8e4mndFSp/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E11A552135;
	Thu, 10 Dec 2026 15:58:10 +0000 (UTC)
From: Alexander Sowarka via B4 Relay <devnull+alexander.sowarka.linaro.org@kernel.org>
Date: Thu, 10 Dec 2026 12:57:48 -0300
Subject: [PATCH 1/2] dt-bindings: usb: Add JMicron JMS581 USB storage
 bridge
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-add-jms581-dev-v1-1-26c6d085c2b0@linaro.org>
References: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
In-Reply-To: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Matthias Kaehlcke <mka@chromium.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexander Sowarka <alexander.sowarka@linaro.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918289; l=2023;
 i=alexander.sowarka@linaro.org; s=20261210; h=from:subject:message-id;
 bh=NLmCQG7YghX/A/K6Rv0Ea1Hmjs6lj6BGrhYif9YZ4co=;
 b=yjNyYi37tPwCCRbVjAlKxKOHX0+CJyrn2T4EeoQ+UKPOT9FW/sy2C6QODFl0cClCPAptmvFE6
 m2A+HETzqTxC+4/r3pHBpsuEmHrCJjA/xwRnq/72gtv+rEr4/Fjtw5g
X-Developer-Key: i=alexander.sowarka@linaro.org; a=ed25519;
 pk=oSYh11wid4qEzMbs6O8yuMq1qKM1+nALtONn8UHAEbA=
X-Endpoint-Received: by B4 Relay for alexander.sowarka@linaro.org/20261210
 with auth_id=1826
X-Original-From: Alexander Sowarka <alexander.sowarka@linaro.org>
Reply-To: alexander.sowarka@linaro.org
Content-Transfer-Encoding: 7bit

From: Alexander Sowarka <alexander.sowarka@linaro.org>

Add Device Tree binding support for the JMicron JMS581, an onboard
USB 3.2 Gen2x1 to SD/SD Express/SDUC bridge with a single vdd
supply and a reset GPIO.

Signed-off-by: Alexander Sowarka <alexander.sowarka@linaro.org>
---
 .../devicetree/bindings/usb/jmicron,jms581.yaml    | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/jmicron,jms581.yaml b/Documentation/devicetree/bindings/usb/jmicron,jms581.yaml
new file mode 100644
index 000000000000..85c65859d737
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/jmicron,jms581.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/jmicron,jms581.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: JMicron JMS581 USB to SD Express / SATA / PCIe bridge
+
+maintainers:
+  - Alexander Sowarka <alexander.sowarka@linaro.org>
+
+description:
+  The JMicron JMS581 is a USB 3.2 Gen2x1 device controller bridging to an
+  SD Express (SD 7.x) card slot, SATA or PCIe storage. When it is soldered
+  to a board and wired to a USB host port, its reset and supply can be
+  described so that the bridge is only released from reset once the host
+  controller is running.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb152d,581
+
+  reg: true
+
+  reset-gpios:
+    description: GPIO connected to the active-low RST# input.
+    maxItems: 1
+
+  vdd-supply:
+    description: Regulator for the 3V3 supply of the bridge.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        sd-bridge@1 {
+            compatible = "usb152d,581";
+            reg = <1>;
+            reset-gpios = <&gpio 40 GPIO_ACTIVE_LOW>;
+        };
+    };
+...

-- 
2.56.1


