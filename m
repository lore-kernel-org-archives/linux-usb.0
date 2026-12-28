Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432166;
	b=ff4wt6dma+uRUDoq8roamRRu2hkLJMQuw75F179a3SQwGI0zGywLuNBKfFVUTYwBCffx
	 UUuccshkhnfj4eaO+qOOEdBkmZshbB23IiyHij91RFjN78tmqqXOSY5yE8wOnf2bMh7Ld
	 v9eKuX6jVd5MZ2Q8JIMFmYBAS8lXeJoG0fDZTCoXRFBltv7D4r1BDcuiXWf/oArmenfD3
	 4aMfzj/waiyng8y+hghKTX/WC+KkbC7IdsoTz0vPPkS5o1haILsSk9faz81+GLR/Igg/A
	 stOENGznp9wuzBoBvflwNY5XPh7WvPMyTD46U7MAU1u21//V3Yo0vZOioOFrXikfCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/IrG+XD4CMijxpH/Jkp9DKMHGapV4IZHvrGNKmQVZp8=;
	b=Fusv4pc1SgM+5D3B6qDURaXjZo84nTY8aIjsV5WBt33FeUsXRzVSbceZ2czxjiiBK6e5
	 auhRg5wn8kBuoBI2h42mkgpPMQeg/T7hgBGwNAQ8pnVUjgDQYxE5AJs+9SUMlvnOz5SsN
	 Rv92a4om7plkVfx3othHfM95jXGBUPrboqnckXwALLiZAGmP2mD5kHe+jM9hj3Zut9S7Q
	 9vll/rSFyAl9U7a6MPgjnoNh74ptEfRtDVpJZYb166HvDMklI7Zcc1VDk07qmcUIcfqFp
	 GYXprWjR4PmPiNGo9j/ShzJZxpsBNZdv6/UC2BOq4WtW2bhTLNPuGuaj1kfxESiwoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGLIBmB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B87B606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGLIBmB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143351F000DA;
	Mon, 28 Dec 2026 04:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432166;
	bh=/IrG+XD4CMijxpH/Jkp9DKMHGapV4IZHvrGNKmQVZp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAGLIBmB4BX26KgSXtD+HZnoYEzu1+0zpdOsFw9Yew7XCRwOPEwUg0OgJ/qx68Anv
	 X8Cj/HPb4F8h8wxdMyzvolVUbLjAJXVABv6QLD2lnneLAkKpvhrCRQhFSOKreinCNx
	 kRR+qyhrkGmOZt8XowcGpWMzGqOwwuSBH9hVRkyqLlmPnw9wSLkqGtngNzu/j1/uDi
	 O9ftjlQIAjxzTB+3kkTQnOmQ0U4uEfzA4+NHfez7MXHF7G09K1MexgOo2q1ouOJwiD
	 aYZfq0OozyGJqcgakj/JkC7bcuBs1j+XQsvdSgVKPM0cARWZ1GvaiTOTaBsYpUP7Aw
	 qlmxlkr92AHQg==
Message-ID: <sashiko-outbox-289968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: Wait for a stable Rp before changing
 the current limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Cabrices" <mattcabrices@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227-usb-tcpm-stable-rp-v1-1-ccfda9897a68@gmail.com>
References: <20261227-usb-tcpm-stable-rp-v1-1-ccfda9897a68@gmail.com>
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
Date: Mon, 28 Dec 2026 04:29:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: typec: tcpm: double blocking get_current_limit() on
  RP_DEF
- [Medium] usb: typec: tcpm: hrtimer_is_queued() race in
  tcpm_rp_value_changed()
- [Low] usb: typec: tcpm: inactive CC pin change restarts rp_value_timer
- [Low] usb: typec: tcpm: downward Rp change reuses upward
  rp_value_timer
--

commit 11a7e85841e69137f4a468ff8d9db82b38afab1b
Author: Matt Cabrices <mattcabrices@gmail.com>

usb: typec: tcpm: Wait for a stable Rp before changing the current limit

This commit adds an hrtimer and kthread work item to debounce non-PD Rp
current limit changes in SNK_READY for tRpValueChange (15 ms), instead of
applying every CC change immediately.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f349..6d159493fed7c 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -6626,6 +6628,29 @@ static void tcpm_state_machine_work(struct kthread=
_work *work)
>  	mutex_unlock(&port->lock);
>  }
> =20
> +/*
> + * Wait for tRpValueChange before following the source: one that support=
s PD 3.x
> + * switches to 1.5 A for each message it sends. For a lower value, the t=
ime runs
> + * from when the source left the value in use, so that changes between l=
ower
> + * values do not put it off. A higher one has to last that long itself.
> + */
> +static void tcpm_rp_value_changed(struct tcpm_port *port)
> +{
> +	u32 limit =3D tcpm_get_current_limit(port);
> +
> +	if (limit =3D=3D port->current_limit) {
> +		hrtimer_cancel(&port->rp_value_timer);
> +	} else if (tcpm_port_is_disconnected(port)) {
> +		hrtimer_cancel(&port->rp_value_timer);
> +		tcpm_set_current_limit(port, limit, 5000);
> +	} else if (limit > port->current_limit ||
> +		   !hrtimer_is_queued(&port->rp_value_timer)) {
> +		hrtimer_start(&port->rp_value_timer,
> +			      ms_to_ktime(PD_T_RP_VALUE_CHANGE),
> +			      HRTIMER_MODE_REL);
> +	}
> +}

[Severity: Low]
Can a downward Rp change reuse an active upward timer here?

If port->current_limit is 1500 mA and Rp steps up to 3.0 A, rp_value_timer
is armed for 15 ms.  If Rp then drops to Rp-Default at 14 ms,
hrtimer_is_queued(&port->rp_value_timer) is still true, so the timer is
not restarted and tcpm_rp_value_work() applies the lower limit 1 ms later
without waiting tRpValueChange.  Tracking whether the queued timer was
started for an upward or downward change would avoid reusing it across
directions.

[ ... ]

> @@ -6739,9 +6764,7 @@ static void _tcpm_cc_change(struct tcpm_port *port,=
 enum typec_cc_status cc1,
>  			tcpm_set_state(port, unattached_state(port), 0);
>  		else if (!port->pd_capable &&
>  			 (cc1 !=3D old_cc1 || cc2 !=3D old_cc2))
> -			tcpm_set_current_limit(port,
> -					       tcpm_get_current_limit(port),
> -					       5000);
> +			tcpm_rp_value_changed(port);
>  		break;

[Severity: Low]
Can a transition on the inactive CC pin restart rp_value_timer here?

tcpm_get_current_limit() reads only the active CC pin selected by
port->polarity, while this guard fires on either cc1 or cc2.  While
debouncing an upward change on the active pin, any change on the inactive
pin re-enters tcpm_rp_value_changed(), sees limit > port->current_limit,
and resets rp_value_timer to 15 ms, delaying or starving the higher limit.

[ ... ]

> @@ -7330,6 +7353,28 @@ static void tcpm_enable_frs_work(struct kthread_wo=
rk *work)
>  	mutex_unlock(&port->lock);
>  }
> =20
> +static void tcpm_rp_value_work(struct kthread_work *work)
> +{
> +	struct tcpm_port *port =3D container_of(work, struct tcpm_port,
> +					      rp_value_work);
> +	u32 limit;
> +
> +	mutex_lock(&port->lock);
> +	if (port->state !=3D SNK_READY || port->pd_capable ||
> +	    tcpm_port_is_disconnected(port))
> +		goto unlock;
> +
> +	/* The source changed its Rp again since this work was queued */
> +	if (hrtimer_is_queued(&port->rp_value_timer))
> +		goto unlock;

[Severity: Medium]
Can a race between rp_value_timer expiring and tcpm_pd_event_handler()
postpone lowering the current limit?

port->wq                            <hardirq>
tcpm_pd_event_handler()
  mutex_lock(&port->lock)
  ...
                                    __run_hrtimer()
                                      /* clears timer->is_queued */
                                      rp_value_timer_handler()
                                        kthread_queue_work(port->wq,
                                          &port->rp_value_work)
  tcpm_rp_value_changed()
    /* limit < current_limit */
    !hrtimer_is_queued() =3D=3D true
    hrtimer_start(...)  <-- restarts 15 ms timer
  mutex_unlock(&port->lock)

tcpm_rp_value_work()
  mutex_lock(&port->lock)
  hrtimer_is_queued() =3D=3D true  <-- skips lowering limit
  goto unlock

When rp_value_timer expires, __run_hrtimer() clears timer->is_queued
before rp_value_timer_handler() queues rp_value_work behind event_work on
port->wq.  If a second lower Rp value arrives in that window (which
happens deterministically on fusb302 with extcon because its
get_current_limit() sleeps at least 50 ms), tcpm_rp_value_changed()
restarts the 15 ms timer and tcpm_rp_value_work() then discards the
already-expired update, which can push the current reduction past tSinkAdj
(60 ms).

> +
> +	limit =3D tcpm_get_current_limit(port);
> +	if (limit !=3D port->current_limit)
> +		tcpm_set_current_limit(port, limit, 5000);
> +unlock:
> +	mutex_unlock(&port->lock);
> +}

[Severity: Medium]
Does calling tcpm_get_current_limit() in both tcpm_rp_value_changed() and
tcpm_rp_value_work() double the blocking stalls on TYPEC_CC_RP_DEF?

On TYPEC_CC_RP_DEF, tcpm_get_current_limit() calls
port->tcpc->get_current_limit() under port->lock on port->wq.  In
drivers/usb/typec/tcpm/fusb302.c, tcpm_get_current_limit() unconditionally
sleeps msleep(50) per iteration (up to 800 ms) when extcon is configured,
so calling it twice doubles the stall under port->lock to 100-1600 ms and
pushes total reaction latency past tSinkAdj (60 ms) even when extcon
already has a result.

In addition, if Rp glitches away from and back to TYPEC_CC_RP_DEF within
15 ms on fusb302, the 50 ms sleep in tcpm_rp_value_changed() lets
rp_value_timer expire and queue rp_value_work.  hrtimer_cancel() does not
disarm the already-queued work, so tcpm_rp_value_work() runs and sleeps a
second time even though Rp is already back at port->current_limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-usb-tcpm-s=
table-rp-v1-1-ccfda9897a68@gmail.com?part=3D1
