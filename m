Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075686;
	b=A5eYieFXFJOjOubikBtkT8tbje9c0WKdqiCgQBI5cyUy/HK6i5qAZmGLwakgpkikZ87t
	 qgP4pqH8tuWyDMGZfARSz+IMYQAawXOshXyYKD2xJ4RvaaUr9jTu66VkJ0BfyV2QAjr72
	 VQRdnjUYoceSSyKTvNjYxZgrMKxG/0OAuFIcB2bsFZX2BEoXLB4LE9NcPXD9nF+UB+5IN
	 RohS35H1QxJ82Ilzk3/8mZXGxMJ0623wmdymQDI3l2nb171LIkJIYKG+K9Bdd+yktqrqq
	 H47tme6lnH8vhVLfTjlGza2HzwgG2HHyBXakJ34PQK8dneRRl6N4rHzhuDEBelpj1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tsV/mdFYCmInNiDpv0hXOiX5uwNC6VWlmYZK+o/NJ3k=;
	b=sxN3zVjTo8WOCgN9UwG/DBp5vngF0t+kamwEQ3ueyyqlQf+AB9t+TSeTK04Bmied/Ecw
	 Ky1rxop878d1Z1mEyOp/3CvjXF1Zrobdi/mK9oLtVWur9HiPMT32FfQctGasw2gj0BceF
	 als3cGGouqZeT2Scbkd3osCeEO/V+u354p1RA3zkT8WEWOkFjtioQ7i1z9ZCKr+0b2oBx
	 oLamsFZgNAwRAb4VZwlGwxKNF8ggARXkXHus9up4EcMFNJQvCYt6CY3CaKGI+PAN3VWU1
	 3k5meCgad+e6Bfrk506ysx+1WlY2bV8z3JVch2SBa0lZv3wkN/a7vqN8Bt03a8RvoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Npc3dpL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7C6606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Npc3dpL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB7A1F00936;
	Sat, 12 Dec 2026 11:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075686;
	bh=tsV/mdFYCmInNiDpv0hXOiX5uwNC6VWlmYZK+o/NJ3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Npc3dpL5aftX0EOcHvYUNWN/tP+2xZdKIF55NXpFDSfLjuPm7RgeyjI57ukrm1U2f
	 SY0IZvuTHMQpUI7OCT0lqT8LXhTF+7L0ys0aO5GCG6zEwa6H3pZEblArGa0lFBu4hy
	 Z+kSWKvQhX8tNxLzLDC9nlvUg0rhXDWyQOWS+80OIFpcEZxHwwzS1i6aqza2mNgehY
	 MU8LwWb7OG87DeH4aO070Sds1DXXui5vO/e7GLmCG8SoNY8yY+OxguqVisUcegJym/
	 egjFVRWGPUanQS/xFXbduRu7SHUrMtgBHeJ9ZdFq4wzUZjI8Jo+nfWR376RUNxUuId
	 2xL6C2WhvjKmw==
Message-ID: <sashiko-outbox-265491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] usb: gadget: u_serial: Free the console request
 only once it is back
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-u-serial-console-dequeue-v4-2-c338d10433ad@gmail.com>
References: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
 <20261212-u-serial-console-dequeue-v4-2-c338d10433ad@gmail.com>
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
Date: Sat, 12 Dec 2026 11:41:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: u_serial: double gs_console_connect() causes
  kref UAF
--

commit db0be883503a519fe9fd4d271ad5a83a5490ac1e
Author: Fabricio Akio <fabricioakio@gmail.com>

usb: gadget: u_serial: Free the console request only once it is back

This commit tracks console request ownership with a cons->busy flag,
serializes queueing against disconnect with cons->tx_lock, and adds a
kref to struct gs_console so orphaned in-flight requests are freed by
their completion handler.

> diff --git a/drivers/usb/gadget/function/u_serial.c b/drivers/usb/gadget/=
function/u_serial.c
> index 3f85dfb43e432..ac8785f0dbc2a 100644
> --- a/drivers/usb/gadget/function/u_serial.c
> +++ b/drivers/usb/gadget/function/u_serial.c

[ ... ]

> @@ -1121,12 +1162,11 @@ static int gs_console_connect(struct gs_port *por=
t)
>  		return -ENOMEM;
>  	req->complete =3D gs_console_complete_out;
>  	req->context =3D cons;
> -	req->length =3D 0;
> =20
> -	spin_lock(&cons->lock);
> -	cons->req =3D req;
> -	cons->console.data =3D ep;
> -	spin_unlock(&cons->lock);
> +	scoped_guard(spinlock, &cons->lock) {
> +		cons->req =3D req;
> +		cons->console.data =3D ep;
> +	}
> =20
>  	pr_debug("ttyGS%d: console connected!\n", port->port_num);

[Severity: Medium]
Can gs_console_connect() overwrite an already-attached cons->req and
trigger a kref underflow and use-after-free on cons?

When the tty is already open, gserial_connect() sets port->port_usb and
calls gs_start_io() before gs_console_connect().  gs_start_rx() and
gs_start_tx() drop port->port_lock around usb_ep_queue(), letting a
concurrent gs_console_init() call gs_console_connect() first:

CPU0                                 CPU1
gserial_connect()
  spin_lock_irqsave(&port->port_lock)
  port->port_usb =3D gser
  gs_start_io()
    gs_start_rx()
      spin_unlock(&port->port_lock)
                                     gs_console_init()
                                       kref_init(&cons->kref) /* 1 */
                                       spin_lock_irq(&port->port_lock)
                                       port->console =3D cons
                                       gs_console_connect() /* req1 */
                                       spin_unlock_irq(&port->port_lock)
                                     gs_console_work()
                                       usb_ep_queue(ep, req1)
      spin_lock(&port->port_lock)
  gs_console_connect()
    cons->req =3D req2
                                     gs_console_complete_out(ep, req1)
                                       orphaned =3D (req1 !=3D cons->req)
                                       kref_put(&cons->kref, ...)
                                         <-- frees live cons

Because req1 was overwritten instead of disconnected through
__gs_console_disconnect(), no extra kref was taken for it.  When req1
completes, gs_console_complete_out() treats it as orphaned and drops the
port's only reference, freeing cons while it is still registered.

If req1 was still idle when overwritten, it is leaked instead.
Returning early in gs_console_connect() when cons->req is already set
would prevent attaching a second request.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-u-serial-c=
onsole-dequeue-v4-0-c338d10433ad@gmail.com?part=3D2
