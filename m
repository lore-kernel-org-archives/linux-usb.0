Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897110;
	b=qlCbe0yWRD2Gi5/sG8d6yNquaPyJlUKHQ+hVm7e8q02DVNNb9ifzN0sNROiGbygiQwju
	 6CcNmx+XZYgAtGF0MFpm97RM5W6ZcftkektY7hOpy9oajkJ7Tv7pjPm5oFv5+TRLqN6dW
	 M38+ZEcG//v3kLCy9pdX3gn9kkGboQNMPDKIKV0ADBvxYg9LOV39i/8ZLkrbXzJ2Z6R/8
	 c8C9E0hMxS8hZhKAN9o9pJo0H5J20KxHSrEYi5VPMklQvZ0baBDkd30Osn2mEVVvSBwdM
	 P8FiFFVuHwgliAjYHIrMDwDrpqDBCPl6LP5arPzDPCY1gqigjC1nPyHMpoGJUWYyP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897110;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qbIFKeZOpS4RFk0g85pUc8h5MAu/5JnEEffmenVqzd0=;
	b=fBb8q+622mMT2u7zMUgOykqsczBAgmCPFgCTlbbWhv0o7ECXdsBbC9vzL9MEsrpt3NfG
	 bbcOA5zbgwS4ln8yUHpzdKWEfKeuuvJoEytUK7Oje7W51T/csAaqzRBFz/xB7eC3kOTpY
	 yJQYYdthi0varrVA3g/IWBTtW2vjm55yy9hm+TLjD8rp2g/CWpJrK35xePBLPppnLtEXx
	 K8LrT9DdtKGyGJYlhpG8GasVc2wqoB8Phf6KWlmF69WaxKtCKoXgM55CWFZW7Al/JML6J
	 UKPEx2Fa9tq6RdxXTZkl0qGNG9PXzJQy49DBCVbVemOxEaBDdn3UP+O5A+LLI+PDKYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=p4yegid+;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCBA606A6A8;
	Thu, 10 Dec 2026 10:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCBA606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=p4yegid+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897105;
	bh=DhJK0hPOLE+H6MQlILfr/9RORVRtdJ7LPls9ntisDCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=p4yegid+XcsY5rdeVnEWuZ3Lc3GT/gyJtz2fXXLLs3LZxniZq10pdHFI9CqmBBiQ3
	 eILdav/aBm3W0Z9xYeph/XBhclYu8ni1iCa3V4A+KNq7uzUhffz2pTe5A8wrqwDzg9
	 2b4EqBjNuVV/D7A1CJFAtc9tJpEWm+GRFYozb8IZk3EVeQcauebZqMk3pELtn8sg/5
	 7oUuwtdDhoQcxqDJR6dSCA/W+ZONkhsksqA5EsKBasO0poP71aUbDCG/5+hCcGoaAq
	 P48/qtHyUOH1YaeqPU5ouqyQLF/vjrs+Hg/G+I9bxF56EJj1Cfm36zzEM/GpuEN5pM
	 C19r86OuuubXQ==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 025C917E0B59;
	Thu, 10 Dec 2026 11:05:04 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:50 +0100
Subject: [PATCH v3 2/4] dt-bindings: usb: mtu3: add support for MT8189 SoC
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
Message-Id: <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1449;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=DhJK0hPOLE+H6MQlILfr/9RORVRtdJ7LPls9ntisDCw=;
 b=kegGt1Z3kK0hD70LUUn/cwhG7O9i3GTmKIfQ7IMqywQkA1WqCWoP7obw7FZsQyajTnJVW+vJE
 9GHk7W59bBSD7ZX1qc4LPm4rssdL15b72Y8Nit44zVokvE+JsN8+49O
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
index 5de41491f060..1153819cd871 100644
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
-          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+            110 - used by mt8189, IP0, specific 1.10;
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1

