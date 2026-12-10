Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918094;
	b=WVwbswVXS5by88O5IZNXxQ88haZoc4z9oF2dQfu4F/meli1g0Jb0iodhSj1IXyZ9TRXD
	 mFvDagbS/1SWwV5QgmZ5/lxur08lSVW7wECTTuMNxbydP2dBiii7wx7UwAIExCQr+6nvS
	 7yzfCNzQsfd5O96QnBDNorX9Gybnsvlikcw4loOkbplMKbRoGl0/gwM6SAsfd+sPu5tsw
	 KOPNIlIFEg4I0IV/qVc5Agg85xdOlpkJT8uH6WIcRstj+2dw3r9Y6p77Z28wiJ4c1EmsE
	 PuGcblJ5i1bdkmvoRwuHsw3FINwSv9+Tuqywq+GRNH1ZfNFj3CVzIG0cQd6q3iO7NSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=epmIC9ETNIECBbpP8wY+GI+x/68G2cp6FuaxmXvzgAc=;
	b=AEsNQ0jOkxd45ZYEcUUXSnlWidIZwEc8Rz90Pop0gJDrhhkE0OfaC71PAfeBkRRT7nZe
	 Ih4IEOsU1kTcLbkmIN3P/AbWR4lZcB4gMZTVhwq6UJnyZDKcXDXKYOv9/AphIy9ygGXO3
	 MalMVnl1peW2nW+4A/Vh5IyM/ol3TC5PBafNivxJ8Dr890ocBKBHQtz8fFDdZ2feARH6H
	 8zJ5EfSkBX9Yy5o5A1oFUU7fyIT8skptNb0s8doUCYnzdNJwytU2hVA4OXiY1fGCAZfaN
	 AGgFPkLjtsqfV05EBhY2iOdkSlaqVxGwNl7zF8da2VZ1AEyahRDxGnH9xzANcNBa6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+IDLFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C23F606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 15:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+IDLFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DA31F0092B;
	Thu, 10 Dec 2026 15:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918094;
	bh=epmIC9ETNIECBbpP8wY+GI+x/68G2cp6FuaxmXvzgAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kh+IDLFXzOikgZTRbZeU6FlYra0Wkh7Q/2IKxMdfiafHzUR5/K4fhK/T5Qc7Pm091
	 ML1TNncJWSHo8/isdm75cxAFGpaFezd8NwpekSO/3+zjOSG9kKU6A384K3UrdcK+cs
	 hzU+f6BoyiNbZIPzGgPiwq1NKkbp23WZhBV4/YEncSmhnfM0U/G06X0HgWy2wQ+379
	 u1YcPxGe9eyu8O7ZXfVkVEvmQOWX/yhr/rNtYK89eDGw/TH7rt8Czw5qIsJ9A2eN4T
	 VVz7R3ihEB6DMCvxLm9TGJH9BGsItMAEVlYV5nBnZluON5XV2LjokLBMxAYUAdAObq
	 B+9P6TCTeH6bg==
Message-ID: <sashiko-outbox-261521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: cdc-acm: do not delay TTY write wakeups behind
 RX error cooldown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chinmay Singhania" <chinmay.singhania@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210154209.78149-1-chinmay.singhania@gmail.com>
References: <20261210154209.78149-1-chinmay.singhania@gmail.com>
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
Date: Thu, 10 Dec 2026 15:54:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: cdc-acm: acm_suspend() -EBUSY on EVENT_TTY_WAKEUP wedges
  zero-delay PM
--

commit 0387d8bc37494fc3bab6fc8ed015eb0367a9e9d5
Author: Chinmay Singhania <chinmay.singhania@gmail.com>

USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown

This commit moves tty_port_tty_wakeup() from acm->dwork onto a dedicated
acm->wakeup_work so bulk-OUT wakeups are not delayed by RX error cooldowns
or stall recovery, and keeps EVENT_TTY_WAKEUP in acm->flags to handle
suspend and resume.

> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 86e43d322ddf6..db9bdd92c7d94 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c

[ ... ]

> @@ -1691,7 +1698,7 @@ static int acm_suspend(struct usb_interface *intf, =
pm_message_t message)
> =20
>  	spin_lock_irq(&acm->write_lock);
>  	if (PMSG_IS_AUTO(message)) {
> -		if (acm->transmitting) {
> +		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
>  			spin_unlock_irq(&acm->write_lock);
>  			return -EBUSY;
>  		}

[Severity: Medium]
Can returning -EBUSY while EVENT_TTY_WAKEUP is set leave the USB device
permanently stuck in RPM_ACTIVE when autosuspend_delay_ms is 0?

Unlike acm->transmitting, no runtime PM reference is held for
EVENT_TTY_WAKEUP.  acm_write_done() drops the interface reference via
usb_autopm_put_interface_async(acm->control) and queues pm_wq before
acm_write_bulk() schedules acm->wakeup_work:

CPU0                                CPU1 (pm_wq)
acm_write_bulk()
  acm_write_done()
    usb_autopm_put_interface_async()
  set_bit(EVENT_TTY_WAKEUP, ...)
  schedule_work(&acm->wakeup_work)
                                    usb_runtime_suspend()
                                      acm_suspend()
                                        test_bit(EVENT_TTY_WAKEUP, ...)
                                        return -EBUSY
                                      usb_mark_last_busy(udev)
                                    rpm_suspend()
                                      pm_runtime_autosuspend_expiration()
                                        -> 0 (autosuspend_delay =3D=3D 0)
                                      pm_runtime_cancel_pending() <-- stuck
acm_wakeup_work()
  test_and_clear_bit(EVENT_TTY_WAKEUP, ...)
  tty_port_tty_wakeup()

When acm_suspend() returns -EBUSY, usb_runtime_suspend() updates last_busy
and relies on rpm_suspend() to retry.  With autosuspend_delay_ms at 0,
pm_runtime_autosuspend_expiration() returns 0 because expires is not after
ktime_get_mono_fast_ns(), so rpm_suspend() cancels any pending retry.

Because acm_wakeup_work() clears EVENT_TTY_WAKEUP without dropping a
runtime PM reference, the device stays in RPM_ACTIVE until unrelated USB
activity occurs.  Holding a runtime PM reference until acm_wakeup_work()
clears EVENT_TTY_WAKEUP would avoid returning -EBUSY without a follow-up pu=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210154209.7814=
9-1-chinmay.singhania@gmail.com?part=3D1
