Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017660;
	b=RWQXEF6wVhwyiL0Le/kMKa4f5J2E0C166VnF+i8KhwQxJ2YMKf5f3ut/pTPvsCCRj+ox
	 8/v72bb6Evq6QZHQxsOwMA1nzd4/9bgWtKAWn4wkQoJmtC8B/+UU8fgw2V9GMcPZX4y00
	 2DaaMT50i8KyXkyLgyhzmcn2s/jolUAzmvfw+M/i3Oq1bduL+yKFYx+X/vVHMJnLQYXtE
	 HFvHYqIhnkif+oSQFaEEwFRgII99vTZF6os81WRk91/KVUVQcovRRzc4C5z1z9VFZZbN2
	 62+MLa95KXGaQvXnC2dlT4OmBxmGLMeHvwUmCE47q3aVglqUmKMDS32aGvObNKJKnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ocfCI2wnS1S91ozSyUYvU0vf0ZG6++Hh1g8v1DO8C3A=;
	b=Lsh6j5NJIltLhpTSyh+g/Ur5zoPGfJ57f3+XnCnxR++Zjk9QmFNlCEpAQIVXjwlOZ4Ov
	 N/IpVnN3L+0JY/vvphVJh1S6vPX3YJCjx7vLYCjYvURoAQm8dI4SLxdORJ9UpRLkcLAiL
	 LaBq0KkxjBO3fX4xFXJvzlziCuKb86UH3+7s7CeZw5Ks+l+lts9bYTXcIr8+DcEIKB97p
	 4BN/sewZGQKLMLiO9OXJdqsGbfpn5hDtP6LPxLZJC3LCkj6DFZmQH3RJEQHKg9tADOEuy
	 cldQOznP5ig2i4FuQtRHEQ1C/zrO1w4NErL3e0Vn+K3hOIA6duj6G2fiRwnY9Xa/csQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g71ez0wV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2254E606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 19:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g71ez0wV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944781F01565;
	Fri, 11 Dec 2026 19:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017659;
	bh=ocfCI2wnS1S91ozSyUYvU0vf0ZG6++Hh1g8v1DO8C3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g71ez0wVXJ9itKps+nyx3z4WsNlwJAXFkOsK7NRtP5SkguIrGDvClTm1xHtD/0VyL
	 eyLHh7j7BwrYeRE4U+pEdTet6RQ9mGG0FlCEqhzEDaUhoeVtbCX3kE1Faa/BHd4DH9
	 S42hVYbzmPNZJ0kN84EIRuXUExZZJHJEyk7vITQfRBpxwKAOdRXimcNhw5DqU3Z2HO
	 3Fenjg1tpVBLk7Oj/F9DAZsyDS6guNU4jR51OhUS+ckvgToQ+XWKV95H/e+3QhWgVO
	 WT6weGgdeagj1dfrg3L9on6M/zBDB5O0VjQXfPtNwnQYSHxFpOqtetjWjrGX0lh8bW
	 KP+y1DUqv/MyQ==
Message-ID: <sashiko-outbox-264422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns3: fix NULL deref in cdns_role_stop() during
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 19:34:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: cdns3: usb_role_switch_register() in cdns_init() races
  with role init
- [Medium] usb: cdns3: cdns_role_start() mutates cdns->role before NULL
  and start checks
- [Medium] usb: cdns3: unsynchronized lockless read and write of
  cdns->roles[]
--

commit 32e453e1a5c36d3de74bff6174ab15042594ee44
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

usb: cdns3: fix NULL deref in cdns_role_stop() during probe

This commit adds a NULL check on cdns->roles[role] in cdns_role_stop()
so that a role switch triggered before role drivers are initialized
during probe returns early instead of dereferencing NULL.

> diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
> index 0c455a46a8f94..792df0b944fe3 100644
> --- a/drivers/usb/cdns3/core.c
> +++ b/drivers/usb/cdns3/core.c
> @@ -58,6 +58,9 @@ static void cdns_role_stop(struct cdns *cdns)
>  	if (WARN_ON(role > USB_ROLE_DEVICE))
>  		return;
> =20
> +	if (!cdns->roles[role])
> +		return;
> +
>  	if (cdns->roles[role]->state =3D=3D CDNS_ROLE_STATE_INACTIVE)
>  		return;
> =20

[Severity: High]
Does guarding cdns_role_stop() against a NULL slot leave the wider probe
race from premature usb_role_switch_register() unfixed?

cdns_init() registers cdns->role_sw before cdns_drd_init(),
spin_lock_init(&cdns->lock), cdns_core_init_role(), and
pm_runtime_enable().  Inside cdns_core_init_role(), the role pointers
are populated before cdns_drd_update_mode() sleeps for 50-60 ms in
cdns_set_mode(), so a concurrent role switch from a Type-C driver or
sysfs can run with non-NULL role pointers while probe is still in
progress:

CPU0                                CPU1
cdns_init()
  usb_role_switch_register()
cdns_core_init_role()
  cdns_idle_init()
  cdns->host_init()
  cdns->gadget_init()
  cdns_drd_update_mode()
    usleep_range(50000, 60000)
                                    cdns_role_set(..., USB_ROLE_HOST)
                                      cdns_role_stop() /* idle INACTIVE */
                                      cdns_role_start(..., USB_ROLE_HOST)
                                        /* host now ACTIVE */
  cdns_role_start(..., USB_ROLE_NONE)
    cdns->role =3D USB_ROLE_NONE      <-- host left ACTIVE and orphaned

Because the idle role is still inactive when CPU1 calls cdns_role_stop(),
cdns_idle_role_stop() is skipped, omitting phy_reset(cdns->usb3_phy).
CPU0 then overwrites cdns->role with USB_ROLE_NONE without stopping the
host or gadget role CPU1 started, leaving it active and orphaned.

Later role switches can then run host and gadget concurrently on the same
controller, and cdns_remove() only stops cdns->role, leaking the orphaned
child device or UDC and leading to use-after-free once PHYs power off and
devres frees cdns.

Deferring usb_role_switch_register() until after cdns_core_init_role()
completes (tracking the usb-role-switch property in a flag for
cdns_hw_role_switch()) would close the whole probe window instead of
masking only the early part.

[Severity: Medium]
Does returning early here let cdns_role_start() corrupt cdns->role when
the target slot is still NULL?

In cdns_role_start(), cdns->role is updated to the requested role before
checking if (!cdns->roles[role]) or calling start(cdns), and is never
restored on failure.  Inside the probe window, a first write returns
-ENXIO while leaving cdns->role set to the requested role; a second write
of the same role then hits the cdns->role =3D=3D role early exit in
cdns_role_set() and returns 0, causing usb_role_switch_set_role() to
record the unstarted role and emit KOBJ_CHANGE.

If cdns->role is left pointing at a permanently NULL slot (for example,
when a race bypasses the dr_mode guards before cdns_core_init_role()
narrows cdns->dr_mode on a DT-restricted OTG-strapped controller),
cdns_suspend() and cdns_resume() later dereference cdns->roles[cdns->role]
without a NULL check and oops.

Updating cdns->role only after validating cdns->roles[role] and succeeding
in start(cdns) would keep cdns->role consistent on error.

[Severity: Medium]
Is this unlocked read of cdns->roles[role] a data race against role
driver publication during probe?

cdns_idle_init(), cdns_host_init(), cdns3_gadget_init(), and
cdnsp_gadget_init() populate rdrv->start, rdrv->stop, and rdrv->state and
then publish cdns->roles[role] =3D rdrv with plain stores and no lock or
release barrier.  cdns_role_stop() reads cdns->roles[role] outside
cdns->mutex without READ_ONCE() or smp_load_acquire(), then reloads and
dereferences it.

On weakly-ordered architectures such as ARM64 or RISC-V, a concurrent
cdns_role_set() can observe a non-NULL cdns->roles[role] before the
fields of *rdrv are visible, reading uninitialized state or a NULL
callback pointer.  Deferring usb_role_switch_register() until after role
initialization avoids concurrent publication altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211192141.2238=
007-1-yuanfuxie@stu.pku.edu.cn?part=3D1
