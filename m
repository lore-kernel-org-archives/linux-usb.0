Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084336;
	b=07VJpEvgm83L9+tWOIlqLYqdVTMoGfLx9BqSSKZCKTNdHBvf8pvqv4GGcVQ2gYvb+Bfb
	 2mamG0x5a1rjzkBz8kJmLFRUveEM03yZK7uylnn3gL5jCJk2/yGlUCqwiIXO0EOomGxjo
	 yU6TohCJEbLt1YV2+5OZ22omrsdvdDweUNiSGwEw18Zfz17ISBnHI9mPRPo55Koqjtbc3
	 E8FPgIYawAm0FZzTyZGhR7OIJgJ0Ge7KDO9nsuyfrYVrd6ugfAWHtCf1pfyOfSOeerUNk
	 eeTxPhFhut+vFg2U/sq7fcgGtULscZsfNfvPYI+Phbkuc8gsdOW6P40HXAgU+w23kZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rguh9amc6Q+k7+37FEGPEXR+AxM+BQt4Z752suqTa4Y=;
	b=y+lwuywl0ugMsJgYxrBNQq7u047Vm2K8hdYITCnWadhKspxC540RwNspjAxW6ggbMoGC
	 JJB5C9GEzgDeqpbG4YlJKtvRLYMaBXB2vwPS7CGttrcIFAvA+iTTLMEjZH1PWiOCkqbdU
	 8N2s2M+TOpZDe/vCmw7FHbeCwVeHXc2gyccJ/fSVgTd1cF4HsO5M1hC9FqkOiQrRF+5Ub
	 XbmMBy1zqmvt++NvUO8DnCFdTfgdlgceMNYeiek5d6nIdS8CHo5ORVWUWCCgElXAAhrtc
	 Fo+p09AcG2HPym7flL17gEPlFnwTr3Ajb+cCIYmrX4HayQxYG7nALShcB4sv34d6zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxvbFTow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2E7606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxvbFTow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A6A1F01562;
	Sat, 12 Dec 2026 14:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084336;
	bh=Rguh9amc6Q+k7+37FEGPEXR+AxM+BQt4Z752suqTa4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxvbFTowsnNdzlMJmOqB68hNpyemQ9AAGSgp0tYfg6LkBmNMO4g9Ir/aRjezCLifv
	 BxxZBYMBvfqwhta3RD74r4mu+bcZAO6SWiExXsUvgmHNd1iRRnDJOy+D2iEmqjL35t
	 aVNWiBSYbO893qsq41ZaQdInrSm3ip/SEIkV5A06U5L1gV5QV8LHm3Sl6ZnORfrF56
	 JaAJG9ivPkdA+6BPwm4mpnE3zC36EWs1/YWomoJrt3LERRc1L1zZWw04aMUcvG2AnK
	 P3IbaZ6qEJKoLTyOELYKXFBhfXgXhBt4sQvB27w2EI6rVcMFXUDx+HW+SYp/WMA7VN
	 n5h0pMmi4Xiyg==
Message-ID: <sashiko-outbox-265629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: cdns3: fix NULL deref in cdns_role_stop()
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-b173-v2-v2-1-8739b92c5c62@stu.pku.edu.cn>
References: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b173-v2-v2-1-8739b92c5c62@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 14:05:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: cdns3: dead err_cdns_init_role cleanup path in
  cdns3_plat_probe()
--

commit 6088055433d5366e6c3a89abe7f821c8b84a8cf5
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

usb: cdns3: fix NULL deref in cdns_role_stop() during probe

This commit delays USB role switch registration from cdns_init() to the end
of cdns_core_init_role(), after the role drivers are initialized and the
initial role is started, while adding a role_sw_used flag and a NULL check
in cdns_role_stop().

> diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
> index 0c455a46a8f94..38adfd255afb2 100644
> --- a/drivers/usb/cdns3/core.c
> +++ b/drivers/usb/cdns3/core.c

[ ... ]

> @@ -184,6 +189,26 @@ int cdns_core_init_role(struct cdns *cdns)
>  		goto err;
>  	}
> =20
> +	if (cdns->role_sw_used) {
> +		struct usb_role_switch_desc sw_desc =3D { };
> +		struct usb_role_switch *sw;
> +
> +		sw_desc.set =3D cdns_role_set;
> +		sw_desc.get =3D cdns_role_get;
> +		sw_desc.allow_userspace_control =3D true;
> +		sw_desc.driver_data =3D cdns;
> +		sw_desc.fwnode =3D dev->fwnode;
> +
> +		sw =3D usb_role_switch_register(dev, &sw_desc);
> +		if (IS_ERR(sw)) {
> +			ret =3D PTR_ERR(sw);
> +			dev_warn(dev, "Unable to register Role Switch\n");
> +			goto err;
> +		}
> +
> +		cdns->role_sw =3D sw;
> +	}
> +
>  	dev_dbg(dev, "Cadence USB3 core: probe succeed\n");
> =20
>  	return 0;

[Severity: Low]
Does moving role switch registration to the end of cdns_core_init_role()
leave the err_cdns_init_role cleanup path in cdns3_plat_probe() dead?

Since cdns_init() no longer registers cdns->role_sw and
cdns_core_init_role() now assigns cdns->role_sw only right before
returning 0, cdns->role_sw is always NULL when cdns_core_init_role()
fails:

drivers/usb/cdns3/cdns3-plat.c:cdns3_plat_probe() {
	...
	ret =3D cdns_core_init_role(cdns);
	if (ret)
		goto err_cdns_init_role;
	...
err_cdns_init_role:
	if (cdns->role_sw)
		usb_role_switch_unregister(cdns->role_sw);
err_cdns_init:
	...
}

Jumping directly to err_cdns_init and dropping err_cdns_init_role would
avoid leaving unreachable unwind code that suggests cdns_init() still
owns role switch registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b173-v2-v2=
-1-8739b92c5c62@stu.pku.edu.cn?part=3D1
