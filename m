Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049009;
	b=WoQCPo2OJPuHEIrAfeEPiaDYsssCjT5HSQZgiYCjhNZBPSIPqygzyTszEIuAuEu/xBbf
	 hXZGQMO3KCCM2ARXAxSIk+AlDGQaC5g8e5LYRwlAKfK+YP6JftyX1wkhKeXt+bUHHWM/T
	 iqhZkJIyBsbexOXaPFThJ5rVKuCexZqoI9EdLdwSbQf6UCwo+vnAV8BzkOECs0mAyftt/
	 NT/4TnNnsaxVfJYF1PEZEzgD54hVzrtSTRoYyUNhk7jEEaEHLOpzWjaX6xnpiaFGxa2Ss
	 EVQrOVbOLFO975UsP6B80wvYz4dvo+1UxI1FREviTAhXHl7cmbfEl6qJadbgyXfKLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5QoLmUcHONRLIKFUhBuBxB1kfFv0rNzrdhmaF+tdEo8=;
	b=MX/nGzrBs0jhQCiVkM0OC4kb7fGBxawQAqTVbMKrF1APSmaeoZ66rQ/MkIfyT2koj7or
	 ldp1S69Y1utsQ8bbshC5POlOwnql3ZBAZjbPg0LT13fv/+BNzpZBVAiN3qvamNmRdoCh3
	 Iju0H+5Ol4qZgZ+VbtcLIIrcK8R1gHIJ2dYvq/JlMmpkkdVIAQ1WHto/TBnfaB8lpQrPn
	 12wkkboX0lOv0K8bXYIbXfkMnOgvwNkl2yUyIR4+pQYq8NEGQdrR5iHcI3CTKlMlwZih2
	 BxvQ80klLrvBQDTaOhHlyUArfJphZaXqbwLLVFW78jmCzFqPFjpw4QGZevcVZM/dffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vi1m8jm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7828606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vi1m8jm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F821F00936;
	Sat, 12 Dec 2026 04:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049009;
	bh=5QoLmUcHONRLIKFUhBuBxB1kfFv0rNzrdhmaF+tdEo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vi1m8jm3FGc2OTGrpM4ybB/eu5m34K+cykv6JOpWzFB1kK0S/GHH/iBKzxeMncDeB
	 aISSFOZzUL1DC4y3LYhCM0/Jj+ECoGXMq8mOYKOfXMt7ALTVcwvs525V9evVxz1g1Y
	 y72h3exvdHptZZ3sLX7ixiY3MNsSWLWIrprbw8/EAhxd48dRB7fwxx/mVBBTDKe6D+
	 q7amZXn7UJWbu1mwG5b2i/dVbdCjK0q28JcTqRzaAky1kZovgSp8IHVy0kzQiCsBMA
	 NqTbr3iCX7E40HJUo0do9n3d0eWUgzQBOo6HzD1SUU1n/KbTmQfU/TzZmj3/JE4tmn
	 R7RRkHflAUikA==
Message-ID: <sashiko-outbox-264998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: gadget: r8a66597-udc: guard against empty
 ep->queue in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212040251.44470-2-zihengw03@163.com>
References: <20261212040251.44470-1-zihengw03@163.com>
 <20261212040251.44470-2-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 04:16:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: r8a66597-udc: late empty-queue guard in
  sudmac_finish()
- [Low] usb: gadget: r8a66597-udc: missing Fixes tag for SUDMAC commit
  b8a56e17e18c
--

commit cd1e7b97be842bcfc02b5d8258c617011df6672b
Author: Ziheng Wei <zihengw03@163.com>

> usb: gadget: r8a66597-udc: guard against empty ep->queue in IRQ handlers
>
> In r8a66597-udc, irq_pipe_ready(), the BEMP0 branch of
> irq_pipe_empty(), the CS_IDST branch of irq_control_stage(), and
> sudmac_finish() all unconditionally call get_request_from_ep(ep) (which
> wraps list_entry(ep->queue.next, ...)) without checking whether
> ep->queue is empty. If an interrupt fires when ep->queue is empty, this
> dereferences a type-confused pointer into struct r8a66597_ep.
>
> Use list_first_entry_or_null() in all four handlers, disabling the
> corresponding ready/empty interrupt when the queue is empty (and still
> invoking transfer_complete() in CS_IDST when ep->internal_ccpl is set).
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support=
.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

[Severity: Low]
sudmac_finish() was added later than c41442474a26 ("usb: gadget: R8A66597
peripheral controller support.").  Should this also include:

  Fixes: b8a56e17e18c ("usb: gadget: r8a66597-udc: add support for SUDMAC")

> diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/u=
dc/r8a66597-udc.c
> index 469075b064baf..1a3428331b171 100644
> --- a/drivers/usb/gadget/udc/r8a66597-udc.c
> +++ b/drivers/usb/gadget/udc/r8a66597-udc.c

[ ... ]

> @@ -1418,7 +1435,12 @@ static void sudmac_finish(struct r8a66597 *r8a6659=
7, struct r8a66597_ep *ep)
>  	}
> =20
>  	r8a66597_bset(r8a66597, BCLR, ep->fifoctr);
> -	req =3D get_request_from_ep(ep);
> +	req =3D list_first_entry_or_null(&ep->queue,
> +				       struct r8a66597_request, queue);
> +	if (!req) {
> +		r8a66597_sudmac_write(r8a66597, CH0STCLR, DSTSCLR);
> +		return;
> +	}
> =20
>  	/* prepare parameters */
>  	len =3D r8a66597_sudmac_read(r8a66597, CH0CBC);

[Severity: Medium]
Should the empty-queue check in sudmac_finish() happen before pipe_change(),
the FRDY wait loop, and BCLR?

When a late or spurious CH0ENDS interrupt fires after sudmac_free_channel()
has reset D0FIFOSEL CURPIPE to 0, r8a66597_sudmac_irq() calls sudmac_finish=
()
with ep0 before r8a66597_irq() saves CFIFOSEL.

Running the top of sudmac_finish() first clobbers CFIFOSEL, flushes EP0 CFI=
FO
via BCLR if FRDY is set, or spins for 10 ms in hardirq under r8a66597->lock
and returns on FRDY timeout without clearing CH0STCLR in DSTSCLR.

If sudmac_finish() is entered with ep->use_dma still set, pipe_change() also
re-enables DREQE while the !req return leaves the SUDMAC channel allocated.
Checking list_first_entry_or_null() and clearing DSTSCLR at the start of
sudmac_finish() avoids all of these.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212040251.4447=
0-1-zihengw03@163.com?part=3D2
