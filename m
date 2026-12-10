Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897113;
	b=l1UzH3qVlclMY7X4J4rcHPS5yZTQjqo600CxHdIv/601hxskfiHm9emTAVMCH2ZfFQ0x
	 J7mDaBPGuwZquIBJq9+FqH3iGzGLrQHILfroP93oNE6didbLJJeJfKvnKw/+DeJTZbz4b
	 0TpHY8vcgFbahZToKan6n/+fgXbCGKTzO84tTTNDCP+ZAWPn9822GlGPe58sdKhPXurh+
	 2y9EBjTED+XUXkhRZEMdi5TsA8PdHnMnKGbJtYy8Rpx1mLrFP6b5I8qOiQGY17KiKPJYw
	 eou98E+qEavqiVDA1OtvqoXLwBfTvaaL3WTy+m8ohjsA4TRwBV9V+XP1WDMKsvgvpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897113;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B+lhDjMezeEXkxjkbRpptJa2/DCoj0pD8pjtsjjZQKg=;
	b=rh2vwrfIw9zckvyNhGujigvGyrKKJqwWfVdzxjq/3ewFPBRLxJR3i/v7UzPYtsxBkj4y
	 IKwsER7kxUPaKgUuuXt/QpL+qx9Ejrs4u5JnzPgBjn3yhbSTmb3RskXxrUVkzygn3IFul
	 9hhFsDhlYLQy0D1OWm8nvypBvJinX8WBxbMUkBGYFNwugD4mu3oxnU3rOQlHhEgapp9eq
	 SgHxdmBWqdE21bT56uypxlrJ1Ao9Uv+Sdgv+pznfNGRnFUf+lmUE6aaKmlU2JVARcFHRd
	 vHv7iwfLlSSKljQwbtgbMm+ZZZsyNg63FcGxrpe1HmAFqmghgGNkV7IUgC+aLjYGmMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b7iOSF4i;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B9A606A6AB;
	Thu, 10 Dec 2026 10:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B9A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b7iOSF4i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897104;
	bh=uNQtHs55uHWwDLPcxGRdzMNGYOkuzXxooofoX6QaOnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=b7iOSF4iX6sSDD4w8YiAQ1Y6yQrrENu09tApLPK3wuEPpnQO+iiZN25Il7AdySYAS
	 /IiXs+GJ3X6llQT0F/DydOanABGdgbboaHFQN4fjbKeUfhcWfQHwJzKbPwQOL0azfi
	 tJs7523OxqTfqcWaazDgEaO1+gV4GmawmYN2QI++W+EIEHsENNYEGGGTaaTTkWY0Hw
	 6bm9fNFiP9dzZzPMkEnALO2+ZR7hr6p2KhmWvi065fuN9UPaPiu8CpLPwspkb7VXT3
	 IF/ZrsqrTCJzic8/AkTPMKbvfhFf0djPyvAUf/uwbPoMf+ZFfmaLjAy2DRf1rs2uxO
	 3QGeVHjPOMOmg==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 248D817E03CC;
	Thu, 10 Dec 2026 11:05:04 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:49 +0100
Subject: [PATCH v3 1/4] dt-bindings: usb: mtu3: fix mediatek,syscon-wakeup
 enum indentation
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
Message-Id: <20261210-mt8189-add-usb-support-v3-1-c013073fe561@collabora.com>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
In-Reply-To: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1173;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=uNQtHs55uHWwDLPcxGRdzMNGYOkuzXxooofoX6QaOnI=;
 b=MGdgYIfPDB9EbYPkLxnsm+gZcNkl7xhTcWwXtXusPBPj/CECNvjQWLwLnokGm/eVzxghTnNYh
 3U2JkZSxRxzC6zmAZqD+TLAXNpjWjbbT+w3nRta+LsKvqoaKeo7Zx9I
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Fix the enum indentation in the mediatek,syscon-wakeup property
description, so devicetree checks can validate again the third cell
given value with the ones allowed by this enum.

Fixes: 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196")
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..5de41491f060 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -206,7 +206,7 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1

