Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772649;
	b=CBbUHDzl9lsA9pFrunDVG1LL9pq6v9YjlK5Qc9gt1A8I/4zJSLswx/7py9/KBYxdwjA7
	 CoIJmI/XU6tQZb0QK5VLN18zqPHg290fR14BqTX6oCDKThwM//DrLhf0Td5sCwYJfPOIe
	 GNJets2qWkN6DGgyagiELSgW3hxGPYvfftsmS3wdVrUzFKFqI46DA35wfUkWRgfWWnTxy
	 ylvJdhzazSnUN2uhD2LJrRHTV3NbzW/mqehtsAjohmEUQDY5RwLGLtCVCpdJRvAjj9UYU
	 mqC1dYxFigf1arRp+7ffzLrtQmlwsUZAvc4gVeg456VU3x28fJ5VfOhfaTGVr7xc6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dhfpurRm6SD1diNnUf8+gqaCVcA5V1Zep7cNcJVphAc=;
	b=W+8LQbsz3oe/S/RB8MkX2iFm4jLZPVf2HpcfmRXfHNqtqz+xhoT0NDQfNVSgHi33dVwe
	 35U5DWgZi7L5uwBHG9OuRAb3psyG9nLVzg2sfMJQ8Gix6m03Zjglv8R06KUEutS+0GTyo
	 j0XyVvufu6SI/bnqkpgbcTNRJ7NMKzD+Pa619OVoBAMwrOx66t2fxKmypQbocWko2m1l1
	 AKNBWEHoKZibHTkLTL8cRPAE6DcRaFserXwJG1SqTXcxTBNpRbsX05Dx9O5ps3QbB9/Wr
	 o7vA7PzH46onShtY9YX1VigLV8yE80TohjcqcW/mVqCqjb9XcHOt0jLBNjMFTiAbJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk8pLxJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6B3606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk8pLxJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9C41F00936;
	Tue,  8 Dec 2026 23:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772649;
	bh=dhfpurRm6SD1diNnUf8+gqaCVcA5V1Zep7cNcJVphAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pk8pLxJsOPi6iYqsYbCgIjE++EHRLKu+Bh1STtWP/vZPE9jsW1DYnsinMLKKdpt9R
	 H+/X1ju7xdYX7nwtrHfBRpwW6TczyC4KOjQRvIeYaIGQR378HqXYYB+1VwktKppt39
	 /DE/H9JJnhef1PMmAH+CD5urP1HKmr0/qYq1m2GoHNY50SYzeyqGZeiihWTLX7Au2g
	 Nw22VWKqMXA0rCPRNO3mEli9aqRxqfyFACeSCxWA1CjwDO3ZnX4Dcz7efG7HDGjXJY
	 fFDQgl+m4FrSxFj8hMGWA9dtpL3LEbr+lbK7M5659cF+bZNza8piMqlThSFmtfTYNj
	 jgxD1eBLswdmw==
Message-ID: <sashiko-outbox-257667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: chipidea: udc: factor out free_req_tds()
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208231741.1857255-3-elkin@google.com>
References: <20261208231741.1857255-1-elkin@google.com>
 <20261208231741.1857255-3-elkin@google.com>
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
Date: Tue, 08 Dec 2026 23:30:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: chipidea: missing hw_ep_flush() before err_unmap in
  _hardware_enqueue()
--

commit f449c0365b2a4d87685ae5ebb0456b3545665d72
Author: Elkin Cruz <elkin@google.com>

usb: chipidea: udc: factor out free_req_tds() helper

This commit factors the open-coded loops that free request transfer
descriptors in _hardware_enqueue(), _ep_nuke(), ep_free_request(), and
ep_dequeue() into a shared free_req_tds() helper.

> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index 91caaf83eea77..5ece754fe6f4d 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c

[ ... ]

> @@ -796,12 +808,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, =
struct ci_hw_req *hwreq)
>  	return 0;
> =20
>  err_unmap:
> -	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> -		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> -		list_del_init(&firstnode->td);
> -		firstnode->ptr =3D NULL;
> -		kfree(firstnode);
> -	}
> +	free_req_tds(hwep, hwreq);
>  	usb_gadget_unmap_request_by_dev(ci->dev->parent,
>  					&hwreq->req, hwep->dir);
>  err_debounce:

[Severity: Medium]
Can freeing the transfer descriptors and unmapping the request buffer on
err_unmap cause a DMA use-after-free when hw_ep_prime() returns -EAGAIN?

Before calling hw_ep_prime(), _hardware_enqueue() writes firstnode->dma
into hwep->qh.ptr->td.next.  Inside hw_ep_prime(), hardware can finish
priming the endpoint before the second OP_ENDPTSETUPSTAT check fails:

drivers/usb/chipidea/udc.c:hw_ep_prime() {
	...
	hw_write(ci, OP_ENDPTPRIME, ~0, BIT(n));

	while (hw_read(ci, OP_ENDPTPRIME, BIT(n)))
		cpu_relax();
	if (is_ctrl && dir =3D=3D RX && hw_read(ci, OP_ENDPTSETUPSTAT, BIT(num)))
		return -EAGAIN;
	...
}

Because hw_device_reset() sets USBMODE_SLOM, a SETUP packet arriving on
EP0 in that window leaves EP0 RX primed when hw_ep_prime() returns
-EAGAIN.  Returning the TDs to hwep->td_pool and unmapping the buffer
without hw_ep_flush() lets the controller DMA into freed memory.

Flushing the endpoint with hw_ep_flush() when hw_ep_prime() fails would
prevent hardware from accessing the freed TDs and buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208231741.1857=
255-1-elkin@google.com?part=3D2
