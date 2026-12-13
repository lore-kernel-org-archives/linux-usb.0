Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153631;
	b=S5aky3PKuVf4TN+56h3I/na7UQIYA6UzL6/dYdA1FVAZVwLzhSJ1oVZNzbA+r9Cx9MPS
	 wABgoCjllkzUZlQBi6Guo+ay8qvX9EVrBAa0Lwiw7lrUD2ZYbLZrWJMvuZbYcE1oNbh8S
	 LuWJiOQiwF15vN/FZV7JovhRVAY2a8V5Lg3/fNkTxgYFMUqPtGcL+RsXky6Ei5pvhTZgj
	 3kK8SY8gIOuTY86RC9mvXBBwoOy6iPpz2RwYaijDTd7I0ZYSSoy5FmvfDseUt0EMgSVyW
	 tpyjyzCX1/RCcOgKQDIPgRHJYCUtZFxXadYn3S/qz046oJihhgYdwuy2k19NoDr0Enw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PJadG9mJ3NtsABwhueHge//xqgbsfbrqndbKqvmz2g0=;
	b=hc5MSf+jKIrCyQaznocPdy7xjyJJ259eVbcDN+Nb2sQ3SB/GpWnX7QqTlF4L1iRgPLP1
	 axls21izm/Q+F5gvgG7M5O14UCNyeepYUdk+McQ6uDWqk+mG44xkAZDxV6WFy/tnoNoPi
	 CQBXdze+x0Urytlip95qPFg3ANx+kg/JbWf7TSEoUHSzSYKj4ZLy6+WFZxoDOFNXVlBrk
	 /ZIhmCQa3YLHO+ez+umI6vtgiGcoiSoohbW2R3ARDsY1/CnRDF+LcEF7vIWAffEv9Ua8V
	 KjduSPd+26TRv1OdUGHQBktXwHDcNWTc/EnZPDf5nKYhkNBOdG0nL6IN9MGQf3KNvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf8DOLMv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE478606A31D;
	Sun, 13 Dec 2026 09:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf8DOLMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DA21F00936;
	Sun, 13 Dec 2026 09:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153631;
	bh=PJadG9mJ3NtsABwhueHge//xqgbsfbrqndbKqvmz2g0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hf8DOLMvRaoCusAiS72DBktlVxIY2XDDms37QCqI5VRo6caTvyDwCnhYJHcl3JHeg
	 E8c/386IpuyCSW0qlQG13MRm2gVunI4P7Dm5dlt/5eRhZdglElYRhdtfuSI3Ue/ykr
	 XJokbCEhwYalwDUjcmwbKrdYsWwCvC+WHrhtpW/CnkhtV8MKSIITp7LKmeF3QdkIoo
	 ZFtT3xjZo5JRJKzKJoN9YOKZ/Dn5RyitdbXId0cjpt0IZnD0ENnv8MNYcU4sS+93US
	 PiEr6XmVL8kWaTQctP/AyiGn3xUt+g1Ixif+Pl10Ar6I2jMyjTv5Mlvm5DleD9PkyK
	 eSLFFkVGdcOPw==
Message-ID: <sashiko-outbox-266539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] usb: gadget: udc: Add usb_udc_vbus_handler_sync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-5-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-5-6760cea7bdb0@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:20:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: gadget: udc: usb_udc_vbus_handler_sync() ignores pending
  vbus_work
- [Low] usb: gadget: udc: usb_udc_vbus_handler_sync() omits locking
  constraints in doc
--

commit 7441f7e892b54ee3f2a652f94c275849da4e2403
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: gadget: udc: Add usb_udc_vbus_handler_sync()

This commit adds usb_udc_vbus_handler_sync() to update the UDC VBUS state
and run gadget connect or disconnect synchronously from sleepable context.

> diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
> index bc48d0479ff73..6bbcfa3263bc4 100644
> --- a/drivers/usb/gadget/udc/core.c
> +++ b/drivers/usb/gadget/udc/core.c
> @@ -1193,6 +1193,28 @@ void usb_udc_vbus_handler(struct usb_gadget *gadge=
t, bool status)
>  }
>  EXPORT_SYMBOL_GPL(usb_udc_vbus_handler);
> =20
> +/**
> + * usb_udc_vbus_handler_sync - process a VBUS change before returning
> + * @gadget: gadget whose VBUS status changed
> + * @status: new VBUS status
> + *
> + * Use from sleepable context when the UDC must complete the gadget's
> + * disconnect callback before losing access to its endpoint registers.
> + */

[Severity: Low]
Should this kernel-doc document the locking rules for
usb_udc_vbus_handler_sync()?

struct usb_udc and udc->connect_lock are private to core.c, so UDC drivers
rely on the kernel-doc for locking rules.  Unlike usb_udc_vbus_handler(),
which defers to udc->vbus_work (and is called from ci_udc_start()), this
helper takes udc->connect_lock and calls pullup() and disconnect() inline.

Calling it from callbacks that already hold udc->connect_lock (udc_start(),
udc_stop(), pullup(), udc_async_callbacks(), or disconnect()) will
self-deadlock.  Calling it while holding a driver lock taken in those
callbacks or in endpoint disable/dequeue paths will cause an ABBA deadlock.

> +void usb_udc_vbus_handler_sync(struct usb_gadget *gadget, bool status)
> +{
> +	struct usb_udc *udc =3D gadget->udc;
> +
> +	if (!udc)
> +		return;
> +
> +	mutex_lock(&udc->connect_lock);
> +	udc->vbus =3D status;
> +	usb_udc_connect_control_locked(udc);
> +	mutex_unlock(&udc->connect_lock);
> +}

[Severity: Low]
Can a pending udc->vbus_work still run after usb_udc_vbus_handler_sync()
returns?

Unlike gadget_unbind_driver() and usb_del_gadget(), this does not cancel
udc->vbus_work before locking udc->connect_lock.  If a driver mixes the
async and sync handlers and ops->pullup(gadget, 0) fails (leaving
gadget->connected set), a queued work item can run after the UDC stops:

CPU0                                 kworker
usb_udc_vbus_handler_sync(g, false)
  mutex_lock(&udc->connect_lock)
  udc->vbus =3D false
  usb_udc_connect_control_locked()
    ops->pullup(g, 0) -> error
  mutex_unlock(&udc->connect_lock)
(UDC stops controller)
                                     vbus_event_work()
                                       mutex_lock(&udc->connect_lock)
                                       usb_udc_connect_control_locked()
                                         ops->pullup(g, 0)  <-- UDC stopped

There is also a data race on udc->vbus: usb_udc_vbus_handler() writes
udc->vbus without udc->connect_lock, and usb_udc_connect_control_locked()
re-reads it, so a concurrent usb_udc_vbus_handler(gadget, true) can make
usb_udc_vbus_handler_sync(gadget, false) connect instead of disconnecting.

Either cancel udc->vbus_work before locking udc->connect_lock (and
synchronize udc->vbus updates or pass status directly), or document that
drivers must not mix the async and sync VBUS handlers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v1-0-6760cea7bdb0@yahoo.com?part=3D5
