Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=BJexJVvI1FgRjio/kajEWL/f1RXidRFAKJgTOsHxNBAUat7bLigr2L6vA5rWWcS5e+x9
	 cBpSv3U8ukTXiv4Jkh/NkE93Hs+I0+VBBeORc3VkkRQAXYBs930DRfMx+oA235oyIuZBc
	 cjjYVDK5ogohY3V5fMa7ockrIcM3MFyDeECTzt8+OBjKQnBPYWpKy2H+VFGX/n9LWNGnr
	 9wcna8+/4EzcozM04gZ/f0v2C01IiA58c0xQoSVCWzQG9PwKt3F6iFPJVV/ZUReDjiNjZ
	 vJjJLAONle1L+kG8ILvn7+bYO+a4lOrg9SjJNfQ7Qs6eYIn85MYYXhUmvhGMpTu/cOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=yTJLyl/nrz/na53Jizd5tB0BT1BNBDKgOXkJUvp4J6nnWNRWtp5HMKVElManCdqVIVpP
	 otRpW0v29zaUGmka1ZOjA4p51DxPrU/zrLiEp2oJQtWHB1eKtUyos5HJHLU+/5rUEpxb+
	 GN6q/Vt6ZPIN4JQG+QQCu1O6MHLb7OdFA3MwaNq3NMVT+5ZkpJL7SOUGHp3pb62xcrUXK
	 5t3jJxgE0A1Wpdye3mkMIFg+UXMfTja+6tMP8cStaGetMsAdvdm0gbiz+frAuPy7t9Eft
	 ijxBD7Z4/sTWpaw3ToeUaFrJPnxgNZ3MT7yANj2GweDU6sFr7vwxAugY4+eR22ZElPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D332060A262D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D332060A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso1570378f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=GwpfB+xi4wDTi8PqFitCHfZoEQ4reY11C0vfWU5Ob+FuLDSCQ8tHOsE3ZIb46teX/Z
         hJWFJ8HyXQvgqJDBsPnNYIBqM9oAc2lmUPb8civw9LdoI15t00iTKr+GpGq0zQ4daNDs
         yspZbrLV0vKVJNNFKVKKP57Fd4U/MLG1u0ChWMcrvxY8QjGfg6DfwR6CyJZ+MzK1ScNu
         mpw6BcDFbnFx/hv17p+Wrdh210f2AkZDvDnvsyk4AsyaChtIwHsB14odIZ1cz7ZtdLHd
         6kkDUS5cmaBDch6+ImHsbfrb50gpYJymcqaUfi28jvuazo0ls8UfYb1mESVL77QqK1xN
         Q0/g==
X-Forwarded-Encrypted: i=1; AL+hErGgKBRT0DibCH7zKnC6OM1JSrX7F0O/WTYpqoJGzQtvvTajpKVTmb7rqbrfC62zRQnyZfT9AUYowVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0zF5jIqiQkVZt8miuKms7pmlwSMozy9aakhNDMGTB2CSgQzyY
	uxU3WQNz/zATt4Hem/ulyA7zcgSbeQ+vRarRTOphsio9ZjXf1n0zjOOZ
X-Gm-Gg: AZFdTZcVaiMi8k+n6ulhbG1CEFJ5jQJEtl/fxHgyWfiY6iLWIibATQTK65jgDfEjiYQ
	9z0h4kAFGuf0FNdXPQ7ovT1sVyVQQDWZnHZpGB30+k8S7wWLzT5sI2+Xb3D5le++Lq2rBH21pRP
	woYsqEv3ZFlVNpn/hm/BwhCeWd/uVtg2wq49eUf9JRa9Cfdzb6wlILgYq4jsKLfkUXrRZf3rwQk
	+iQhQ32Iryn/fk5i+GQviZuakrk5OKRSgVMHxXhZDZ6vdWi0RyfTSkCHYDjAfyQtP6+Nn+QGI/O
	uWkPLX1z6m/sHsA0HJmic0gSHmqqtqAmg99eIvbrmbEKEIYgKLOoNVRJ7yY0dydObNkJLgIvg12
	jRVyNJRPANwaaB6odSh/R+qjarb2KUvCfra9J72QgztWHpOI8/vY2nJdS10jO4oBHWlEXXS7eI1
	LaRTnOxp6FvoHD8GHBEJn4L6LYlhto/yMGRybYFqpbAhFHAt5yveEeNoVN4RbqITMbpY2SdTEbl
	9ldc5xM28e8iPHDMIRwFTtm2eRwPAQ03r/koLHXIG/n5z8I/5VI+pFmCum8fHHvOnOXm2deeVU1
	fRoGfmiADjqBscHJ6VwQ0ue6l2zy6/2opOrvuF61VucCcm6opfm15z2mJQiP36H7qY9RUDcOkqt
	oFYjIj3XUKRQ1cBZ+MKb7MgEQ
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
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
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1

