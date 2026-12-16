Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391026;
	b=3KkQD7++lC90MTZPn17vTNk5xB29NDHFPDBv0qOnvrx4Tle79I4320txqRWNbuIfNsxE
	 rHFQ5BgCYzoVE2qIGBpdvpIbAeEgPDLGQRNAFM95gpOgS7eS4igwPl1+J+xSczWCHy9aA
	 agmok/jQguEk2RCC7M0XU6xApNjIslsYvd/moFcFns9GWAxxpNoH9EpK9yJCuFaZZX1dx
	 vH9x8z7XAS5r92khF8+yHJrMf+TdW6MAOAnM5Sw1WJ44SCTbOcRHtnhydRPWVwEqE5Ro8
	 xMKBvsqAyaOAYBitMthlq0v/Vpnj+d5kNoXuG+A+afButx/eRzwz5TCoT0YKysKTJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=Cb+4j2jq+jUURNLEWIsFPwG6JI4ei76Oap8EjR5cSRw=;
	b=nd9g0YWVlE4lLQ5D4lmmcqJJNyCTLVrtksPwZtNiWoJS+nD5+EjYoQPa+ALZn7O9sHJ2
	 XZwgkQ+tCI724qHBhSHkPgPN+rZo/qvb7Grd4XQSebIrRR1Rm+OdSXH8puBTU3KHFLuwX
	 1bh6f2g3fe5sHNASsp8Ynpcve9FiUBm2FAyOb3vr521TJ61/FlT+T2DnIkglEjncgPTaW
	 9UsYSO8rVxH6dvrYS+KMB+1w0LLY27+Hx2MA5/vyaX/BiRli9e81OrgrdSO3x3+34ABOa
	 nIKwcnvS2X5CxXuQf3bTwIIr2MuTsy/6tsW3GQVSmIQ1LSqeCvQkBx/YKjs+lmEpBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=mrGFlGW3;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54AE606A31D;
	Wed, 16 Dec 2026 03:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=mrGFlGW3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Cb+4j2jq+jUURNLEWIsFPwG6JI4ei76Oap8EjR5cSRw=;
  b=mrGFlGW3DShxehgm9wCXHaWFTGs6dhpNPy2Olx/R3plhgXGwpAP5LEoF
   ZyzbCeBRBXPsbOYrUX9onvBDLvDpvUa5DqQyVCWZwT8G49Nwwb7RZ1XDm
   2MErMHW8aKM0D/94W/G1+qZhHfx0SFD+Hd3xMVqGQhVZ3E8t21IyQt+ZE
   H6SnjnURDbAJib/D46NP9FV4MQ3JHFQBzDuNypnmu7GJDA6yl+FBrH+GH
   8/x0oXDngX0dYmMd86l8xiiAbll3FJMJEyEFvfk8W39pBsluUCDKIiSKA
   Sx63Zsx7Ubwknx6mMNmHpYTn/Kc4nsPYOBQhFlyd+H3eA8Le2vYwNs2ab
   w==;
X-CSE-ConnectionGUID: +rAAfxPrT8SMrBrL1vsEug==
X-CSE-MsgGUID: aVJGXohTRHOwNHFmRrkTnw==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 16 Dec 2026 11:16:55 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6BG3GqBR011695;
	Wed, 16 Dec 2026 11:16:52 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 3BA7B2F12;
	Wed, 16 Dec 2026 11:16:52 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Wed, 16 Dec 2026 11:17:40 +0800
Subject: [PATCH v5 1/2] dt-bindings: usb: ite,it8851: Add IT527x and IT885x
 series support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-ucsi-itepd-it527x-v5-1-e6f5b04d4556@ite.com.tw>
References: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
In-Reply-To: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6BG3GqBR011695

From: Amber Kao <amber.kao@ite.com.tw>

Add compatible strings for the ITE IT527x series and for the IT8855,
IT8856 and IT8857. All parts run the same UCSI firmware codebase as the
IT8851 and are software compatible with it, so they are described as
fallbacks to "ite,it8851".

The IT8853, IT8856, IT8857, IT5272 and IT5274 drive two Type-C
connectors, the other variants drive one.

Signed-off-by: Amber Kao <amber.kao@ite.com.tw>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/usb/ite,it8851.yaml        | 33 +++++++++++++++++-----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/ite,it8851.yaml b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
index 9f60017fb022..91e9e1824b07 100644
--- a/Documentation/devicetree/bindings/usb/ite,it8851.yaml
+++ b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
@@ -4,22 +4,36 @@
 $id: http://devicetree.org/schemas/usb/ite,it8851.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: ITE IT8851/IT8853 USB Type-C Power Delivery Controller
+title: ITE USB Type-C Power Delivery Controllers
 
 maintainers:
   - Jeson Yang <jeson.yang@ite.com.tw>
 
-description:
-  The ITE IT8851 is an I2C-based USB Type-C Power Delivery (PD) controller
-  supporting one Type-C port.
-  The IT8853 is the two-port variant sharing the same programming interface.
+description: |
+  ITE IT885x and IT527x I2C-based USB Type-C Power Delivery controllers.
+  The later parts are software compatible with the IT8851 and use it as a
+  fallback.
+
+  The IT885x family covers the IT8851, IT8853, IT8855, IT8856 and IT8857.
+  The IT527x family covers the IT5271, IT5272, IT5273 and IT5274.
+
+  The IT8853, IT8856, IT8857, IT5272 and IT5274 drive two Type-C
+  connectors, the other variants drive one.
 
 properties:
   compatible:
     oneOf:
       - const: ite,it8851
       - items:
-          - const: ite,it8853
+          - enum:
+              - ite,it5271
+              - ite,it5272
+              - ite,it5273
+              - ite,it5274
+              - ite,it8853
+              - ite,it8855
+              - ite,it8856
+              - ite,it8857
           - const: ite,it8851
 
   reg:
@@ -63,7 +77,12 @@ allOf:
         properties:
           compatible:
             contains:
-              const: ite,it8853
+              enum:
+                - ite,it5272
+                - ite,it5274
+                - ite,it8853
+                - ite,it8856
+                - ite,it8857
     then:
       properties:
         connector@1: false

-- 
2.53.0

