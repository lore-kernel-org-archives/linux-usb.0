Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189403;
	b=uTYvkQdjYeYmxLnBH7hNQ9bwIz40tLCxKeNQW7jS84KH2wYZoLLuYsJyy1jjbBTPPV/H
	 Yzz6HgoYmubxMCs+X7mRRswEvIxsHxkY0Y8zan4JNIsqaHMEd9tCtugagmgh4q86Pws9T
	 uStVIgCNJg2g8LMVcKWS0Cy+6XVE+OA5582Mg37fjanScD61svseBnhEXKH/Kv69oWk+H
	 Cp2OZ3i5MKdjcex6BT7IifnFcFuVlAh01yQdQZkYoUrAcTgohiv5A+Su/j+ZsxfYTK4Ck
	 11e9EcNlL5Y9JG6ZYLozoEWMJwussvXP9bHQzqZVn2BaESpaZwTlqiqb97VnGADsbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzLv9OKkog/gAE/DMF1I96S2sGRJAap4HUkFE6LfgXM=;
	b=D2oD3cczp5x0Da0jcoNTg264g2gIpkigqZkE/wH9s+d1SO5+B1PdKOFH8HisLDTmsczu
	 02eAumD8+2JUDqHfALByxfeji0s7bojkzilR8hygR6fzgMDHdxIO68pR1YhD8PrAOESTD
	 Y4X95vINMtINGJ4rk9CAPTynZVIqocJ0GwH8qOeKp3EPeHZSWadR7VapeEvfekiwHD08f
	 kR+tcxDMe/QKPIoqFzRgOJstKgjMT/yD3YBMKXFCWhICozLAZ1RDhZNf/grbRblf3gZSM
	 cJGvMR+Q0/38jTO4HKeyTagumwpyDx2n6X0gZHs26abDSOdW0d0QrFYgkpmlGgrLNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K6vW0H/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE841606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6vW0H/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381721F000DA;
	Fri, 25 Dec 2026 09:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798189403;
	bh=XzLv9OKkog/gAE/DMF1I96S2sGRJAap4HUkFE6LfgXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K6vW0H/Bjkk7xD4LjBcbXNY2q8585mMSI4d12Tzz1rEEapZj8ZMDdBFOfx5PYfC5G
	 MHaWlL9n+CAPAfK5BgnsvlEWG4r/l5CaBOSIXP+QEOvIDmZt4rzOhMTVPmdFqFQQEI
	 7u7so+gowC4BAgUf8ItITp7an3WZvh5NcLhce7DqOIEmpt2QV22XmIBQ364pDwoXMA
	 zfkeE2+j3eVtYXTTus3Mf9dW9K4UeF2M66g9bACEtrt8iF30mIKIwm9rtHHxOFggWe
	 uBTn+ZvsTPy54VFH6m/Rr+pW5TUSBrJMPXMcad6GE6I4ATf54v6V2bTdihXc0ifb65
	 psMLOU0Ew0Mcg==
Message-ID: <sashiko-outbox-288086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: cypress_m8: Fix two races in
 cypress_send()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225085447.37214-1-ginger.jzllee@gmail.com>
References: <20261225085447.37214-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 09:03:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] cypress_m8: TX and line-control stall race in cypress_send()
--

commit 23b61cbf962c46021d0347553f8ca566481470e2
Author: Ginger Li <ginger.jzllee@gmail.com>

USB: serial: cypress_m8: Fix two races in cypress_send()

This commit claims priv->write_urb_in_use under priv->lock at the start of
cypress_send() and clears it if the write FIFO is empty.  It also caches
priv->cmd_ctrl under priv->lock and moves the priv->cmd_ctrl assignment in
cypress_set_termios() inside the lock.

> diff --git a/drivers/usb/serial/cypress_m8.c b/drivers/usb/serial/cypress=
_m8.c
> index bd9b68b691de6..9ad9d0451fc2e 100644
> --- a/drivers/usb/serial/cypress_m8.c
> +++ b/drivers/usb/serial/cypress_m8.c

[ ... ]

> @@ -703,6 +704,7 @@ static void cypress_send(struct usb_serial_port *port)
>  		spin_unlock_irqrestore(&priv->lock, flags);
>  		return;
>  	}
> +	priv->write_urb_in_use =3D 1;
>  	spin_unlock_irqrestore(&priv->lock, flags);
> =20
>  	/* clear buffer */
> @@ -727,7 +729,8 @@ static void cypress_send(struct usb_serial_port *port)
>  	if (priv->line_control & CONTROL_RESET)
>  		priv->line_control &=3D ~CONTROL_RESET;
> =20
> -	if (priv->cmd_ctrl) {
> +	cmd_ctrl =3D priv->cmd_ctrl;
> +	if (cmd_ctrl) {
>  		priv->cmd_count++;
>  		dev_dbg(dev, "%s - line control command being issued\n", __func__);
>  		spin_unlock_irqrestore(&priv->lock, flags);
> @@ -739,8 +742,12 @@ static void cypress_send(struct usb_serial_port *por=
t)
>  					&port->interrupt_out_buffer[offset],
>  					port->interrupt_out_size - offset,
>  					&priv->lock);
> -	if (count =3D=3D 0)
> +	if (count =3D=3D 0) {
> +		spin_lock_irqsave(&priv->lock, flags);
> +		priv->write_urb_in_use =3D 0;
> +		spin_unlock_irqrestore(&priv->lock, flags);
>  		return;
> +	}

[Severity: High]
Can claiming priv->write_urb_in_use before checking priv->write_fifo and
priv->cmd_ctrl strand queued TX data when the FIFO is empty?

cypress_write_int_callback() calls cypress_send() at the end of every write
burst when the FIFO drains to empty:

CPU0                              CPU1
cypress_write_int_callback()
  cypress_send()
    lock(&priv->lock)
    priv->write_urb_in_use =3D 1
    unlock(&priv->lock)
    ...
    kfifo_out_locked() -> 0
                                  cypress_write()
                                    kfifo_in_locked(&priv->write_fifo, ...)
                                    cypress_send()
                                      lock(&priv->lock)
                                      if (priv->write_urb_in_use)
                                        unlock(&priv->lock)
                                        return
    lock(&priv->lock)
    priv->write_urb_in_use =3D 0    <-- no URB submitted, FIFO data stranded
    unlock(&priv->lock)
    return

With no interrupt-OUT URB in flight, cypress_write_int_callback() never
fires and the queued bytes remain stuck in priv->write_fifo indefinitely,
stalling serial output and tcdrain()/close() waits.

The same unlocked window lets a concurrent cypress_set_termios() set
priv->cmd_ctrl =3D 1 and bail out on write_urb_in_use, leaving cmd_ctrl stu=
ck
at 1 so the next cypress_write() returns 0 without buffering its data.

The new lock block on count =3D=3D 0 also adds an extra IRQ-disabling lock
cycle on every empty-FIFO completion.  Holding priv->lock across the
write_urb_in_use check, the line_control/cmd_ctrl reads, and an unlocked
kfifo_out(), setting write_urb_in_use only when cmd_ctrl || count > 0,
avoids both stall regressions and the extra lock cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225085447.3721=
4-1-ginger.jzllee@gmail.com?part=3D1
