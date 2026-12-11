Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006534;
	b=ukTaTJecgBcBQXZx7V7Hrp5QwN6QlCzP+1Rr3OdMNdlv6pLE3TA6ijfhjjPcmBVfZHzO
	 shUTbRYhVWfs9SfGUJlORkz/3MMpOfJsMy6DSszdKzHn7ErPLrWm9hUa55ahN4NdLPEhx
	 ph2G+AMo+G3PUF15olhVLGxZ6eUD4F+cgl5773ddNmLgeXm75mIqV27zQ1FnPETO2mZ07
	 Dgc3fdWIiFdLkdOVyD6qsKqTc2Nn4gK1MVG7OxMKhz6tBFwVkQ5Zh8oo4/nzRp2REU82A
	 hknufOuGOo3fAhkgSPVjSdSZYk6plUMC33XUj3XyN+bhTecHPBBckkuqbuwjnMWV7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIDDdVEwY3+MyHVHGMtrFa+0kjTYcQBtKkSdRHunpFw=;
	b=YoYLUDRHPD8d9vKHJxAo0wEyAga1cE43SBWZAkHqMGZb7h260r7An5qbLIa6X632+Yzl
	 BR4uxRByxvdYvYNvrU2LNCIlswwgB4urWQwDJaGioV+XXRxKfSciQbfuFQbP5ehM24hMj
	 Fs/Y+xoBN2y09Aqd9HGQWoA9EEUXs5k87Btd+hmTqjyrjonBGPVX7WRkStWzY2MBUEGDo
	 ESwTHYdVtnjqbJ+w5niU4UuiQB3T8YEyek/zAW582so+Hfxt4X4dtLPp4Kw29PoLTlVu2
	 WIEmWNqXtI+r7P1bbbmTpB2merHm9+niZ5hhrGAU3lL6bFokyVFHeITpV0DAnxNJm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqbKHOBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F41606A336
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqbKHOBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC031F01563;
	Fri, 11 Dec 2026 16:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006533;
	bh=FIDDdVEwY3+MyHVHGMtrFa+0kjTYcQBtKkSdRHunpFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CqbKHOBTtBQ2HQ4vDwT+SmdyJPawzBaV5oioPRRbmK9ntMxUm/YhJ6OY1/3AF/PUn
	 JHjq1aAlp8N9bdmepryO3KudJJdD2Y+m2Lf5IUv9wkRmNHqJn6Bg1caNy48GGbD+wf
	 GnrKdJleZThSJhVbe8h5xasTOsQ4ZIYSS4KyIyIDlZYJM2X8XwYXrTWyIKtdY8etcL
	 Yz2u+O1YBaYFkms5Ajo9jZpfUHLsyiK7eP6XHQ40BQPDd8vqpuG+QWtVgDuzdf0IOo
	 DGcd5u3PHbMxSy1anELJ7ypFpYWcmrhmzRUj9Om4JuX1BLN0zm9Zp6T30gf4ldDBAV
	 yr9+CEc5K0tWA==
Message-ID: <sashiko-outbox-263953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] usb: early: xhci-dbc: Handle out of bounds
 xhci-xdbc capability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211160854.1094953-9-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
 <20261211160854.1094953-9-mathias.nyman@linux.intel.com>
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
Date: Fri, 11 Dec 2026 16:28:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: early: xhci-dbc: stale no_mapped_legacy_cap skips BIOS
  handoff
--

commit ac9600ebc7926b12cf17464cf007af2f389ac86b
Author: Umang Jain <uajain@igalia.com>

usb: early: xhci-dbc: Handle out of bounds xhci-xdbc capability

This commit updates xdbc_map_pci_mmio() to map up to the fixmap size
when an xHCI PCIe BAR exceeds NR_FIX_BTMAPS, verifying that the Debug
and USB3 Protocol capabilities fit within the mapping while treating the
Legacy capability as optional.  It also tracks the mapped size in
xdbc.xhci_mapped_length until xdbc_init() remaps the full BAR.

> diff --git a/drivers/usb/early/xhci-dbc.c b/drivers/usb/early/xhci-dbc.c
> index 955c73bd601f4..8d3d93812d237 100644
> --- a/drivers/usb/early/xhci-dbc.c
> +++ b/drivers/usb/early/xhci-dbc.c

[ ... ]

> @@ -86,7 +97,62 @@ static void __iomem * __init xdbc_map_pci_mmio(u32 bus=
, u32 dev, u32 func)
> =20
>  	xdbc.xhci_start =3D val64;
>  	xdbc.xhci_length =3D sz64;
> -	base =3D early_ioremap(val64, sz64);
> +
> +	fixmap_size =3D NR_FIX_BTMAPS << PAGE_SHIFT;
> +	if (sz64 <=3D fixmap_size) {
> +		xdbc.xhci_mapped_length =3D sz64;
> +		return early_ioremap(val64, sz64);
> +	}
> +
> +	xdbc.no_mapped_legacy_cap =3D 1;

[Severity: Low]
Can xdbc.no_mapped_legacy_cap stay stale across multiple xdbc probe
attempts?

setup_early_printk() calls early_xdbc_parse_parameter() for each xdbc
token on the command line (for example earlyprintk=3Dxdbc0,xdbc1).  If the
first controller has sz64 > fixmap_size and fails to probe without a
mapped Legacy capability, xdbc.no_mapped_legacy_cap remains 1.

When a subsequent controller fits within fixmap_size, the early return
above leaves xdbc.no_mapped_legacy_cap set.  xdbc_bios_handoff() then
skips BIOS handoff and SMI disablement for the active controller even
though its full BAR is mapped.

Clearing xdbc.no_mapped_legacy_cap before the sz64 <=3D fixmap_size check
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211160854.1094=
953-1-mathias.nyman@linux.intel.com?part=3D8
