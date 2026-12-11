Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008055;
	b=QBoWeikA0QDqC5dW2c0iRCYl26H20BVJLGSU2Ra93uy/++91Rxryo61eReyyV9Df6lXI
	 clGwzfjqum5RW0mw/6gWdaNqGrNFmQprbfuR8K2BTmTiBL9wsVGKi0ZeLZtPMVQnB3eCM
	 2mhKEtWVAuZ8ykXY0OUluO0rfr9V6k3ZWekq5t+2jXowh5ZhPwrFfcRSSqrjjCK4asJ0o
	 kG7OmOarkeG1HCMBsf0VwTRB5ulvDNkiWMPV/2qWHI1VR/PHZjAbekVEbZwx6ifCJqBV/
	 z7IgBD7bX78aLKfxxZdYH1RrrV0xCeIvOnxoyqKlX7c21gqYzD0Ml5G1zr2L00/K/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4uNAnt2xZuMRHqsLqp7es7Ow4AELcazZnu9S0z5Kyyg=;
	b=qW7K7buj6jfuy72+sr/aT/pcMBrHzq7etWnDARUdblehA84J6EFLn1541LiOzyEyKev8
	 kuN3wN8t/Kznb6S1PdPWpV/fZgbDPJX7cYK8y8zNlyPeUhPR1SDLy9M8OvRLI6aFm4PiS
	 lkxqWZPSm3tdR8ryGREUPl3U8GoHxb/PjvVhb6c7L0EFcdva6xTdi/NTXsePBN3awf5RE
	 b2i5WnQ/KRlOLG1hsDLQ/3ZI5Eka7LmCA9PPx1eZl0/wVd0TA+TelJauYuYqu1QlYvLy8
	 CX0WFNLcqdEmqjJabVNg0mj+bbwZ/wE4b1lJJBhoDPao3PqowAtBpMWGOAnSegGl8yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRQRnT1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BE8606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRQRnT1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98ED51F01562;
	Fri, 11 Dec 2026 16:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008054;
	bh=4uNAnt2xZuMRHqsLqp7es7Ow4AELcazZnu9S0z5Kyyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZRQRnT1RI1ANJmYWCT8uLCqq+hBDC/vjjnin7w0mx6jAo/Xa4+EwH+eZx11IAdAkx
	 bodoSXnkCm1ldbQN3m+WaeVDUwQ68ijSTeTvtbyPRFn8e6G3z6SwI2Qr6WtdGmprFA
	 ATGQDASNrz7NU0TcVp+x8cJyHFNGB4jZHxDPbef8LSWXVJxi/QGKJrH3d73vHHZ5tM
	 /xuOh817zgSqEZNg09ZCiQQjLRowCnbJP2XRfmfyG790S/007M6St2jAL27PgBWi27
	 IIk/07FI23N8Lc86zq+r68E90dE3lYJmaoRH7R1zulYGmd5L6FRqbtNELhBUAepMko
	 C3KtgdRR3kIGg==
Message-ID: <sashiko-outbox-264017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] USB: serial: allow drivers to use more read urbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211163351.63686-6-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
 <20261211163351.63686-6-ms1qaz@gmail.com>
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
Date: Fri, 11 Dec 2026 16:54:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: serial: unbatched urb kill in
  usb_serial_generic_submit_read_urbs()
--

commit 9ed3fc078b184a4d622ca1c3a96c8e26a851775f
Author: Mateusz Sikora <ms1qaz@gmail.com>

USB: serial: allow drivers to use more read urbs

This commit adds a num_read_urbs field to struct usb_serial_driver and
expands port->read_urbs and port->bulk_in_buffers to hold up to 32 URBs
so drivers can keep more bulk-in transfers in flight.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 60da5fc838f37..91ea2eae4f6e7 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -888,19 +888,25 @@ static void find_endpoints(struct usb_serial *seria=
l,
>  	}
>  }
> =20
> +/* There is a bit for each read urb in read_urbs_free. */
> +static_assert(USB_SERIAL_MAX_READ_URBS <=3D BITS_PER_LONG);
> +
>  static int setup_port_bulk_in(struct usb_serial_port *port,
>  					struct usb_endpoint_descriptor *epd)
>  {
>  	struct usb_serial_driver *type =3D port->serial->type;
>  	struct usb_device *udev =3D port->serial->dev;
>  	int buffer_size;
> +	int num_urbs;
>  	int i;
> =20
>  	buffer_size =3D max_t(int, type->bulk_in_size, usb_endpoint_maxp(epd));
>  	port->bulk_in_size =3D buffer_size;
>  	port->bulk_in_endpointAddress =3D epd->bEndpointAddress;
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i) {
> +	num_urbs =3D type->num_read_urbs ?: USB_SERIAL_DEFAULT_READ_URBS;
> +
> +	for (i =3D 0; i < num_urbs; ++i) {

[Severity: Low]
Should the error path in usb_serial_generic_submit_read_urbs() also use
usb_kill_urbs() now that a port can have up to 32 read URBs?

drivers/usb/serial/generic.c:usb_serial_generic_submit_read_urbs() {
    ...
err:
	for (; i >=3D 0; --i)
		usb_kill_urb(port->read_urbs[i]);
    ...
}

When usb_submit_urb() fails mid-batch on a driver with num_read_urbs > 2,
this loop cancels up to 31 active URBs one by one.  Each iteration waits
for an HCD giveback while earlier URBs stay unblocked and can keep
completing and resubmitting.

Commit "USB: serial: kill and poison the read urbs together" converted
usb_serial_generic_close() to usb_kill_urbs() to avoid this stall.
Calling usb_kill_urbs(port->read_urbs, i) here would block and cancel
the already-submitted URBs together.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211163351.6368=
6-1-ms1qaz@gmail.com?part=3D5
