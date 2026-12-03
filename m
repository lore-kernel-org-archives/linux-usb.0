Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355400;
	b=dE0DnOHpWm1OHYjgIkLvRpXe72SoWgl53HkerN/kEsW4+ChSxlkzorkCBfB+z51b4AVw
	 wu2/2dV+kXp/LT2hrY5BQv7iMKU0qSqJdY0VOIoZecLgTcFHnkVMhEWuAcdlU7YnhK7ih
	 NyVcAEijXYCrc+cGFEr09z0SmOKHf8DkEvIXHsCYp4Oe0jip1m9mZdqGIocrANOKcSMjY
	 W70kH/mQjSYQVGImslF0K7x5ljiBGrYaWFT+VR9SEBIebW41op12Tf2UA7TFoVGFhxnP9
	 d7BW/t1tyXSYlO5YDkMA+wgvOqtOpDjFqkM0SP50iOqLlxcCryvleOCfyoX+ugg/NHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355400;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dra5CaSH66qFR/6IcA+kXUbmrpWu5kYKbeHlu+RR2m0=;
	b=YQyISQwXUvVWi/Xa6sGRo/v3nbfkHVejkvqQwUDC+KEoCV8rRZRyhVylKdCvmxbrQBnx
	 0SuQZWhWFXQfJvQozIU8RpJO2F5LMlWVFtAkGGWe9kCF+dAtuzcQJE6EpdicqiIvsqBb2
	 /UsBWu0/CRSpadDiW++50cuCXH8M0Ov2Pqg9D77HoVR4CuN0Y2646u1zK0Fs2gn90sVBh
	 tKzhPsBE0UFQM8TysgmJYxvSBviACAKSO3sxEsIS6y502XeVXAjxMioqs8s40Em3HG3si
	 8kye2oedNxpslyoR1A4gUJTmwSln8gF/e0/0D/iC78mize/l5T2IlOxZHW6akliAGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhLwBHeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC670606A32D;
	Fri,  4 Dec 2026 03:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhLwBHeT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68411F000C2;
	Fri,  4 Dec 2026 03:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796355400;
	bh=dra5CaSH66qFR/6IcA+kXUbmrpWu5kYKbeHlu+RR2m0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KhLwBHeT5B7guLoBUuHc5RNVAiQT1tUoixARdt+aqU5x3CPUJy0i8SX9K1D9OAdsN
	 K0/8w/2puQ+ajJmsME7bx6ldZuZatJjCa+BHQiuqepJZFpLJLuTT1tSW08N6U9zMDH
	 yC2aeV1W9hxCuw+WaaDkHEV0A+3SlhZufJZRSjJE=
Date: Thu, 3 Dec 2026 22:36:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Amber Kao <ite_pd@ite.com.tw>
Cc: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
	Yaode Fang <Yaode.Fang@ite.com.tw>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: usb: ite,it8851: Add IT527x and
 IT885x series support
Message-ID: <2026120343-despair-undercut-6eaf@gregkh>
References: <20260924-ucsi-itepd-it527x-v3-0-a7392aa087f5@ite.com.tw>
 <20260924-ucsi-itepd-it527x-v3-1-a7392aa087f5@ite.com.tw>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260924-ucsi-itepd-it527x-v3-1-a7392aa087f5@ite.com.tw>

On Thu, Sep 24, 2026 at 05:56:36PM +0800, Amber Kao wrote:
> Add compatible strings for the ITE IT527x series and for the IT8855,
> IT8856 and IT8857. All parts run the same UCSI firmware codebase as the
> IT8851 and are software compatible with it, so they are described as
> fallbacks to "ite,it8851".
> 
> The IT8853, IT8856, IT8857, IT5272 and IT5274 drive two Type-C
> connectors, the other variants drive one.
> 
> Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../devicetree/bindings/usb/ite,it8851.yaml        | 34 +++++++++++++++++-----
>  1 file changed, 27 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/ite,it8851.yaml b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> index defd431aba97..fccdc1504a5b 100644
> --- a/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> +++ b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> @@ -4,22 +4,37 @@
>  $id: http://devicetree.org/schemas/usb/ite,it8851.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>  
> -title: ITE IT8851/IT8853 USB Type-C Power Delivery Controller
> +title: ITE USB Type-C Power Delivery Controllers
>  
>  maintainers:
>    - Jeson Yang <jeson.yang@ite.com.tw>
>    - Amber Kao <amber.kao@ite.com.tw>
> -description:
> -  The ITE IT8851 is an I2C-based USB Type-C Power Delivery (PD) controller
> -  supporting one Type-C port.
> -  The IT8853 is the two-port variant sharing the same programming interface.
> +
> +description: |
> +  ITE IT885x and IT527x I2C-based USB Type-C Power Delivery controllers.
> +  The later parts are software compatible with the IT8851 and use it as a
> +  fallback.
> +
> +  The IT885x family covers the IT8851, IT8853, IT8855, IT8856 and IT8857.
> +  The IT527x family covers the IT5271, IT5272, IT5273 and IT5274.
> +
> +  The IT8853, IT8856, IT8857, IT5272 and IT5274 drive two Type-C
> +  connectors, the other variants drive one.
>  
>  properties:
>    compatible:
>      oneOf:
>        - const: ite,it8851
>        - items:
> -          - const: ite,it8853
> +          - enum:
> +              - ite,it5271
> +              - ite,it5272
> +              - ite,it5273
> +              - ite,it5274
> +              - ite,it8853
> +              - ite,it8855
> +              - ite,it8856
> +              - ite,it8857
>            - const: ite,it8851
>  
>    reg:
> @@ -63,7 +78,12 @@ allOf:
>          properties:
>            compatible:
>              contains:
> -              const: ite,it8853
> +              enum:
> +                - ite,it5272
> +                - ite,it5274
> +                - ite,it8853
> +                - ite,it8856
> +                - ite,it8857
>      then:
>        properties:
>          connector@1: false
> 
> -- 
> 2.53.0
> 
> 

No longer applies to my usb-testing branch.  Can you rebase and resend?

thanks,

greg k-h
