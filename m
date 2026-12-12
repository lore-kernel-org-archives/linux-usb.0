Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071467;
	b=zfNIpuyOf5pQN0vODvH7dhX5t0DSomSXHFgoMHdI74GSarLi8t5wvptsiHYUnFGTYUOs
	 STvlNVfUrdfOv1Wp7vFKIVbZGQyxVrCnnMrvXc6a+Sw+CQ96zvX9a0ThDzDqVHfSqX9o/
	 /uVArBu4btctoJWcKqMTeJBN528aUL4tE/bXYx+Hj1QDc5E7Uf1Ve+Szdgi5GNjs6EQ1k
	 H2BWZ1aXXa0CdAyl/neWh+FUgMeuaaDwN7N6y7dF98svZwqbY6RJc5Db+Rs9X5qbx6Kvn
	 5Jel5GKSS34kfxI08w/v6Fwhhq67FswQ0w9ABoU849EjQmfcfjT5La4bnodkLwjdiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=hT0Lmlz62m9siBVnytN0kYGpGlyxy3dxzm0b39lAQ3+yOqA0hKG8oylbzyGH9ab2Qk5s
	 7w9NkH7WM7lkxjo4FwJzQvgalSO8aX3tu3g98XQtQcI7Jv6sU6bikXiHCs9UvR7EjcJoE
	 Vrmd/luQlEVdfEVFJuUBocd41XCFoQDChmXO0ukEU9RTic0AqBAKX1P2xhuehlWvoQfY9
	 caYTkAtnjB+gT+fWfGSRAVTB+jTZdf8sJYBo+0a97nNXflzdIIJZiRxhcA56sOuYYuCli
	 11PGpFWpQPOqhfVBAvQOljSa087QSlNC8LwupCsmlS+KQXOViXzZLd92DeYrIAPDFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5788760A263E
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5788760A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso10393635e9.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=j78uZyiKnahuGgWXXMm6bKb6r8aJf/dOOgk0ZW9CHju+d+khA/9Npx8Ga+Ty8tPzDO
         7Er5EQPaz4aa/DLWyYTNBlE7K3nk4qOY73ihKsJzg5BsDTuMjEW+P/46OiZOGkDXdRap
         /peZB2sjteH5/dgA71Kd0Dcc/tfhETtfExb1PG05ZtYJk4UU6ReqoZzMxifls4/SkARW
         Ejfh3WUM0nm39Ww/Ko4ypQQOtCU/IEXQjF0K84knnz8AowIE2cAXzG2qvor+w16kUTUG
         OTGUtIRvXz8Sq8WfD/1lqdims0hPhRBvRDqzsFU+4lz5yx4HaKJgBaY2bcWTiXtBwbnb
         X/dA==
X-Forwarded-Encrypted: i=1; AL+hErEMSk8foH1cNY0oA6MEvfpQwHjGF3VgBFv1JykkdCVOLJbm5EJBl5Px+cDoclJCQKsyQm3mvVvqglU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WZaVSxX81ifPjbARXmV4vVY/iTTqrm0oO3dpSqReZE4JJn7Lb
	NpgwgOMENSmcCFOzFJx0hvvHHF2AGq8xQ73GR1HBqyvntHwEJ9H7cRp+
X-Gm-Gg: AZFdTZfZ+P7ipKlw8zP0BWoTY3sVFqX5u4ZnMRy10yYf8Cc8CY6KAt0D2B2aIUGBpSp
	XvikgzGlKow0EJ4Dl0xp4T8BmJGB+nMGsTmFEYpBrftE3DvPl8AQZEdrHtXi2hupI9RvLshYvQu
	1SdQDUq4tjEETwof452i4dHLRO6eyu64LbttbRPlyod60xLvKivk4PIL+YPwn6cIj8z9C5DGn5R
	hWDUHTgOEb4RFgQLNVyJjCfbpmmx44NypHl97lo8ymYpaOMGEH9K/X14X/QA6c9WFRuC6jfZ6Ez
	Ww83yR44LW3dt4plqEZ0OuobotO67BWWVxLwTJSiE+7mmT5t7xwUJSn6mTPjMihQI0WrOVmjxO7
	Uy5Q5o80I9DBGR+c/tkTgoGoKWnsC9C3Lc0KXrRm0jfeArslz2xhHC9/dC9NlYJsQeLY65k95t+
	mUykHtSL/8aBVweThM6EOarNrGLthlUlamK9Xzg7xKbyC5fZLXoFGl0L721F61lHKPz3yeu5l8+
	iq0IG64bT7DSOyFjTlecyHE5/P349KueFoGyFngKujzcJKr/23cLl4xG2qRbz37SYKDuAaQFiHm
	O3zDvyKAt5BvdlIpj7vvyg5LD0xSpBYe69aY1mKO+G/chgI5JrxmIt2cR8J4RB0Q0MbRmuZgsCt
	j//UFdEuMDaIQSGABUzbiXwG/
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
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
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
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

