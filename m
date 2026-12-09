Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803400;
	b=4XJPQ5VBryJ36hGe69agw6fY9Ru3Y2pxHAGvhILBWJv7pZv8Cth4fpCHIVVZdJ+MbopO
	 95yAs+mw+XBVN9H2Q7l5TVP4c4QGKcj0CCCzFfHiVjuYkU4Iz9MuITqfY9m7iubv8Z+Ao
	 ulL3doeyxzMb6Muxhppy9Wrg5htBnCr92zLjNTRttdJrrhbJeKWTWJjtAu4EBzAU6grP8
	 ZzSqeMYBVN/eg3V3IHGyTGzkYYq9LqCyHhXFKsg0ge+cfQnqYyPRd6Z0nFsJd6/kOS8/T
	 cHsyxTbLybWjil5DZpiUc2q8vsD8zKlmNE+YV2gbByKmHSJgbqZOVOU4T4LeYaz2KDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=31XwEs/Xs6bT1tLzHw31eARrqWBAmQiGOk3E+Yrew/Q=;
	b=roAuXjgialoZ6+ngqcRR6KTUvv/jMXh7WhnG66+nLhB0/OS/Fn74DX7dsqTjy8DRVN/k
	 RWjvAEQW44/Z3xyhLJl8esPzyKnFMIS+4iSDGwlNTPBW7zNznuA3CVFcPAmv0sdpwJr70
	 Z8yvQX5/VgyJm8HEtWhw6+rpYlh96Kxka4MeUYjzAz0+3NQmH5G54Kml1ZfsaGH2Al30d
	 /gAWgVLML2vyTXzkGRcABPHy0UA/egarI5F7UNv3juh2cIa0wYqv97yyD+5IgSGx9qB1R
	 mQywgbYHMuP6dd03QxguGqf+vC9N5eai4oSVDNSfJT8u2x9uLHYcVIhLn92pQbBiyYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTYJG+wA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60E5606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 08:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTYJG+wA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8B21F0092B;
	Wed,  9 Dec 2026 08:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803400;
	bh=31XwEs/Xs6bT1tLzHw31eARrqWBAmQiGOk3E+Yrew/Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VTYJG+wAP3ntdOJqzaQLvxIL+w2x1bCeDtKICpDCeD49IDE4mxX0UFbv3wGwWPoaS
	 77188+SiBw7WOIocJiDK+F6DddVbRmv0ZDW4i4AEaa71M1QlYCx0VVl1NcMQXRygF8
	 TXxi5KAOco23ZBqpyyGUdBYopjFIcciltKhu09ZHn1b/jRKxDg8QZFjRT8odHd4pBZ
	 zu3HigMkgM+xAu9zaws4dmhcBNuJPkbIVDeYLw5xJBZNQCsGmQGp9Y0e3/+2wQUBli
	 WtPWOK6WNsIRV1BHiG5qu8FGuoHmOMmZuYNCSVKIqvHHNa+4POXCUx2HBIRePnMrMm
	 ZSWcpXIhFyPYw==
Message-ID: <sashiko-outbox-258298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_ncm: keep each NTB within the skb it was
 allocated in
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261209075017.932393-1-piyus@iiitd.ac.in>
References: <20261209075017.932393-1-piyus@iiitd.ac.in>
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
Date: Wed, 09 Dec 2026 08:03:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_ncm: unsynchronized fixed_in_len read in
  ncm_wrap_ntb()
- [Medium] usb: gadget: f_ncm: unchecked ncm->netdev dereference in
  ncm_wrap_ntb()
--

commit 7e3033a5e649350fa11dc23f7131c72c3791af40
Author: Piyus Kedia <piyus@iiitd.ac.in>

usb: gadget: f_ncm: keep each NTB within the skb it was allocated in

This commit drops datagrams in ncm_wrap_ntb() that cannot fit in an empty
NTB and checks the open NTB's skb_end_offset() alongside fixed_in_len
before appending another datagram.

> diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/fun=
ction/f_ncm.c
> index 5b28b871b0f3b..edcfd99fbaa98 100644
> --- a/drivers/usb/gadget/function/f_ncm.c
> +++ b/drivers/usb/gadget/function/f_ncm.c
> @@ -1030,17 +1030,27 @@ static struct sk_buff *ncm_wrap_ntb(struct gether=
 *port,
>  			put_unaligned_le32(crc, crc_pos);
>  		}
> =20
> +		/* A datagram that does not fit in an empty NTB is dropped. */
> +		if (opts->nth_size + div + rem + skb->len + opts->ndp_size +
> +		    ndp_align + (2 * dgram_idx_len) > max_size) {

[Severity: Medium]
Can a concurrent SET_NTB_INPUT_SIZE cause max_size to be reloaded between
this check and alloc_skb()?

ncm_wrap_ntb() reads ncm->port.fixed_in_len with a plain load, while
ncm_ep0out_complete() updates it from EP0 completion context without
holding eth_dev->lock or using WRITE_ONCE().  That is a data race and lets
the compiler reload fixed_in_len when allocating the NTB:

CPU0                                CPU1
ncm_wrap_ntb()
  if (... > max_size)  /* 16384 */
                                    ncm_ep0out_complete()
                                      ncm->port.fixed_in_len =3D 2048
  alloc_skb(max_size, ...)
    /* compiler reloads 2048 */
  skb_put_data(...)  <-- skb_over_panic()

With a raised MTU, a datagram that passed the check against 16384 can
overflow the smaller skb and hit skb_over_panic().  Using READ_ONCE() in
ncm_wrap_ntb() and WRITE_ONCE() in ncm_ep0out_complete() prevents reloads
and fixes the data race.

> +			ncm->netdev->stats.tx_dropped++;
> +			dev_kfree_skb_any(skb);
> +			return NULL;
> +		}

[Severity: Medium]
Can ncm->netdev be NULL here when an oversized datagram is dropped during
disconnect or altsetting changes?

eth_start_xmit() invokes ncm_wrap_ntb() whenever dev->port_usb is
non-NULL, but ncm_disable() clears ncm->netdev before gether_disconnect()
takes dev->lock and clears dev->port_usb:

CPU0                                CPU1
ncm_disable()
  ncm->netdev =3D NULL
                                    eth_start_xmit()
                                      spin_lock_irqsave(&dev->lock, ...)
                                      if (dev->port_usb)
                                        ncm_wrap_ntb()
                                          ncm->netdev->stats.tx_dropped++
                                            <-- NULL pointer dereference
  gether_disconnect()
    spin_lock(&dev->lock)
    dev->port_usb =3D NULL

ncm_set_alt() has a similar window on both reset and connect.  Unlike the
pre-existing OOM err path, this branch runs during normal TX whenever MTU
exceeds fixed_in_len; checking READ_ONCE(ncm->netdev) (as ncm_tx_timeout()
does) or using skb->dev avoids the NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209075017.9323=
93-1-piyus@iiitd.ac.in?part=3D1
