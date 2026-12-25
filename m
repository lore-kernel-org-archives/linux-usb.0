Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163436;
	b=01KrGCqphCRYZbt6UycDs78F/IBkEoyD36VmJi4vnQhHYicghwPYsnlNkUG8kOejTgxH
	 +LMThv4M9ZMj4t1zU0xoRUcRvRW8cK2jxp++W8aa8WHB2bcQdH30oeuWyaHS8p20RhQEF
	 FLTrYttJuVbjvv/vGA8f50q4oRzofymqBub8AK7qc04wYDLFa7ITZbXSjzLAMguoXVPi6
	 TKy8N1WFuiCXNs7VpjZz265bi2ivHTKj+6iSblHeO2whlQdsYVXWZniGJOl758VYxpeq5
	 j3rDLLKdQ8ZzhhPr8n/OXS47sR5nlgu3sf/olxm7D+8UXWI8SosB0vqrJUGfQVWspAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6zKccdU4ma6ZKK59fMUWFPDbkIKS8H8TzCgyHnjiQWw=;
	b=h/Ws2yDgNASK6nGwEiIuNVGhDwQT6i0XLN2Hv4vjUgLtxTukdf00MYFNdRxXqxMM2JpU
	 UWrPJRhj9+bd4aI7v55vKV2sFF4SCwFYFJ11ar6DvXDy++IQjABgNiGyAT/IIze/AvR8j
	 00YGMPB0i+dvqIQFm8PzzsWUCQv7fvwP4DDAjxRkra6lPuOxqXahBLXyGINk4fSSd8soT
	 5TzzMm1eZt15IQNQJJiXolIRWCwmRnvwoxKk58aIP1jdaLG4uQb48lOiieuHjvyi1tjj/
	 Sy+2VnF82PNdFHu9tU5clh+kz9J2zB2CEXemV5y6w+KSkrXTDnRBGwCHpizEqbZ+RdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqV03JQI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68823606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqV03JQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA1F1F000DA;
	Fri, 25 Dec 2026 01:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163436;
	bh=6zKccdU4ma6ZKK59fMUWFPDbkIKS8H8TzCgyHnjiQWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oqV03JQIbo+6PdPE0O94ohR/5WyiGsiQDQA0uTHkq+F/AFunYbZi1L9RysG+/EhCx
	 O13PRkHI1bnp4QBB8zZrOUWeVgEvsyQt/wTpi3b6/fNQvo7au3E49pXmDdYxpBPI6P
	 61UDdclAB2tpHYtyh9BOLDpKZvKUbJCWM+9IYPIyHcSQPUrB85BszyhxR1rHl6dQ9S
	 pI7PTYxZyCZYMhzMSMnaYNjEqBOpLPqrlxKakabfiYA9huXbd3uFImlIL4vBNmLpjY
	 wbiNIRjCxEnfa2Nbh9clZIRd2cQLX879X3ITpaeXT0t85dnNfiY0h8gbkZNsUq5LIg
	 CtIBNsbvZiNyg==
Message-ID: <sashiko-outbox-287832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/5] usb: gadget: gadgetfs: fix ep0 setup_abort
 tracking and reporting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-gadgetfs-ep0-v12-2-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
 <20261225-gadgetfs-ep0-v12-2-91590e57938d@gmail.com>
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
Date: Fri, 25 Dec 2026 01:50:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: gadget: gadgetfs: ep0_poll() masks EPOLLHUP and EPOLLERR
  on unbind
- [Medium] usb: gadget: gadgetfs: gadgetfs_bind() leaves stale
  setup_abort on rebind
- [Medium] usb: gadget: gadgetfs: gadgetfs_suspend() abandons EP0
  transfer without halt
--

commit 3a1e71e6a9120b8cb0a25e675e97ec4b704dcedc
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: fix ep0 setup_abort tracking and reporting

This commit changes ep0_poll() to report EPOLLIN | EPOLLOUT without
clearing dev->setup_abort, consumes setup_abort via a new ep0_check_abort()
helper in ep0_read() and ep0_write(), and updates gadgetfs_setup(),
gadgetfs_disconnect(), and gadgetfs_suspend() to discard stale
GADGETFS_SETUP events and record setup_abort.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index d172517fa0614..531c85f815c86 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1412,10 +1445,9 @@ ep0_poll (struct file *fd, poll_table *wait)
> =20
>  	spin_lock_irq(&dev->lock);
> =20
> -	/* report fd mode change before acting on it */
> +	/* report fd mode change without consuming it before read/write */
>  	if (dev->setup_abort) {
> -		dev->setup_abort =3D 0;
> -		mask =3D EPOLLHUP;
> +		mask =3D EPOLLIN | EPOLLOUT;
>  		goto out;
>  	}
> =20

[Severity: Medium]
Can this early return mask EPOLLHUP and EPOLLERR after a UDC unbind?

During unbind, gadget_unbind_driver() calls usb_gadget_disconnect_locked()
before udc->driver->unbind().  When ep0 is in STATE_DEV_SETUP,
gadgetfs_disconnect() sets dev->setup_abort =3D 1 and gadgetfs_unbind()
moves to STATE_DEV_UNBOUND without clearing it.

Jumping to out: here skips the STATE_DEV_UNBOUND check below, so pollers
waiting for hangup or error miss the unbind until a read() or write()
consumes setup_abort.  Checking STATE_DEV_UNBOUND first (or clearing
dev->setup_abort in gadgetfs_unbind()) would avoid hiding the unbind.

[ ... ]

> @@ -1992,7 +2034,12 @@ gadgetfs_suspend (struct usb_gadget *gadget)
>  	case STATE_DEV_SETUP:		// VERY odd... host died??
>  	case STATE_DEV_CONNECTED:
>  	case STATE_DEV_UNCONNECTED:
> +		dev->setup_out_pending =3D 0;
> +		dev->setup_out_ready =3D 0;
> +		dev->setup_out_error =3D 0;
>  		next_event (dev, GADGETFS_SUSPEND);
> +		if (dev->state =3D=3D STATE_DEV_SETUP)
> +			dev->state =3D STATE_DEV_CONNECTED;
>  		ep0_readable (dev);
>  		fallthrough;
>  	default:

[Severity: Medium]
Does abandoning the control transfer in gadgetfs_suspend() without halting
ep0 or dequeuing dev->req leave the UDC hardware out of sync after resume?

Unlike disconnect or bus reset, USB suspend and LPM do not reset the UDC
ep0 state machine or dequeue requests (as in dwc3 and dummy_hcd).
Dropping the transfer in software leaves userspace without a response or
halt, wedging dwc3 with delayed_status set until a full bus reset.

For an active control-OUT transfer with dev->req queued, clearing
setup_out_pending without dequeuing also leaves the request active in
hardware, so after resume the UDC can ACK the OUT data stage while
ep0_complete() silently drops the payload.

[ ... ]

> @@ -2180,6 +2227,7 @@ gadget_dev_open (struct inode *inode, struct file *=
fd)
>  	spin_lock_irq(&dev->lock);
>  	if (dev->state =3D=3D STATE_DEV_DISABLED) {
>  		dev->ev_next =3D 0;
> +		dev->setup_abort =3D 0;
>  		dev->ep0_req_queued =3D 0;
>  		dev->ep0_zlp_queued =3D 0;
>  		dev->ep0_submitting =3D 0;

[Severity: Medium]
Should dev->setup_abort also be cleared in gadgetfs_bind()?

If a UDC is unbound while dev->setup_abort is set and rebound while the ep0
fd stays open, gadget_bind_driver() calls gadgetfs_bind() without
gadget_dev_open() running.

Because gadgetfs_bind() resets all other ep0 state flags but leaves
dev->setup_abort set, the stale abort leaks into the new binding.  That
causes ep0_poll() to report EPOLLIN | EPOLLOUT and the first ep0_read() or
ep0_write() on the new binding to fail with -EIDRM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-gadgetfs-e=
p0-v12-0-91590e57938d@gmail.com?part=3D2
