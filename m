Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739121;
	b=AJaHRU9N6Fc9DxwjVAYaMBCp5gB1zHplvfwTBFzFhIEXKBNbAoYuc21m22UiIq7BVAoM
	 TVEJf6Dd8u105MOqOqjauqHn+uWU7UFLpebxK9hZbjG5gfovwUozcdMkxbYCgqVUErzaF
	 pAYYyESpg0PuclFzA5ZNpbk04BdcYW5ac0o7BdFyAncvfndf5ao6yrthTzX7crNCxx8So
	 ocmy2pc7vmUmNB1rxNiYsesnXI3dgm82GGm4I9YZbE/pXjvK0qY9Obb2cfuqhcvY879qZ
	 qffAooBF1w7C97YkHolcFWA1iaKMoqt8Rv11lgfQusxC9xAzk6+Ei/3ASaS5oFCw8EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xe1tOR/bOJecSxX9l1I9aG2BZfDI3sxaeQdhMrBWMZw=;
	b=Nw8gDjmtmMpX0//vu1kYsSdX9io+ROChDt+3tWZg+EaOPjw9kvylL72a9rSblAoZjpel
	 d0gyjgzIY+B8WaN0QqR/taXJQlwCXSFfx8wIWJ+cH8DpgXOccWsz0aZ8RdPRCDM4nlfGK
	 lZ5RvhxFoHHBfjbBNZBPcxRdSoZlryh+deLSnaL4EXUN7uWXJa9xmzGgpc70yHNg+FuTB
	 kSwocdT2n0g+RejRouEX9m/k7SXSIETta8PJkN4AiXxSw0lZIy5XNSOCpBz84++DVWEpo
	 6c+TZoSD7zi5qd+ZbF2N87akV/5H8pzLZFbz5ozv6KMSlClwYAv9lQlaJkZx138hAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOyS086Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A26E606A689;
	Tue,  8 Dec 2026 14:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOyS086Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752B51F00936;
	Tue,  8 Dec 2026 14:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739120;
	bh=xe1tOR/bOJecSxX9l1I9aG2BZfDI3sxaeQdhMrBWMZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOyS086QtbRKbyEynzvdM1DQKwjsT0ZxtU8mtCFJcaHc8SyRkAq4nPZJqrPETYOKc
	 sW3WkXQ5AcjQXpnEQYyO7GUPi+rrc7ailsdChlsuQXtXhG8lISYsfITb1Uid6iMq/6
	 9ebNltSYGANuI+XtDsV7gI1m6JFBN/+LBs1eBvvWlEZEwbPXDHdS6xa/UVc4L8JfGx
	 RBLMDEL6O6PTuDcXyiXg4H5wNa8iIg9zcv1KkjqwWo1JBnyviNA1Wv+D+wj5vv8ZtE
	 viuP+6OXDqBoDfxRTN5jGMTHDCD6lF8ZLHTImt5m+hgg16sZtTppPDn6220fhPvnt2
	 EjzPG8c3q7fJw==
Message-ID: <sashiko-outbox-256713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/11] dt-bindings: usb: Add Tegra238 XUSB host
 controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-tegra-usb-v3-2-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
 <20261208-tegra-usb-v3-2-64bea49895d1@nvidia.com>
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
Date: Tue, 08 Dec 2026 14:12:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: tegra234-xusb: missing Tegra238 PMC wake IDs and
  port count update
--

commit b2862e618308b5bd0d2f81bfab6bf448437aa0f8
Author: Jon Hunter <jonathanh@nvidia.com>

dt-bindings: usb: Add Tegra238 XUSB host controller support

This commit adds the nvidia,tegra238-xusb compatible string to the
Tegra234 XUSB binding, restricts Tegra238 to 8 interrupts and 6 PHYs,
and requires host and SuperSpeed resets in place of power domains.

> diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.y=
aml b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
> index 4e4d7fc352f15..e07937f870000 100644
> --- a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
> +++ b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml

[ ... ]

> @@ -162,11 +173,44 @@ required:
>    - nvidia,xusb-padctl
>    - phys
>    - phy-names
> -  - power-domains
> -  - power-domain-names
> =20
>  allOf:
>    - $ref: usb-xhci.yaml
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: nvidia,tegra238-xusb
> +    then:
> +      properties:
> +        interrupts:
> +          maxItems: 8

[Severity: Low]
Should properties.interrupts.description also document the Tegra238 PMC
wake event IDs?

The interrupts description lists per-SoC PMC wake event mappings for
Tegra234 and Tegra264, but omits Tegra238.  In drivers/soc/tegra/pmc.c,
tegra238_wake_events[] defines wake IDs 76-78 for USB3 ports 0-2 and
79-81 for USB2 ports 0-2, which differs from both other SoCs.

Also, the top-level description still states there are four USB 2.0 and
four USB 3.2 Gen1 x1 ports, which does not match Tegra238's three USB2
and three USB3 ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tegra-usb-=
v3-0-64bea49895d1@nvidia.com?part=3D2
