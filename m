Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810480;
	b=JnRohrF4ptxocCNNTTgMVCICjU1Ip4UiyD6AniWgsTkFuZIIqDNnrQV4BbfNTGf2xVTJ
	 HvU7gNc0eO8ASfQLEadTG0qZ2ePsZ2K3bWBCCmC02/Rs2zytmCmciiuhlEbzuaAu2FjZ6
	 JPjQNUcVe0CP5dpGRCkaZCKdqBQGq+iSwCS2NJVVOWUTPSFrqw9Tmpjb7h9qcvIe+DZue
	 /aLMY4BQoVIjWepcG3PCx6OMEpLj9m3Gyzv6zhQJVEIF8ZOFNvZ7eyvf1risg7M/DSpVp
	 id34ycuuRXskBQPBanpK1M0DXYGuglHBZy+Vp7oJSLmSgKQW+WfW2CP6go2GGH0X0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UPxg8w864wArjEbPAqdKNMMiY2Rg6r0gXPRZIUS7j7g=;
	b=LiaPxDZ0IECUfp3mDA/vHYhm8Ae798nOVUc/Apnrj/eYcj26o3NDB6AdF6OlxTyK1FfI
	 sgE1W61rtpxiyR0oX7vlT6JOAbhLPtcaCbAGBuZe94lOEKTAckLAnVW6qKYVKHd0Ovlgl
	 D3W7S6+FCB/n5HNbw6cCNc2ugIj9SFgpsbiJ6KtKtQIns4YUJs3/T/A9yFxSam+dwME9m
	 j7OHru+dLnntYRp4npS0ZFZiokL7Nafrl3DT9dhfhjkFC4G5IjHeVu6BVQbs+ULW4i5gJ
	 L0R1acS3N7pp/JlzeChlaKbYkGL5IFw66Y5Xu0rpYGOHcVT+mI5bu5e13q5M80mloaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUuXmLft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134DD606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUuXmLft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811F81F0092B;
	Wed,  9 Dec 2026 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810479;
	bh=UPxg8w864wArjEbPAqdKNMMiY2Rg6r0gXPRZIUS7j7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUuXmLftwTaaKO7SotOnsUu4yo0j2Ae7pmcJCqkkCRFZQyBwEOGTM7GaCgeYX0LFS
	 1y4f/zkc1J6Jj7j0miP9q57j4C1/Z1uxjPt2/Lwny6y6tdrkDkewOwRpuNGLmtlrhH
	 X01Rb1gBuZQ3Durn/Rpq28/IVCW03ZJcFeBjjB350Hxd/tjH80KSKLv26DiXHCptTs
	 kH9rAt73XHXPJTEWW8CtligZYsuZ1Yj9nl651JzxMuwc2UagwI5zzFYkC73FDlIJ1f
	 hANY4kq6E4/fkqZk8DebKh1ySzcxwL1XYyT61puE0KAj1gEuzLWUQV0yVD0vePm5pK
	 M9RiIqLqgCOjA==
Message-ID: <sashiko-outbox-258454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] usb: musb: fix double put of gadget device on
 setup failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anfernee Cao" <anferneemelokc5@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179680992703.41268.11312580698118089966@gmail.com>
References: <179680992703.41268.11312580698118089966@gmail.com>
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
Date: Wed, 09 Dec 2026 10:01:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: musb: Fixes trailer cites 3301c215a2bb instead of
  5ed01c640027
--

commit cd5f2c73e9a3f34332a57fde535401ee1221bc3b
Author: Anfernee Cao <anferneemelokc5@gmail.com>

> usb: musb: fix double put of gadget device on setup failure
>
> musb_gadget_setup() calls usb_add_gadget_udc() and, when that fails,
> calls device_unregister(&musb->g.dev).  But usb_add_gadget_udc() already
> releases the gadget on failure: usb_add_gadget_udc_release() calls
> usb_put_gadget(), i.e. put_device(&gadget->dev), in its error path.
>
> The device model documents the same rule in the kerneldoc of
> device_register() (drivers/base/core.c):
>
>     NOTE: _Never_ directly free @dev after calling this function, even
>     if it returned an error! Always use put_device() to give up the
>     reference initialized in this function instead.
>
> The extra device_unregister() therefore runs device_del() on a device
> that was never added (or was already deleted) and drops the reference a
> second time, causing a refcount underflow.
>
> Drop the redundant cleanup and just return the error; the UDC core has
> already released the gadget.
>
> This issue was found by manual code inspection.
>
> Fixes: 3301c215a2bb ("USB: UDC: Expand device model API interface")
> Cc: stable@vger.kernel.org # v5.10+
> Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>

[Severity: Low]
Should the Fixes tag point to 5ed01c640027 ("usb: musb: gadget: let
udc-core manage gadget-dev") instead of 3301c215a2bb ("USB: UDC: Expand
device model API interface")?

The UDC-core change only refactored usb_add_gadget_udc_release() while
keeping its existing put_device(&gadget->dev) error cleanup.  The stale
device_unregister(&musb->g.dev) error path in musb_gadget_setup() was left
behind when musb handed gadget device management over to udc-core.

If so, the "# v5.10+" annotation on Cc: stable@vger.kernel.org can also be
dropped so older stable trees are not excluded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179680992703.41268.=
11312580698118089966@gmail.com?part=3D1
