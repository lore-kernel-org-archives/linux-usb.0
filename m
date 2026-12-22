Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911186;
	b=luyFPX4O8h7F8Ih9UbvToAXigmbxbRFhnY9gshl7ohcNS0Ju8KT/vZoUYg0pJYxI6u09
	 m/bDsG3jWI4VkC13mDmweZR7vjugAzC7Np1vy4wIl4OuPBmsbOJslWRz3I+LKNF/ZN4UC
	 3JBr5HvOuyVDonlHxC64twPH2Y36awRyrovIdVxuDPWT3i4rGObymDhH167U009yWB9Ts
	 A+UB/ODHswOJykXhGwDznDfmHfUXMozhBRxvtOnSMktN5YT4i9MjKvLnAqVfz0qIsh/T0
	 y0P4wtXy2AiD2Se1+dvPAxkTIjqUL4LDdyNJXm3qUjiH6m2X1JbQcTWU1Oe9ij4KQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3z38MLow/P36Wfs9I8pXJGoNq+0E7lc7e7hRcQ0lB3M=;
	b=kMPSeaDOvb7GM9YyOUxH4bEbP7v0bAP1sIetnZZa9Z6jMn3JI5m3LfIT3YiPUFRXQoUI
	 DyZH4azyAQ/wv+7pSKluhx4n+QCd7DK/WeUJFPpjOS6r0CdG4fv3a8AP9HFAHpjiaOBFD
	 twZNxJluYCOUHdXg72ZumgnPYGDqQRBKgxGZ7bEiUlj9PHtTW4ym+r5X68hs+GA22Z9kc
	 DkgDFuCon+5lAU6cZ34TMqy//ciEpMF3UUmTefUD6oBarm1OdrswJFB+XkUP8eFxwLh1H
	 dqVzbgDdX5yTOUFzPnt/LGzixLlfuYy5VfEiPjH6N9L4WYX3QXTvgV5QqVXj1b91pDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlBXiw25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42546606A69F
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlBXiw25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B611F000DB;
	Tue, 22 Dec 2026 03:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911185;
	bh=3z38MLow/P36Wfs9I8pXJGoNq+0E7lc7e7hRcQ0lB3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dlBXiw25MaUFkUSas31PofBZXYGuD+kSo/iQzlT2XH1leRdlcJkSN9N+c4S+MGVws
	 vyNiBB2cc7qA8W7oQwjPErLHivhA0w0PuDlGfwAMI65wzylvdMHO79iSH05zM1RCWW
	 i5aQkikNjXQJMrh9k/fBBEzjGXgtDaPy2k6WAzLgbmgtBbKqTpsm5gAXiKRDTQZ9bF
	 5ksZ2z0Da2Ccl2HLHn5HBd4+JBjQR1E34FHOOuhou6ian19UndMxXtN0fUcz+N9kTP
	 nGF82gtlCJHUO1Z/Ndx3DbwgTN3XHQJk2mtmDJRrBgdQWtXSnXft9S/qk9IroG4qke
	 Ge8EBW4lp9Rbw==
Message-ID: <sashiko-outbox-283717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: usbtmc: Limit uninterruptible waits in the write
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mackenzie Summers" <summers.mackenzie@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222033236.460442-1-summers.mackenzie@gmail.com>
References: <20261222033236.460442-1-summers.mackenzie@gmail.com>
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
Date: Tue, 22 Dec 2026 03:46:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: usbtmc: silent 60s cap breaks USBTMC_IOCTL_SET_TIMEOUT
  UAPI
- [High] usb: usbtmc: per-wait 60s cap fails to bound write io_mutex
  stalls
--

commit 502269bb5220e6b747d64ea795b89e22df269e31
Author: Mackenzie Summers <summers.mackenzie@gmail.com>

USB: usbtmc: Limit uninterruptible waits in the write path

This commit caps the timeout used by usbtmc_generic_write() for its
down_timeout() and usb_wait_anchor_empty_timeout() waits at 60 seconds
via a new USBTMC_MAX_WRITE_TIMEOUT constant, while leaving the timeout
stored by USBTMC_IOCTL_SET_TIMEOUT unchanged.

> diff --git a/drivers/usb/class/usbtmc.c b/drivers/usb/class/usbtmc.c
> index 51cd9320a7366..a00544f63f09f 100644
> --- a/drivers/usb/class/usbtmc.c
> +++ b/drivers/usb/class/usbtmc.c
> @@ -34,6 +34,8 @@
>  #define USBTMC_MIN_TIMEOUT	100
>  /* Default USB timeout (in milliseconds) */
>  #define USBTMC_TIMEOUT		5000
> +/* Maximum time (in milliseconds) a write may wait uninterruptibly */
> +#define USBTMC_MAX_WRITE_TIMEOUT	60000
> =20
>  /* Max number of urbs used in write transfers */
>  #define MAX_URBS_IN_FLIGHT	16
> @@ -1157,7 +1159,11 @@ static ssize_t usbtmc_generic_write(struct usbtmc_=
file_data *file_data,
>  	if (remaining > INT_MAX)
>  		remaining =3D INT_MAX;
> =20
> -	timeout =3D file_data->timeout;
> +	/*
> +	 * The waits below are uninterruptible and callers hold io_mutex, so
> +	 * do not let a user-specified timeout stall them for too long.
> +	 */
> +	timeout =3D min(file_data->timeout, USBTMC_MAX_WRITE_TIMEOUT);

[Severity: High]
Does silently clamping file_data->timeout to 60 seconds here break the
USBTMC_IOCTL_SET_TIMEOUT ABI?

usbtmc_ioctl_set_timeout() still accepts values up to U32_MAX and
usbtmc_ioctl_get_timeout() returns them unchanged.  A slow instrument
write configured with a timeout above 60 seconds now fails prematurely
with -ETIMEDOUT.

When file_data->auto_abort is enabled, usbtmc_write() then calls
usbtmc_ioctl_abort_bulk_out() and aborts the transfer.

Making the write waits killable or interruptible, as in commit
7784caa413a8 ("USB: usbtmc: Use usb_bulk_msg_killable() with
user-specified timeouts"), would avoid changing the timeout contract.

>  	expire =3D msecs_to_jiffies(timeout);
> =20
>  	while (remaining > 0) {

[Severity: High]
Can a single write still hold data->io_mutex uninterruptibly well past
USBTMC_MAX_WRITE_TIMEOUT?

expire is passed as a fresh 60-second duration to down_timeout() on every
iteration beyond MAX_URBS_IN_FLIGHT (16 chunks of 4096 bytes), plus
another 60 seconds in usb_wait_anchor_empty_timeout() after the loop.

A write over 64 KiB to a slow device that completes a URB just under
60 seconds before stalling can therefore exceed hung_task_timeout_secs,
contradicting the USBTMC_MAX_WRITE_TIMEOUT comment.

Even on a fully stalled device, concurrent writers queue on data->io_mutex
for 60 seconds each, and auto_abort adds uninterruptible
usbtmc_ioctl_abort_bulk_out() waits under that lock.

Because usbtmc_open() blocks on data->io_mutex while usb_open() holds
minor_rwsem, usbtmc_flush() and usb_register_dev() remain exposed to the
same hung-task stalls.

Replacing these two waits with killable or interruptible waits, using the
wake_up_interruptible(&file_data->data->waitq) already called by
usbtmc_write_bulk_cb(), would address the unkillable waits directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222033236.4604=
42-1-summers.mackenzie@gmail.com?part=3D1
