Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305061;
	b=ZrKG06xpuyFf7SQ3PasOToDa+EIY5C8kmeJ2bmf9HQ51Z0koSrDDuCEFMgrMc//nynMx
	 be96/VuTkm4yytubixHmu/qsqiQCKEAy9xHsWo6ZvlXVTVQS3C2FXUvTtssN09E6SnRSe
	 rKeDyR0HNZCHQE9xQEdJ6FjaDquhyvV13uSxWu8u1FnCb+v96ZfBoo7GbJ/IKgeDjcwbp
	 1LVbK0PZ6AG9qXogXMZZMAjOuwdffHxiyX7KWTufslsPCh0G7SoS3JSEPRK/7fVm828iT
	 ZmFW1an+hTe6zadNcCcRylBi77gzvS5o4vENyGYFwLtwxy7d6DmYonFCPCefETLqkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305061;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oVs0hDaA3Wgxb9fuVPQMF1JlOAXBvZetPMDBZB6BkPw=;
	b=iIjIkuMBBT6Ns6Uvbt/wahWFmycqXEqFUHs+B4+h6cK+9Lc05gQlxBlcXBcYTltqYN/h
	 FpPqTIVJ6fqynpn8Gytz4sZbfvD63RIwaDQy/WsdEFfThO49L78mDHAN7vMKX4nKtma6k
	 ISUzOT/kfJnsSLleRM95TzmkiIWVgkE6hV9AvpGrYu1SmQKgu8FZ9C/AW/4TunBeC29YN
	 YlxplhwOiXem8gEyzeCCId5S7YcoG5LT1eXbqyRihbaA5DFlhxuqnlEsZtmyD1FR5kw1j
	 lon5z3HyggmqkJZiClDcECbgB+qUdGiGIEuAbHJFME7AP2FfVv94AxTn3Xmh69A0DFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=W6Kog1LW;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D62B606A330;
	Thu,  3 Dec 2026 13:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D62B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=W6Kog1LW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796305058;
	bh=3Wvu4SjmYhalNuu1gCwiGgGWBMhyNwiDFjIg5CXnetU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W6Kog1LWjyJo8FxPxlMOG23hBVVYvPHBc5OOVCLalGIygIGfAcpVTRVBUqGZKTU8d
	 Xi3EknVeQ3O37MteSv+aU2ZhviaGQca2ITtGvHeGcgFFMXOqk2rCvanR3pXx92y2qs
	 3uDdr+hiEQNE9gzKiXwdU/AYYw0jAiKc4KoR+27pQDmoBBjxoxW9Xsh9Lx7VwjV9d4
	 DWUEDkkLvJ6J+W2GkFJsEJmsEYzWls3i62+GUKwZFk2GNVCTg/B4mIKLv3AXioCa29
	 gHLyJSR4zwBM3wphmILrg75hlqIO2/mKjx9+4QE+jG8GCCbE6MLFP7Nl+MwuxDUtNy
	 jKwwSY0ygOg1A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2DBC717E0397;
	Thu, 03 Dec 2026 14:37:38 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 03 Dec 2026 14:37:24 +0100
Subject: [PATCH v2 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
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
Message-Id: <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
In-Reply-To: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305057; l=1451;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=3Wvu4SjmYhalNuu1gCwiGgGWBMhyNwiDFjIg5CXnetU=;
 b=O20UiQhJQH4xaHNs5DeTtBYR5ZnjYLdi2j+KgiImBHIdSgq1p1CW4qG4ioLprHcN43CLFVegk
 qqiXHYNC7ZiDC37GsotPIRJeiONYJL7ZHntr4hx4OSJnl/UbJ01QPiy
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
index bfcf13acede0..1153819cd871 100644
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
+            110 - used by mt8189, IP0, specific 1.10;
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1

