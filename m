Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944494;
	b=qcISwjDeMh5hYMHydpRtK5eL60XVdPS/uazmgVCRt7+PHEO4PmkLzxEAlLiVtTZkpCAz
	 DGroWouq5doDtjNAEqiXe7sBtJiGNeMqPBZuxgiiNWewRNnZCnFq91MHKSv0VjQvc52Yy
	 U8q2/5dPEJ9XhzKXXDqzZbShyYPrbBwSS4sfMHbrA634oaHA3S8peTICMfpXiTdjDlVWq
	 r4WgacZ8q7A46oyWe0NBQ3rn0JMHqWy2KhJH/Qjb2BjGfZ6t3PLOmbdi3iU6x3oYw8gQa
	 HPU5yu9jQGoYU4DhXidBzQGfMg4hCL7KxoI+ylasdjInXSpYSMvP3piT6iErxWwwlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944494;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z9Z3fjHHlJ0blDSv+Sl8/GTMfNxhD1Pr9xRbM9ZlhP0=;
	b=FRAPeD9WhL2bKebg8xj789rcXsBlzIreCZWIbbwDAwQJ2d1RLeeoe+CsQrdimbjLmHP2
	 2qTM+953zCiV1uKkx94q/HtrwtHZof81bYUKbRMSQLP8i7wsc095fW/oz/TY4dVSYKP3w
	 940GqdYgIjYZJTM7i2693rmDPsAdOFrZ/FsrcFBz8RxYDyENv+Q9DBJGsDJ/lSoFAZf5z
	 PEO6N12YhBg5fWlcLYoxkMVW4eI8eRHUc1K1Kjhmlqgf0igshwaKrWxa3zIlzLHZUKb/q
	 EqCJFjNgc26QGUnzq2QUCcvGYvJzVQ0wTs5R66Gk7Tbc0/33AUfrAukOorBvs2vSUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC175606A32D
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 09:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC175606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6358568f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9Z3fjHHlJ0blDSv+Sl8/GTMfNxhD1Pr9xRbM9ZlhP0=;
        b=OB1+CY3I0bi6FAtJWhlBmtohFMHVfLzXfddLolvOjADcs1ljzwaip46bIQu4QsbKmW
         aIZRInH2fZVnPRHltiW6r9reTtrqib9njlr8U+cvl7zpy7zDyEroAKHdu/S+NFo9NT5W
         t+wrELEmCbKlfPcbAJe0zIKRtaDXsdPne5FqGLkIGmQyJGfU+9wL55ntZiGuFvNpkl13
         aeHe7BCeNGe4RcDQdFdYEzlvL9swpiwk+hZodJfls+alSoX22FAUDnuGygSfXnn+4qKS
         1LXSn1Z4aFZo6fmEj9em2VJqbFLUlmo2IeWqwxJtgrYE35LfosVXYf2zGxjL38Dhbjkm
         g5BA==
X-Forwarded-Encrypted: i=1; AL+hErE8NErBetqivhO+FDT/XSGBxQ0iVYM1yU9mhk9TZjvawuLoxEU4h5npkORj7AUGg/fUbUOi1jFYBdE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DHErgLSrpMLF/t5alRFP6AeOftDZzL8jJ+3eWTsCnJhxwm3dm
	IVSDB48SannVGIR1dZN5ex3CvtpMW0czz2B3bR/ieUPHc2x1zWe6+RTO
X-Gm-Gg: AZFdTZcuKvRuI4vktWTMiPA4eT6kCe11f0E31Who2sHmtOtay2BmbVO/rA4rlwPQM96
	Wu1HsaFJmg6XmbuVNB4GXQC+nP4yy06a/nIGavB4XMh0gBpPDl06v0bOHtFbLhQskA9EZORW/3M
	ETtwL0w5up7/n25MmLny0G3kuepaD7t/0fqyPW1d+MM9pbcQm5yEdjob9BEaUdclqS4z5Fq9jiq
	6XtG6QuI4pGMvFbbBJivkSX3BbTX/ti0jVfzQgkdBHTc4zoI1QG+xnzqbEMvoGd9CExF4GZ7nr1
	dHoWkzRRRyThXiUQL2UIJmA73zAMt6BUETcACuYv7iKtcWG2OMscWUS5g7PWN2QCrL8PkVSEY+c
	t3ivew+QUlzm5tDUjeIEbFb1CEGbZoTI5HuD2RKWsmhOx+CbJ+xJ8pdm0kRicN5GUSTg5l1RFJ+
	B5i5sHe726uPX7kGArLppLtfkcdSWmpFWuws8dZAFXmjBfnchnzNs2JFEubTp8wkvXAgnFEPIPV
	abVF93bAoVyDnN5mFqW+RzlJeA6osj6amywg6o/gMI+WdkUycPpS3CVpV+DMOni662effX8pf0w
	wyXBCyhrE7O3w5iEEVHwxIejryit6SYKpR0MvGyaCQ/HhbmVMjsa0NwqDpnixiowmkx332jTX6k
	1kbdeqQfvbdMVfguC9d52M7zx
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr654712925e9.24.1795944492338;
        Sun, 29 Nov 2026 01:28:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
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
Subject: [PATCH 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 29 Nov 2026 09:28:02 +0000
Message-ID: <20261129092810.146043-2-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

