Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098885;
	b=3XyuvtEwNy/oOFoG7/bLn17/0Axh1IxYNGtTQfzlt1Gx1COBlVSIg+FKCiE+dlh0v/5B
	 l3tPN8+8ydl9s6lRX6Vs2p35Mgm1V0tgtn2PC0CENS6/lGVUIS5VEtMGBQ4azNOPsK7lM
	 Csn16e791wJ18qJ3+3gGSXjJsIgqPEbbWeWj+Ai4DKvWiblUvwLzDhthB6nddFvxu9gMe
	 6avWsrUuJTmT2D9+PnPC+toZBkI9kHI8OYkmzxO6s13GxyxXDVaDk3M9X3OjqkPzjrWUH
	 kUeQWotXbPdL1WSy2QGcRZvE6HKbxe1kg5r3dV+wBRw5a+mAylREKJm3P3IUbOfnlMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098885;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ZoncLc07wYffadsj24dprq/FKZGRRI7zeVFe6JpvB1U=;
	b=fxO5Jsal0DFMmiJh9L0bMfsDmZwhER8t3v4oHObtebE1qlbfPI7kP1adq03FImCw6ol+
	 aid1md9SWGiIsZ5A4Sovwm0tuc5QkbMhemFl9mYy5tL+BP8xpPHsBt2HwdPrIlt22XT3S
	 ZG8CCILsDqYgCfTmYjI+C43p4sCoU6fwN+6WJgUNFvM8CAxdOLmICaXCYdAgDbeH1Tjg5
	 dldoXr6lbDfflRSLtmgwFPyLNOTumOl9bSBb3HgMcixpCLlNl2tBgMGomCAYo0C6i66af
	 +5Pid+y20QnrXk34r1B14Eyy2jsNMHsllFqvMcG3EFRzJR4oigm0SJm24ANvGH5C6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=I2y4ZaN+;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477E1606A31A;
	Sat, 12 Dec 2026 18:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=I2y4ZaN+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 99A59102372;
	Sat, 12 Dec 2026 19:07:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797098879; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=ZoncLc07wYffadsj24dprq/FKZGRRI7zeVFe6JpvB1U=;
	b=I2y4ZaN+sM2hvoQnwCvJvss5cmY18EC0Z27PKnuBS00oYEimzEZYL8m8d6aI/qCwEQsjyK
	a9j/+KZGt6fcxyEzi8RVKsQcGCNWbccVYZE/B+/Q2iaeR+Sr9ATso6lCd0Wor3zENNsZwv
	l4C7UHcYM42x8qMZ/vp8Q4Ik2VXM3kwjNWKfAsntE3Pz7k8ixjeiBUHzDeMzIixBk3hlT+
	pE83NxDagm0HOM1H/xGpOGYEo+P2OUoXeIcQIDIPuQIdqlMRdcfH/WhceJlCgYU3BoG/Mx
	Vclwa9XS/H8IEXIXl+w2IUPo7h6EC7GbislFe6bzXarfLe5MFNYeg42f1vGThQ==
From: Marek Vasut <marex@nabladev.com>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH v2 1/2] dt-bindings: usb: generic-ohci: Restrict access-controllers to ST STM32MP2 SoC
Date: Sat, 12 Dec 2026 19:07:39 +0100
Message-ID: <20261212180757.160633-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3

Tighten the access-controllers DT property availability, restrict it
only to ST STM32MP2 SoC, which is currently the only known user of it.
Once more users start using access-controllers, the restriction can be
losened here.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-usb@vger.kernel.org
---
V2: Rebase on next-20261211
---
 Documentation/devicetree/bindings/usb/generic-ohci.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/generic-ohci.yaml b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
index 7a8c3c2318153..cd9f51bbb445f 100644
--- a/Documentation/devicetree/bindings/usb/generic-ohci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
@@ -237,6 +237,9 @@ allOf:
       required:
         - access-controllers
         - clocks
+    else:
+      properties:
+        access-controllers: false
 
 unevaluatedProperties: false
 
-- 
2.53.0

