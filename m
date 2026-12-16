Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412599;
	b=Lpu0uqCjsET5T2IAFAhKq9hFdj+g4xm/qzm0duozcEbTsiHz1fFlZvbvN6bKWYDd9riw
	 AHYFMP1VIqslTmWgrNbA6vYqjx4DTepES8HRimk/PIOL7EGrITjYbr3RNGL0kQjqIzO8X
	 XJzi3fJZTne5YvQRItZDnPYyKdPhNI/FhPunMiHfLF7oxqQk3Uz/W4oF3euE5iCraBChy
	 qWfngFdPzJF2GO53sKDqALNuzsFfURhc8vomEkg8xZCjmegpkVbbpRHvAxjaWPgKGbQaG
	 +Hl8Fn4IbEhGyAGvZGytKZ04VtsFugt4ui1ehbQKjNyacn0LXOC8hNC6+i5jVzTZ1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7V95xJFacOL/MXa6sytx2U/S7QcY2RdbTuWQRE6wZg=;
	b=Lol3LSyvDvah9OHFCCCO4f9vUGJo8wyU0TohBvM0o2b4HOUYr/E4MP4Y9k+wFmuVlxun
	 c4d66N0c0aufbyOhp8mZpWP/+tuc6oOIVpj16oRLXpDo18SEgkk/oMKLhr/kQeU2KKffM
	 sgm0eVNUCOURvWOWqORqXCF/rtWlfiDkDa0XvArog4nUX+MSwqWWlpWhSc9bt1DnNDQDw
	 4JadShMrv7qFU+aJKoCwxE+euEU7nD2V6SFD2LRqQUoezF4GJ48mJZQIIkhR8I/9uv9WQ
	 yczDz0lpjzrzSfmWm+iAzFQCRp3QRVV+l8UpBcYGaKDFBNIU/JKXtTBV962JjwMxf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3KJfMg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAC1606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3KJfMg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37AC41F00936;
	Wed, 16 Dec 2026 09:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412599;
	bh=y7V95xJFacOL/MXa6sytx2U/S7QcY2RdbTuWQRE6wZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3KJfMg7GqM+FPdEF7MMrwS/tDFy81Y98WdNpSIpY0X8UFMqdAgehOcBHIeDsUPKM
	 p7oKX4K7RmqwcXkuIKPgPwo57i9cX6/RDULB+7CHPZhn6zhSWEOVHCpoJOwKb1SkNE
	 Bl8d04Qa1iDCi9hOUko6UEHbsp5CnPh/LPb4CdXEZv8TwfFRj28S6jifHIXa+KDNHv
	 oKKtwWXpYfzD1TK25Q/lro/4o2b1xkZmGVVziFeudEERpsJxqLqPzW2eBeQk8a3o+6
	 eBHlHM3ckHXq22KHAHQLw7+OGONRbm9hJ+ihteLjBVjraL8vejZ7BCFBwuiRZQoCyv
	 Kiha7otDM0dnw==
Message-ID: <sashiko-outbox-272634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] USB: serial: mxuport: wait for UART transmit
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-8-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-8-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:16:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: serial: mxuport: drain sleep after disconnect stalls
  tty_lock
- [Medium] usb: serial: mxuport: uncapped drain sleep from unvalidated
  BOTHER baud
- [Medium] usb: mxuport: unconditional full-FIFO sleep in
  mxuport_wait_until_sent()
- [Medium] usb: mxuport: unlocked read of tty->termios in
  mxuport_wait_until_sent()
- [Low] usb: serial: mxuport: missing Fixes trailer for TX drain bug fix
--

commit 34b8c99ce65d22059c02361c4e82626d7b75bfe2
Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>

> USB: serial: mxuport: wait for UART transmit completion
>
> The RQ_VENDOR_GET_OUTQUEUE response only includes the firmware transmit
> queue on G1 firmware, so up to 128 bytes can remain in the UART FIFO
> after the reported count reaches zero. For G2 and Platform UART
> firmware, the response includes the UART FIFO count, but a frame may
> still be in the transmit shifter.
>
> Retain generic queue polling, then wait for the remaining UART transmit
> stages using the active baud rate and frame size. Wait for 129 frame
> times on G1 and one frame time on G2 and Platform UART devices.
>
> Skip the supplemental delay on a pending signal or tty I/O error.
> Use a single jiffies snapshot for both the deadline check and the
> remaining-time calculation so a tick between them cannot underflow
> the remaining time.
>
> Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>

[Severity: Low]
This fixes premature transmit drain completion in the mxuport driver.
Should it include:

  Fixes: ee467a1f2066 ("USB: serial: add Moxa UPORT 12XX/14XX/16XX driver")

> diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
> index 98c8d2a370caa..3338c3df2e4d4 100644
> --- a/drivers/usb/serial/mxuport.c
> +++ b/drivers/usb/serial/mxuport.c

[ ... ]

> @@ -736,6 +742,66 @@ static bool mxuport_tx_empty(struct usb_serial_port =
*port)
>  	return txlen =3D=3D 0;
>  }
> =20
> +static void mxuport_wait_until_sent(struct tty_struct *tty, long timeout)
> +{

[ ... ]

> +	baud =3D tty_get_baud_rate(tty);
> +	if (!baud)
> +		baud =3D 9600;
> +
> +	frame_bits =3D tty_get_frame_size(tty->termios.c_cflag);

[Severity: Medium]
Can these reads of tty->termios race with a concurrent termios update?

mxuport_wait_until_sent() is called without tty->termios_rwsem, while a
concurrent ioctl(TCSETS/TCSETS2) mutates tty->termios non-atomically in
tty_set_termios() under down_write(&tty->termios_rwsem).  This data race
can observe BOTHER with a stale c_ospeed or sample baud and frame_bits
from different configurations, and sampling before
usb_serial_generic_wait_until_sent() also leaves them stale if baud
changes while the queue drains.

Acquiring down_read(&tty->termios_rwsem) around sampling baud and
frame_bits after usb_serial_generic_wait_until_sent() returns avoids
the race.

> +	if (timeout)
> +		deadline =3D jiffies + timeout;
> +
> +	usb_serial_generic_wait_until_sent(tty, timeout);
> +	if (signal_pending(current) || tty_io_error(tty))
> +		return;

[Severity: Medium]
Can a USB disconnect or control-transfer error still fall through into
the drain sleep and stall tty_lock?

mxuport_tx_empty() returns true on any mxuport_recv_ctrl() error (such as
-ENODEV), so usb_serial_generic_wait_until_sent() exits immediately as if
the transmit queue had drained.  During close(), tty_release() holds
tty_lock(tty) across mxuport_wait_until_sent(), which prevents
usb_serial_disconnect() from running tty_port_hangup() to set
TTY_IO_ERROR:

CPU0                              CPU1
tty_release()
  tty_lock(tty)
  ... -> mxuport_wait_until_sent()
                                  usb_serial_disconnect()
                                    serial->disconnected =3D 1
                                    tty_port_tty_vhangup()
                                      __tty_hangup()
                                        tty_lock(tty)  <-- blocks
    mxuport_tx_empty() -> -ENODEV -> true
    tty_io_error(tty) is still false
    schedule_hrtimeout()          <-- stalls close and disconnect

Because mxuport_wait_until_sent() neither checks serial->disconnected nor
distinguishes a failed RQ_VENDOR_GET_OUTQUEUE transfer from txlen =3D=3D 0,
it sleeps while holding tty_lock(tty) (up to ~30 s at 50 baud on G1,
serialized across ports), stalling disconnect teardown on the USB hub
thread.  A disconnect arriving after this check also cannot wake
schedule_hrtimeout().

> +	now =3D jiffies;
> +	if (timeout && time_after_eq(now, deadline))
> +		return;
> +
> +	delay_ns =3D DIV_ROUND_UP_ULL((u64)frames * frame_bits * NSEC_PER_SEC,
> +				    baud);
> +	if (timeout)
> +		delay_ns =3D min_t(u64, delay_ns,
> +				 jiffies_to_nsecs(deadline - now));

[Severity: Medium]
Can an unvalidated custom BOTHER baud rate cause mxuport_wait_until_sent()
to sleep for nearly half an hour when timeout is zero?

mxuport_set_termios() sends tty_get_baud_rate(tty) to the device without
clamping to a supported minimum or updating tty->termios via
tty_encode_baud_rate() on failure.  A local user who sets BOTHER with
c_ospeed =3D 1 via TCSETS2 and then calls TCSETSW (which invokes
wait_until_sent(tty, 0) while holding tty_write_lock) triggers an
uncapped 1,548-second sleep for 12-bit frames on G1 even when no bytes
were transmitted.

Clamping the baud rate in mxuport_set_termios() and capping the drain
delay when timeout is zero would prevent this.

[ ... ]

> +	expires =3D ktime_add_ns(ktime_get(), delay_ns);
> +	while (!signal_pending(current)) {
> +		set_current_state(TASK_INTERRUPTIBLE);
> +		if (!schedule_hrtimeout(&expires, HRTIMER_MODE_ABS))
> +			break;
> +	}

[Severity: Medium]
Should mxuport_wait_until_sent() avoid sleeping for the full 129-frame
worst case when no data is in flight or TX was just purged?

This loop sleeps unconditionally once txlen is zero, so idle, RX-only,
and purged ports all pay the full G1 FIFO drain delay (134 ms at 9600
baud, 25.8 s at 50 baud) on every close(), TCSETSW, or tcdrain().  In
tty_port_close_start(), a TCO-stopped port calls mxuport_flush_buffer()
specifically to avoid blocking on a stalled port before calling
tty_wait_until_sent(), yet still stalls for the full drain window;
short-packet workloads and 16-port G1 devices closing ports sequentially
incur the same penalty.

Also, schedule_hrtimeout() passes zero slack to
schedule_hrtimeout_range(), disabling timer coalescing during
millisecond-to-second sleeps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com?part=3D7
