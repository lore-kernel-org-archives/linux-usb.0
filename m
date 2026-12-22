Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927946;
	b=gxD6UBdYlxfzsBTlIFTbgOKHa+9ycU8Je/4h/RiS6+9bAAfuaUrg50m0OGT+lqejh3CT
	 p7TUdYzgpU0/KrfJ/S/FKUoXRwVK4tOoPXB6MvzU9/64M808SZ9tF/Z2fJuXJdXrliBU2
	 sq6Sk2hPFLjzuYJY3kczUcsHOoUxjLF7d3teXcvjQNQTv2KBi0wZmFdAIWtg+PKuDFOhm
	 GJOskbOQi8dcap1zDHTsi4X8hqkr2OLuB/aeG7tUcXyDsaJZ8imrA/xPYbdmI8LzOkqnN
	 AuTN7LYWiiHdK9axEpLCFt7r2VbaKaEf9LVK6pSMZhTm0RPGTT3p80gTk3q1c2Q9/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3nLMm38z7mxcY/Ofg71ymKZHv1HrELm0B+0de3NFaGw=;
	b=2sMBhd4c/MHiSTF3pe2InIaGZUTkVm6rE0B8Qdd1tB/7AB3k+ErAaAILyIa9i4jX714b
	 +pMe2wBNH/l/fChikIuSsL2WVO4JE87QbJgAAc9jqblsnMGK0312i3VdS5sx0QKYCT7y6
	 mZ3z2lyJ/jX3S/waFeuj701c605QIYA8Q75DbBwuReqbc/ernhatK1LTCFRdSowO+H6Si
	 1//Pqq87sT0gIchQzqeS0aVP5mwBrCNqtx8PrGbKtA+khn3dYn1I3QgCw1PMUFTarXw9C
	 vdtDcwUyeKITBPAex/rzI49VgJWNb/iEICgRZsAIR/kJW+LApAp0x0IFpnXzOz5WrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdKdbgWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA66606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdKdbgWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE1D1F000D9;
	Tue, 22 Dec 2026 08:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927946;
	bh=3nLMm38z7mxcY/Ofg71ymKZHv1HrELm0B+0de3NFaGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdKdbgWVIRIO0dg9+mFOdA19JJKt1C7nalE83P2b/psITdyMAu+XJ2jUteVob4Bi7
	 2CEtGSLoVcJFCxFqB2l5Z8FswzHh/fbRM6Kk6RuP6gBThTZqSe48VtLTpvqSRHmHsf
	 eUNq0LdX4Grlx5xno24JokZoxgu3V3RPv2ii+5iVPYbrTZU6L++4dqYLkvEZ+1Yyob
	 XDHItzau4i8uXHjaOr2Xrn8N7R1pzcJ8r86maox6c2K/dncwUzKcqYutGAYpX29/yb
	 Mqj7XvAdl9PoWMPvBoLG8IesIThOhORNAJlH9c5dpysTeKtT3opQvqewQy1gvdUPxX
	 0T3tquihxloVQ==
Message-ID: <sashiko-outbox-283985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] thunderbolt: icm: Keep the domain powered while an
 event is handled
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEplcmxla2U=?= <andre@nadox.se>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222-icm-rpm-v2-1-d747f6617ece@nadox.se>
References: <20261222-icm-rpm-v2-1-d747f6617ece@nadox.se>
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
Date: Tue, 22 Dec 2026 08:25:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thunderbolt: icm: pm_runtime_get_noresume() fails to keep
  nhi->dev active
- [Low] thunderbolt: icm: redundant pm_runtime_mark_last_busy() before
  put
--

commit a1376184c425e05b8265b2a6094c59c73ce156f5
Author: Andr=C3=A9 Jerleke <andre@nadox.se>

thunderbolt: icm: Keep the domain powered while an event is handled

This commit takes a runtime PM reference on the Thunderbolt domain in
icm_handle_event(), resumes the domain in icm_handle_notification(), and
releases the reference with autosuspend once the notification finishes.

> diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
> index 3237ac54b684c..a08fdf73aaa86 100644
> --- a/drivers/thunderbolt/icm.c
> +++ b/drivers/thunderbolt/icm.c

[ ... ]

> @@ -1793,6 +1796,9 @@ static void icm_handle_notification(struct work_str=
uct *work)
>  	kfree(n);
> =20
>  	tb_domain_unregister_unplugged_xdomains(tb);
> +
> +	pm_runtime_mark_last_busy(&tb->dev);
> +	pm_runtime_put_autosuspend(&tb->dev);
>  }

[Severity: Low]
Is pm_runtime_mark_last_busy(&tb->dev) needed here?
pm_runtime_put_autosuspend() already calls pm_runtime_mark_last_busy()
internally, so this updates the busy timestamp twice back-to-back.

[ ... ]

> @@ -1813,6 +1819,14 @@ static void icm_handle_event(struct tb *tb, enum t=
b_cfg_pkg_type type,
>  	INIT_WORK(&n->work, icm_handle_notification);
>  	n->tb =3D tb;
> =20
> +	/*
> +	 * Keep the domain powered until the event is handled. The
> +	 * handlers send requests to the ICM, and runtime suspend stops
> +	 * the control channel under them. Taking the reference here,
> +	 * not in the work, also keeps an event from before a runtime
> +	 * suspend from being handled after icm_runtime_resume().
> +	 */
> +	pm_runtime_get_noresume(&tb->dev);
>  	queue_work(tb->wq, &n->work);
>  }

[Severity: Medium]
Does pm_runtime_get_noresume(&tb->dev) actually prevent nhi->dev from
runtime suspending before icm_handle_notification() runs?

tb_domain_add() configures &tb->dev with pm_runtime_no_callbacks() and its
own autosuspend timer.  Once &tb->dev autosuspends, rpm_suspend() drops
nhi->dev->power.child_count to 0 while nhi->dev stays active for its own
autosuspend delay.

Because rpm_check_suspend_allowed() checks nhi->dev's usage_count and
child_count rather than a suspended child's usage_count, calling
pm_runtime_get_noresume(&tb->dev) while &tb->dev is RPM_SUSPENDED leaves
nhi->dev->power.child_count at 0 and cannot block nhi_runtime_suspend().

pm_runtime_work                    ctl->rx / tb->wq
---------------                    ----------------
&tb->dev autosuspends
  nhi->dev child_count -> 0
                                   icm_handle_event()
                                     pm_runtime_get_noresume(&tb->dev)
                                     queue_work(tb->wq, &n->work)
nhi_runtime_suspend()
  icm_runtime_suspend()
  tb_ctl_stop()
                                   icm_handle_notification()
                                     pm_runtime_resume(&tb->dev)
                                       nhi_runtime_resume()
                                         icm_complete()
                                           icm_veto_end()
                                     icm_icl_rtd3_veto()  <-- stale event

When icm_handle_notification() runs, pm_runtime_resume(&tb->dev) wakes
nhi->dev and calls icm_complete() before dispatching the stale event.  On
Ice Lake and newer controllers, replaying ICM_EVENT_RTD3_VETO after
icm_veto_end() leaves icm->veto set and blocks RTD3 until system resume.

The same stale-event replay happens if an in-flight ctl->rx worker reaches
icm_handle_event() while nhi_runtime_suspend() is flushing ctl->rx in
tb_ctl_stop().

Calling pm_runtime_get(&tb->dev) in icm_handle_event() would hit the
no_callbacks fast path in rpm_resume() to restore child_count while
nhi->dev is active, and a suspend/resume generation counter could drop
events queued after nhi_runtime_suspend() has already started.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-icm-rpm-v2=
-1-d747f6617ece@nadox.se?part=3D1
