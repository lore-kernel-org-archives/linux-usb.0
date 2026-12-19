Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673058;
	b=pHpbu1kS5KQJwtaqQ02rVMq68Jb1bl54YfMGpaprKXHtQA9gWjZKTEWh+ujEwV0Sb8zC
	 O34PnAeMVvzHvH1TWBOHEFUbhw7CJYbvtH+3vEHuMp0Zye3jcfk44w1+RyUSNQcXSoTWk
	 twvGb0Z37lR4sE0gkn1lhwVSjpSR5ewRAvrLJYBpvQu7Vf9JPn3GKJKPT18QTW4JBmDd8
	 uRsgVcIKNgjH0B+vw6unXPpQJV0AVlfhGNG+88cLBiX9FESx0to1g/Wy6Lr+V5IEcVq4U
	 7v4jJKl0GmWL95admlqj81BlKafBOHcEP3MmynpfROlJWDCanUN2T3zt/OdKsMCg64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7GD57AkeNKX3SpcwXbU74Wbgt0DkjP3ll8+ztM1A7eY=;
	b=TmdB+hHBLMkRMS3m7/h79MA2XB3UU37N8djRYdNk54J3bYZqvm9OWa9yejNuxoHR4f4M
	 D6Wj25vODgpJEVZ/5qqjiNJiFM+pGO4OTaJQzFwwS2rb6LqtG4BzKoFQzEGgpv0favDXJ
	 cDVO6lDlr/f/OJG3ABoCTxb9YdU2SDCbmt/pWXcWERTR9qiryGgwL/BkjwEiqYU3z6xRY
	 YVOJLuUnE/t3at9zfmRkhL/YmWQ9vG4f8SLgpxdLAdlf2fIpsaA0huwzVmzot/r/qBuiK
	 DTvRw2YsJPLwY9qRaO1PetsYhPjsqqwhlaH0ZTLPKJ5EpCFthvGTiJsFrlzxM5kDheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+AEVdck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC70606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+AEVdck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4E11F000D9;
	Sat, 19 Dec 2026 09:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673057;
	bh=7GD57AkeNKX3SpcwXbU74Wbgt0DkjP3ll8+ztM1A7eY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b+AEVdckCc4Cy2KKTrsdqe7FQ3clk1LUjYXnKjfOoyhpb+StMxkVhYA5LlR9EknjZ
	 wBwMYLRDI120pzxL7QPzK5p+DCXEidGYmzpYvC4qr/DEmU4AvbHhdHumpmQ7AKB9tL
	 +tc3mRUEnsVKQMH706F2wVw8BfITHmZ27SvuGFfcI9nXtbv0a0CQQbgHTxejxr9hk1
	 vzOkshf0PiBoU6WOBJaJQX3gYrQ9XiZGIHSBR6i+utmGHGK2oLwXmM+s6AI3ktjj4u
	 SUfIJU2/su0gKoC3KBalusVc4lZx1HzjKOqk6lxvMSB40/csaEOFV6jnd/ac+hc9iI
	 3oE+8kZ8rIgjg==
Message-ID: <sashiko-outbox-279281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: phy: twl6030-usb: disable usb3v3 before
 releasing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
References: <1795076108884-14-6a4060a6@mail.zgclab.edu.cn>
 <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 09:37:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: phy: twl6030-usb: unsynchronized twl->asleep race on
  usb3v3 transitions
- [Low] usb: phy: twl6030-usb: Fixes trailer cites wrong introducing
  commit
--

commit 3d32cfdbc40002cb98a996bc84b714af5b22e935
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

> usb: phy: twl6030-usb: disable usb3v3 before releasing it
>
> The VBUS and ID interrupt handlers enable usb3v3 and record the state in
> twl->asleep, but both remove and the probe error path only call
> regulator_put(), which warns on the still-held enable count and leaves the
> LDO powered. Unbinding with a cable connected therefore leaks the enabled
> rail and pollutes dmesg with the enable_count warning.
>
> Disable usb3v3 on teardown when twl->asleep indicates it was enabled, and
> make twl->asleep track the enable state accurately: only enable the
> regulator when it is not already enabled, and set asleep only after
> regulator_enable() succeeds. This keeps the enable count balanced when the
> interrupt fires repeatedly or the enable fails.
>
> Fixes: c33fad0c3748 ("usb: otg: Adding twl6030-usb transceiver driver for=
 OMAP4430")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

[Severity: Low]
Should the Fixes tag cite 6dc2503b81a0 ("usb: otg: enable regulator only on
cable/device connect") instead?

Commit c33fad0c3748 ("usb: otg: Adding twl6030-usb transceiver driver for
OMAP4430") enabled usb3v3 unconditionally in twl6030_usb_ldo_init() and did
not touch usb3v3 or twl->asleep in the IRQ handlers.  The IRQ-handler
regulator_enable() calls and twl->asleep tracking fixed here were introduced
by:

  Fixes: 6dc2503b81a0 ("usb: otg: enable regulator only on cable/device con=
nect")

> diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6=
030-usb.c
> index e6b027c2c514b..4ac885613d30b 100644
> --- a/drivers/usb/phy/phy-twl6030-usb.c
> +++ b/drivers/usb/phy/phy-twl6030-usb.c
> @@ -215,11 +215,14 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_=
twl)
>  						CONTROLLER_STAT1);
>  	if (!(hw_state & STS_USB_ID)) {
>  		if (vbus_state & VBUS_DET) {
> -			ret =3D regulator_enable(twl->usb3v3);
> -			if (ret)
> -				dev_err(twl->dev, "Failed to enable usb3v3\n");
> +			if (!twl->asleep) {
> +				ret =3D regulator_enable(twl->usb3v3);
> +				if (ret)
> +					dev_err(twl->dev, "Failed to enable usb3v3\n");
> +				else
> +					twl->asleep =3D 1;
> +			}
> =20
> -			twl->asleep =3D 1;
>  			status =3D MUSB_VBUS_VALID;
>  			twl->linkstat =3D status;
>  			ret =3D musb_mailbox(status);

[Severity: Medium]
Can concurrent runs of twl6030_status_work() and the threaded IRQ handler
still race on twl->asleep and leave twl->usb3v3 with an unbalanced enable
count?

twl6030_usb_probe() enables the IRQs before scheduling twl6030_status_work(=
),
which invokes twl6030_usb_irq() and twl6030_usbotg_irq() directly from a
workqueue thread without locking.  Because regulator_enable() sleeps across
I2C transfers before twl->asleep is updated, the two contexts can interleav=
e:

kworker                           twl6030_irq_thread
twl6030_status_work()
  twl6030_usb_irq()
    if (!twl->asleep)
    regulator_enable(...)
      <sleeps in I2C>
                                  twl6030_usb_irq()
                                    if (!twl->asleep)
                                    regulator_enable(...)  <-- double enable
                                    twl->asleep =3D 1
    twl->asleep =3D 1

With enable_count at 2 while twl->asleep is 1, disconnect or
twl6030_usb_remove() only disables twl->usb3v3 once, leaking an enable count
and triggering the WARN_ON() in _regulator_put().  The same unlocked
check-then-act in twl6030_usbotg_irq() and the disconnect branch of
twl6030_usb_irq() can also double-disable or reorder enable and disable.

Serializing twl->asleep and twl->usb3v3 transitions with a mutex in struct
twl6030_usb would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179767240621.12124.=
2249534024608629775@mail.zgclab.edu.cn?part=3D1
