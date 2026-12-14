Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210209;
	b=A4eEq3M+/RMLTuJNSFmhmcyhtflVF519rfpbnBYZN+dEgOkARnBQufv3oDWUjyvs6rI+
	 lAS6On4TwYpWdDwfsVxB2VPks5KQvElqKhXEZ3g/z0N4nNk1ICP79xdPfpK34Zr0Psbr1
	 afWT3ncGlnEhEGuKjSuz/1ffkTOsgYOjitwLVvcOT47c7dRotgJF7GRDd/m0c0e97NCxK
	 OlIvdKNjBE42wLdcQXb0qEl0USeMgibNEvA0oYx6QxSuiWnOeaokhxzof+drQQwzHG6id
	 FsI4qpNrUp3XyegYH2dNK/1DYOxijuShvkGZnHdSRh8YQ8z7aZpu87kM7RKXznyvWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHLeX8QTo0PY0P100CjQPAQPI2JuwdTm8qoPL16A7uY=;
	b=EObeDkpqFRgDE3H+R2skYEp5osvKoedurh/gphWLsTDn9bAXWYeOBDFOYPj89LJT9Hiq
	 b0KflJ7/YZG8jCgjwJdnhTdKDC77Kr0sqpPGLpVuIJtReNmhBRzTWQXR8M8DbWAG4D1L6
	 zWZuvqh1xgiVLkVUFKkOyCIZLZuEq9ykc8FZrLSUk5obb9seccfOWXYzJUwsPodi4py/w
	 jBXmJW02bj7x0bocM0hChhVb44U8y5GdNDJ+jc7p3TIokxqIXsE8n8I2tzVzx4zUtehQV
	 T9n7OCYxzQKqIJr4PEFjcSONmAzv/ecGg/pcJ2v/rBOnpqJhzI8nuX5FrylXlGonuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBsQQbIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E348B606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBsQQbIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8381F00936;
	Mon, 14 Dec 2026 01:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797210208;
	bh=dHLeX8QTo0PY0P100CjQPAQPI2JuwdTm8qoPL16A7uY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BBsQQbIa9L1n7as8bmQRZ/YTaMMsppqmxy8iZzuNaYwJOTe4Q34OJibuiVGYw6nZ0
	 rvHNkfv3x57mcPtionZ2njSyZ83MIozNxmi+71WnBFj7+9fPmIJZBPESlieGQggsoa
	 d44GXt8Il7EtcmgZdagS6daqx2tyx5/Vzy8tT/6tt4qsfEIDAI1+WA3r7SpL6Wrfp0
	 7gncPLQ4Uq8ISbMktp9Z3dlkgJqHmvPek7XciCcIpz6pnlA6Xf4TFwxiyX1NjSOhZB
	 IDuozQAD1MZXguFwYZpd6YLVIDiZYouCnTxG8jWl5Q6SE/ELS/R+nYioJEbwWjpFgl
	 vBVlsiOEormFQ==
Message-ID: <sashiko-outbox-267555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race
 with suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adam W. Willis" <return.of.octobot@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214004703.2160692-1-return.of.octobot@gmail.com>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com>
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
Date: Mon, 14 Dec 2026 01:03:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: dwc3: err_recovery_work() can still race with system
  suspend teardown
- [Medium] usb: dwc3: -EACCES in dwc3_pm_resume() marks controller
  DWC3_ERR_UNRECOVERABLE
- [Medium] usb: dwc3: work_pending() check triggers duplicate recovery
  on pre-halt IRQs
--

commit 812f3d99f1f78ee36e2d0e7a784b6d2a8c996298
Author: Adam W. Willis <return.of.octobot@gmail.com>

usb: dwc3: gadget: Don't let error recovery race with suspend

This commit takes a runtime PM reference in dwc3_err_recovery_work(),
serializes it against dwc3_gadget_suspend() with connect_mutex, and
clears the error state on a successful gadget suspend so queued recovery
work returns early.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index c7d82a2550f52..b8742acc44098 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c

[ ... ]

>  static void dwc3_err_recovery_work(struct work_struct *work)
>  {
>  	struct dwc3 *dwc =3D container_of(work, struct dwc3, err_recovery_work);
>  	unsigned long flags;
> -	int ret;
> +	int pm, ret;
> =20
> -	/* serializes against dwc3_gadget_pullup() */
> +	/* A suspend since the request has stopped the controller already */
> +	if (!dwc3_err_recovery_requested(dwc))
> +		return;
> +
> +	/*
> +	 * The recovery stops and restarts the controller. Keep it powered, and
> +	 * a runtime suspend away, until that is done.
> +	 */
> +	pm =3D pm_runtime_resume_and_get(dwc->dev);
> +
> +	/* serializes against dwc3_gadget_pullup() and dwc3_gadget_suspend() */
>  	mutex_lock(&dwc->connect_mutex);
> =20
> +	if (!dwc3_err_recovery_requested(dwc))
> +		goto out;
> +
> +	if (pm < 0)
> +		goto err_unrecoverable;

[Severity: Medium]
Can a transient -EACCES from pm_runtime_resume_and_get() during system
resume falsely mark the controller DWC3_ERR_UNRECOVERABLE?

When dwc->dev was RPM_SUSPENDED before dwc3_pm_resume(),
pm_runtime_disable() snapshots last_status as RPM_SUSPENDED, and
pm_runtime_set_active() does not update it.  dwc3_resume_common() ->
dwc3_gadget_resume() then enables gadget IRQs before pm_runtime_enable().

If dwc3_err_recovery_work() runs in that window, rpm_resume() sees
disable_depth > 0 with last_status !=3D RPM_ACTIVE and returns -EACCES.
Jumping to err_unrecoverable leaves the resuming controller refusing
gadget operations with -ESHUTDOWN until the next suspend cycle.

[ ... ]

> @@ -4870,19 +4898,23 @@ static void dwc3_err_recovery_work(struct work_st=
ruct *work)
>  		if (ret)
>  			goto err_unrecoverable;
>  	}
> -	mutex_unlock(&dwc->connect_mutex);
> =20
> +	/* A request made while the controller was restarting is for the next r=
un */
>  	spin_lock_irqsave(&dwc->lock, flags);
> -	dwc->err_state =3D DWC3_ERR_NONE;
> +	if (!work_pending(&dwc->err_recovery_work))
> +		dwc->err_state =3D DWC3_ERR_NONE;
>  	spin_unlock_irqrestore(&dwc->lock, flags);
> -	return;
> +	goto out;

[Severity: Medium]
Will this work_pending() check trigger a duplicate recovery from pre-halt
IRQs?

Unlike __dwc3_stop_active_transfer(), dwc3_check_event_buf() calls
dwc3_schedule_err_recovery() even when err_state is DWC3_ERR_RECOVERY.
Once the worker starts, WORK_STRUCT_PENDING_BIT is clear, so a second
invalid GEVNTCOUNT IRQ before synchronize_irq() re-queues the work.

After dwc3_gadget_soft_connect() succeeds, work_pending() is still true
from that stale pre-halt IRQ, leaving err_state at DWC3_ERR_RECOVERY.
The queued second run then disconnects and resets the freshly recovered
controller again, burning an extra retry toward DWC3_ERR_RECOVERY_MAX.

[ ... ]

> @@ -5050,11 +5086,24 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
>  	 */
>  	if (ret && dwc->softconnect) {
>  		dwc3_gadget_soft_connect(dwc);
> +		mutex_unlock(&dwc->connect_mutex);
>  		return -EAGAIN;
>  	}
> =20
>  	dwc3_disconnect_gadget_sleepable(dwc);
> =20
> +	/*
> +	 * The controller is stopped, and the resume initializes it again. That
> +	 * is more than a recovery does, so drop a requested one and give a
> +	 * controller that could not be recovered a new start.
> +	 */
> +	spin_lock_irqsave(&dwc->lock, flags);
> +	dwc->err_state =3D DWC3_ERR_NONE;
> +	dwc->err_recovery_count =3D 0;
> +	spin_unlock_irqrestore(&dwc->lock, flags);
> +
> +	mutex_unlock(&dwc->connect_mutex);
> +
>  	return 0;
>  }

[Severity: High]
Does clearing err_state and releasing connect_mutex before
synchronize_irq() still allow dwc3_err_recovery_work() to race with
system suspend?

CPU0 (system suspend)              CPU1 (IRQ / kworker)
dwc3_suspend_common()
  dwc3_gadget_suspend()
    err_state =3D DWC3_ERR_NONE
    mutex_unlock(&connect_mutex)
                                   dwc3_check_event_buf()
                                     dwc3_schedule_err_recovery()
  synchronize_irq(dwc->irq_gadget)
  dwc3_core_exit(dwc)
                                   dwc3_err_recovery_work()
                                     pm_runtime_resume_and_get() -> 0
                                     mutex_lock(&connect_mutex)
                                     dwc3_gadget_soft_connect()
                                       <-- MMIO on powered-down hw

dwc3_suspend_common() calls synchronize_irq(dwc->irq_gadget) and
dwc3_core_exit(dwc) only after dwc3_gadget_suspend() returns, and never
cancels err_recovery_work.  An in-flight IRQ can re-queue
err_recovery_work in the window after err_state is cleared.

During system suspend, dpm_prepare() keeps runtime_status and last_status
at RPM_ACTIVE, so pm_runtime_resume_and_get() returns 0 without resuming
the device.  dwc3_err_recovery_work() then calls dwc3_gadget_soft_connect()
on clock-gated, reset-asserted hardware, risking bus aborts or SoC reset.

Synchronizing the gadget IRQ before clearing err_state and cancelling
err_recovery_work in suspend would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214004703.2160=
692-1-return.of.octobot@gmail.com?part=3D1
