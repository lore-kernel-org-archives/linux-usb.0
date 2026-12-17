Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494235;
	b=f+JYBQ5Nt3+Xx7ZjixgeZavKsdMwF4RUDnE4IpUBbU4Wa4+c6y59DfawktcGJ13RQaRI
	 IHLIN1d/Lct8HEv/C84RuAIiwXXN+RlfGk/Vc9iMvmpb11kN1rxPt3aHHcSnWoXqfGTCS
	 tIT9swfvEzLXTF0sHCmKIqEdnWlSeLgVGu9xKAET8M+9wpobVeJzBeVXw6v0U9s16fnTg
	 M0WUjAuShVG7qEvYDYiB7epTxatXJv2bWHBJeOEk/DG2afa6ED/6pr3j6vwHZZom4LCu+
	 8oy0CAzjJZm7MoMof4ibqJY5nnO689RVsVj7AeMgmNhlQVsQ5ceX8OB8vejmfrwtvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494235;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=KT3E3CXXxzAn+e99F6DKc4as6Zw4oQ6kn4Bac7Ae4pg=;
	b=k8x/CNz0AduZYy1Q4q9h3SLVD2aUm9ZAL27hzaMAwC55JnpFgZ+KrJj1O+KPmEWraKt4
	 APYyMykO7+HuMO4RvaKYBLT1phsc//iMlpvOjMcOtY14nnq+vBriz6ruuNLXqqE2V/RmT
	 bTjiiT2t8uWfHH+oWz/zUz/PXckNpKorOUzUJeVzLJH7X1lWzRVvXdkZcwRhNFzDM1KBL
	 t9vpaQTfiTiDKbY3pLTUtIRVIP9A3O1FvD1l/1w1tdfOrHmOHeEkzIWI9hLgr9n3vhF0D
	 /WM/gHFkN8PlpVVTMZ/Rbu7AE3BWSLHdCdhxs26nPKvAZPyexjhH2y8Vp4CJemP6k7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Eqfiftum;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B64606A31D;
	Thu, 17 Dec 2026 07:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Eqfiftum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KT3E3CXXxzAn+e99F6DKc4as6Zw4oQ6kn4Bac7Ae4pg=; b=Eqfiftum0zdURLyrBLL0WcmwyY
	bbQzMb0cAy/AAnX+fTscoyK7ui88V2+jEWf4iLlFr0x6GQMSm174uew9k/bxIbbDfiXvCjkqqLal6
	7Ix74r5/DDOyAAt1YCKtSRUTvHdi8W09KKA5lgVZolH3US2EZi53tmNsFOyAwVF/7s3Mpeg/oNfJD
	FQOiiFXaNGTxtahlfSb9Qp9Op9JfomtUhPI347QqDdCU6WQEOoSJm4vTg1sgOnBwrfzLGRqpjIzPv
	Qvvt/+apdfQTIK+SghLKb1XcjPJEdiLMUS1cFYpsMUgs+0Jq8VsMRmA7lketmhU7Be327I8CXCA26
	6P7W+sWQ==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000FFU-19;
	Thu, 17 Dec 2026 08:57:11 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000H1a-0q;
	Thu, 17 Dec 2026 08:57:10 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH v3 1/3] dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
Date: Thu, 17 Dec 2026 08:57:02 +0100
Message-ID: <20261217075706.3505976-2-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28214/Thu Dec 17 07:29:34 2026)

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

USB5734 has nearly the same features and interfaces. The main difference
is special Mode allowing to reverse the direction of the upstream and the
first downstream port ("Flex Connect"). This feature is accessible at power
up time per hardware design or at runtime. Runtime support can be added later
if needed.

Add the USB5734 as compatible.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
Changes in v3:
* Updated description for new USB hub
* Added the new HUB to the property constraints

 .../devicetree/bindings/usb/microchip,usb5744.yaml   | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
index c68c04da33998..37a106e91d41f 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Microchip USB5744 4-port Hub Controller
+title: Microchip USB5744 / USB5734 4-port Hub Controller
 
 description:
   Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-Speed (HS),
@@ -13,7 +13,8 @@ description:
   (LS) USB signaling, offering complete coverage of all defined USB operating
   speeds. The new SuperSpeed hubs operate in parallel with the USB 2.0
   controller, so 5 Gbps SuperSpeed data transfers are not affected by slower
-  USB 2.0 traffic.
+  USB 2.0 traffic. USB5734 is a similar hub with additional FlexConnect, which
+  allows switching upstream/downstream direction on port 1.
 
 maintainers:
   - Michal Simek <michal.simek@amd.com>
@@ -22,6 +23,9 @@ maintainers:
 properties:
   compatible:
     enum:
+      - usb424,2734
+      - usb424,5734
+      - microchip,usb5734
       - usb424,2744
       - usb424,5744
       - microchip,usb5744
@@ -61,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: microchip,usb5744
+            enum:
+              - microchip,usb5734
+              - microchip,usb5744
     then:
       properties:
         reset-gpios: false
-- 
2.55.0

