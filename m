Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366759;
	b=bTn/JxYc3P2T3/0nLZjzvHHYzG+ty5qZ4TdXPCrhrNFofCRc3LGw8HtZlqTUc4RtELGR
	 Opc6Qkpg+AekyoW2vI/jBD6TMiw/FgU+90ShnjGo+qK0O5aXFtxTonWGeTK969bh23a2d
	 tniuNFXD3823jIWPswwJ79llBRUCek0OGKY+zal9rPNEGrxJI8BPbZ9gjnfgI1DjF+G1k
	 s5LCnhLHT2pAcTYC3yp/sqX+gXg+6JpRKXsych/x9uIcTAicp4K+UVkgIHBzfQ3TZfE2i
	 VS9CrhpJDf6ACYV6+vBghC4Eur9+ic8Og9TmLFDksNUhlHT/+oWCxBYjigdk4ebd5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=C9MvYk2p3iBwBGqUjaDATPLftDfiLyaXMYt/wAHo6f8=;
	b=AZx8KiVkYPcF5AbwvuN+O3K1j1gYTGg5QeYTpd+efyO3jBOAjrsyAochnK//Ufc7GoTW
	 n7YlPVW2JrdLP+qU8s3Nm2Mw8TLqgQlRo8+u/Ma4LFt+cVALFMKpQyLXEPprnNdqr8EH9
	 LuetSVoiqHpkxCWW5EhtjuwQGA8P+7rITKB437VV6jr33sgZA1Wg3T3hzbDNdJqNqqXJ3
	 T+Iq8n2kwn18/VaLgBwZzHk7SaYL9oCKzqsprob4boc4u54KUEPtKXMH7GM24w6jbA1go
	 P/N9bRJPuAX3BLKNRMC1LT7811ILmGe3m5RDv6/zzOIGcQkkEltz9bSv+rKAyX/It+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=GYE7Wa5L;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49C8606A332;
	Fri,  4 Dec 2026 06:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49C8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=GYE7Wa5L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=C9MvYk2p3iBwBGqUjaDATPLftDfiLyaXMYt/wAHo6f8=;
  b=GYE7Wa5LVVnN3tzUaXg32Ny34XcFv32fJDdw1H/q0v1bSjJe4/w140DO
   iAeVVv5Gm4/wwjvrV6VaD5ATstHDTg/Yz6GTLi16jBob0lmLe9tcsTn+7
   Ovm3ZEK2JJLSUmiT03xZjxQs7Wz9P8cCIoCDRDk1/XQG9b4w2OnU1ztvd
   wQiz5oDij+ULcpFu9pGTOGDegZ4oBAQJMhayJdUKPmaFDexq90fcF7Gsr
   OuW5V0udt/u9RY2I8absOKxW4LWX6m9J5aFxnmmlMBCNgstvTyIBMd9iE
   NMElCYXO8u7/xg0ygoHlNH1fPuDRQKHaxdKrEv9/e6hF/0eyXU8QV+eRL
   g==;
X-CSE-ConnectionGUID: ze6HnYuHStCmv2YlzXD6Gw==
X-CSE-MsgGUID: WUHLSmYCT/ilxPWZCLTBtA==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:45:49 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6B46jiHs092249;
	Fri, 4 Dec 2026 14:45:44 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 321AD2F04;
	Fri,  4 Dec 2026 14:45:44 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Fri, 04 Dec 2026 14:46:25 +0800
Subject: [PATCH v4 1/4] dt-bindings: usb: ite,it8851: Add IT527x and IT885x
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
Message-Id: <20261204-ucsi-itepd-it527x-v4-1-0aa4ee23c790@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Amber Kao <ite_pd@ite.com.tw>,
        Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6B46jiHs092249

Add compatible strings for the ITE IT527x series and for the IT8855,
IT8856 and IT8857. All parts run the same UCSI firmware codebase as the
IT8851 and are software compatible with it, so they are described as
fallbacks to "ite,it8851".

The IT8853, IT8856, IT8857, IT5272 and IT5274 drive two Type-C
connectors, the other variants drive one.

Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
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

