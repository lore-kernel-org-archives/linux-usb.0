Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101307;
	b=B94fJQ6p43tJlsCHRd0qCqyPJ/Ze3UV2hyLhlCGYOYDyuZh82aBxbr0o99idrx446pUw
	 LNa5Gt+7aGNzrREXGCEOoeDujtOJEPz772Mf3Rb8AXQs7cja4+jGyFNVMlUD5iirQ87sF
	 8GCtTMh29ahu8Sz1ORCvPQCZpNjHDvm9t3zgNoBWse5tgMJdWJPzkz5s2iGlub/Y38/30
	 WOyUK01wLmY2+FEmWVfe0CjwSqHPJBPpLE+bPp4rGQlqJPxGKeP2MsblMdvqw5IhpGRTt
	 jofXpCNXRSipR28AUrQW+gkP7++Ot5TtdA2aLWhdat89O/IOSDK/Se6+ITDi1hJ6CEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=joi8t+69Dt/6JJOg1p4S3lRGwRM7sDikIO52vMV+dO0=;
	b=o1eRqc8ClFldQ9KGd4up1YKn1Zx11nJ/xfQGhQ3rk+28njq0V50f2YTOeMx849cyvW5K
	 sBg69aatI+RkjXO4UWiuSWYZrltRZmkC+Igzgt/UbrMRcxNShgXElBAYrnVQ87Avl2Xe1
	 FWYxH7aCa4puf43Ia2+bEP6m7+A8vpgIOWJf8Me2GlS0Uqnr5S1OF7SCiKWnEs3UDXCGB
	 i3Z9fXJDZrBU6PLqdzT1HOjAQMQ0+uSarn9Z0bQl2CcVwO7ARdmWU9f79bYqGZKrYGJA8
	 +enzZ9WePhviZAQmPbjifhDTTz9wJsq/S5KsOsn7fPg0lTqlYTUa74Y6Aie8QUOnGog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IT1/umDY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E76606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IT1/umDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0C31F00936;
	Sat, 12 Dec 2026 18:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101307;
	bh=joi8t+69Dt/6JJOg1p4S3lRGwRM7sDikIO52vMV+dO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IT1/umDYfcs1Wy18txtpFP5dFJUPA7mahZvevlGHa1ydNgPJ+NIQ4HiSZ0rgZX2k6
	 cYdPYQ0mV0ayO4juYniZV5uNnEM8FN1mq1xST7jmLVCZfd+jzvOl67C6CGFlaezshu
	 RIqB8cvgBLKiIwqews7+9d3doiQMizE3lLmveRrUaJ1EjVwzv0rIYsiu6Nb2K3YS1m
	 sTRQ1z6gUSvYIjd+o5PSlNNs3edJf9dGikZ+MWjnKPv0JZTEDzhO1xfDJf9yU+zjNa
	 joOcrRLf1BVaLPB1MPj0SGAOodmDGyd9Exvz7jCPELcCt1XSlFGxXacfhyFKNpihEf
	 Q8Kc+p/uNI3ig==
Message-ID: <sashiko-outbox-265920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/4] usbip: stub_rx: clear the URB array on
 allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179707125195.2941208.12646978353263371214@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
 <179707125195.2941208.12646978353263371214@proton.me>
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
Date: Sat, 12 Dec 2026 18:48:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] usbip: invalid kfree of SG pages via URB_FREE_BUFFER in
  stub_recv_cmd_submit()
--

commit 1eb029d477904c7101d39b383f593484ae5f4b37
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: stub_rx: clear the URB array on allocation failure
>
> When usb_alloc_urb() fails in stub_recv_cmd_submit(), the error path
> frees priv->urbs but leaves the pointer and priv->num_urbs in place.
> When kmalloc_objs() for the array fails, priv->num_urbs is already set
> while priv->urbs is NULL. priv stays on priv_init, and the event
> handler later runs stub_device_cleanup_urbs(), which calls
> usb_kill_urb(priv->urbs[i]) for every URB and then
> stub_free_priv_and_urb(). That reads the freed array (or dereferences
> NULL), and can free it again. The URBs that the SG split path had
> already allocated are never freed.
>
> Set priv->num_urbs only after the array exists. On failure, free the
> URBs allocated so far and reset priv->urbs and priv->num_urbs, so the
> cleanup code sees an empty request.
>
> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required under
the Developer's Certificate of Origin.  A maintainer cannot add a
Signed-off-by on behalf of a pseudonymous contributor's patch without
DCO certification from the author.

> diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
> index d2981f17d838e..429da941a1f44 100644
> --- a/drivers/usb/usbip/stub_rx.c
> +++ b/drivers/usb/usbip/stub_rx.c

[ ... ]

> @@ -663,7 +660,12 @@ static void stub_recv_cmd_submit(struct stub_device =
*sdev,
>  	return;
> =20
>  err_urb:
> +	/* priv stays on priv_init, so it must not point to freed memory */
> +	while (i-- > 0)
> +		usb_free_urb(priv->urbs[i]);
>  	kfree(priv->urbs);
> +	priv->urbs =3D NULL;
> +	priv->num_urbs =3D 0;
>  err_urbs:
>  	kfree(buffer);
>  	sgl_free(sgl);

[Severity: Medium]
Can usb_free_urb() pass SG pages to kfree() here?

When the server HCD does not support SG, each iteration of the
for_each_sg() loop calls usbip_pack_pdu() (which maps
USBIP_URB_FREE_BUFFER from the PDU into URB_FREE_BUFFER) and sets
priv->urbs[i]->transfer_buffer =3D sg_virt(sg).

If usb_alloc_urb() fails on a later iteration, usb_free_urb() ->
urb_destroy() sees URB_FREE_BUFFER and calls kfree() on the order-0
pages from sgl_alloc() before sgl_free(sgl) runs.

Passing non-kmalloc pages to kfree() triggers
WARN_ON_ONCE(!PageLargeKmalloc(page)) and dump_page() in
free_large_kmalloc(), which panics systems with panic_on_warn=3D1.
Clearing priv->urbs[i]->transfer_buffer before usb_free_urb() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707125195.294120=
8.7396187423049414477@proton.me?part=3D3
