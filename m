Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412594;
	b=ZgtwRLy0KUcB3L61yFg7GaFxHjAYvOM7z5X9HbpsswVePFZ7MBiwnJNSCiV+fGJPWdN1
	 mDCr/XfbUjst3jC8nvd+PmTAiAt9RZNOwW85XpvSEUsVvVoYD6S8mj+zUDLVkAgG2Ot7e
	 z2nziE7Vcbw+9PoHNGNba/FeKsbw+bdIS9qXIXNoQRBRgIBBRMuE8t853QHTDwGhF6Obz
	 TeU9f8pPFm879cbBtoAg69uRDa5xBgzHujVTS/JylTWLJTvdNPaJ8OHV03U6WyONlkvL/
	 nofsFAIc2F2kQoyRC6filvftxh74c6tmQcLv/GR6Ez21lKqlZ++W5gmX2yJgbNcC0Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jnchsvyAmAbxnPdtRIiiePMol1krrU6cGqPPr/h1J9E=;
	b=TbKrVDZavLERUTKwKWXdNAH2cbQhEyI+nImvS1xiI7UNM35q/MHSRDg3xbgBeiAqr3tB
	 CGXhiZb729VLzXUhtD8TNhFZIP/lJgqA9cJ9hauyqFBgl16pYiLyf9xsiHcPp9rmhFX4y
	 tRK9Ctm7y7taQGAK5UxvYlTkmaXG+K4cotD46kEBALWD2CoCSFs9BUl7NT+mVjN3SKHoE
	 wmT+O7If2CxhZRS4Jho+653CSKicPqHQCZa89uRw3Z65emOv8Nl1xcW9ZB2KAjkWRyP8p
	 uk1drEY1iV0vnrCPC6TEu9HxDYq3Pd2BbfV1WfZw6TIGbmZGpWkJUaRGhbsKlnL0dyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hc3QVIoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A31606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hc3QVIoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4AD11F00936;
	Wed, 16 Dec 2026 09:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412593;
	bh=jnchsvyAmAbxnPdtRIiiePMol1krrU6cGqPPr/h1J9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hc3QVIoq+5xsHKNFMEJOhltuGFyx/fA8xAu6q9FO880owrcB+WqtNb/i/zmux2Zvi
	 VncLTFaYahzOxbErkTdgLssyqMy6qc2pYCy2+XBkvnjrgvsSr9dRpsZTC3rbJePZIV
	 BxwOSufk+PeDYt40KAYTUqM6rfn46mDhdWomD6bm3ZwBIVsqrKslS3LymBo0693xlG
	 h6loFALZUJecCIoUDyVy6cbeD+rZOcy1vAAWqJwJPKK4dXdDEEtZQhQTPXdL4U2LV7
	 ZUpXvb/RaDhTXfHw8rsjq5SK7HodWrLys++SaoXsGhnfYa2dMs8n+upWU02Wm3Tbwe
	 DihOBXU++l0Hw==
Message-ID: <sashiko-outbox-272633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] USB: serial: mxuport: purge the transmit buffer
 on output flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-7-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-7-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:16:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: serial: mxuport: stale SEND_NEXT event races with
  mxuport_flush_buffer()
- [Medium] usb: serial: generic: unconditional wake_up_bit under
  port->lock on TX hot path
--

commit 361e33ec5a56290bc22ceed63dd3f8580cf26c6d
Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>

USB: serial: mxuport: purge the transmit buffer on output flush

This commit implements flush_buffer() for mxuport to block new writes,
cancel in-flight write URBs, and issue a device TX purge, while adding
wakeup support for USB_SERIAL_WRITE_BUSY in the generic write path.

> diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
> index ba78635b0392e..181f3c3003a18 100644
> --- a/drivers/usb/serial/generic.c
> +++ b/drivers/usb/serial/generic.c

[ ... ]

> @@ -193,13 +193,19 @@ int usb_serial_generic_write_start(struct usb_seria=
l_port *port,
>  		if (type->write_rollback)
>  			type->write_rollback(port, count);
> =20
> -		spin_unlock_irqrestore(&port->lock, flags);
> -
> -		clear_bit_unlock(USB_SERIAL_WRITE_BUSY, &port->flags);
> -		return result;
> +		goto out_unlock;
>  	}
> =20
>  	goto retry;	/* try sending off another urb */
> +
> +out_unlock:
> +	if (type->flush_buffer)
> +		clear_and_wake_up_bit(USB_SERIAL_WRITE_BUSY, &port->flags);
> +	else
> +		clear_bit_unlock(USB_SERIAL_WRITE_BUSY, &port->flags);
> +	spin_unlock_irqrestore(&port->lock, flags);
> +
> +	return result;
>  }
>  EXPORT_SYMBOL_GPL(usb_serial_generic_write_start);

[Severity: Medium]
Does calling clear_and_wake_up_bit() unconditionally under port->lock add
unnecessary contention and IRQ-off latency to the TX hot path?

usb_serial_generic_write_start() runs on every write() and every bulk-out
URB completion in usb_serial_generic_write_bulk_callback().  Because
type->flush_buffer is always non-NULL for mxuport, every exit runs
smp_mb__after_atomic() and wake_up_bit() while port->lock is held with
interrupts disabled.

wake_up_bit() hashes into the global 256-entry bit_wait_table, so any
unrelated waiter in the same bucket causes __wake_up_bit() to take
wq_head->lock and walk the waitqueue inside the port->lock critical
section.  Moving the barrier and wake_up_bit() after
spin_unlock_irqrestore(&port->lock, flags), and only waking when a flush
waiter is actually present, would avoid this on the normal TX path.

[ ... ]

> diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
> index fabf3ac2cafcb..98c8d2a370caa 100644
> --- a/drivers/usb/serial/mxuport.c
> +++ b/drivers/usb/serial/mxuport.c

[ ... ]

> @@ -952,6 +978,38 @@ static int mxuport_set_rs485_config(struct usb_seria=
l_port *port,
>  	return 0;
>  }
> =20
> +static void mxuport_flush_buffer(struct tty_struct *tty)
> +{
> +	struct usb_serial_port *port =3D tty->driver_data;
> +	struct mxuport_port *mxport =3D usb_get_serial_port_data(port);
> +	int i, ret;
> +
> +	/* Block new TX submissions before waiting for the current writer. */
> +	scoped_guard(spinlock_irqsave, &port->lock)
> +		mxport->hold_reason |=3D MX_WAIT_FOR_PURGE;
> +
> +	wait_on_bit(&port->flags, USB_SERIAL_WRITE_BUSY, TASK_UNINTERRUPTIBLE);
> +
> +	scoped_guard(spinlock_irqsave, &port->lock)
> +		kfifo_reset_out(&port->write_fifo);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(port->write_urbs); i++)
> +		usb_kill_urb(port->write_urbs[i]);
> +
> +	ret =3D mxuport_send_ctrl_urb(port->serial, RQ_VENDOR_PURGE,
> +				    MX_PURGE_TX, port->port_number);
> +
> +	scoped_guard(spinlock_irqsave, &port->lock) {
> +		if (!ret) {
> +			mxport->sent_payload =3D 0;
> +			mxport->hold_reason &=3D ~MX_WAIT_FOR_SEND_NEXT;
> +		}
> +		mxport->hold_reason &=3D ~MX_WAIT_FOR_PURGE;
> +	}
> +	usb_serial_generic_write_start(port, GFP_KERNEL);
> +	usb_serial_port_softint(port);
> +}

[Severity: Medium]
Can a delayed pre-purge UPORT_EVENT_SEND_NEXT event consume a newly armed
post-purge MX_WAIT_FOR_SEND_NEXT wait?

Before mxuport_flush_buffer() runs, a bulk-out URB with
UPORT_REQUEST_SEND_NEXT can reach the device and arm the firmware to send
UPORT_EVENT_SEND_NEXT on the bulk-in event endpoint.

Because ep0 control transfers and bulk-in event completions are
asynchronous and carry no sequence tag, that pre-purge event can still be
in flight when RQ_VENDOR_PURGE completes:

CPU0                                 CPU1
mxuport_flush_buffer()
  mxuport_send_ctrl_urb(...,
    RQ_VENDOR_PURGE, ...)
  hold_reason &=3D ~(SEND_NEXT | PURGE)
  usb_serial_generic_write_start()
    mxuport_prepare_write_buffer()
      hold_reason |=3D SEND_NEXT
                                     mxuport_process_read_urb_event()
                                       /* delayed pre-purge SEND_NEXT */
                                       if (hold_reason & SEND_NEXT)
                                         hold_reason &=3D ~SEND_NEXT
                                         sent_payload =3D 0
                                       usb_serial_generic_write_start()
                                         <-- premature TX resume

When CPU1 processes the stale event, it clears the newly armed
MX_WAIT_FOR_SEND_NEXT and resumes transmission before the firmware drains
its per-port TX buffer, risking a firmware TX buffer overflow and serial
data errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com?part=3D6
