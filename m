Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202875;
	b=BUY7dq/aHmRC3fTnT1mBlKR6E0RIIlpf0/IVaAlx4JZCcpxensvuA5IJEO0tpfrDxwWt
	 mGSpj1/FssjK0ZCyMyuVn7eCStJ4m8AeMp64pDdHR8VN0cfZA+t93czcNuqzNYmDEdE7K
	 J4ScXGP3OvRobH9thMXdAoukz+ax7QWwGyRopISGXDQn0m2XznahP7dT/DD43pyscqQpq
	 I6kzaXB2xNLbT607Gg/0fShqHrURjjhL8MupESc9zKbCFJTvX5sWSQL+P8x7WvX23Dpd9
	 CNN+SGkVTEwnmBxMZLgCDaeSd311S9EL/26msPaO++ZQgdxxhd2WDgIUS6xI8jtxwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KqkS0YLqpZ5BX047R5JAfeTq9DwW2pr8b2gWSKtWTMc=;
	b=fAqbruzqT7uE493CMOi1NuHEPIs5YMggp+2PKl5rztpdBJueDZOs+CWvHQ7DSvg/YACF
	 /dhuj08fQwtBcvpQVEYfiBfgBz2fz8/6eeUBqtz7xeVf8DYBO7CLmJCdZnDXHBBVGTQnu
	 p/BsBnUmqkqHfiUIioGYAy7aOS/zpahC1hN2tXtnEMzqs9xD0rRzkGeg+MycjGJYMbhAw
	 w8s6MU1KgonFfoZQcDVU435iFi+95DOut9AyYNp2ah2gkMpf1r9vUoPW6b27znmSihRfc
	 huFfPRYCNGC+AHBsC9lNk9YgrnmNvZPDJFy+h3of226UtHoxrIw6lwsqUHJ3TghkCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWPaniRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCB0606A330
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 23:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWPaniRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C421F01562;
	Sun, 13 Dec 2026 23:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202875;
	bh=KqkS0YLqpZ5BX047R5JAfeTq9DwW2pr8b2gWSKtWTMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lWPaniRCsj5O9bagrXLD0brafGEcX2n2ZcfT/rNtW5o3Dc10FSoaH/1BodZVxoiVk
	 bdBgKdsgKEQyvAf0ipJbkjR3OYbB19gxZT4oa6li1wonHyUilsHlPKiD11IRpqts+T
	 Y/ARiwiw7ULlGfXtCqT9czBMsns4BV28PsdU3nWkSLHhI32rlQtp5fP+YcjaBRS2fz
	 Sz1X7Ddr1w2x/lrC90Tivib9RDQyEV1s/cyVpwBg4KYolJQIzHgbt4FC0sBeO03AFj
	 cJPM/++OA/QOvfvJlgOvDbSr10dAeN/ZNVBnTP2EKB6dlb5+VZz9s3znmcU0wn2UkC
	 UmplBMJjjtCxw==
Message-ID: <sashiko-outbox-267396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: Don't let error recovery race with
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adam W. Willis" <return.of.octobot@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213224228.2070903-1-return.of.octobot@gmail.com>
References: <20261213224228.2070903-1-return.of.octobot@gmail.com>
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
Date: Sun, 13 Dec 2026 23:01:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: err_recovery_work drops recovery when runtime PM
  is not active
- [Medium] usb: dwc3: unsynchronized err_state clear races with resume
  and suspend
- [Medium] usb: dwc3: suspend -EAGAIN clears err_state ignoring
  soft_connect failure
- [Medium] usb: dwc3: err_state reset after soft_connect() drops fresh
  recovery
--

commit b1e319f44f1373f47c43b8e5ad8cdf3e59ce3528
Author: Adam W. Willis <return.of.octobot@gmail.com>

usb: dwc3: gadget: Don't let error recovery race with suspend

This commit takes a runtime PM reference in dwc3_err_recovery_work(),
skips recovery when the device is not runtime-active, and serializes
dwc3_gadget_suspend() with connect_mutex while clearing the error state.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index c7d82a2550f52..c431e1650ce28 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -4838,11 +4838,36 @@ static void dwc3_err_recovery_work(struct work_st=
ruct *work)
>  {
>  	struct dwc3 *dwc =3D container_of(work, struct dwc3, err_recovery_work);
>  	unsigned long flags;
> +	bool stale;
>  	int ret;
> =20
> -	/* serializes against dwc3_gadget_pullup() */
> +	/*
> +	 * The recovery stops and restarts the controller, so the controller
> +	 * must stay powered for all of it. Leave a controller that is
> +	 * suspended, or on its way there, alone: the suspend stops it and the
> +	 * resume initializes it again.
> +	 */
> +	if (IS_ENABLED(CONFIG_PM) && pm_runtime_get_if_active(dwc->dev) <=3D 0)=
 {
> +		spin_lock_irqsave(&dwc->lock, flags);
> +		if (dwc->err_state =3D=3D DWC3_ERR_RECOVERY)
> +			dwc->err_state =3D DWC3_ERR_NONE;
> +		spin_unlock_irqrestore(&dwc->lock, flags);
> +		return;
> +	}

[Severity: Medium]
Can pm_runtime_get_if_active() returning <=3D 0 drop error recovery while t=
he
controller stays active?

In DWC3_GCTL_PRTCAP_OTG mode, dwc3_runtime_checks() returns 0 and
dwc3_suspend_common() skips runtime suspend when PMSG_IS_AUTO(msg) is set.
Once dwc->dev enters RPM_SUSPENDED, an OTG device-role gadget keeps running
while every error recovery sees pm_runtime_get_if_active() =3D=3D 0, clears
err_state, and exits without resetting the controller.  The same drop
happens if a device-mode runtime suspend aborts with -EBUSY in
dwc3_runtime_checks() during RPM_SUSPENDING, or during resume while
runtime PM is still RPM_RESUMING or disabled in dwc3_pm_resume().

Leaving the controller unrecovered leaves leaked endpoint resources or a
desynchronized event buffer in place indefinitely.

[Severity: Medium]
Is it safe to clear dwc->err_state here without holding connect_mutex?

Once pm_runtime_get_if_active() returns 0 and releases dev->power.lock,
the device can resume and hit a new error before this work item acquires
dwc->lock:

CPU0 (err_recovery_work)          CPU1
pm_runtime_get_if_active() -> 0
                                  dwc3_runtime_resume() -> RPM_ACTIVE
                                  <new error>
                                  dwc3_schedule_err_recovery()
                                    err_state =3D DWC3_ERR_RECOVERY
                                    queue err_recovery_work (run 2)
spin_lock_irqsave(&dwc->lock)
err_state =3D DWC3_ERR_NONE         <-- wipes error 2
spin_unlock_irqrestore(...)
                                  err_recovery_work (run 2)
                                    stale =3D=3D true; return  <-- dropped

The same unsynchronized clear can also run while dwc3_gadget_suspend()
holds connect_mutex and sleeps inside dwc3_gadget_soft_disconnect(),
prematurely unblocking gadget callbacks that check dwc->err_state against
a stopping controller.

[ ... ]

> @@ -4870,19 +4895,20 @@ static void dwc3_err_recovery_work(struct work_st=
ruct *work)
>  		if (ret)
>  			goto err_unrecoverable;
>  	}
> -	mutex_unlock(&dwc->connect_mutex);
> -
>  	spin_lock_irqsave(&dwc->lock, flags);
>  	dwc->err_state =3D DWC3_ERR_NONE;
>  	spin_unlock_irqrestore(&dwc->lock, flags);
> +	mutex_unlock(&dwc->connect_mutex);
> +	pm_runtime_put(dwc->dev);
>  	return;

[Severity: Medium]
Does resetting dwc->err_state after dwc3_gadget_soft_connect() wipe a fresh
error scheduled in hardirq?

dwc3_gadget_soft_connect() re-enables gadget IRQs and sets RUN_STOP, then
sleeps while polling DSTS.DEVCTRLHLT.  Because dwc3_check_event_buf() runs
in hardirq without taking connect_mutex, a new invalid event count during
that window can re-queue recovery only for the finishing work to clear
err_state:

kworker (err_recovery_work)       <hardirq>
dwc3_gadget_soft_connect()
  __dwc3_gadget_start()
    dwc3_gadget_enable_irq()
  dwc3_gadget_run_stop(true)
    usleep_range(...)
                                  dwc3_check_event_buf()
                                    dwc3_schedule_err_recovery()
                                      err_state =3D DWC3_ERR_RECOVERY
                                      queue err_recovery_work (run 2)
spin_lock_irqsave(&dwc->lock)
err_state =3D DWC3_ERR_NONE         <-- wipes fresh error
spin_unlock_irqrestore(...)
...
err_recovery_work (run 2)
  stale =3D=3D true; return           <-- recovery dropped

With the new stale check in dwc3_err_recovery_work(), the re-queued
recovery exits early and leaves the controller out of sync.  The same race
happens on the -EAGAIN path in dwc3_gadget_suspend() after
dwc3_gadget_soft_connect().

[ ... ]

> @@ -5050,12 +5080,31 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
>  	 */
>  	if (ret && dwc->softconnect) {
>  		dwc3_gadget_soft_connect(dwc);
> -		return -EAGAIN;
> +		ret =3D -EAGAIN;
> +	} else {
> +		dwc3_disconnect_gadget_sleepable(dwc);
> +		ret =3D 0;
>  	}
> =20
> -	dwc3_disconnect_gadget_sleepable(dwc);
> +	/*
> +	 * The controller was stopped above, and it is reset before it runs
> +	 * again: just now if the suspend is refused, by the resume otherwise.
> +	 * That is all an error recovery does, so a pending one has nothing
> +	 * left to do. The resume also initializes the core again, which gives
> +	 * a controller that could not be recovered a new start.
> +	 */
> +	spin_lock_irqsave(&dwc->lock, flags);
> +	if (!ret) {
> +		dwc->err_state =3D DWC3_ERR_NONE;
> +		dwc->err_recovery_count =3D 0;
> +	} else if (dwc->err_state =3D=3D DWC3_ERR_RECOVERY) {
> +		dwc->err_state =3D DWC3_ERR_NONE;
> +	}
> +	spin_unlock_irqrestore(&dwc->lock, flags);
> =20
> -	return 0;
> +	mutex_unlock(&dwc->connect_mutex);
> +
> +	return ret;
>  }

[Severity: Medium]
Should this -EAGAIN path check the return value of
dwc3_gadget_soft_connect() before clearing dwc->err_state?

If dwc3_core_soft_reset() or dwc3_gadget_run_stop() fails inside
dwc3_gadget_soft_connect(), the controller remains stopped and
uninitialized, and returning -EAGAIN aborts suspend so no resume will run
to reinitialize it.  Unconditionally setting dwc->err_state to
DWC3_ERR_NONE cancels the pending recovery work and unblocks gadget
operations against a failed controller instead of marking it
DWC3_ERR_UNRECOVERABLE.

Even when dwc3_gadget_soft_connect() succeeds here, this branch skips
dwc3_disconnect_gadget_sleepable() and does not increment or bound
dwc->err_recovery_count against DWC3_ERR_RECOVERY_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213224228.2070=
903-1-return.of.octobot@gmail.com?part=3D1
