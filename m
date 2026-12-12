Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098890;
	b=TJzeDIhnPVC04lcfdmrRTU+CWLUO5TwhNVTcyKU836W3Bvr+fq0FJUoLZmAl/gUfz9OO
	 DeLdAxZ4k9GQ2oEo8lzM0reur6bv8vP27RivXIOMu6s83VB4qeEmYa+CJfJY5N4Ib+sM/
	 tqF31o125y/FUNdJ58U9opMeDT+RFpBPvVgWW6Wl7SBEt1pLhUTqiDd0gqjvkVIfIConR
	 ysrSycFyuHtPjnfgwnDrW6gauB209VIlAp63NOGAaz+QpSxC+mfH4PBrBPORarezpaM5w
	 muOYXnEdhAHw///TTET1a4fruaaozK2c/VEUqtsBwIOqpcAHzgqd3JRh+cDfz3GfWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098890;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=O4aD2DJYCx27ohLdjjxmCbWYR2joIxGDwkg7+8HhcyM=;
	b=syU3uvp1fe/l+pBvUHPaeOgWRvRkzlMryJXL8ztOKJqZKhUzG1c12W2iVpRTC02NbnHU
	 9s76D8SqwRchUvWV35gnFFQKA2fPqkZ0xB4ozGTIcn3ATnW5OVz8SWrcOd95Pta6HJJZx
	 OX3yRk/5nDA7LaFufC5tTEDE0VdMzO0ZVDcqrd4jF0xayKV/wyhsW5bBfx30GPiwe5A9n
	 Xwl0aSRA+zdPQEevL4WgeVsPhEGO7UfzQWBYW1SYV0595yDmf5RQnUWMtaHaU7KbE3kId
	 LPwubDDLdX9L8ZKcQXxXe00Rt9O9ibG3X5ej1BZ3sRYKuFD04GkUGMWBMS8UeI4UQQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=My6vNBWN;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43466606A327;
	Sat, 12 Dec 2026 18:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43466606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=My6vNBWN
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C16A4102468;
	Sat, 12 Dec 2026 19:08:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797098884; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=O4aD2DJYCx27ohLdjjxmCbWYR2joIxGDwkg7+8HhcyM=;
	b=My6vNBWNnbie7IsLhehf8ndRfsL/mH07eYRKzixWQ2r17icyQ9y1oVT6wAbzRzUiAYsGPY
	iZjJsORbdgF49p9UhdKLN9SrgDbcPYXEZnmuCVZHOfdRJ4KlZIQDQplz8KEKCpxbmZrFjK
	8jQ4VLKYFi+vcqVTPX2NYac8SpOC0KyJ0bv6F0jhwtFzYHre/6ymEXGeXQIfhicDDTDqft
	szQxVxgw1WmPsDQ3exDbxJpTPHfxyU5Iu8/uZOQXee9V+7rRDYsKpawJXgmnOh+jqlAFLR
	jj4R9pLKIyrcesjJolT+BWRcWItWM4ljfBwcKx95E7AqCKVNSOcmaVa/pfTMyQ==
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
Subject: [PATCH v2 2/2] dt-bindings: usb: generic-ehci: Restrict access-controllers to ST STM32MP2 SoC
Date: Sat, 12 Dec 2026 19:07:40 +0100
Message-ID: <20261212180757.160633-2-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212180757.160633-1-marex@nabladev.com>
References: <20261212180757.160633-1-marex@nabladev.com>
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
 Documentation/devicetree/bindings/usb/generic-ehci.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/generic-ehci.yaml b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
index 908b02d9175e0..9f5130a0e784c 100644
--- a/Documentation/devicetree/bindings/usb/generic-ehci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
@@ -217,6 +217,9 @@ allOf:
       required:
         - access-controllers
         - clocks
+    else:
+      properties:
+        access-controllers: false
 
 unevaluatedProperties: false
 
-- 
2.53.0

