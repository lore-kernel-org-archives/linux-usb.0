Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710522;
	b=MQ32XvGX4Qcv5lU1BbxHxQ8nVVULtn5fKNd58SzC0moFY3K5fb2NQ3CldplidHhsvWCc
	 uBg9kA68nAH3LOR6+HldBVRBao1BoLj4UKxFYv65RyA82M4Q7AjOnx8HFnKChvtbP7MCx
	 tB96ucX3U+1GLQrJYFPshY1mBqAEjTcM+t1NOjZ3B0TWn4OuU56GPa9dFOekPaX/7zs80
	 ZpsmyXTRgOvabyUY/To8vnpPDLPgdOcNamJ4KBgUbTPHLrG9PxgCgBjsT/6v9RrpegfhL
	 j4voCmWQ4Lv7NAwzH62UHHmidNh0cjfTyDBRHEJqxmCvHSv8lZQ5qM4vwIr5WKf0f3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=crRUL24QrEGD6UFjKgJZ61VkU/Bmk8+J7P3BH2Caags=;
	b=cfPCXOE/uhPm6EwOeGl6bi/yEnYu43qxMvyMQW6wY9egXF87iyvQvrgpSiORjbMcxV9D
	 N7MgvjZsIwvKemALczKfBt38MnhNQ5k6jg9yyMU2w8jD80nTR/QbMmmKqOR0VOOR5T/25
	 7j928H2H3sQ5ZoIWxWV5wDroHyXLie7DJSmJvNArIyPuws2P2MrXNid549DpLvekO6f3E
	 CzpAejAmjCFm4kfhwiOrhBWXN/vY4F7Dp8eU/WMd3lIa2R6BoFHMv0ah8nOFZSTJdx3il
	 HkWQJndQBEbFtkuSbZmlJLAkN7mlUn78klIpSbJfIFqvjKuzWAi/SO2pxB2Fmuno3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXjRe5g9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A0606A31D;
	Tue,  8 Dec 2026 06:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXjRe5g9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD3B1F0092B;
	Tue,  8 Dec 2026 06:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710522;
	bh=crRUL24QrEGD6UFjKgJZ61VkU/Bmk8+J7P3BH2Caags=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XXjRe5g9SIbFKI/5BXVTZhREBNRCnri+Z4Wi2YBBuxYWkcLJDNjwPS7c+pqoRuo6+
	 Xu0LQKiZqq+9fM626fnPz6DDjNGGBD2GKsHp70h7Hzo0JdCxexw7D3s8yw/Mj4Fded
	 y3nJSc5RBE5WyDmP88BId2rnk4ZFCD/oDfvTMTnDv7OSefb4/9EwGZEqeM0K4sLDQj
	 s0KFp34Xlt7HoiRpp0RxDPj/EIe48QBHzUIslaHTx+GbspIMO0HVMJMEd5NxFlTOpL
	 euDtsayBGWzMfi2MEGVSqx7mgnu8z/EFjA6tCjQBfs5uPCqUIoJ64FAyKu2bM22Yn0
	 L6ImHpd0q6ILA==
Message-ID: <sashiko-outbox-255862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 clock number limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minda Chen" <minda.chen@starfivetech.com>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208060048.53286-3-minda.chen@starfivetech.com>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-3-minda.chen@starfivetech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:15:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: usb: starfive,jhb100-dwc3: missing reg count limits
  in allOf
- [Low] dt-bindings: usb: starfive,jhb100-dwc3: missing required dr_mode
  for adapter
--

commit 386573dd27ef5a4d94d9906b6444332cbadd6f7f
Author: Minda Chen <minda.chen@starfivetech.com>

dt-bindings: usb: starfive,jhb100-dwc3: Add clock number limit

This commit restricts JHB100 device-only controllers with the adapter region
to two clocks while keeping three clocks required for DRD controllers, and
adds a device-only example.

> diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.y=
aml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> index d9c492271271b..1761fcdba1325 100644
> --- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> @@ -26,8 +26,18 @@ allOf:
>              const: adapter
>      then:
>        properties:
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          maxItems: 2
>          dr_mode:
>            const: peripheral

[Severity: Low]
Should dr_mode also be listed under required in the then branch?

Without required, a device-only node with reg-names containing "adapter"
can omit dr_mode and still pass validation.  snps,dwc3-common.yaml then
validates it against usb-xhci.yaml# instead of usb.yaml#, and
dwc3_get_dr_mode() defaults to USB_DR_MODE_OTG rather than peripheral.

> +    else:
> +      properties:
> +        clocks:
> +          minItems: 3
> +        clock-names:
> +          minItems: 3

[Severity: Low]
Do the then and else branches also need reg count limits?

Top-level reg allows one or two entries while reg-names is optional, so
reg length is not tied to the adapter/DRD split.  A node with two reg
entries and no reg-names falls into the else branch and passes with three
clocks despite describing the adapter region.

Adding reg: minItems: 2 under then and reg: maxItems: 1 under else would
keep reg aligned with the two variants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208060048.5328=
6-1-minda.chen@starfivetech.com?part=3D2
