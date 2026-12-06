Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575676;
	b=fN9wMQ8Dy4lHP1sl1XQzv3KNd2INSwdlR3TtrL1Bks4qTkB9+9P4Ia0974FPSuEpWjoH
	 VZBlGKGn6/hZTV/1A3bw8FX+9r2Ov+7AU3XOLBscIR810r12p6YxzfPkuTz1hpfr+quAo
	 gMnd6iJdzmjNSwb8+g3qdTCty/WuRIBD9CUQbJMJySIAiV+9/7m94w89+o6yklLvokY4O
	 I4hoxAscg2zE0wZ/YDZuTBID/owFhKatYggRN24FLQHg/BfNktGwRz+JyQfq9w8gaedch
	 EEP9JwVMOTbxQFExtJBcQTWBaJnUVL97vMplx79WTPM0/W2/rSHJPFEJ65Ry0yMvY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6OpofUxrafSAAn2s89elTRA29GBkaWsTgmsRPrBS3jc=;
	b=V0lmEyfALdFEJMKoC2IplLS7bMd6MziCSvhteOdtJfqSY2Byxk5XqR6UbNzLPCmqy8st
	 9LzXT9u7K6W1QipXZatoIs02rWlXQHD4moe5smOY8dA3QCbhOO3uBOjVUkGJKlJ2i987X
	 J0CLVAsc8sbsv/+TSFt7wVI2kSZdrN5sS9i2yt4unlfZzL5zjCl1w0J7FVFK7ewH5dnZy
	 AVqZUQcZmbX7UYwhg16x9WVQNr6FpNuU9lWR5KjKyHAJlkb/qVUb82ermw5/VmjWOoi20
	 S5k6PshE+uSFnGf8iYdY3qsAlSJsfiOAu09QLn/CTkK4UIhHumMoinSarSDg24kwYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXudNEEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4D6606A321
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 16:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXudNEEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F5F1F0092B;
	Sun,  6 Dec 2026 16:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575675;
	bh=6OpofUxrafSAAn2s89elTRA29GBkaWsTgmsRPrBS3jc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXudNEEHwCYXjpkV8HbnJn+QGrXNwL3eXvn37vWJ7HnoS3BuM54Mpok6C1GpkO+Hy
	 2yIcaq/pn7BjZha819UxJSbh7281yEcTG/HIzCGhG+R32EfJbm0oQNTfut3/c4EnoX
	 zT0keYtWOK7A+fm/xFLf4Ne2ItmRW51m8Yabh+XJrm0QwZOtKAsjku9MsrBstAhGqH
	 LkioavqilsvKvdRq/rjtN/JkZKxVf5wmgcpNr/cwKYbsElCTc/PeEB99/Q53VhbN5i
	 Zmt0/V5tpoTWrnld9jotXNMIKVg4BgHAAJ7y0x3dPyyhA9s7Wv7arkY0+dPbpjlQxn
	 X/5BcJiM5pMmQ==
Message-ID: <sashiko-outbox-252558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] USB: serial: mos7840: fix use-after-free in write
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206162501.2655-1-25031212351@stu.xidian.edu.cn>
References: <20261206162501.2655-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:47:55 +0000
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
- [Medium] USB: serial: mos7840: usb_clear_halt() races with post-close
  write URBs
--

commit 647ad2d2feb1f1cabeec9f69b39edf6605896d8e
Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

USB: serial: mos7840: fix use-after-free in write path

This commit moves allocation and freeing of the mos7840 write URB pool from
mos7840_open() and mos7840_close() to mos7840_port_probe() and
mos7840_port_remove().

> diff --git a/drivers/usb/serial/mos7840.c b/drivers/usb/serial/mos7840.c
> index ef803e74ab4bc..b2ce3ee80338f 100644
> --- a/drivers/usb/serial/mos7840.c
> +++ b/drivers/usb/serial/mos7840.c
> @@ -500,30 +500,12 @@ static int mos7840_open(struct tty_struct *tty, str=
uct usb_serial_port *port)
>  	struct moschip_port *mos7840_port =3D usb_get_serial_port_data(port);
>  	struct usb_serial *serial =3D port->serial;
>  	int response;
> -	int j;
> -	struct urb *urb;
>  	__u16 Data;
>  	int status;
> =20
>  	usb_clear_halt(serial->dev, port->write_urb->pipe);
>  	usb_clear_halt(serial->dev, port->read_urb->pipe);

[Severity: Medium]
Can usb_clear_halt() on port->write_urb->pipe race with a post-close
write URB still queued in write_urb_pool[]?

close()/open()                    kworker (flip buffer)
mos7840_close()
  usb_kill_urb(write_urb_pool[])
                                  mos7840_write()
                                    usb_submit_urb(urb)
tty_port_close_end()
mos7840_open()
  usb_clear_halt(write_urb->pipe) <-- bulk-out URB still queued

Because write_urb_pool[] stays allocated and unpoisoned after
mos7840_close(), post-close echo work can submit a bulk-out URB that
is still in flight when the port is reopened.  Neither
tty_port_close_end() nor tty_release_struct() waits for it to finish.

usb_clear_halt() resets the device-side data toggle and then calls
usb_reset_endpoint().  On xHCI, xhci_endpoint_reset() refuses the
host-side reset while ep->ring->td_list is non-empty, leaving host
and device toggles out of sync so later writes can drop or stall.

Killing write_urb_pool[] URBs before calling usb_clear_halt() in
mos7840_open() would avoid resetting an active bulk-out endpoint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206162501.2655=
-1-25031212351@stu.xidian.edu.cn?part=3D1
