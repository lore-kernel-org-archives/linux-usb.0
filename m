Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643929;
	b=5dyPdAjKK7dTyQsUCvrKK5pUvXOxF0c+o0dsWLu49q9SSHTABLmdl2SNgNOmCM6gasDh
	 zy68Mty/D5+Nnvt3o4hUyAZgDsa3eAz9McGjFpfL+iThJXV0R3bII3c0eNQZDH86NDRon
	 PkyLciZLpuzdJQ4K899s5xNbNiL0co3LCGB/9rvhbjgRvxeLHrCwnT6Ntmbqksk/X+gGK
	 qdPTkgbnYHsA/f49SCUYRzMM3rIzIrk0jfdfm3vNywkg/Z6Ua2k11t03ubtVw6SbYtPKr
	 ahQUkI4aa3qgkZr51e17tcc85lp4adQqSKsMvWntvhdra72Dhi8Dd2dxMpVTIkYgdLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pbHtMtaSK+YDUKYCqwR9WFhYQ9AEXz791TkgVgJ2W6c=;
	b=s5RHHM+wPn6CYSNNvCeN+CcvhSxWJphUucxYVVHYUzTAxVWNyI1j6SxZh4hq6eCQwTDn
	 P7/2XBdCKUuj7Yj0OI8qS9EEqjDArtpWOxM1yDw+ks4PfdjfSkthSM+Bj6LNIEyw4BPzT
	 xlu8H1l1V1hH9LwAZIFwL68BZ2ut6ky6JqLrRDThUkrPxpvrPRIsGgwKaMFAFZsow5rWh
	 co72cjsz+sHIumjZAqgsVEO7gn6phyBhSE1+MAJwSdU9ldChgAV6O09FikierrCLWdOU4
	 wWWfnlfXhj9CmT2tTxcpLjfMhNg54E+tza4cuuMjdeWZ78IwdH76unjycjLcX1dtZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aP1MMYJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF2D606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP1MMYJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D934B1F000E8;
	Wed, 30 Dec 2026 15:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643929;
	bh=pbHtMtaSK+YDUKYCqwR9WFhYQ9AEXz791TkgVgJ2W6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aP1MMYJ/HCnt1GTsmN9H5oBRQCdWwIAyn4h3WcnUcxzxUi9cqzFLMpD93W3XW9fHN
	 XiALG6ZdgzIj3QwTojeiKMVKHhK69oA+v5AtAUi6LAQy6/jMcScoKH1ZVMeoSRmhbW
	 XECcX3/vPbht0VbrAjGFr5YXU0gmDdtdYyw9kXAol32he0c5QoMbUTJ3NIABDboHWc
	 loMfI9Ikb2R5P1PMI51j+q9Poxnc6Vze5AcHsSfb7dzX2btgg4PnwuBoBknCEL1aTl
	 Sh4g8WceAD+YvqWwxjK1MvCrD3PrtPbGIpz57pMBXHPjD7c27CeHzY15TQnGgzmLZL
	 k6xDA2+QoLoTg==
Message-ID: <sashiko-outbox-292975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: spcp8x5: program the 9600-baud fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230150926.18013-1-yigejiang86@gmail.com>
References: <20261230150926.18013-1-yigejiang86@gmail.com>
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
Date: Wed, 30 Dec 2026 15:18:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] USB: serial: spcp8x5: tty_encode_baud_rate() called without
  termios_rwsem
--

commit 3177aea14f47e76edb94340eac3c8c2d28e4b887
Author: Xuanzhe Yu <xuanzheyu6@gmail.com>

USB: serial: spcp8x5: program the 9600-baud fallback

This commit sets the 9600-baud hardware encoding and updates the tty
termios speed in the unsupported-baudrate fallback path of
spcp8x5_set_termios().

> diff --git a/drivers/usb/serial/spcp8x5.c b/drivers/usb/serial/spcp8x5.c
> index 3ef7ca2c0cf44..edb6039065e8e 100644
> --- a/drivers/usb/serial/spcp8x5.c
> +++ b/drivers/usb/serial/spcp8x5.c
> @@ -317,6 +317,8 @@ static void spcp8x5_set_termios(struct tty_struct *tt=
y,
>  			buf[0] =3D 0x0b;	break;
>  	default:
>  		dev_err(&port->dev, "unsupported baudrate, using 9600\n");
> +		buf[0] =3D 0x05;
> +		tty_encode_baud_rate(tty, 9600, 9600);

[Severity: Medium]
Can tty_encode_baud_rate() be called here without holding
tty->termios_rwsem?

spcp8x5_set_termios() is also called on open via tty_port_open() ->
serial_port_activate() -> spcp8x5_open(), where port->mutex is held but
tty->termios_rwsem is not.  tty_encode_baud_rate() requires that lock
because it updates c_ispeed, c_ospeed, and c_cflag non-atomically.

Across a hangup and reopen, an in-flight ioctl can race with that open
path:

CPU0                              CPU1
tty_ioctl() (TCSETS2)
  [preempted; hangup runs]
                                  tty_open() -> tty_reopen()
                                    ...
                                    spcp8x5_open()
                                      spcp8x5_set_termios()
  tty_ldisc_ref_wait()
  tty_set_termios()
    down_write(&tty->termios_rwsem)
    tty->termios =3D *new_termios
                                        tty_encode_baud_rate()
                                          <-- data race on tty->termios

This can drop c_cflag updates or let concurrent TCGETS readers observe a
torn c_cflag with transient B0 while CBAUD is cleared before setting
B9600.

Acquiring tty->termios_rwsem here would invert lock order with
port->mutex, since tty_set_termios() locks tty->termios_rwsem before
serial_set_termios() locks port->mutex.  Calling tty_encode_baud_rate()
only when old_termios is non-NULL would avoid the unlocked write on open.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150926.1801=
3-1-yigejiang86@gmail.com?part=3D1
