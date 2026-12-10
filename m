Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907548;
	b=yQ5S6BDnHxHj5r2X3qsKyeDMhYqY7j9T1f7eZAm4wAuLb1gpm9L02P5etwFNOBJI6DtB
	 OtAqgP+KAqr/k+9nBCBhsYPuSuOikz0oN43xZcA3w4ttYXjhKS+ZEgp2zwekcM2V3iJFP
	 1CW3OYhkHtd+Z/pAE/SPb0g9l5Plr8zJYhX2DTbXKIqQo9PnS9fkoRMNBaSMAtmfMMcEH
	 Wm2qJ3KF3GTPPhKSmp6VcolVxebBz3m6iQX5rCDTRa1PkKFIdrkcIItWxlxUgOEP9mNwG
	 rH4smj+TpO3fs/8ftO43HcGMd3f4ctLE/hdpIfl397gEwBPqc0Eg2cpvN0BCrC3YPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IUjhvsyZenp+GnEjlV7IZbEn8LOuGFEzh+6MrgzqDYM=;
	b=25JjEbdiSgSlRzJtJiGZpgEn5K4sDGbWLtnUF97II2+sYXSWXuLR+WLVOUCVT1S5zTLn
	 xSqDctT0sdM18yMlJ0HhRFQ0cMyZb41pi+U9XTThudVWdT3OmvHTAxHGSrMZV44wFDMFX
	 y8/FMuIgglF+MkGmwcJzM9gNe7NOF1zMtHYizVvnyMO6GPx0aG7TH0CTCYF5PFHnh7Obf
	 /Mtebc3oe877tLxJ1Wy/4En62TwXLMSoXlyWqsI7hAJ+FIqbu8hQW8MlhVeRdPy/clUUe
	 ggEIhHz0u3Obvds/o1PjO1livOyyQIQVGVlKCVNsoJiHNtcHrwuJY4UjgdKXyq8gFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU9bkmKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41760606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU9bkmKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63061F0092B;
	Thu, 10 Dec 2026 12:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907547;
	bh=IUjhvsyZenp+GnEjlV7IZbEn8LOuGFEzh+6MrgzqDYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bU9bkmKu9pruIZ9Zju5Aw8vD/eePehvrPyKYeme2jG7R/VG4cYua0JqVvWKE9r7LR
	 IjsYnCfjTOd1/M1YtHboo6XNz3ffo6ZLuxrv6JgyyvqtdZeFMzv0lyTC1t9/VRreSz
	 obfrerNePRERIiHWmQzAXW9Eeut3SKm6ZwvJWP644TGIcivwmMa2KE0+6DwhfOUTAp
	 EdlQbHZSZigrWIK6g0pS29+IcaRVHBpo3Szv6/IBCD4SFLYl5FbZnFxQ7aGQhP2CR3
	 CBYKbponTALGBpheadFj9EPayryJsJIApMIug+4GWXZplBBJ82iIX+SbMiiZBDT50p
	 7oxFrCjOir3Yw==
Message-ID: <sashiko-outbox-261103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] net: wwan: core: don't expose ports before their
 driver is ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com>
References: <20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 12:59:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: wwan: t7xx: missing ordering on usage_cnt in
  t7xx_port_wwan_recv_skb()
- [Low] wwan: wwan_create_port() exposes unready ports and alters gnss
  uevents
--

commit 604242a807ef3de999efbe89b08b4a6bb8c07f2b
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

net: wwan: core: don't expose ports before their driver is ready

This commit adds wwan_port_set_ready() to fail port opens with -EAGAIN and
suppress KOBJ_ADD uevents until the port driver finishes setup, and updates
all in-tree WWAN port drivers to call it.

Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882

[ ... ]

> diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7=
xx/t7xx_port_wwan.c
> index d2529df7592a7..73b894fdd5371 100644
> --- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
> +++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
> @@ -164,6 +164,8 @@ static void t7xx_port_wwan_create(struct t7xx_port *p=
ort)
>  							&wwan_ops, &caps, port);
>  		if (IS_ERR(port->wwan.wwan_port))
>  			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
> +		else
> +			wwan_port_set_ready(port->wwan.wwan_port);
>  	}
>  }

[Severity: Medium]
Can t7xx_port_wwan_recv_skb() still dereference a NULL port->wwan.wwan_port
on weakly-ordered architectures?

Unlike the other port drivers, CLDMA RX in t7xx is already running before
t7xx_port_wwan_create() runs, so incoming packets are gated only by
port->usage_cnt.  t7xx_port_wwan_start() uses a relaxed atomic_inc(), and
t7xx_port_wwan_recv_skb() uses a relaxed atomic_read() followed by a plain
load of port->wwan.wwan_port:

CPU0                    CPU1                    CPU2
t7xx_port_wwan_create()
  wwan_port =3D ...
  wwan_port_set_ready()
    ops_lock
                        wwan_port_op_start()
                          ops_lock
                          t7xx_port_wwan_start()
                            atomic_inc(usage_cnt)
                                                t7xx_port_wwan_recv_skb()
                                                  load wwan_port (NULL)
                                                  atomic_read(usage_cnt)
                                                  wwan_port_rx(NULL, skb)
                                                    <-- NULL deref

Because a control dependency does not order Load-Load pairs and the relaxed
atomic_inc() lacks release semantics, CPU2 can observe a non-zero usage_cnt
with a stale NULL port->wwan.wwan_port, causing a NULL pointer dereference
in wwan_port_rx().  Pairing release semantics on the usage_cnt increment wi=
th
atomic_read_acquire(&port->usage_cnt) and READ_ONCE(port->wwan.wwan_port)
would close this race.

> diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
> index 7097b58dafdea..0efe4b1225975 100644
> --- a/drivers/net/wwan/wwan_core.c
> +++ b/drivers/net/wwan/wwan_core.c

[ ... ]

> @@ -476,6 +477,9 @@ static int wwan_port_register_wwan(struct wwan_port *=
port)
>  	mutex_lock(&wwan_register_lock);
> =20
>  	__wwan_port_dev_assign_name(port, namefmt);
> +
> +	/* It's too early for ADD uevent, port driver may not be ready */
> +	dev_set_uevent_suppress(&port->dev, true);
>  	err =3D device_add(&port->dev);
> =20
>  	mutex_unlock(&wwan_register_lock);
> @@ -587,6 +591,9 @@ static int wwan_port_register_gnss(struct wwan_port *=
port)
> =20
>  	port->gnss =3D gdev;
> =20
> +	/* It's too early for ADD uevent, port driver may not be ready */
> +	dev_set_uevent_suppress(&gdev->dev, true);
> +
>  	err =3D gnss_register_device(gdev);
>  	if (err) {
>  		gnss_put_device(gdev);
> @@ -683,6 +690,26 @@ struct wwan_port *wwan_create_port(struct device *pa=
rent,
>  }
>  EXPORT_SYMBOL_GPL(wwan_create_port);
> =20
> +void wwan_port_set_ready(struct wwan_port *port)
> +{
> +	struct device *dev;
> +
> +	scoped_guard(mutex, &port->ops_lock) {
> +		if (test_and_set_bit(WWAN_PORT_READY, &port->flags))
> +			return;
> +	}
> +
> +	if (port->type =3D=3D WWAN_PORT_NMEA)
> +		dev =3D &port->gnss->dev;
> +	else
> +		dev =3D &port->dev;
> +
> +	/* announce port device availability */
> +	dev_set_uevent_suppress(dev, false);
> +	kobject_uevent(&dev->kobj, KOBJ_ADD);
> +}
> +EXPORT_SYMBOL_GPL(wwan_port_set_ready);

[ ... ]

> @@ -785,6 +812,11 @@ static int wwan_port_op_start(struct wwan_port *port)
>  		goto out_unlock;
>  	}
> =20
> +	if (!test_bit(WWAN_PORT_READY, &port->flags)) {
> +		ret =3D -EAGAIN;
> +		goto out_unlock;
> +	}
> +
>  	if (test_bit(WWAN_PORT_EXCLUSIVE, &port->flags) &&
>  	    !capable(CAP_SYS_ADMIN)) {
>  		ret =3D -EBUSY;

[Severity: Low]
Would splitting wwan_create_port() into separate allocate and register steps
be cleaner than suppressing uevents and adding wwan_port_set_ready()?

Keeping device_add() and gnss_register_device() inside wwan_create_port()
requires reaching into struct gnss_device internals (&gdev->dev) to toggle
dev_set_uevent_suppress() and manually emit KOBJ_ADD, even though the GNSS
core already separates gnss_allocate_device() from gnss_register_device().

In addition, device_add() still creates the /dev/wwan* and /dev/gnss*
devtmpfs nodes before wwan_port_set_ready() runs, so a blocking open()
without O_NONBLOCK can fail with -EAGAIN in that window.  Keeping the
existing wwan_create_port() signature also gives no compile-time check that=
 a
caller actually invokes wwan_port_set_ready(), silently leaving ports
permanently unusable if omitted.

Since commit dccd23a673ca ("net: wwan: core: split port creation and
registration") already separated device_initialize() from registration, a
two-step wwan_alloc_port() and wwan_register_port() API would avoid touching
gnss_device internals, exposing unready device nodes, and relying on an
unchecked follow-up call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-wwan-port-=
ready-v2-1-82cea1f50547@oss.qualcomm.com?part=3D1
