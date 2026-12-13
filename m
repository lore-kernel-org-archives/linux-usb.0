Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161114;
	b=inQcPBz9QOGT2fXYae2gHNa8DCM+EBFm3Sm5dfsrEElynG6DvNFbPSLfv37Ji8mQirZQ
	 taOQAlg328mORUQotyJdGZnNjLApp2zU5I9k8zkPSxYv7Lh+QhgVEsl/S1++jAQPE318T
	 fjIZJnSxzmA4AsaHRQFmWvQLs7zAnik5kBmKpIrC8Lq6GmKKo0zraVc+rjgbZWPcURz4x
	 XLNwhb4G+1zp03OvM4CoNdGHzLF811GQ3IrUYr55Il3spyx0rH5zy59qMzM9Dye0eMnnx
	 eoJG/LH+h1bHIuOrP5cIDaYIZTh2FopEXWkJ5T4lGZQgmIJX0vY+i8AjIQ3dwLcASbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161114;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=LFgRYjQES7ra7uStTK/K54ajHkb/cgRpbw6vAG7c96PtTvcGRj+EPjxLzuumpkxF6hs7
	 EOj2MxdK/eOJtbfaQOyARQJ6qH3dATgvb2aco8pKcH9fEit0CNhfSJQYOe3t+gjO9ZeNj
	 N9e+TkMtosQBc4jnBtT6VhG5sv15GrLvEwzIX9rd28JkFBlmb7S/pzU3L/MA1Ft8LnEPH
	 41UdFNxeqW7BMOtCkqEpMuYsHqVfoiLrl4KCtmIfulCpJevaxCJ3rABU97zolztZNe8WK
	 BG8j0tgK9Jc/an075FPfjnRvZnzu1YnYmtKsvSiwDGs2yCWH+gXbOkdIml56Ltoyj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE110606A334
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE110606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so1763032f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=VrNCGFUUabh+7H081Hg+QOSAQcVw1e6i/f+RUIem//9Oy7FiZuSjpQWeZpr1+9Di3S
         si5X6fecfa+BPYxC7yI0t90pTEb56zeSv1vm91fXAFXE9LoToBzxSJfcJMP8ihGng59j
         sTZ0SaqJ6PCVExp/bRIYh5/C8oa142TLNOeQDgVgjkmtdHa99LEN4FIC4MTgXHI/aHwI
         RDKfNLk+BfkiCC142EDWB4BZFdHn71aXBvPNZXOuExBwzkxI0TfGyeKOoL3q4V5BWO0h
         DlqgV8saw+HHF23ZaoDRTR0kyEAFpGCvydbH0pUaQ9io0Ahz2fY19nw1xm4yEdQ5xCt4
         qyPg==
X-Forwarded-Encrypted: i=1; AL+hErH4Zs5AVw54Yu36AQvilkFrViBakK2Cb+N6rEzfavmspL/a4mhgGjr/uoZT9x4g7EMWJHghh/bZofg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVXHca0DJ/8senPB5G8rcoG2QFSsg5u0TkFCUJAHM5qtt7qkcE
	x+4bcrAI44jj1sTyP6ZLnPi7z99zLH//DpcRCzJv8ZltHG4ElxlJ/yBQ
X-Gm-Gg: AZFdTZdOc+OITF7IXijOunKgXNoD5prt3MkxeSn1gygn18kk0uR7HHenerZ03puyssy
	+l9n69AtgE9l8tgSINcth0ZmKfMvO1GB5ionPhx8KoTE1DtqxT3CFnN2LCl4ZES62RG4wJg4ukP
	l+c+z7ZWshrc2LEvkVrOH44DDX9UcCvoHfJ5boyW4se5s4kJMjC2GeZdCQvEbJwoOxDsl99MGRl
	czpZQ5cN/NGcQ+6jpaB8hDKhcXZbdafjJUEZgKkkXMpy5fBzC5p+oBhEjesGyv7OKRjjV+AZZof
	abUA3COrhAqoza+BuEDR8tSp6Rg8q7F3qfW+Qy5biaXYCdhZZKRBjoVxA3o3Gc3dto75hK/FboK
	wZxe9/t2oRISslTL2FlLBbzKhnYPec5ehfovlSa8BSGkt8u8yqacO0kGAriQL+wmEdvftS6ry8W
	uXIlapLziJkH0kwBxeSs00PqE9EqRtyxUCvCH02K7470OqpyLDC4F+UfeSKTWE0BsKptoEVmX+J
	BK1JUl3uYYdM94+167gibPxS6uvq+WAHNV6/bGGtkIgXF+dpQeopvMGe0VgeO787w1cXP5mMGJ8
	NvpXJfuBPbMY/hZo2ax80VsBQZO0Aht7vRhYf98c2d1KuGwNz85rE9g/rdUcX4DvGDL6kQLdqEM
	+gpuUzklwogKg7ojgrqEka2I4
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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

