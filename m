Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676353;
	b=HgTx8pb0janJ6lVSh7fhTM2P98hpAkVSVJEerarAAIBYKVcTXtb+zLOmwJ0o8JyevE+b
	 4w8aqTk8bD0lKQ+Bmxl4v/mWgLpkaIkkEF5MLhBREECk7yGZ5jWe714x5h8RfNjPgvLSH
	 0lpz5DFngmb4xkmozNOtsanVZWVQo367FUZUq2obvFWV2bSoyutBeJbkAsjMca8Hg4J+p
	 EfjDypYORPhQKwCXukeid87yWTZi30i/0zo5haUQa8JJhP3/wy8hTXCPQm9/likUgLP7h
	 f2UDBpZPfHN07VRKGFcEHC7oH9LQmWmdj3fDM+532NvXphwPnKVKmOIjGGtqPHcdbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BB430V5hnU4nw4qTUhgGvE79WsQnrjybMcpnfT5ULZU=;
	b=OJjC9na6L4hlG/BnZnCKwxXFSDQ8X7u+9BE9wIvclW0ZRKKY52D/fO6fhm/PT1R/FdKR
	 /Gs8jgBD6CHG9OOSUCks8gYVKPEP5KnLeHTwqUpF6yGUQNuDs6MoxDFsHxp2HmkXkXabe
	 8cLPib0Z5zsx1j/jO+5nt30j2oCIKVs5DwzL+p+mD6fKnhOEx+7pb648zLfISIeC7Gtb0
	 m6x/XMB0MLJ/LwzTX7Q/ScnLaKQBwoRUyNfofzepLUUyp0p4K5c+Tw3yKEw0uAY3V+TPm
	 xJS/RivhbodKjhBULlZRHa57yx76Vtong1RoOGoLPKemxBiqTmnIu/EPamvKPxXrIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B82fT6HD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505A6606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 20:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B82fT6HD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C121F0093B;
	Mon,  7 Dec 2026 20:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676353;
	bh=BB430V5hnU4nw4qTUhgGvE79WsQnrjybMcpnfT5ULZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B82fT6HDXxQ2HXcMjyspbVoeuzFAw6qYfC/vOOAozfX/Xr2wD0tG/hpj/UYMx4hvO
	 llzeR9FT/ETnlLbesWvQFpnxVYJHIXbUKGmInmcEEuxgQISkmE70z5FWbPt3juffiY
	 zrHP/bNd7gSoyo3uH8LZlOn46se9/asQRVGdyPecHG2JcLey/RIdzSJmC8u9hgjhlx
	 A1Eh4r+NYIpqQ8JwmCtjlw8COArPyeBbduMV65dj/6hK5GkeO8C3xe1lk9/xk0fD1O
	 QjZ+utrmo4lxyIJg+JqzghR2ZJaRjFt9M3AQXHsWl0BlFGK6Ikfw5zvK2bNSrgUPDD
	 NC8sl/fida7XQ==
Message-ID: <sashiko-outbox-255057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] USB: serial: unlink read urbs before killing
 them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207194052.24897-3-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
 <20261207194052.24897-3-ms1qaz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:45:52 +0000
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
- [Medium] usb: serial: unlink read URBs without blocking resubmission
  first
--

commit 6d620dd730d9b890e0ec1281636a1afa1b610505
Author: Mateusz Sikora <ms1qaz@gmail.com>

USB: serial: unlink read urbs before killing them

This commit unlinks all read urbs before killing them in
usb_serial_generic_close() or poisoning them in usb_serial_port_poison_urbs=
(),
so the host controller can give them back in parallel instead of cancelling
them one at a time.

> diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
> index ba78635b0392e..eaae8779cab63 100644
> --- a/drivers/usb/serial/generic.c
> +++ b/drivers/usb/serial/generic.c
> @@ -128,6 +128,9 @@ void usb_serial_generic_close(struct usb_serial_port =
*port)
>  		spin_unlock_irqrestore(&port->lock, flags);
>  	}
>  	if (port->bulk_in_size) {
> +		/* Unlink first so that the urbs are given back in parallel. */
> +		for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i)
> +			usb_unlink_urb(port->read_urbs[i]);
>  		for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i)
>  			usb_kill_urb(port->read_urbs[i]);
>  	}
> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 6de1823e1b132..04591ba45450c 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -687,6 +687,9 @@ static void usb_serial_port_poison_urbs(struct usb_se=
rial_port *port)
>  {
>  	int i;
> =20
> +	/* Unlink first so that the urbs are given back in parallel. */
> +	for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i)
> +		usb_unlink_urb(port->read_urbs[i]);
>  	for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i)
>  		usb_poison_urb(port->read_urbs[i]);
>  	for (i =3D 0; i < ARRAY_SIZE(port->write_urbs); ++i)

[Severity: Medium]
Can already-completed read urbs be resubmitted during the usb_unlink_urb()
loop in usb_serial_generic_close() and usb_serial_port_poison_urbs(),
forcing usb_kill_urb() or usb_poison_urb() to cancel them serially?

Unlike usb_kill_urb() and usb_poison_urb(), usb_unlink_urb() does not
increment urb->reject.  Under active RX traffic on HCDs that defer
giveback to a tasklet or workqueue (such as xHCI and EHCI), completed
bulk-in urbs are already off urb->ep->urb_list before their callback runs:

CPU0 (close / suspend)            CPU1 (HCD irq / bh)
                                  usb_hcd_unlink_urb_from_ep(urb)
                                    (queued on low_prio_bh, status =3D=3D 0)
usb_unlink_urb(urb)
  -> -EIDRM (off ep->urb_list)
usb_kill_urb(read_urbs[0])        usb_giveback_urb_bh()
  (waits for read_urbs[0])          usb_serial_generic_read_bulk_callback()
                                      usb_serial_generic_submit_read_urb()
                                        urb->reject =3D=3D 0  <-- resubmitt=
ed
usb_kill_urb(urb)
  (cancels and waits serially)

Because urb->reject is still 0, usb_hcd_link_urb_to_ep() accepts the
resubmission after the unlink pass has moved past that slot.  Each
resubmitted urb is then cancelled and waited on serially by usb_kill_urb()
or usb_poison_urb(), eroding the close and suspend latency improvement.

Calling usb_block_urb() on each read urb before the usb_unlink_urb() loop
and usb_unblock_urb() after usb_kill_urb() or usb_poison_urb() would block
resubmission during the unlink pass while keeping urb->reject balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207194052.2489=
7-1-ms1qaz@gmail.com?part=3D2
