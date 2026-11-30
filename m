Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033900;
	b=rUKvJ/rcn6OmDMcrBAFEXmwkgh4zPIH+dXjUf+a0unGNnGPlo/uvQkwHd1Y3AZ3Qj+89
	 Hl/6zebp8o7AZqPW6n96HmLZEAvlfBJLeEYParDB+6trQLrBSgcnhTBu6fPAgCF/+wKzk
	 bkmjGetGbLmAP/TKWQvYr3scsR6p2KHBUhIKkMoxgN+ydtoLbg3nPJPXxrI/jag5AZjdU
	 kz8YDwrpytYVu5vafn3H4MS80QyIHYsdmvgWHg2fS6BOUCl3+ia4C0si6mmqVSWDeXLNo
	 uhtmYFXLLXT7YTY9mwgyzn04ADftT8rJI0W4D/ncaxI5+ToXjwNR2xAwVUWRIekUhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qYmHVKRAY4Kx3V4S4nV/R8nqxhJ16eOCuQESB+tVfD0=;
	b=noYAVTIfXBNangJPonpI7kRkwuOvkPotz9Tv+E9hup0RjooOXMw5N60908RT0WJt8bQ+
	 D5nX1M0RhAaeLkMIzJvzZ7wln+ejjGTGjtwrIvf7wbO5h6IIPUrHe3+dSZVja7u8P+FDF
	 mO9wis3s2dwasTu2yHh8Rk74zUgNiLHQUIB2w+o+jGj7Lea1DgmF1z88BZHi7Ejwdc1gR
	 TnGBvVY0rd/qiFBR3L5aX5YUY1iqBUlTyejuaSTJMuYI5zHhwkORflrtxSec/08eNOeqQ
	 sD8vZ7APFdliUh3bKOcn+Js5z4UWBKaqSEw+pYBKfEzLdEG/zZjFWYzB6PH8TqC5uOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCdM76mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63BF606A31C;
	Mon, 30 Nov 2026 10:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCdM76mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ED2B1F00897;
	Mon, 30 Nov 2026 10:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033899;
	bh=qYmHVKRAY4Kx3V4S4nV/R8nqxhJ16eOCuQESB+tVfD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YCdM76mEsblr2OeOWZIe7dg9OfEarud1rakSbOnsUE/LeG+AnsocIGAFb7yD5mLMy
	 HKLgRjfS4bf8wqfZzvBVkfK9dJusPAqn8qdDOCATccqHn4P3+V945tXyxsl0qWS/Ux
	 0hI5IG2PRgnli5rcA64mzXyZS7T1IFPkowJzsfXBmuWR2Fdr4Aoxj8z2boruPb8gne
	 wlSfw62G29rsxdwjlCesxU3JuLtoJmlpJy1rQOfAg8eBs2ted7OlqPddkpYWzhEG4L
	 LEE9DHMkVBpUbAdM6pGu4CWETCJ+/P0mjuSyWn1SIOmxFr98Op4boPWCQL3Y8/iXuU
	 omcKqxu/5ZGWg==
Message-ID: <sashiko-outbox-240842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/6] usb: gadget: udc: crg: Add endpoint 0 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130-axiado-ax3000-usb-device-controller-v7-4-f240b1418955@axiado.com>
References: <20261130-axiado-ax3000-usb-device-controller-v7-0-f240b1418955@axiado.com>
 <20261130-axiado-ax3000-usb-device-controller-v7-4-f240b1418955@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:18:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: udc: crg: missing pending_setup_valid check in
  crg_udc_handle_setup_pkt()
--

commit a8878587114545c7c53a1e25f85a23c42415f382
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add endpoint 0 handling

This commit adds endpoint 0 setup packet, status, and control transfer
handling for the Axiado AX3000/AX3005 UDC driver.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ep0.c b/drivers/usb/gadge=
t/udc/crg/crg-udc-ep0.c
> new file mode 100644
> index 0000000000000..626f39f22b6d0
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-ep0.c
> @@ -0,0 +1,1273 @@

[ ... ]

> +static int crg_udc_ep0_check_state(struct crg_gadget_dev *crg_udc)
> +{
> +	if (crg_udc->ep0_state !=3D EP0_STATE_IDLE || crg_udc->udc_ep[0].nuking=
 ||
> +	    crg_udc->pending_setup_valid)
> +		return -ECONNRESET;
> +	if (!crg_udc_gadget_ready(crg_udc) || crg_udc->bus_reset_pending ||
> +	    crg_udc->device_state =3D=3D USB_STATE_RECONNECTING ||
> +	    crg_udc_ep0_port_change_pending(crg_udc))
> +		return -ESHUTDOWN;
> +	return 0;
> +}

[ ... ]

> +void crg_udc_handle_setup_pkt(struct crg_gadget_dev *crg_udc,
> +			      struct usb_ctrlrequest *setup_pkt, u8 setup_tag,
> +			      unsigned long *flags)
> +{

[ ... ]

> +	/* The callback drops udc_lock; a newer SETUP or reset can supersede us=
. */
> +	ep0_generation =3D crg_udc->udc_ep[0].generation;
> +	event_generation =3D crg_udc->udc_event[0].generation;
> +	active_setup_tag =3D crg_udc->setup_tag;
> +	driver =3D crg_udc->async_callbacks ? crg_udc->gadget_driver : NULL;
> +	crg_udc_callback_enter(crg_udc);
> +	spin_unlock_irqrestore(&crg_udc->udc_lock, *flags);
> +
> +	if (!driver || !READ_ONCE(crg_udc->async_callbacks) ||
> +	    READ_ONCE(crg_udc->gadget_driver) !=3D driver)
> +		setup_ret =3D -ESHUTDOWN;
> +	else
> +		setup_ret =3D driver->setup(&crg_udc->gadget, setup_pkt);
> +
> +	spin_lock_irqsave(&crg_udc->udc_lock, *flags);
> +	crg_udc_callback_exit(crg_udc);
> +	/* Never STALL or update device state for an obsolete SETUP. */
> +	if (!crg_udc_gadget_ready(crg_udc) ||
> +	    crg_udc->bus_reset_pending || crg_udc_ep0_port_change_pending(crg_u=
dc) ||
> +	    crg_udc->device_state =3D=3D USB_STATE_RECONNECTING ||
> +	    !driver || crg_udc->gadget_driver !=3D driver ||
> +	    crg_udc->udc_ep[0].generation !=3D ep0_generation ||
> +	    crg_udc->udc_event[0].generation !=3D event_generation ||
> +	    crg_udc->setup_tag !=3D active_setup_tag ||
> +	    crg_udc->ep0_state !=3D EP0_STATE_IDLE ||
> +	    crg_udc->udc_ep[0].ep_state !=3D EP_STATE_RUNNING)
> +		return;
> +
> +	if (setup_ret < 0) {
> +		crg_udc_set_ep0_halt(crg_udc);
> +		return;
> +	}
> +
> +	if (setup_pkt->bRequest =3D=3D USB_REQ_SET_CONFIGURATION &&
> +	    (setup_pkt->bRequestType & (USB_TYPE_MASK | USB_RECIP_MASK)) =3D=3D
> +		    (USB_TYPE_STANDARD | USB_RECIP_DEVICE)) {
> +		if (w_value) {
> +			crg_udc->device_state =3D USB_STATE_CONFIGURED;
> +			usb_gadget_set_state(&crg_udc->gadget,
> +					     USB_STATE_CONFIGURED);
> +		} else {
> +			crg_udc_clear_portpm(crg_udc);
> +			crg_udc->device_state =3D USB_STATE_ADDRESS;
> +			usb_gadget_set_state(&crg_udc->gadget,
> +					     USB_STATE_ADDRESS);
> +		}
> +	}
> +}

[Severity: Medium]
Can crg_udc_handle_setup_pkt() update crg_udc->device_state and port power
management for an obsolete USB_REQ_SET_CONFIGURATION request when a new
SETUP packet arrives while udc_lock is dropped?

While gadget_callbacks_active is elevated during driver->setup(), a newly
arrived SETUP event is deferred by setting crg_udc->pending_setup_valid
without changing udc_ep[0].generation, udc_event[0].generation,
crg_udc->setup_tag, or crg_udc->ep0_state.  When driver->setup() returns
and udc_lock is reacquired, crg_udc_callback_exit() only schedules
udc_reset_work to process the deferred SETUP after udc_lock is released:

CPU0                                  CPU1
crg_udc_handle_setup_pkt()
  crg_udc_callback_enter()
  spin_unlock(&crg_udc->udc_lock)
  driver->setup()
                                      /* new SETUP event arrives */
                                      spin_lock(&crg_udc->udc_lock)
                                      /* gadget_callbacks_active > 0 */
                                      crg_udc->pending_setup_valid =3D true
                                      spin_unlock(&crg_udc->udc_lock)
  spin_lock(&crg_udc->udc_lock)
  crg_udc_callback_exit()
    /* kicks udc_reset_work */
  /* pending_setup_valid not checked */
  crg_udc->device_state =3D ...         <-- mutates state for obsolete SETUP

Unlike setfeaturesrequest(), which calls crg_udc_ep0_check_state() after
reacquiring udc_lock, the post-callback validation here omits
crg_udc_ep0_check_state() (specifically crg_udc->pending_setup_valid and
crg_udc->udc_ep[0].nuking).  Calling crg_udc_ep0_check_state(crg_udc) in
this post-lock check would prevent committing state changes for a
superseded control transfer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-axiado-ax3=
000-usb-device-controller-v7-0-f240b1418955@axiado.com?part=3D4
