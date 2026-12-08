Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738456;
	b=Llp7cgFDCYBHmRJZu1IKqcO/L+Uj95zvosocluutKfN4HnSYr2slHYXNNvYaM0IiT282
	 a03/Np53aZUl+NyEALCK+F0i069/1nrgTOb65Fz3iCH+4mD+HoQWiJ6+tGi6mCZH9NnCW
	 X/KRVepqfYaIYpXi4xi+LMhFHuCmZZYuyw5AQx65i0R4zB6R4nq/gVOsV/cer6BD0k1Lv
	 ucHgINzE/Wy41uxegmwGWfOkgQqGi9VaQqFiiF3egxTkbKKW/n5c+r/Fk6pDCCgH+oDdN
	 5JpFDQGrbuo4pF02vY78k0FLGI6MkPXm9LcAtkpXJhrNNHhZdC2h8xDZoWRurIf4hoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ubzp7ATXVDtIXnCtrueEvXOkwj/XD5FcAFzEnwanmNo=;
	b=BSBmyiMwj6+pq5S1MzrjB2qLKVzk93QTcMRiRlhQ8jQFYqNk0QaEt6sxIRNMWZoCIp1g
	 l50Eg7207XTBIxRSYqw31WyuA8u0FPQjIuEKyDMegN8EYQrgPkKg6EkujFPuGMG6avfGo
	 OqfGZNrbYG/36cse2mldKkAb32QWinsas0WjXF+TIX+jTbZPBwTSt/OqV466yqHCJI1aY
	 ETlq6snEbKpC5ejB3KpZIQ7DMG7DhaVYMP3nzt1ntKoc96Y6z0wbe4mQBCsV2WU6nQ/07
	 tBhYapzo4zRiER7GMLIvnMLHpY1QiWsRvpv8xkmMqWD2eSwLUuLx/izK0Tf8W9XxDqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiRbxB4F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789D9606A335;
	Tue,  8 Dec 2026 14:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiRbxB4F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD58A1F00A04;
	Tue,  8 Dec 2026 14:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738456;
	bh=ubzp7ATXVDtIXnCtrueEvXOkwj/XD5FcAFzEnwanmNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JiRbxB4FcRXRm67sl2ZGJftNaQh1DlfbVqp1f2D+6rqGD9tbdO5bBLvhdYUjxWnz9
	 Q+RP/fNNF2itkcMjM5rtzqSenLmBjoUR547yOH0lwHxRjg9rT21FRS+cBg/KW2oh1U
	 O+LqGv2pGyvxSPZOHX/RuatzGjgW2D7r4mC6OsDj2dcT1aYLaZvcySWWbVQof4HN5X
	 ZR9BU3zXTrgDv7lE1TDWZvggAIOcpXenzOHI6/4KrSo8tDDk2l1F+vyFzsmvsoOyhN
	 LASFRhSMKnU2r4PJAc9nN+TonNH2uUCihtvbEnjXovzRraKg4y7UEzRsl4x2BgALeK
	 GcaSxskfI28qw==
Message-ID: <sashiko-outbox-256700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/11] dt-bindings: usb: tegra234-xusb: Add required
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-tegra-usb-v3-1-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
 <20261208-tegra-usb-v3-1-64bea49895d1@nvidia.com>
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
Date: Tue, 08 Dec 2026 14:00:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: non-canonical property order in tegra234-xusb
  required list
--

commit 88d6a7c202d035e8b1b52b6949b3ca2e3405e5db
Author: Jon Hunter <jonathanh@nvidia.com>

dt-bindings: usb: tegra234-xusb: Add required properties

This commit adds a required property list to the Tegra234 XUSB DT
binding schema for the registers, interrupts, clocks, pad controller,
PHYs, and power domains.

> diff --git a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.y=
aml b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
> index 3f56110be9154..4e4d7fc352f15 100644
> --- a/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
> +++ b/Documentation/devicetree/bindings/usb/nvidia,tegra234-xusb.yaml
> @@ -152,6 +152,19 @@ properties:
> =20
>    dma-coherent: true
> =20
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - nvidia,xusb-padctl
> +  - phys
> +  - phy-names
> +  - power-domains
> +  - power-domain-names

[Severity: Low]
Should this required list follow the canonical DT binding property order?

interrupts is placed before clocks and clock-names, and the vendor
property nvidia,xusb-padctl appears before phys, phy-names,
power-domains, and power-domain-names.

DT binding conventions put clocks and clock-names before interrupts,
power-domains and power-domain-names after interrupts, and vendor
properties last.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tegra-usb-=
v3-0-64bea49895d1@nvidia.com?part=3D1
