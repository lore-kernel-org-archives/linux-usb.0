Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746612;
	b=MdnavBACU7vrbNL3UnGQrgJ/0LNt4iI7/EIktgsojFZQlinBO/yPZ9srujF95SIeCHCt
	 lYtlsH+0HRyUhlA52DwjB0v3iEqYnP94OCwvdwKJGUJDavETV5hanMzOlAVMmkBJ4FEv0
	 OTGvrbsj9heygAFk+4QVw9VeHJxNNaKpMz9mg3fTwnAMsv99DZ4eVacCELfBLtHW2NXci
	 W7HdDHhChGQvzx5yFESfFBKv7x68SjLtSv5b4rUqjhrsW6RfEZ7gQ4w0nHBs6L2YEYEsN
	 MiXCnlWN0IwqJijETDcjfEXJ+b5NYXcfC8dl4hj1ENqrh+3629dxEmqqNSSRaSc+O1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w8MmcocK65e1COdmBKbne34wfWwgCw/nXdHRt5gtyyY=;
	b=mMZ7RA1fIK4KR41EmIQP8ryiAJ88gSBJX3hkAx1OPTYvr4hdNAPoEMM31xSw+d8SCI1o
	 u6nrQtNTVZ5kkxBO8AagLeGZoXaNWRr1D9n1lkI7cklc5LsAntccE+gNwCO5YkQ3d0ZHK
	 eP+1E1UuK4d9Ls3Nv9JbvL9gIYQJ0e+bz/JxkQjpmuv1Ur1JolBD7Yb62hY4sVO1e1D7k
	 bhQL/Yk353FlTWX2HW+QausAOn0Rxj10KMqE7GzuLTZzwkl9NK7swmkLBQe5YE0QcOXav
	 56pDnQ2cPUblpjuoGgUnbJbkKFmc4+ASKBaVokmXeEcCxChV3Y1stl9/yOTp1bKWVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YncqoTzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A0C606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YncqoTzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101F11F00936;
	Tue,  8 Dec 2026 16:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746612;
	bh=w8MmcocK65e1COdmBKbne34wfWwgCw/nXdHRt5gtyyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YncqoTzOEw9JmJpkHx9bvjCK9cVlqEusCxRnj3DuiZN9dWqNAPuwvcizQmDTYeL8P
	 6T7v5bFl6T9OvvzE5Mm2sT/DxmQ0Q1j740BbWa5WNEJ6zWEoJNXn2pTzzrLKiBAYev
	 6Q0ZEo/d4GzHu0NGu9l5Lo+EfaOWb2NiOW3wth4InwBP/jmCFBQq4hgspfd6PxkG7t
	 mEVX7aaGS6PkbJdExUlRcYZ+FWcqH+dA+zOd4+bWxMlL7TEtmtJVnZMWXW4P2DLRR4
	 eceFj7yGaI8Xf34YfMgU6WNZ0I+W1yvZ/6/VscSdNvPAbVLWj9GHr2Wfo70yQ46YkG
	 OF9hf2EK5Ssng==
Message-ID: <sashiko-outbox-257004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net: wwan: core: don't expose ports before their driver
 is ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
References: <20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 16:16:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: wwan: iosm: wwan_port_set_ready() called before storing
  ipc_port pointer
- [Low] wwan: wwan_create_port() exposes unready ports and alters
  gnss_device uevents
--

commit 7e5f5fb5a90f0e0e0d0fdc993191ad3cb599dd56
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

net: wwan: core: don't expose ports before their driver is ready

This commit adds wwan_port_set_ready() to hold back the port ADD uevent
and reject opens with -EAGAIN until the port driver finishes setup, and
updates all in-tree WWAN port drivers to call it.

Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882

> diff --git a/drivers/net/wwan/iosm/iosm_ipc_port.c b/drivers/net/wwan/ios=
m/iosm_ipc_port.c
> index 021349a78884f..e8e3fe813138e 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_port.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_port.c
> @@ -66,6 +66,9 @@ struct iosm_cdev *ipc_port_init(struct iosm_imem *ipc_i=
mem,
>  					       &ipc_wwan_ctrl_ops, NULL,
>  					       ipc_port);
> =20
> +	if (!IS_ERR(ipc_port->iosm_port))
> +		wwan_port_set_ready(ipc_port->iosm_port);
> +
>  	return ipc_port;
>  }

[Severity: High]
Can calling wwan_port_set_ready() inside ipc_port_init() still race with
downlink RX and trigger a NULL pointer dereference?

ipc_imem_run_state_worker() clears ipc_imem->ipc_port[ctrl_chl_idx] to
NULL and only stores the pointer after ipc_port_init() returns.  Because
wwan_port_set_ready() emits KOBJ_ADD and allows opens before returning, a
downlink control packet can arrive while that slot is still NULL:

CPU0                              CPU1
ipc_imem_run_state_worker()
  ipc_imem->ipc_port[idx] =3D NULL
  ipc_port_init()
    wwan_create_port()
    wwan_port_set_ready()
                                  open() -> ipc_port_ctrl_start()
                                    ipc_imem_sys_port_open()
                                  <softirq>
                                  ipc_imem_dl_skb_process()
                                    ipc_imem->ipc_port[id]->iosm_port
                                      <-- NULL pointer dereference
  ipc_imem->ipc_port[idx] =3D port

Calling wwan_port_set_ready() after assigning
ipc_imem->ipc_port[ctrl_chl_idx] would close this window.

[ ... ]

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
> +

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
Would a two-step wwan_alloc_port() / wwan_register_port() API be cleaner
than registering the device inside wwan_create_port() and gating it with
wwan_port_set_ready()?

Suppressing uevents on gdev->dev reaches into struct gnss_device internals
around gnss_register_device(), even though GNSS core already splits
gnss_allocate_device() and gnss_register_device().

device_add() also creates the /dev/wwan* and /dev/gnss* devtmpfs nodes
despite uevent_suppress, so a blocking open() without O_NONBLOCK in that
window fails with -EAGAIN.

Finally, keeping the unchanged wwan_create_port() signature means any
caller that omits wwan_port_set_ready() compiles cleanly and silently
leaves ports permanently unusable.  Commit dccd23a673ca ("net: wwan: core:
split port creation and registration") already separated
device_initialize() from registration, so exposing alloc and register
steps would avoid these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-wwan-port-=
ready-v1-1-c20b8cc0182f@oss.qualcomm.com?part=3D1
