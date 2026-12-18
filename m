Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597136;
	b=NooparTRKxBPAz3Kc87ik0lNNRMpa8sqzCBfT7C5WoGa9fcTXsfUDqJr4JQi+CUmYAeV
	 sDb3n+slcsJAh17RJNpswxQ9yQVuD1kwj1hBP3iR98uKM4ER1wlrxBpBtEvfSqoOatWW2
	 tWeNSLc33viSpXRV0Kr/cg2PJRJKRle9RwCBLzqedLSIAmCKmIfhG7TW8hZUvl/HKpTZP
	 IvCKscSpe7Yq5njT9cUl5ZK+Z9bah+n+9qpXBeM9A21A2ujIDqaCvZRMe6HFFsR++UxED
	 9Nsh+xxfgvxIXB9KViVu5WAMwBmi7GrBRztNKutpPmSBC9EnylkfhGCU+K6shCV6M/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xyEfXdw45+EAU7onvK5/exSk9/wjMZSGZUKemsEWvaQ=;
	b=IJ2riqPTp8bHUC4Uky/888yvhHZ+umNc08OHwhZOnTCOSB4B5KJQWaHUAxDb3Ejbfdio
	 qQg1jvn0C5kMvsOUTTEWvvwsuuLkeD59AomKyNOvZKSfn/CvO4KOO/i9UPS31L4O7TvuP
	 41JIAnrTSYCP/Sxt+k79c3NJ32cBZaNt4qM0E2aZzEw49qCe80UH1K4dBX6/fM0TAqUPE
	 t3u2wCJ1ukBm5zu6HemE4x/Yon2e56uTRn5ZxBSfAy6OK09O21GTTZRCYY1ElRUtP4Qq+
	 wOIiKX7pQER2ncr3+J69m0OS8UrRxhYzxdZhQIz3K0lESkSdjfjQPMGGj1UYbDjb2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFfV34xL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C4A606AADF
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFfV34xL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABA31F000E4;
	Fri, 18 Dec 2026 12:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597136;
	bh=xyEfXdw45+EAU7onvK5/exSk9/wjMZSGZUKemsEWvaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HFfV34xLDCQ77MqN1sOvTmLnR8riYzyulIZRWIYgWInl0tmOYpuv0757loP0iV0uo
	 GhuBfGbQKigbIs4NF3bfmUqolVgmQ6dhD5uFn6hbWVYz5u1bnMNNZuqszd97D4MaTE
	 KlZPCJJ1bIYgB2TjApn4pCK+DxLxSGFa1197dNYR5XBPE7krDpziakkELTgwRPtNmh
	 lFO15MiCjj7TKgLddTZp6l17WUDnRYNNecY3ES85GgGUPBvzeC00s7gOJwpSWaPn5B
	 wp66KCkxGWTcJhEw14Io6NQxP59XwFx08sTsPmIjF+pFij85xvhbjwRbyDVg92UWZn
	 IXtVkkxGjHJTA==
Message-ID: <sashiko-outbox-277631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: u_audio: fix use-after-free and leaks in
 stream start path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-usb-gadget-audio-fix-v1-1-dbb900f597ab@kernel.org>
References: <20261218-usb-gadget-audio-fix-v1-1-dbb900f597ab@kernel.org>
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
Date: Fri, 18 Dec 2026 12:32:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: u_audio: usb_ep_dequeue() on unqueued req_fback
  on OOM unwind
--

commit 7707ced4536b66df9c3896e30aaeb14ca9932eef
Author: Joshua Crofts <crofts@kernel.org>

usb: gadget: u_audio: fix use-after-free and leaks in stream start path

This commit stops an already active stream before restarting it in
u_audio_start_capture() and u_audio_start_playback(), sets prm->ep_enabled
only after usb_ep_enable() succeeds, and adds cleanup paths for allocation
failures.

> diff --git a/drivers/usb/gadget/function/u_audio.c b/drivers/usb/gadget/f=
unction/u_audio.c
> index 83019d359c8d1..d01d843376f84 100644
> --- a/drivers/usb/gadget/function/u_audio.c
> +++ b/drivers/usb/gadget/function/u_audio.c

[ ... ]

> @@ -660,8 +666,10 @@ int u_audio_start_capture(struct g_audio *audio_dev)
>  	req_len =3D ep_fback->maxpacket;
> =20
>  	req_fback =3D usb_ep_alloc_request(ep_fback, GFP_ATOMIC);
> -	if (req_fback =3D=3D NULL)
> -		return -ENOMEM;
> +	if (!req_fback) {
> +		ret =3D -ENOMEM;
> +		goto err_fback_ep;
> +	}
> =20
>  	prm->req_fback =3D req_fback;
>  	req_fback->zero =3D 0;
> @@ -670,8 +678,10 @@ int u_audio_start_capture(struct g_audio *audio_dev)
>  	req_fback->complete =3D u_audio_iso_fback_complete;
> =20
>  	req_fback->buf =3D kzalloc(req_len, GFP_ATOMIC);
> -	if (!req_fback->buf)
> -		return -ENOMEM;
> +	if (!req_fback->buf) {
> +		ret =3D -ENOMEM;
> +		goto err_fback_ep;
> +	}
> =20
>  	/*
>  	 * Configure the feedback endpoint's reported frequency.
> @@ -688,6 +698,8 @@ int u_audio_start_capture(struct g_audio *audio_dev)
> =20
>  	return 0;
> =20
> +err_fback_ep:
> +	free_ep_fback(prm, ep_fback);
>  err_out_ep:
>  	set_active(prm, false);
>  	free_ep(prm, ep);

[Severity: Medium]
Can jumping to err_fback_ep on kzalloc() failure pass an unqueued req_fback
to usb_ep_dequeue()?

When kzalloc() fails for req_fback->buf, prm->req_fback is already assigned
and prm->fb_ep_enabled is true, so free_ep_fback() calls usb_ep_dequeue() on
a request that was never queued.

On renesas_usb3, renesas_usb3_ep_dequeue() unconditionally completes the
request with -ECONNRESET, which runs u_audio_iso_fback_complete() ->
u_audio_set_fback_frequency() with req->buf =3D=3D NULL and triggers a NULL
pointer dereference.

On cdns2, cdns3, and cdnsp, ep_dequeue() returns 0 for an unqueued request
without calling the completion callback, so free_ep_fback() skips
usb_ep_free_request() and leaks req_fback.

Allocating req_fback->buf before assigning prm->req_fback and freeing
req_fback directly on failure would avoid dequeuing an unqueued request.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-usb-gadget=
-audio-fix-v1-1-dbb900f597ab@kernel.org?part=3D1
