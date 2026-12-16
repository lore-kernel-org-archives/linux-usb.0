Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412789;
	b=TQ0I88OL6KZiRh7GPM65WSokWbbB1R+knGIAqWnJyBSZPlBFj97UmJMZexYbWXk6YZc3
	 5A+QV+wWBeS7Sn2TPE7VckkYIJndQPLmLkPxUygcUisGwHT2LdtAKhy+RkZXry9Z6xPpQ
	 k3LgLrHyA20DDd1XAfs6AnVfWq8irmNLj4Hzbw87RIn3dwRTq3bpqok0l7dm4GcJxn6on
	 2wSn8WzE8JTOaMYgwGa6mr11PYyOsKssD8N7caBYAgxkwfKdT3G52vsAplwzL9nLM7Y7m
	 0WGY5g+PN76P6OrkKdC8tcSI2w54dgd8EEU2D6RdxV66espDBaQYa14LIaC/XPuQuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BK2G5+C46sCbbt1yfYvVAFQbujEWXPV9ddVw5MgkN9s=;
	b=x+IotWFs7lj9VmIHWpL/wAq2T0pfAlTERBWJTetbn7t1JyxZmI97cnV3uPoDHsCOQJKa
	 hsruHx4BW/zCdi5wVbdcVRH3zn9YVHIPTjZM7uLa3MurXqWBPzrlh3oKFenxyXNTJIiaH
	 oTT0nDkMD58BBaYS0MneM1hhLriKLvNfdEqGrkjXn5px01zeRn+ejh8c5MN2Wn5Ot3zTD
	 nLpGggABqFITwoedIa26Zhy0mFFcehAeqeIf2soenTo4hK69uoWPcUHV3YPKqc6T11+RN
	 uX7M9FHVLECEvTfwb4J7NL6bgFcWShnSJZzwfrmCpvvknYvsTd6jjYTN++YTqfuFSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS2x13s4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBA4606A324
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS2x13s4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1A71F00936;
	Wed, 16 Dec 2026 09:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412789;
	bh=BK2G5+C46sCbbt1yfYvVAFQbujEWXPV9ddVw5MgkN9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kS2x13s4CIOshAXzdc32ouuqz/8UgUKBN5JK3dFB2MRrJ5kJ73XRtBFLNKSLAmTHt
	 S8cc3vnCbeFyXH6OWugnoXDz67dP+G5Lq9xYXAgdMm/osquyRk56UUlmviQG50Ydsq
	 wlCMNZljFDu9QOKhoCN95bUAkz7V2PAUguxfqgo1vVAiomf39zHjBi9rgR1eT1C483
	 Yd6JzDBCsShYlyaYbLW5MXs2JvCTneFng6F37bkWr9LTVws6+7PkHnSYM/YM2LwIrr
	 OJua4frkoD3UhPwfFgoCXlUz4Q3J7UfaAC3WQSxVf6w72+/Djm/68TsUPmKGxmfyuj
	 O03sYuD4YJdMg==
Message-ID: <sashiko-outbox-272636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on
 open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:19:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: serial: mxuport: UART_MSR_RI latched on open is never
  cleared
--

commit bafa4fd68a8668d46749e2a5eed46af22d09f6d9
Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>

USB: serial: mxuport: initialize modem status on open

This commit reads the initial modem status register via RQ_VENDOR_GET_MSR
in mxuport_open() instead of clearing the cached state to zero, masking
out the delta bits before storing it in mxport->msr_state.

> diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
> index 7812f3c015d39..8191d49bde24e 100644
> --- a/drivers/usb/serial/mxuport.c
> +++ b/drivers/usb/serial/mxuport.c

[ ... ]

> @@ -1476,13 +1477,19 @@ static int mxuport_open(struct tty_struct *tty, s=
truct usb_serial_port *port)
>  	mxport->hold_reason &=3D ~MX_WAIT_FOR_SEND_NEXT;
>  	spin_unlock_irqrestore(&port->lock, flags);
> =20
> -	/*
> -	 * TODO: use RQ_VENDOR_GET_MSR, once we know what it
> -	 * returns.
> -	 */
> -	mxport->msr_state =3D 0;
> +	err =3D mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
> +				port->port_number, &msr_state,
> +				sizeof(msr_state));
> +	if (err)
> +		msr_state =3D 0;
> +	else
> +		msr_state &=3D ~UART_MSR_ANY_DELTA;
> =20
> -	return err;
> +	spin_lock_irqsave(&mxport->spinlock, flags);
> +	mxport->msr_state =3D msr_state;
> +	spin_unlock_irqrestore(&mxport->spinlock, flags);

[Severity: Medium]
Can this leave UART_MSR_RI stuck set in mxport->msr_state for the entire
open session?

Masking only ~UART_MSR_ANY_DELTA preserves UART_MSR_RI when RI is asserted
at open time, and mxuport_tiocmget() reports it to userspace as TIOCM_RI.
However, mxuport_msr_event() only updates UART_MSR_CTS, UART_MSR_DSR, and
UART_MSR_DCD, so nothing ever clears UART_MSR_RI once RI deasserts.

Should mxuport_msr_event() also track UART_MSR_RI, or should mxuport_open()
mask msr_state to UART_MSR_CTS | UART_MSR_DSR | UART_MSR_DCD?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com?part=3D2
