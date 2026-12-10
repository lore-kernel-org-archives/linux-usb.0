Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890961;
	b=nGb+CeQlugNr/vtG0+REnBw/PpJ79FoX2kIvXxqMY6IOMS5VH+lZxasTepE/wYUyPqWx
	 9c2Cm0eXwUJOx54d8y3U8pxufc+DWRPfIFgYN+PiCJ6jRZUx1q7gQ7G+FwySElrN6M1Tt
	 6xnc8/P6OleDANHsro3rSSBssFH3x092nNX1fL5dD94qKtWVPECzU76P2yDZAwpJbgcG/
	 rOI/vo/UX2KncFerSKZ4Ma6iXaI8gAZpD0bX85cL4w98bM0kL4DIhuQoRyTf76dBaMMuj
	 0nTI++wS26Oqr2YNwWejFBpCBKKdJgMpnYoLrH2q2HNk51Q+QP7Ic/zq5WmQr15SqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q1JQoILkLwoDsYJl0rltj/27hA46Zt/0ZLxceVJH/gk=;
	b=RdaT5Wo66f2WA71+sCCzEfWMkRP0swQpHqQtXsGb4beUZj0L/h8ZunYUMHzGbzW17MBI
	 Gb16sF0WZiasRywYN2XS2hRB+NOO+Rf44twXFgRIGnhv7GrXLgo2Kf/9m0pxKt3vmGFlB
	 rCfKoB7DZWt65Xl68Ol3qe0iPbAp4nMvtHCjYKIAtT3jV/zbo4qGiNoM/QMbWTodv5BoD
	 i3C05FdscP26Hfb+jvHlwDahZ9e71iDykWuc8OmDeMnLEiiAXIFhn999n26gO9VqSm7TL
	 6WE2ajcscsXg1PORuS5nbxJSc5OgJkJZiv14g6w295mjnCMTAgUPvhXv/mvjG9k4jDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/4JBGIW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D24606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/4JBGIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B53E1F0092B;
	Thu, 10 Dec 2026 08:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890961;
	bh=q1JQoILkLwoDsYJl0rltj/27hA46Zt/0ZLxceVJH/gk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=C/4JBGIW+1Mt8FWrYmBAtkRk4NsitPLkLw0bUrQ8Cru9uf9/1SNUs48GJbJZWR6YI
	 0QEVxyMPqEK+C8c1pQGqyr8+TcBeFbXw6pUj4mSnfAhuzTrFSApJu9SAKI/wKjgjMf
	 LGMlwAdr4XulptSvdRVOdzlTCk1elCQU41g01/b+GHaIo8s9iJSzL6m5zsQtF7qziR
	 aTmOHFQkHVJm6so28C7vlzIHu10PDFwqwOj4XXYoNTo4H2bpA8Sxy5dDO7fFKHQ+Gj
	 hUTbHCufhSJe7mTjI4EvpbfIgb3DlHawxTxYbXJB3kcW3/4ccW10KOcg98l5sUqraI
	 9fHnzwnuR2GEg==
Message-ID: <sashiko-outbox-260515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: r8a66597-hcd: stop the root hub timer after
 usb_remove_hcd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org
In-Reply-To: <20261210080346.3767-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210080346.3767-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Thu, 10 Dec 2026 08:22:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: r8a66597-hcd: rh_timer runs after r8a66597_stop()
  disables clocks
- [Medium] usb: r8a66597-hcd: rh_timer can re-arm hcd->rh_timer after
  usb_stop_hcd()
--

commit 42cab570e001c8ba11027d502cde09c8bbe7e548
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

usb: r8a66597-hcd: stop the root hub timer after usb_remove_hcd()

This commit moves the rh_timer teardown in r8a66597_remove() to after
usb_remove_hcd() and switches it from timer_delete_sync() to
timer_shutdown_sync().

> diff --git a/drivers/usb/host/r8a66597-hcd.c b/drivers/usb/host/r8a66597-=
hcd.c
> index e3325df055ac4..720efcf5dd977 100644
> --- a/drivers/usb/host/r8a66597-hcd.c
> +++ b/drivers/usb/host/r8a66597-hcd.c
> @@ -2388,8 +2388,8 @@ static void r8a66597_remove(struct platform_device =
*pdev)
>  	struct r8a66597		*r8a66597 =3D platform_get_drvdata(pdev);
>  	struct usb_hcd		*hcd =3D r8a66597_to_hcd(r8a66597);
> =20
> -	timer_delete_sync(&r8a66597->rh_timer);
>  	usb_remove_hcd(hcd);
> +	timer_shutdown_sync(&r8a66597->rh_timer);
>  	iounmap(r8a66597->reg);
>  	if (r8a66597->pdata->on_chip)
>  		clk_put(r8a66597->clk);

[Severity: Medium]
Can r8a66597_timer() now access controller registers after
r8a66597_clock_disable() has gated the clocks?

usb_remove_hcd() calls usb_stop_hcd() -> r8a66597_stop() ->
disable_controller(), which masks interrupts, disables the ports, and
calls r8a66597_clock_disable() (calling clk_disable_unprepare() on
on_chip SoCs or clearing PLLC, XCKE, and USBE on discrete parts).

If an already-armed rh_timer fires before timer_shutdown_sync(),
r8a66597_root_hub_control() performs MMIO reads and writes on a
clock-gated controller, risking a bus hang or external abort, and writes
ATTCHE and UACT back to the interrupt-enable and port-control registers.

This also contradicts the commit message claim that a timer callback
during usb_remove_hcd() runs under the same condition as the interrupt
handler, since the clocks, IRQ, and PHY are already torn down inside
usb_remove_hcd().

Calling timer_shutdown_sync(&r8a66597->rh_timer) before usb_remove_hcd()
(or in r8a66597_stop() before r8a66597_clock_disable()) prevents both
the use-after-free and post-clock-disable register accesses, since
timer_shutdown_sync() makes any subsequent mod_timer() a no-op.

[Severity: Medium]
Does leaving r8a66597->rh_timer running during usb_remove_hcd() allow
r8a66597_timer() to re-arm hcd->rh_timer after usb_stop_hcd() deletes
it?

r8a66597-hcd uses legacy root-hub polling (uses_new_polling =3D=3D 0), and
usb_stop_hcd() deletes hcd->rh_timer with timer_delete_sync() rather
than timer_shutdown_sync().  An in-flight r8a66597_timer() can still
re-arm hcd->rh_timer after usb_stop_hcd() returns:

CPU0                              CPU1
r8a66597_remove()                 r8a66597_timer()
                                    r8a66597_check_syssts()
                                      usb_hcd_poll_rh_status()
                                        length =3D=3D 0 &&
                                          hcd->status_urb !=3D NULL
  usb_remove_hcd()
    usb_disconnect()
      hcd->status_urb =3D NULL
    usb_stop_hcd()
      r8a66597_stop()
      timer_delete_sync(&hcd->rh_timer)
  timer_shutdown_sync(&r8a66597->rh_timer)
                                        mod_timer(&hcd->rh_timer, ...)
  usb_put_hcd(hcd) -> kfree(hcd)
                                  rh_timer_func()  <-- use-after-free

usb_hcd_poll_rh_status() reads hcd->status_urb without holding
hcd_root_hub_lock, so hcd->rh_timer can be re-armed after
usb_stop_hcd() finishes and remain pending when usb_put_hcd() frees hcd,
causing a slab use-after-free in __run_timers() and rh_timer_func().

Shutting down r8a66597->rh_timer inside r8a66597_stop() (before
usb_stop_hcd()'s final timer_delete_sync(&hcd->rh_timer)) prevents
r8a66597_timer() from re-arming hcd->rh_timer past teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080346.3767=
-1-yuanfuxie@stu.pku.edu.cn?part=3D1
