Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710586;
	b=LmWVGsouFOjhz33r+ST3Y6r8yNjBMyyYiF/54EZnwgjS9wYTZPgRHvH/FOeYMb0Lj4pI
	 AeW21wzmy787xtzIKRH/TVuj7FPJg1XojslYVr/oA0czrDj6xpKF9SXXJyU5DTYesd1dV
	 87ovmrunkc1tR/w/qdZATbKOYbFkQ/IoqxJqEzi3gWpGuDEEb0wBuJmytp6xZNAZpp0gm
	 tbCGIVzX5/KXcknyJ3rbF5hQCWPRK6g2TTatJrYJlLca2rxX0f/u2wVEbh+q9KqLVliy5
	 Rl9vnynJhVO55FXhZtE5I4MO5gkqlToGIw/gRlbjnPiunOQg/zb9qX/MMXLxf77zrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FC0B+UxsFZ7Z99F8XoHbuip5Dznp4WnU5xtwruqE5n0=;
	b=xiYCwmX1Ln1VBGTHQ7FsdnJl5Bx37VRstWWJm/EpoEjTVI/f4QkmqTMWvILX1M/qleWF
	 IiwLyvmLVhB5iIg+z1L3Mi7Zvwr4W5dj3rYLnuYqTS8BQmNeJTuqxQqHSjDmGF98XOP7d
	 49Y36wusWo9B3zFt/rSzIMiPLwfKrIf/qTLmNgOy9Pe5w0ModCN0vijBgcCmGRxyxg+nV
	 FfzjYuAHQwrNn4ztInQ6WWgKFgVkh3CtOrGBCUj2p20ZuXhSgmQW4UiliTNhx6Qiye+lN
	 dYmp0SXIDpv6p/gFZBWUwiIr61Eo9ivW9TYa9JGlm2PvqzmgN0dtce3uiEhLkxaa+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/PPgq0O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AEF606A334;
	Tue,  8 Dec 2026 06:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/PPgq0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E571F0092B;
	Tue,  8 Dec 2026 06:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710585;
	bh=FC0B+UxsFZ7Z99F8XoHbuip5Dznp4WnU5xtwruqE5n0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P/PPgq0OjLLla+fJlPALPsh+yBb0eOXxb0VHxvjADIKkmobMq7lpjuVzlg4VS4mTj
	 +mVbKCcKFTmftfSbKHMPTbbM5/Lsxt5JNE5aotnsDtlJXe+pwk08iwnqvuishxcKay
	 HYRijRn4x57Ocl5xkKj2uceARwb5O0RdGfHa2KXR0IMDQorcHnpu875h29dBarnPsr
	 V+zYqcjj5TAboIioy7oaVw3G+qEzRTeqBh5cZyABzZU28m9ipHSSsSsHsksfAPS1Vu
	 oYYUMEPmLwxYCsmZ8gRyxuaJytQo0k/ZPbwmRR+vikeU4JmH4vMqSxQCnSVXopzQjf
	 f6D3XiOcdVtFw==
Message-ID: <sashiko-outbox-255863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minda Chen" <minda.chen@starfivetech.com>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208060048.53286-2-minda.chen@starfivetech.com>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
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
Date: Tue, 08 Dec 2026 06:16:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: adapter then-block omits required dr_mode
--

commit 66bc4fb07fe53eebab5483d261aaa4362ebd5024
Author: Minda Chen <minda.chen@starfivetech.com>

dt-bindings: usb: starfive,jhb100-dwc3: Add adapter register region

This commit adds an optional second register region and reg-names for the
PHY adapter on JHB100 device-only DWC3 controllers, and restricts dr_mode
to peripheral when the adapter region is present.

> diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.y=
aml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> index fbabe99e9d5cb..d9c492271271b 100644
> --- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> @@ -10,17 +10,40 @@ maintainers:

[ ... ]

>  allOf:
>    - $ref: snps,dwc3-common.yaml#
> +  - if:
> +      required:
> +        - reg-names
> +      properties:
> +        reg-names:
> +          contains:
> +            const: adapter
> +    then:
> +      properties:
> +        dr_mode:
> +          const: peripheral

[Severity: Low]
Should this then block also list dr_mode under required?

Since dr_mode is not required at the top level, a properties constraint
alone lets an adapter node omit it.  Without dr_mode, snps,dwc3-common.yaml
falls back to usb-xhci.yaml# instead of usb.yaml#, and dwc3_get_dr_mode()
defaults the controller to USB_DR_MODE_OTG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208060048.5328=
6-1-minda.chen@starfivetech.com?part=3D1
