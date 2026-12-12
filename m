Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101431;
	b=onEyiVl8CeV9FF00DMCOZJ3KTZ0SjFpHJGSxMdTXX4wmui1LtV4OeX/2BMeu7Ni6CPFs
	 7P2FsovyNDanTVODoSwbzHElbh5FoTzpx3nCClaTxisgJQrTvK2QIjASww82hNqpHrDCS
	 LPQMMBRmLXM1f3gyK2Pj6sFGSxatgBKCaitIxRIngBObVAX/9artfO/TSNca224wNiddi
	 Tv996CgwL8x9X5Huep1q7+fn+bJp/GHQ0pilxnbrHZJb/kjSI8dcnLinTCOh+Q/hOACdr
	 gDIaVTGhDY8Bod6h/bbj8dqE61e1efdgkxSRUsEuon2nJkTFGFNrTIr1Q9SeJYUDZkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OGpEE9SKXHaY+Ih2/1gxSrFW3teLw7t7VUOrO/vzqBM=;
	b=h02ZEkSs7xzfxEk13TYT0g7E0iTLp6bDY6mPVCp6rHrXi8vz2fwf4m4ANdr7Vlkb1w9B
	 UNcsUI76isAdomr80UmLwswRjePgeXRzmVsHBUh+mfWi/VCwkzEAlO9B9emq4XQCG+gy5
	 /VPCalNQFyNPRk+THxE+alNKLzfeo/Dh+ir4QRv3NGTZtPPknaxjpQ7DI2thbOyoxbI5r
	 bMf+HPx9fhy44WqFLmHons4nzux/TIg8Lf6FOUIBoQsSjS9GRAJrxEhFl+uXvKnMgZL4Q
	 6rxyfDuPJ1JDjhUJ55D2qwgGEF8t+Bbt9DTKRHlJm6mewiKp2ZtauHgjIUfkPQQuCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5mkOncv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD2606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5mkOncv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A4C1F00936;
	Sat, 12 Dec 2026 18:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101431;
	bh=OGpEE9SKXHaY+Ih2/1gxSrFW3teLw7t7VUOrO/vzqBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B5mkOncvOvSCXEYQGjr7tNnEbJglBJDZSL5TQ7pq4Si6sJFoQfsbhQycj38bCMQsW
	 OUNYiQFjOVbHgChYMs5rzfhklaG25jdxkcmT+DZhVhcE/oTBV/09tTU3BkIQrlao7e
	 O3moaZ7EW50opcfpd3s3LIW8CfsWbEczN6k3Gg6/RsCZ0eyCk8VT3MuDEClDv3Kr7n
	 ZIEYYTjrn+KKVISylYxrksUtBAl4h0nEtbeeUECvSaiXVY7VGgkeDOLPvbIc+JXeD8
	 YLIsun3YugxxLKnRTn3g5MCShd64cQea7z8cvQTzviVt4nB7MKiasWkzGD7dUuKQ2w
	 Bzakd8ZuvcyMw==
Message-ID: <sashiko-outbox-265923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] usbip: stub_rx: do not use stub_priv after
 dropping the lock in unlink
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179707125195.2941208.3255313071818149587@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
 <179707125195.2941208.3255313071818149587@proton.me>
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
Date: Sat, 12 Dec 2026 18:50:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] usbip: unbounded GFP_ATOMIC alloc under priv_lock in
  stub_recv_cmd_unlink()
--

commit 22aee1af3deb7468b2ea3dc23f5f94240ff3ee53
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: stub_rx: do not use stub_priv after dropping the lock in unlink
>
> stub_recv_cmd_unlink() sets priv->unlinking, drops priv_lock and then
> reads priv->completed_urbs, priv->num_urbs, priv->urbs[] and
> priv->seqnum while it unlinks the URBs. Once unlinking is set,
> stub_complete() frees priv, its urbs[] array and the URBs as soon as
> the URB completes. That can happen on another CPU right after the lock
> is dropped, or from inside usb_unlink_urb(), so the loop reads freed
> memory and can pass a freed URB to usb_unlink_urb().
>
> CMD_UNLINK comes from the usbip client, so the remote side can trigger
> this by unlinking a URB that is about to complete.
>
> Take a reference on every URB that still has to be unlinked while
> priv_lock is held, and use only those references and the PDU after the
> lock is dropped.
>
> Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")

[Severity: High]
This patch is missing a Signed-off-by: trailer under a known identity as
required by Documentation/process/submitting-patches.rst.  A maintainer
cannot supply a DCO sign-off in place of the author without a valid chain,
so the patch cannot be merged as submitted.

> diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
> index 1e9ae578810d9..377c2f83677c5 100644
> --- a/drivers/usb/usbip/stub_rx.c
> +++ b/drivers/usb/usbip/stub_rx.c
> @@ -213,9 +213,10 @@ static int tweak_special_requests(struct urb *urb)
>  static int stub_recv_cmd_unlink(struct stub_device *sdev,
>  				struct usbip_header *pdu)
>  {
> -	int ret, i;
> +	int ret, i, first, nr_urbs;
>  	unsigned long flags;
>  	struct stub_priv *priv;
> +	struct urb **urbs;
> =20
>  	spin_lock_irqsave(&sdev->priv_lock, flags);
> =20
> @@ -223,6 +224,22 @@ static int stub_recv_cmd_unlink(struct stub_device *=
sdev,
>  		if (priv->seqnum !=3D pdu->u.cmd_unlink.seqnum)
>  			continue;
> =20
> +		/*
> +		 * Once priv_lock is dropped, stub_complete() may free priv and
> +		 * its URBs at any time. Pin the URBs that still need unlinking
> +		 * and do not touch priv after the unlock.
> +		 */
> +		first =3D priv->completed_urbs;
> +		nr_urbs =3D priv->num_urbs - first;
> +		urbs =3D kmalloc_objs(*urbs, nr_urbs, GFP_ATOMIC);
> +		if (!urbs) {
> +			spin_unlock_irqrestore(&sdev->priv_lock, flags);
> +			usbip_event_add(&sdev->ud, SDEV_EVENT_ERROR_MALLOC);
> +			return -ENOMEM;
> +		}
> +		for (i =3D 0; i < nr_urbs; i++)
> +			urbs[i] =3D usb_get_urb(priv->urbs[first + i]);

[Severity: Medium]
Can this GFP_ATOMIC allocation of urbs fail on large split-SG requests and
permanently disable the exported device?

On a non-SG HCD, stub_recv_cmd_submit() splits a client-sized transfer
into one URB per page and allocates priv->urbs with GFP_KERNEL.  When
stub_recv_cmd_unlink() cancels it under memory pressure, GFP_ATOMIC
cannot reclaim or compact for a high-order contiguous allocation.

If that allocation fails, SDEV_EVENT_ERROR_MALLOC shuts down the session
and runs stub_device_unusable(), leaving ud->status permanently in
SDEV_ST_ERROR.  Doing the allocation and the usb_get_urb() loop under
sdev->priv_lock also extends IRQ-disabled contention with stub_complete().

Reference-counting struct stub_priv, or allocating outside priv_lock with
kvmalloc_objs(..., GFP_KERNEL) (and using a stack pointer for the common
single-URB case), would avoid the GFP_ATOMIC failure path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707125195.294120=
8.7396187423049414477@proton.me?part=3D1
