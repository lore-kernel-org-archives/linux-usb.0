Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773025;
	b=G1A0qaB1gErTXTiNTc+od+ytIJ3Q3C/98D4hJVwOSCV1QTJ/oIoBpVjlXhxJ5k2qsjbe
	 UEp+FxLs0Z8OdDRkU2oqMmP/ITZcf0s+nbGyhMcPd4iycQrOz6MOD6cCjlXGjHBkO4vMy
	 fTGGyvz4rxKeiM6S1bLDXhpqUUdGrVYiT0YV83cbhlbP8m0rpn5hLFVu5D7e49NYyFave
	 wYDjIaynZnTYR6eZ+iGLcvMF9X8783ta1b+SKQz6A23z4JAGDrlkDo1Pi+EjZDvKGAsVh
	 KT+6jUZQX5JSLwsPwM9xMzkNsVr09rQ7cfvsS1kxF7b3fsO4IEIKJKmoeYj+TaMhOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MJa6XujjpRXSTLJjjIorqlrhOhaaR7JuadskGpF0yUk=;
	b=gF+dmpvjf8fmH+Ll1ouzRqnDjB6sVRmD8xuEeFeE7ruKv7aKes2SEGO446Y4A8mVLzuN
	 WL6P1xzyolZY+nnOzfWVLFW4RCm7cKjNoXqe+rJfEi0szTWcqi+yYnBYKAboGhiSeSiJB
	 GgpFee1so+Yw9MURj/KU/E3D/D4o5oL+voDxWGaPQIdcUPfeIzSQbpwppOXyN4e0cBcjr
	 awn2qGkuiewagoO6Y1OuI4b0afs154Z3O871fPlVRORXyFRpBcPnFdNrsSSdrWDLbubbL
	 jnoboLQ/W6ZZ0SlmIWhpx9IXJlPeeVqfZk+fJsM3gUMuuVBhxFg4GxjJAeSh3VUJXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJTzC5py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFC3606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJTzC5py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73031F0092B;
	Tue,  8 Dec 2026 23:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773025;
	bh=MJa6XujjpRXSTLJjjIorqlrhOhaaR7JuadskGpF0yUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJTzC5py7oBGuURFTd8/tm8eS0JMWnlXmbcbc+lEwDks7wI+EHxyU3dOyuAg+dNuA
	 oMpa5b3Z6tM+qKBIzKTxyPAnxWAzViw5zJTYTTvsmwrLmCxd1q6a6iNj9qQVnpjea3
	 BEDHJVik9lnZY1F0+CexRjdqIA1rvKeSOWBGXncbHy7sjQgRuoOrHf60deF2YHDI9f
	 LwaY120cfQjZEYRg8slwdhHpoTvZS4/jGGrEqO8cNqRoS3VEzp0plPuKmHQ6eaWDO6
	 Zq1i2fTiTdswbUYzBOWpXgMq5dcuqs3yln1SzCe2SCDD64idjdQQTt4oQM3rbuKoHu
	 pmNi56Vak0jqA==
Message-ID: <sashiko-outbox-257672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] usb: chipidea: udc: clean up bounce buffer and
 DMA mapping on enqueue error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208231741.1857255-2-elkin@google.com>
References: <20261208231741.1857255-1-elkin@google.com>
 <20261208231741.1857255-2-elkin@google.com>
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
Date: Tue, 08 Dec 2026 23:37:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: chipidea: DMA UAF on hw_ep_prime() error in
  _hardware_enqueue()
--

commit 1171623fc10dbdf23b90317429b5b20c5e14a9d5
Author: Elkin Cruz <elkin@google.com>

usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue error

This commit adds error-path cleanup in _hardware_enqueue() to free
allocated TD nodes, unmap DMA buffers, and release the scatterlist bounce
buffer when mapping, TD preparation, or hw_ep_prime() fails.

> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index 98658b65b9362..91caaf83eea77 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c

[ ... ]

> @@ -790,7 +790,23 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, =
struct ci_hw_req *hwreq)
> =20
>  	ret =3D hw_ep_prime(ci, hwep->num, hwep->dir,
>  			   hwep->type =3D=3D USB_ENDPOINT_XFER_CONTROL);
> +	if (ret)
> +		goto err_unmap;
>  done:
> +	return 0;
> +
> +err_unmap:
> +	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> +		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> +		list_del_init(&firstnode->td);
> +		firstnode->ptr =3D NULL;
> +		kfree(firstnode);
> +	}
> +	usb_gadget_unmap_request_by_dev(ci->dev->parent,
> +					&hwreq->req, hwep->dir);
> +err_debounce:
> +	if (hwreq->sgt.sgl)
> +		sglist_do_debounce(hwreq, false);
>  	return ret;
>  }

[Severity: High]
Can this cause a DMA use-after-free on the primed dTDs and request buffers
when hw_ep_prime() returns -EAGAIN?

When a SETUP packet arrives on EP0 RX after OP_ENDPTPRIME is written,
hw_ep_prime() waits for the hardware to finish priming before checking
OP_ENDPTSETUPSTAT and returning -EAGAIN:

drivers/usb/chipidea/udc.c:hw_ep_prime() {
    ...
	hw_write(ci, OP_ENDPTPRIME, ~0, BIT(n));

	while (hw_read(ci, OP_ENDPTPRIME, BIT(n)))
		cpu_relax();
	if (is_ctrl && dir =3D=3D RX && hw_read(ci, OP_ENDPTSETUPSTAT, BIT(num)))
		return -EAGAIN;
    ...
}

Because hw_device_reset() sets USBMODE_SLOM on HW >=3D 2.3, the SETUP packet
does not automatically flush EP0 RX.  Jumping straight to err_unmap returns
the active dTDs to the shared td_pool, unmaps the DMA buffers, and frees
any bounce buffer while the controller still holds DMA references to them.

Should the hw_ep_prime() error path call hw_ep_flush(ci, hwep->num,
hwep->dir) before freeing the dTDs and unmapping the request?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208231741.1857=
255-1-elkin@google.com?part=3D1
