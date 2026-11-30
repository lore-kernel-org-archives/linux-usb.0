Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001409;
	b=2+q9wEnpf0E4UqIeIdZdpnzGaHr/E9kw4LqIqM9hOy+3oaghe19a7OPr5zMF3X/4jgCz
	 7JeAKFvErwPW7VCdgvhlzhNjedBlC8ZUI/T1Z7VmjDDojESYlMl+jeJGl6i851HGkcLUZ
	 3wvZhG3QuVVaLnoO1lnn31PMqitX/n5e8ul9MhYAtgFVYqY6xG+QLGkfVteqSVGFcLhnx
	 616MIp37sh9f7wDKslmWWxS46YxpMYj6Y7D0tL3tOv9x/jG16T9t2zc+H0XLKTa19G9pB
	 q4KcenAbjyha/tjD0vA0+FrpvVApKsdmJc2p7HNH1+F+YgGAn5VWGu17D61O2cL8LxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001409;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmFt2y1qFG8Z/f/0OwsJjRke/gX9/7vTLShsOzVks/8=;
	b=gbSJk70AjlqYWAnmQMCk/dXJRxtVdAmzezD37V41ekzJVPxRGx4CrA0daGc85o/u73e3
	 nkMGRHZukgfX9ldURqot4f14JaNsmXSFJNDCqP/oOZplkzUZI0wmqDGrn+VvYV+Rs/hG4
	 s+DzuM4YpArDU8GERKx3g82RMuCPjeNCHXRwT227kL0LUkzWi/bWfKGXOFxARwyqD/O16
	 Iwd82NpKWTwA7s7p60jlVkLDWpg7A7EUBCpxd0q2+/MXgmNQR4Iwm6Am5rl1zB4QwE9Um
	 h+Sob3hlanxQfxG8mIpqjkmdltkmHsKHEj+F2z4jede2MkTzGDVDV1QBBdzVl/Ir+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2BmT9dRr;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8ABB606A327;
	Mon, 30 Nov 2026 01:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8ABB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2BmT9dRr
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 50CB445857;
	Mon, 30 Nov 2026 12:16:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qmFt2y1qFG8Z/f/0OwsJjRke/gX9/7vTLShsOzVks/8=;
	b=2BmT9dRraa/F885E6emM9nf/TpvYL4ESvQxGGWi6qlBa3481arGgHP4NB+/dQRVFwdprR4
	og5xgP+mesfwr7RLLLxwmmH+kFoLXmjj6Ma59eW20W9yfMkNrW1OGL15GWwd645TWUBQDQ
	+1PbajjoGx7iriadM/CoPIJJ5JqZIijq66XUvd6GStjHAmWK3rwyKvLWVAmfI3Efz/CY52
	3fy8mGAdwrTkTli1GN/l6KNSHouwiL5J0PBOgEWUJr4kRdgSTFNkT1WSypItCIxcahnhaj
	iWPyAzsWaWpvZXyBhMN+1z9VerLiMWJBRglPzU8QCuqVX0b3wf4SV4WZqSeiTw==
X-GPT-Reason: legitimate; This is a technical, non-promotional email
	regarding a Linux kernel patch (dt-bindings) that aligns perfectly
	with the recipient's identity (alastair@d-silva.org); the sender's
	domain (d-silva.org) matches the recipient's domain, indicating
	a personal/professional correspondence; the content is highly specific
	technical documentation without any marketing, urgency, or phishing
	indicators; and there are no suspicious links or authentication
	failures shown.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 2/9] dt-bindings: usb: generic-{ehci,ohci}: Add Allwinner A733
Date: Mon, 30 Nov 2026 12:16:16 +1100
Message-ID: <20261130011623.3475209-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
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

Add the Allwinner A733 EHCI and OHCI compatible strings to the generic
EHCI and OHCI bindings.

The A733 EHCI controller requires 5 clocks (bus EHCI, bus OHCI, OHCI
module, AHB USB SYS, and MBUS MSI-Lite2) and the OHCI controller
requires 4 clocks. Constrain the clock counts for the A733 compatibles.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/usb/generic-ehci.yaml   | 17 ++++++++++++++++-
 .../devicetree/bindings/usb/generic-ohci.yaml   |  5 ++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/generic-ehci.yaml b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
index 908b02d9175e..ae376b8d7c04 100644
--- a/Documentation/devicetree/bindings/usb/generic-ehci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
@@ -21,6 +21,7 @@ properties:
               - allwinner,sun50i-h616-ehci
               - allwinner,sun55i-a523-ehci
               - allwinner,sun5i-a13-ehci
+              - allwinner,sun60i-a733-ehci
               - allwinner,sun6i-a31-ehci
               - allwinner,sun7i-a20-ehci
               - allwinner,sun8i-a23-ehci
@@ -98,7 +99,7 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 4
+    maxItems: 5
     description: |
       In case the Renesas R-Car Gen3 SoCs:
         - if a host only channel: first clock should be host.
@@ -217,6 +218,20 @@ allOf:
       required:
         - access-controllers
         - clocks
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-ehci
+    then:
+      properties:
+        clocks:
+          minItems: 5
+    else:
+      properties:
+        clocks:
+          minItems: 1
+          maxItems: 4
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/usb/generic-ohci.yaml b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
index 7a8c3c231815..65d057f247fe 100644
--- a/Documentation/devicetree/bindings/usb/generic-ohci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
@@ -21,6 +21,7 @@ properties:
               - allwinner,sun50i-h616-ohci
               - allwinner,sun55i-a523-ohci
               - allwinner,sun5i-a13-ohci
+              - allwinner,sun60i-a733-ohci
               - allwinner,sun6i-a31-ohci
               - allwinner,sun7i-a20-ohci
               - allwinner,sun8i-a23-ohci
@@ -210,7 +211,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: rockchip,rk3588-ohci
+            enum:
+              - allwinner,sun60i-a733-ohci
+              - rockchip,rk3588-ohci
     then:
       properties:
         clocks:
-- 
2.53.0

