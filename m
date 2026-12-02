Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216130;
	b=okadeDi6gxGxKKQE1uV9A40KQ9Gz1Gakda7cbCJUTkxLqN1lLaUyO7CMABI7e+j1s7W7
	 lWM7+HbuXnjfx37RNEogAKUTHjj5XXG9SYRLrSBOrVwQkjyYcHjnvZvvp5W8C6VC+tUno
	 X+qGX0ISPe8Czt2KlyLdqaf6mZuT7OfDMdUqhr9DCMn9c+10eZr3P4VTtuJTBoygxxjGH
	 HH78ElJmSErQHnuyZ3q2ZOFax/Iu6SgmWPhELQDlmfg6geIxLKkXy8eixbaKO9wm3khIz
	 wS7tyt05wRPSG8Rl26b8GUZcLGuKFJ4M3/uZ+nnkcjG1GYfo1agDMNYWXO4raorAwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216130;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NObmVSQjER/DzhGNqgHBjmO99WTmLh2gQKVROLulpR4=;
	b=N97TW+p73m97/2KBkcQpKGL0q9tEfyy33aOTWQQbS5g34Q2/sRweM4Bn7IJOv8cjObZP
	 qqpeCLrFrztDDWt2SOpn/09aV92sFthW5fKRApzKdwGmS6hB1TDiraATSwl6/VHyGZZcv
	 I9IJbe7jzwrnfGZzbXAkCTARBhLAqecppDVfPCiwp/GHpDSCFvmxLOAKodFEn8mz6ING1
	 0AhQ2P6hBOPuN4eoXnbZBChUolFk3xWgKcqIM4RwoGygxJOQyC/o+KG3b0V7JpYb4fG0h
	 6cNm0FdqdaZkz8xgFi7VzBAByYMXZqip3dtC3T/J2zGkSU3gBiuJLQ7t+PVz1PJiWvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IY1RK+Xx;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00398606A32E;
	Wed,  2 Dec 2026 12:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00398606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IY1RK+Xx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216128;
	bh=A6YJ8rC/cpYuqsSoGbk+F8ZxC7EhSFA2JaYpKlfvNbk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=IY1RK+XxX4M6qARvgHJPYgv50pkDkFLWk9C/PowLlRZQlLCAHrZlLCe/RAmK2SOZa
	 eHr3AgwEPNNOKinrpcRYusXsJOJl0OiR6S35aZ16+Xu0Elm1PYtise64Yl1xFHKtSN
	 aLxIrvUT8mlHl69jEf9ggxOs3j5/3813Tiz/aUQkgKRm/R3anTKrN64Y0LKlQgSZTt
	 /rYDVV75/yXnk/hsz3dRpPhT5ZmknA7wm5lb86piFJbiRnMUdev2QaIq9gCzxX1H8n
	 4LgxlnaP/HmvpaIfx70ztwJVSuOLU1NG2SBcTjykU+IiyP7EfjMdEsTgzyxVlFakIw
	 PQhC5eIAHjh1A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 531EF17E03C7;
	Wed, 02 Dec 2026 13:55:27 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Wed, 02 Dec 2026 13:55:06 +0100
Subject: [PATCH 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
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
Message-Id: <20261202-mt8189-add-usb-support-v1-1-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
In-Reply-To: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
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
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796216126; l=1453;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=A6YJ8rC/cpYuqsSoGbk+F8ZxC7EhSFA2JaYpKlfvNbk=;
 b=ryN0bkcRjJnL6W+dLcOSjC8q8BcVd2wRGlHPGzhpn9v+edrjHvdooJqt4Zfg4+SnTAbQXAGvL
 RClvERSzGW6D3OL/UG2kqV7Aue5az0ey7NfhFgUSuyH2gcSokYSc7S0
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Of the five USB controllers present on the MediaTek MT8189 SoC, only
one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Add compatible and wakeup control for it on MT8189 SoC.

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..69c060566e7f 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3
           - mediatek,mt8188-mtu3
+          - mediatek,mt8189-mtu3
           - mediatek,mt8192-mtu3
           - mediatek,mt8195-mtu3
           - mediatek,mt8196-mtu3
@@ -206,7 +207,8 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+            110 - used by mt8189, IP4, specific 1.10;
+            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1

