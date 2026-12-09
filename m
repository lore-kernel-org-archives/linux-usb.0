Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831036;
	b=A1B2pp5y7SjVUNgC0sLyIlWng/3zX30uCzcUERQPXa/et6VlRPgMjqV12juDV+L3nQGQ
	 SQsLGvdtamxlfnXStTFa3ffiKTDM9MSMXC2a5tdSeucKFFxmOcwVXQW6arGP7bYzBtiqA
	 nho7Cx7x/RkPqmxPJ+OqEw6cb6s6HeFV4b3Er7oX8EvfOLB9SDglN8FXTwe4Eyz7PgOgo
	 ApYb1iKQZkQlB8BIMw7r6KgI71d6CCsDoRhxTwaSSzTAu0ckA9VYklvR6YTVzoIZKzSYn
	 uGo50rWq0M+1dhh9l3g4kPvKDuWqhPIvxu+A6MUG0o0KvL66HZENnYQodQYHAqwDJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sRXpVmgD8HAq4zY0eTLffGsJXIZxBurbo/ID7Enn4cw=;
	b=Dd3Fpj6sMw/ep7DBYf5Woh2kODx+ndpf1RBh+ImVMaTCmHZSrwwoD6sxNPJy4sqldkGA
	 SKzbYiiyQIbGop8yERuZikBV6mLsofltWSek/1T9dACZZ9V0KhfuEm7z+/Y64yhyaCyOA
	 pJ33CZetyK3oq/IGoT7sOKukidCAsK/kygY+lMgMmJmWUq5FcxeLaNZTEXTRhbXBy2x6R
	 rxod5mc+x/k6AhGAI4TVy3Z9uIY5E2a46yY/B8RrZlj6SAQHyhDxQPAvsZVQZQpfDN4CO
	 72GrMNRj6IK4Bnln05NlSGY9tGnN1gO0XiQ0ItGvceUWEZVIsuh9a8evC8I7Ho7Mt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTYISlPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588A8606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTYISlPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EC31F0092B;
	Wed,  9 Dec 2026 15:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831036;
	bh=sRXpVmgD8HAq4zY0eTLffGsJXIZxBurbo/ID7Enn4cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OTYISlPYLiDfgiYF5Z32yiDlOqFyieE+kggUyAHDNBLbLFYW3STBrrTBev/jC+DD6
	 W9Ouggr/xYRYe1VEYp1913yagJfk5CLuxsZr+LRDDUNAdfBkHT5knXk6WTs1na+gvx
	 ClfKCKjimgjB5+Aw7I3hcvvTfSDurRL8vP9CiFOGKi9rwKpmGS0Wh9+DIvnU3e5U2N
	 2m8rMOTln5xdL+++AcYjQHW9pu4e5RrTrjXEayyFO1eJragAS3TLWokdcoOX8LDwHn
	 khg9VuxqJOeeZJV/yCYkqaRfAJP1aLe/EvGv4YMzhcOTLTHI7PnExFVIzhoAWyzP9n
	 tEct4kM5aPJGQ==
Message-ID: <sashiko-outbox-259085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/14] usb: dwc2: drd: restore overrides when no role
 is set on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-2-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-2-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 15:43:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: TOCTOU race in dwc2_drd_resume() clobbers
  concurrent role switch
--

commit 027972bd3e3659e7aa433dd76658c66ded24422b
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: drd: restore overrides when no role is set on resume

This commit re-enables GOTGCTL overrides with no valid session in
dwc2_drd_resume() when the role is USB_ROLE_NONE and no default mode is
configured, and protects the GOTGCTL override updates with hsotg->lock.

> diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> index 1ad8fa3f862a1..bfbec02b3efde 100644
> --- a/drivers/usb/dwc2/drd.c
> +++ b/drivers/usb/dwc2/drd.c
> @@ -39,6 +39,15 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
>  				(hsotg->role_sw_default_mode =3D=3D USB_DR_MODE_HOST));
>  }
> =20
> +static void dwc2_ovr_session_none(struct dwc2_hsotg *hsotg)
> +{
> +	u32 gotgctl =3D dwc2_readl(hsotg, GOTGCTL);
> +
> +	dwc2_ovr_gotgctl(gotgctl);
> +	gotgctl &=3D ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> +	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> +}
> +
>  static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
>  {
>  	u32 gotgctl =3D dwc2_readl(hsotg, GOTGCTL);

[ ... ]

> @@ -230,11 +240,17 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
>  				role =3D USB_ROLE_DEVICE;
>  		}
> =20
> +		spin_lock_irqsave(&hsotg->lock, flags);
> +
>  		/* restore last role that may have been lost */
>  		if (role =3D=3D USB_ROLE_HOST)
>  			dwc2_ovr_avalid(hsotg, true);
>  		else if (role =3D=3D USB_ROLE_DEVICE)
>  			dwc2_ovr_bvalid(hsotg, true);
> +		else
> +			dwc2_ovr_session_none(hsotg);
> +
> +		spin_unlock_irqrestore(&hsotg->lock, flags);
> =20
>  		dwc2_force_mode(hsotg, role =3D=3D USB_ROLE_HOST);

[Severity: Medium]
Can a concurrent usb_role_switch_set_role() race with dwc2_drd_resume() and
have its GOTGCTL overrides or GUSBCFG mode clobbered?

usb_role_switch_get_role() drops sw->lock before returning, and hsotg->lock
is only held around the GOTGCTL update.  During system resume, a provider
such as usb-conn-gpio (usb_conn_resume() queuing dw_det) can run
usb_role_switch_set_role() concurrently:

CPU0 (resume)                       CPU1 (kworker)
dwc2_drd_resume()
  role =3D usb_role_switch_get_role()
  /* returns USB_ROLE_NONE */
                                    usb_role_switch_set_role(...)
                                      dwc2_drd_role_sw_set()
                                        lock(&hsotg->lock)
                                        dwc2_ovr_avalid(hsotg, true)
                                        unlock(&hsotg->lock)
                                        dwc2_force_mode(hsotg, true)
  lock(&hsotg->lock)
  dwc2_ovr_session_none(hsotg)      <-- clears AVALOVAL/VBVALOVAL
  unlock(&hsotg->lock)
  dwc2_force_mode(hsotg, false)     <-- forces device mode

Even if the role switch runs after hsotg->lock is released, dwc2_force_mode=
()
does an unlocked read-modify-write of GUSBCFG and can still overwrite the
forced mode from dwc2_drd_role_sw_set().  In either case, GOTGCTL or GUSBCFG
ends up out of sync with sw->role, breaking USB operation until the next ro=
le
change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D2
