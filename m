Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944763;
	b=scBkSXOKIj1wWRY4qF9rgqyLjLljZxEgELvBXVAgfgRGAUB8XN0KbirklEghXMB16sk/
	 QASAj1Hg2NypdiiBvS4NGNPfugcSJ9kfPnUwN+l1esy7CofY/pmOXJVGhQWxnPZpv2yKW
	 RvT5BMY2d3h801DJ0rKhXu6arZeqoOaHfW+Nzzr9agv+yVjz0/lpTWRoFiEEwRSpRDuiS
	 u+RRFzKFEGF2D3zJONVAgV+9sY5PSWbMuBX+WhykYZncxyeh5cI3Mf5s+j5lSYsqpUFpG
	 onn4GHIGqJmdPR8ibjatoIPnEch/7XfuUuL1MyQ+xCQCBkYgP8Expjptx+mwMEWjenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DV+KfdMQgHUdtP5D0GTBOjUIESnHSOyKuAjrxQqapkg=;
	b=a4hQgroQ1xLLOhBz1ov2O88PPqlHVvc884n58MgeAD08GQ/ogjU9PGQbBz4vymHM+8Qr
	 G4iCJ6PBgaBITPSiGl1SwAZ0rCArXqG0ls9wnDo48zNo03xu6NQio3AnRx5pY3Hvy728o
	 QNBLyuiZT9AJGI0fiz5t+ZpkXC5NJXr48QGrI79f98f0+FHzXqNIWxVkf4ebFL7EYofAd
	 5Zn9w6ToPKHDbds8ZFFrVQ61IW75k1n+J6wOtGANO19RMcyuyhImMTXzd5bm6j9atwo2X
	 Vi1JGVIVJraklgsv3iCDFh7zrHyLu++txPLdCaATM1yjfTTS7eq3vFCK6Y+FShAi/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuK3FwCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEE7606A31C;
	Sun, 29 Nov 2026 09:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuK3FwCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A861F00896;
	Sun, 29 Nov 2026 09:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795944762;
	bh=DV+KfdMQgHUdtP5D0GTBOjUIESnHSOyKuAjrxQqapkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VuK3FwCuDh3dhWPbVBJKbAkRCu6parBoO7xFo2tMfAAUkVSB6mRq1JiODuUUF1Raj
	 bmQMopWOT/KzJowZud74OEW6AXa3MpDNwuAMYTwAuWCczPQg3Pap2FgQeX9P3K3gHf
	 2OIulnC9h/SngYBVO+aI3pwJqGFnq/aYE3Upe2MqRPLG++4vepTNqhDzGQJuO+bmBq
	 Djrp/91TBPafeP6SdvYtLRLFOkr4NcNTklJXAxcBM7i0cvzpriwq1RHfuoB9i9xmjM
	 hQUBap1hh67RQxu1SX13RhvIdw/PVPT8B4Ycf/elbUZOYCWMZgqVLXM7SyUmYRg9Gz
	 5KD+7gJUQ58EQ==
Message-ID: <sashiko-outbox-239464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261129092810.146043-4-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-4-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:32:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: non-canonical property ordering in
  amlogic,t7-usb.yaml
--

commit c22f49469c6fdecedd4c6b250862d6032d10bc2b
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: usb: add the Amlogic T7 USB controller

This commit adds the Device Tree binding schema for the dual-role USB
controller on the Amlogic T7 SoC.

> diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/=
Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
> new file mode 100644
> index 0000000000000..3eb56fb5fa6c8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
> @@ -0,0 +1,78 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: amlogic,t7-usb
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  resets:
> +    items:
> +      - description: USB block reset, shared by both controllers
> +      - description: controller reset
> +
> +  phys:
> +    minItems: 1
> +    maxItems: 2
> +
> +  phy-names:
> +    minItems: 1
> +    items:
> +      - const: usb2-phy
> +      - const: usb3-phy
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - resets
> +  - power-domains
> +  - phys
> +  - phy-names
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/power/amlogic,t7-pwrc.h>
> +
> +    usb@fde00000 {
> +        compatible =3D "amlogic,t7-usb";
> +        reg =3D <0xfde00000 0x8000>;
> +        interrupts =3D <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
> +        clocks =3D <&clkc_periphs CLKID_SYS_USB>;

[Severity: Low]
This isn't a bug, but the property order across properties, required, and t=
he
example node does not follow the canonical Device Tree sequence (compatible,
reg, clocks, interrupts, power-domains).  In all three sections, clocks
should come before interrupts, and in properties, power-domains should foll=
ow
interrupts rather than coming after phy-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129092810.1460=
43-1-tanure@linux.com?part=3D3
