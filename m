Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803534;
	b=giV1WqVThrxHp3N5TtLruCAMDyUzyEvu5smY+xXRKGpV3YgYBldfD8LroJjGDTrsua2E
	 Vor34bE/ywu3Ry9VA0pCozjUTBckIK2nIAM4nCiYQX/eovHQk3qFJ/nj8CZ/nWCke2WNb
	 yBxZJxND3dZ3eS2k0/Jl1d+qhAHGoJHMXFtNx8qPnQPzBt3zwtEsX2IwQU/QSmDuyn6Mk
	 2PNWVapOZp8i1Kozmj6t1IRYixCB09AdL2x2kEtEKbRuXQqu1T30WnruAlHHlMGteKucn
	 u0fXx+QTufOHtFkBeLZu/vAqtBn0B794AA3jCFQ3DcMHAsXZnpn4Nq0PiC0TJNngsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P7gLNOJm2fwY4Jm93UL6a5fWDrREgpaWkW/ohIoCmdg=;
	b=5i2H/bGu8eizgHKBp6ijYquUrJ8RR7VwPUCxVMABrtRk+ISBqR30de4BrvhKKAUyzfXE
	 hvC3ObPypEGSFnTIh5NlQ0bnCdYpZP3Xysce74kAG2Dl8enp+0yb8dm4yEONmuoJuHYYE
	 +cO6AwjRW8BbYbefm0oSI9ay6nYKzCKmioTZvB7MltCB5WtRfQGbhVQaoz2ykxPPJ75Yb
	 2oxP01mrLRAiz/hMYbgGU0Haynd4CCRSn9stkYW5evaOt8AD3/V/uCG25l34epha7t1Rx
	 FXhY0bHKB1Rk1Jrg6f7wiwMbrzQfK2NSy8Q5yFKiYS4tlth/lu6poWSVxqlgrX1xtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6H+0H0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B7E606A31D;
	Wed,  9 Dec 2026 08:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6H+0H0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FE81F00A06;
	Wed,  9 Dec 2026 08:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803534;
	bh=P7gLNOJm2fwY4Jm93UL6a5fWDrREgpaWkW/ohIoCmdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T6H+0H0kDO/O/S1q2XPU0Er5l9f/LCNsjriIs6W0DW7XSPXfnkvv9zefd4cF6q2dg
	 nx3lSUjmQyPnQsxWQv9Vu7hdfx+qfs6PXYPrL+X0tqAmHkgWAixlge38NZLAZUXmnn
	 c4C+K8uOjfw14IFlLA8/hATA4xn0t/VN+HpQLJCcYjdt5wHCH3DOybsnbBUTS/0T//
	 oDg7KywzJTvX7tn2gwAgOIzJJXREToN+I+CYjzmdXjEHv2X6/IdXTr/uQQKg7SS5de
	 FdIGtlfkynuDMwwWNEJkPN+nOMWk5XQ0ZXnDKxDpWv607su4Ec2f2f7m4C4P4xVDh4
	 Gs+pYXXPTljUA==
Date: Wed, 9 Dec 2026 09:05:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Minda Chen <minda.chen@starfivetech.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Rob Herring <robh+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Message-ID: <20261209-sceptical-nano-mink-25ade0@quoll>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208060048.53286-2-minda.chen@starfivetech.com>

On Tue, Dec 08, 2026 at 02:00:46PM +0800, Minda Chen wrote:
> Besides the DRD controllers, the JHB100 BMC SoC has DWC3 device-only
> controllers which are not connected to a USB PHY. Each of them is
> connected through a PHY adapter to a port of an xHCI controller that
> is exported to the server host over PCIe. The adapter has its own
> register region that software has to program.
> 
> Describe the adapter register region as an optional second "reg"
> entry and add "reg-names". The DRD controllers keep a single
> register region.
> 
> The adapter is only present on the device-only controllers, so
> restrict dr_mode to "peripheral" when the adapter region is described.
> 
> Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
> ---
>  .../bindings/usb/starfive,jhb100-dwc3.yaml    | 27 +++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> index fbabe99e9d5c..d9c492271271 100644
> --- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
> @@ -10,17 +10,40 @@ maintainers:
>    - Minda Chen <minda.chen@starfivetech.com>
>  
>  description:
> -  The USB DRD controller on JHB100 BMC SoC.
> +  The USB DRD controllers and the USB device-only controllers on the
> +  JHB100 BMC SoC. The device-only controllers are not connected to a USB
> +  PHY. Each one is connected through a PHY adapter to an xHCI port that
> +  is exported to the server host.
>  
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

Entire allOf should be placed at the bottom, before
unevaluated/additionalProps.

OTOH, why does this device have different IO space depending what is
plugged on the board?

Best regards,
Krzysztof

