Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680589;
	b=Jl24Xq/0AzzCYBjFicf/CDHS1y1b8/DSkFOHAPZXjiUiTo88m8z60VG3TDkjT4H1qXg2
	 ZTHfyn6YZZwc4VOuE0KrpLxKKcfQLs5ifBNIAr1hJGgS8m1eim4r29eP7T3pECjyKy4Fy
	 JS16nppnMUvKne1yV9aAmPlgOT/Hsh+Eoe6gMVxxUxzuWSezn25wsHTaSv9HwESOaW+In
	 z1Awpb0ct5v8GNgo9fdOJVIO+91bkaoZFdUPOoOYMekyw5ySoU9a8Lrv4H8phmmyGFt6C
	 nDMoDlzvRQGOWfjOtiiqGOW1DkT+y9/K/o/LVM1x5XtVSC8gT+LDxd3JOk0qgI83jjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jQw+28RC1kx/53YkNu/Vs8Ho4p5+D2dphAXOzBrw2a0=;
	b=SXW92F5IYnz9uGpfnXNiwOsb71WW3nOw+YrZo4sR2EUiP2vbrFmFb3n+kwDmWtKPmE3r
	 C1oh8PDakJfsEdu6UictOw7VpGqVs4wSvL0ZWNralm76I+PJ+0aXolRZh+UOwp0QCf68c
	 VWWtW3iyXvYc5Rbp6N+aCZCGys2NlfYCngpFcRh55KwK9giKtegxYX1qTWxv+vUG7ZH21
	 K/AheOuUyfqISPQSSCl4K0+c71ZChvivvAXbe0/jxVrqljbvwCrOJTtEcGr5gSwvk/nj1
	 KzlLbZP3Xq5L6+nwfdO9ugV3SmovF3UrcrjYMHk4TmG6l6AHjIoywqs1Pay9sgyJlJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTGPGtgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30469606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 11:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTGPGtgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2BD1F000D9;
	Sat, 19 Dec 2026 11:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680588;
	bh=jQw+28RC1kx/53YkNu/Vs8Ho4p5+D2dphAXOzBrw2a0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gTGPGtgow0DkISQAU5z2InZe7f44nXkrEU95L9506Ut9DnkB73KJABRGOdBMA7j9O
	 MLQDnw8hdPFax758Sy67o/6XITes4LaxKRz+YS2/VN3oLIiueIcTg0XNC+iXRn/LXd
	 gTXnGV5yeVqW3mqBIT/qALFFyQCX+QTiSmk2cOgo4DB9tPnfeFXmuYfItk3TXhraSk
	 o6ItheST6utySC1fuuDDL866XyMkL9gN1EY59dSisPbeDHBNDN6h6g/lf5FG9iXClE
	 e3iVobVktumkvLeBAWwZB4PAGelj9w+EeZ0O32VQ+f9xJekQX1aODFB8Nbib+8CU03
	 AzC2EbJGCg5Hg==
Message-ID: <sashiko-outbox-279410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: phy: twl6030-usb: disable usb3v3 before
 releasing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
References: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
 <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 11:43:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: phy: twl6030-usb: unlocked asleep reset after IRQ
  request in probe()
- [Medium] usb: phy: twl6030-usb: narrow regulator_lock scope allows
  link/power inversion
--

commit aaf0befe171285ccb6f4bb11c8e78d725ccaadba
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

usb: phy: twl6030-usb: disable usb3v3 before releasing it

This commit adds a mutex to serialize twl->asleep and usb3v3 regulator
transitions, guards regulator_enable() with !twl->asleep, and disables
usb3v3 on the probe error and remove paths when twl->asleep is set.

> diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6=
030-usb.c
> index e6b027c2c514b..8273331afe747 100644
> --- a/drivers/usb/phy/phy-twl6030-usb.c
> +++ b/drivers/usb/phy/phy-twl6030-usb.c

[ ... ]

> @@ -215,11 +217,16 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_=
twl)
>  						CONTROLLER_STAT1);
>  	if (!(hw_state & STS_USB_ID)) {
>  		if (vbus_state & VBUS_DET) {
> -			ret =3D regulator_enable(twl->usb3v3);
> -			if (ret)
> -				dev_err(twl->dev, "Failed to enable usb3v3\n");
> +			mutex_lock(&twl->regulator_lock);
> +			if (!twl->asleep) {
> +				ret =3D regulator_enable(twl->usb3v3);
> +				if (ret)
> +					dev_err(twl->dev, "Failed to enable usb3v3\n");
> +				else
> +					twl->asleep =3D 1;
> +			}
> +			mutex_unlock(&twl->regulator_lock);
> =20
> -			twl->asleep =3D 1;
>  			status =3D MUSB_VBUS_VALID;
>  			twl->linkstat =3D status;
>  			ret =3D musb_mailbox(status);
> @@ -232,10 +239,12 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_=
twl)
>  				ret =3D musb_mailbox(status);
>  				if (ret)
>  					twl->linkstat =3D MUSB_UNKNOWN;
> +				mutex_lock(&twl->regulator_lock);
>  				if (twl->asleep) {
>  					regulator_disable(twl->usb3v3);
>  					twl->asleep =3D 0;
>  				}
> +				mutex_unlock(&twl->regulator_lock);
>  			}
>  		}
>  	}

[Severity: Medium]
Can the narrow scope of twl->regulator_lock allow twl6030_status_work()
and the threaded IRQ handlers to invert the link and regulator states?

Both twl6030_usb_irq() and twl6030_usbotg_irq() read hardware state,
update twl->linkstat, and call musb_mailbox() outside twl->regulator_lock.
Starting from a connected state (twl->asleep =3D=3D 1), a disconnect in
twl6030_status_work() can race with a reconnect in twl6030_irq_thread():

kworker                             twl6030_irq_thread
twl6030_status_work()
  twl6030_usb_irq()
    VBUS_DET clear
    twl->linkstat =3D MUSB_VBUS_OFF
    musb_mailbox(MUSB_VBUS_OFF)
                                    twl6030_usb_irq()
                                      VBUS_DET set
                                      mutex_lock(&twl->regulator_lock)
                                      twl->asleep =3D=3D 1, skip enable
                                      mutex_unlock(&twl->regulator_lock)
                                      twl->linkstat =3D MUSB_VBUS_VALID
                                      musb_mailbox(MUSB_VBUS_VALID)
    mutex_lock(&twl->regulator_lock)
    regulator_disable(twl->usb3v3)    <-- active link loses power
    twl->asleep =3D 0
    mutex_unlock(&twl->regulator_lock)

With the new !twl->asleep guard, the reconnect skips regulator_enable()
and the stale disconnect then powers off twl->usb3v3 while MUSB and
twl->linkstat report an active connection.  The same narrow locking in
twl6030_usbotg_irq() allows the same inversion, and a stale connect read
outside the lock can likewise re-enable usb3v3 after an unplug.

Since both handlers run in sleeping contexts and musb_mailbox() only
schedules work, holding twl->regulator_lock across the full bodies of
twl6030_usb_irq() and twl6030_usbotg_irq() would serialize the hardware
reads, link updates, and regulator transitions.

[ ... ]

> @@ -403,6 +418,8 @@ static int twl6030_usb_probe(struct platform_device *=
pdev)
>  err_free_irq1:
>  	free_irq(twl->irq1, twl);
>  err_put_regulator:
> +	if (twl->asleep)
> +		regulator_disable(twl->usb3v3);
>  	regulator_put(twl->usb3v3);
> =20
>  	return status;

[Severity: Medium]
Can the unlocked twl->asleep =3D 0 reset in twl6030_usb_probe() clobber an
early IRQ's regulator enable?

Right above the error labels, twl6030_usb_probe() clears twl->asleep
without holding twl->regulator_lock after both IRQs are already live:

drivers/usb/phy/phy-twl6030-usb.c:twl6030_usb_probe() {
    ...
	twl->asleep =3D 0;
	twl6030_enable_irq(twl);
    ...
}

twl6030_usb_remove() only masks TWL6030_USBOTG_INT_MASK, leaving
TWL6030_CHARGER_CTRL_INT_MASK unmasked across unbind/rebind, which
twl6030_irq_thread() maps onto irq2.  If twl6030_usb_irq() runs before
twl->asleep =3D 0, it enables twl->usb3v3 and sets twl->asleep =3D 1.

Probe then overwrites twl->asleep back to 0, desynchronizing it from the
regulator enable count.  This causes a double regulator_enable() or a
skipped regulator_disable() on teardown, leaving usb3v3 powered and
triggering WARN_ON(regulator->enable_count) in _regulator_put().

Removing the redundant twl->asleep =3D 0 assignment, since
devm_kzalloc_obj() already initializes it to 0 before IRQ registration,
would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179767994211.20068.=
17367957203254547627@mail.zgclab.edu.cn?part=3D1
