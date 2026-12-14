Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280062;
	b=2sFhjd2j3oY26ZxJrRVRMOiE4ifnnOBXk7Skpw7PDPBxAM3x/59e5KWpbckuZCQFn8c5
	 d/NI7QXHNIw0JS4RRE4qeq9/KAbD6o0ihLFCrFMbfMuNdXWfW94wmkhZuhO1bd376Czhh
	 N5icsj7DRNvCC7p0ZKZSuRunrGof/R5YQTGtsnNikAnIYOZfs/AzIo+Hku9QzVd/Ib0T0
	 WJ9O64Os4MKmH4ijP06/n5xY/z+rhgzyR44GOtDMXCHzgFOnzSQ/CHVTSWGnW9++jRI6w
	 AY4xzsHhR9YLexysDdYDzhKKEVORXVx/jmqv6KGeThdzWLfutEK0K+9iqCvn3I72Dyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/xXAkzf8BB7BtG6UdrBqVKi5Pq4gJ1mgwP/5Vf4+IYI=;
	b=5EWv+PZXPX92WYW8xKbLhjkF0iAS7iybdFfFDNYpe1cg9ReIMqFmcok5Hf4aW+Hc9ySh
	 6xIXH7lrCtACwdpaqbIGBTZ0yFlajEj6NN87IIhyvWgd3fkpjYL/2KtNTqjOIULKG/TfJ
	 UOTgs5geiRou6wO74YB8QCi3g4T79bPX3Vr8C548Jr8tu5vKc1tABZ5GfbYpXhm7kRP6W
	 BVV4u+L1sat63cr9J/F5nRdNdlyTuifhPkaMhS0esKD4ZYo4IpwdGdYv+HhQuS/PpCknR
	 4SK14zue3NqNjxrUFjPEOTuJFMHiJJLnlcjJCxe4kHkqzagoq3EEaQS+mVaCGI0+dsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5ApcH3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E558606A69C
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 20:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5ApcH3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C861F00936;
	Mon, 14 Dec 2026 20:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280062;
	bh=/xXAkzf8BB7BtG6UdrBqVKi5Pq4gJ1mgwP/5Vf4+IYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5ApcH3W/DspJx3rrXcRudHKl8mB0pnPHNEBrcp4hnT93poCHifVCqCmBRBgtFY2r
	 +cG/m1AxirNrC+/mchiBWkffTS8TBXvWRVE7LLdsqsUoB1JGdrBlYHyRuJ4zMUaK0W
	 zSjtw53NT4plsUyCeJeUlUi9m5TnzvYX2clPn+vV1YvdW3XhuF3VrC7CM26oIy1LFd
	 ji+QqT61XyhPA81UlX0pieAl+9/ktbIRRg8iUUJ9JsdYmB9OIN+jMr/oTOzOY2kmTT
	 l53tK7fMnY87Vpgeg8Gwf/70nRkd6cuejCY/iNkw4AGO3a4G7e1i35ibHjEbLKqdSE
	 XJ87Tp7J7AWcA==
Message-ID: <sashiko-outbox-269433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] usb: chipidea: fix race between probe and role
 switch requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Dolcini" <francesco@dolcini.it>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214200759.6759-1-francesco@dolcini.it>
References: <20261214200759.6759-1-francesco@dolcini.it>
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
Date: Mon, 14 Dec 2026 20:27:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: chipidea: ci_hdrc_probe() tears down resources with
  shared IRQ active
--

commit cea0b5cc824f4af2a38d3ae634dd777619ba3a52
Author: Francesco Dolcini <francesco.dolcini@toradex.com>

usb: chipidea: fix race between probe and role switch requests

This commit delays usb_role_switch_register() in ci_hdrc_probe() until
after the initial role is started and the interrupt is requested, using a
new ci->use_role_switch flag for earlier checks.

> diff --git a/drivers/usb/chipidea/core.c b/drivers/usb/chipidea/core.c
> index 9d2e478340a97..97e5977bfda5d 100644
> --- a/drivers/usb/chipidea/core.c
> +++ b/drivers/usb/chipidea/core.c

[ ... ]

> @@ -1205,6 +1193,21 @@ static int ci_hdrc_probe(struct platform_device *p=
dev)
>  	if (ret)
>  		goto stop;
> =20
> +	if (ci->use_role_switch) {
> +		ci_role_switch.set =3D ci_usb_role_switch_set;
> +		ci_role_switch.get =3D ci_usb_role_switch_get;
> +		ci_role_switch.allow_userspace_control =3D true;
> +		ci_role_switch.fwnode =3D dev_fwnode(dev);
> +		ci_role_switch.driver_data =3D ci;
> +		ci->role_switch =3D usb_role_switch_register(dev,
> +							   &ci_role_switch);
> +		if (IS_ERR(ci->role_switch)) {
> +			ret =3D PTR_ERR(ci->role_switch);
> +			ci->role_switch =3D NULL;
> +			goto stop;
> +		}
> +	}
> +
>  	ret =3D ci_extcon_register(ci);
>  	if (ret)
>  		goto stop;
> @@ -1228,7 +1231,6 @@ static int ci_hdrc_probe(struct platform_device *pd=
ev)
>  stop:
>  	if (ci->role_switch)
>  		usb_role_switch_unregister(ci->role_switch);
> -deinit_otg:
>  	if (ci->is_otg && ci->roles[CI_ROLE_GADGET])
>  		ci_hdrc_otg_destroy(ci);
>  deinit_gadget:

[Severity: Medium]
Can ci_irq_handler() run against freed gadget endpoints and DMA pools if
usb_role_switch_register() fails?

Moving usb_role_switch_register() after devm_request_irq() routes its
error path (for example -ENODEV when CONFIG_USB_ROLE_SWITCH is disabled
with a usb-role-switch DT property) to stop: while ci_irq_handler() is
still registered as a devm-managed shared IRQ.

At stop:, ci_hdrc_otg_destroy() disables ci->irq, destroys ci->wq without
clearing it, and re-enables ci->irq before returning.  Next,
ci_hdrc_gadget_destroy() calls udc_stop(), which frees endpoints and DMA
pools without updating ci->role, before devres frees ci->irq:

CPU0 (probe unwind)               CPU1 (<hardirq>)
ci_hdrc_probe()
  usb_role_switch_register() fails
  goto stop
  ci_hdrc_otg_destroy()
    disable_irq(ci->irq)
    destroy_workqueue(ci->wq)
    enable_irq(ci->irq)
  ci_hdrc_gadget_destroy()
    udc_stop()
      destroy_eps(ci)
      dma_pool_destroy(...)
                                  ci_irq_handler()
                                    udc_irq()  <-- use-after-free

In OTG FSM mode, ci_irq_handler() can also queue work on the destroyed
ci->wq, or access registers after PHY shutdown.  Calling devm_free_irq()
before stop: on error paths after devm_request_irq() succeeds would avoid
running the handler during probe teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214200759.6759=
-1-francesco@dolcini.it?part=3D1
