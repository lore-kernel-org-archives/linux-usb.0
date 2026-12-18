Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605008;
	b=OVIYi7a5YdNs4IGbw8iLk2zdD3ZkNulgAa1YMvWgtIz/8ytJHGudqKbEV5//MvmrOon5
	 abFdHzm/oCOWUh7txQGtmFGW1xQQuEgmE7ZQUb47gjvcntoy+XgR6oQZwEPgc+Qep57Fz
	 JyPKd+GzY+I6FzOYSpvqrr4tcO3/gkocf8FpH2QZAjpLi+cUG3m0QIyJQK0sNy5X1UPJn
	 BB7TIq1mtC8ZZG42lEV+KEJtPh53ymuVnRdUX8HoqT7Q0TO38UHfKVRg5/6Xdd6pS8deU
	 13CnhlDFd3h9/3dJ+0coJ5EfnwT8NE7J6vuV420rS8G+zHPj4Sof+GCytdyLqyMxWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdXPrrIlkMsGNAdfG8w55rIdmErjiEKrrLIVdjZDIJY=;
	b=MW+OMteeQoQY8Dyw+vnhtjivOhiSnT7B5BO0la6633+itOEVjwAhCuzpXip1lGlegwXo
	 XQvEAOxyD2JPCeTM6P8P1sHl20nnyD7hOkp/t0+9hO3sGkA1UzAB9fTAu0ciUf4nU+kgN
	 Sy9z60UxRY5lu9e+3pFJ2GoK7can1t/E0sWniLOyR0iPbMkc1ooKBOD1kpsHeQhO7TA8H
	 4tRGWFONi8mRu73LYFCYBKaIwwJa4hPUrwUlAaQG3286Y29zvPaVC7TTZ4yRmlYbMDlBD
	 4HqXrlu6LbjSlEkusSDbZosOAsxrA+Mzr/s75I3rfX3XcHJLn8eY8XVYGnjAQycqiWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZjKHIuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82AC606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZjKHIuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424B31F000DB;
	Fri, 18 Dec 2026 14:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605008;
	bh=sdXPrrIlkMsGNAdfG8w55rIdmErjiEKrrLIVdjZDIJY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OZjKHIuNzw69Uix/C+XxMkD4wk+gU7DWmy13lGY/LcoyCZd9+XRFW+3SjvAt0+5j8
	 ODxw1CDEprvNpnhXPgxNPkNf3x76KW7U/AOT8FaTx0bMim7WQE7mb86DEsyuTEOB01
	 AM8Qem3T9xRoio3qvU5jJQta2/G2uRGumbBTp3NUwXNjaRfeBuC32mXfpOFxryf4xz
	 r/au2xm99q+H2A7RZITj8pLMV/MgHUF1uFwbacM0OdVNMR3WL1Vj/1yDNyP0Ijb9Ew
	 aq8h+D+VqQLYq99lnw7C51DykN9H5VEqUiQBFSozJCZzGo8Hxo2N4Oipx556KZOcJZ
	 pLxI2GIz7GwoQ==
Message-ID: <sashiko-outbox-277954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] xhci: sideband: reserve and track sideband endpoint
 use with resource IDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261218142122.512612-5-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
 <20261218142122.512612-5-mathias.nyman@linux.intel.com>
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
Date: Fri, 18 Dec 2026 14:43:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xhci: xhci_sideband_free_resource_id() overwrites -EINVAL with
  -ENODEV
- [Low] xhci: sideband: data race on sideband_res_ids.lim.max
--

commit 0112bba83d07a26d5a5e260fb69c764918d658df
Author: Mathias Nyman <mathias.nyman@linux.intel.com>

xhci: sideband: reserve and track sideband endpoint use with resource IDs

This commit tracks xHCI audio sideband endpoint resource IDs in a per-host
xarray, queries the controller's resource count via Get Extended Property,
and adds xhci_sideband_alloc_resource_id() and
xhci_sideband_free_resource_id() to the sideband API.

> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sid=
eband.c
> index 8c45729f1ba6d..fac6296092695 100644
> --- a/drivers/usb/host/xhci-sideband.c
> +++ b/drivers/usb/host/xhci-sideband.c

[ ... ]

> @@ -242,6 +369,140 @@ __xhci_sideband_remove_interrupter(struct xhci_side=
band *sb)
> =20
>  /* sideband api functions */
> =20

[ ... ]

> +int
> +xhci_sideband_alloc_resource_id(struct xhci_sideband *sb,
> +				struct usb_host_endpoint *host_ep,
> +				unsigned int min, unsigned int max)
> +{
> +	struct xhci_sideband_res_ids *res;
> +	unsigned int ep_index;
> +	unsigned int res_id;
> +	struct xa_limit lim;
> +	int ret;
> +
> +	if (!sideband_endpoint_belongs(sb, host_ep))
> +		return -EINVAL;
> +
> +	guard(mutex)(&sb->mutex);
> +
> +	if (sb->type !=3D XHCI_SIDEBAND_AUDIO)
> +		return -EINVAL;
> +
> +	ep_index =3D xhci_get_endpoint_index(&host_ep->desc);
> +	res =3D &sb->xhci->sideband_res_ids;
> +	lim =3D res->lim;

[Severity: Low]
Can this plain struct copy race with sideband_host_supports_type()?

xhci_sideband_register() calls sideband_host_supports_type() without a
host-level lock, so two audio devices registering concurrently while
sideband_res_ids.lim.max is still 0 can both miss the READ_ONCE()
fastpath:

CPU0 (device 1)                     CPU1 (device 2)
xhci_sideband_register()            xhci_sideband_register()
  sideband_host_supports_type()       sideband_host_supports_type()
    READ_ONCE(...lim.max) =3D=3D 0          READ_ONCE(...lim.max) =3D=3D 0
    sideband_get_resource_count()       sideband_get_resource_count()
    WRITE_ONCE(...lim.max, count)
xhci_sideband_alloc_resource_id()
  guard(mutex)(&sb1->mutex)
  lim =3D res->lim;                       WRITE_ONCE(...lim.max, count)
                                          <-- data race

Because xhci_sideband_alloc_resource_id() only holds the per-device
sb->mutex, the unmarked read of res->lim.max races with the concurrent
WRITE_ONCE() from the second device, forming a KCSAN data race.  Reading
res->lim.max with READ_ONCE() (or serializing the one-time limit
initialization with a host-level lock) would avoid it.

[ ... ]

> +int
> +xhci_sideband_free_resource_id(struct xhci_sideband *sb,
> +			       unsigned int res_id)
> +{
> +	struct xhci_sideband_res_ids *res;
> +	int ep_index;
> +
> +	if (!sb)
> +		return -EINVAL;
> +
> +	res =3D &sb->xhci->sideband_res_ids;
> +
> +	guard(mutex)(&sb->mutex);
> +
> +	ep_index =3D sideband_res_id_to_ep_index(sb, res_id);
> +	if (ep_index < 0)
> +		return -ENODEV;

[Severity: Low]
Should this return ep_index instead of hardcoding -ENODEV?

sideband_res_id_to_ep_index() returns -EINVAL when res_id is 0 and
-ENODEV when no endpoint owns res_id, so returning -ENODEV here
unconditionally discards the -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142122.5126=
12-1-mathias.nyman@linux.intel.com?part=3D4
