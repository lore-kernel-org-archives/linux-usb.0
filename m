Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599616;
	b=Tv74iLR5f/GtHgy2ZOvHd0mP0nqm64FihML6VEWskjvT+2AGoYA1g3S3SdQxWZkmKNKP
	 1yQU2M6oluCusk7bB1P+X8j5xU4biYLOBqGoLKgxCaJNBF1Dq3ozYkyNtFUsi4mwe2Yxk
	 576TXmUI4AKy1NNLiLrv+TX7X3E6Lnk2nx+UywkcTDfuAhG8GEgctfQIrwjlfTizg/ARc
	 xKSu0XjimiJ91vZa8IaAW4iwTiU8tlxoHzFQ7GZUKTQ6q32nvOh+kkG/DXGjwQiYpNx6B
	 r4cwIl5ZqPQ0dhlVxt63Ol9HxhySCFJxpG/zY+OT03xk5kHBRcLMU9v2fy6H0LfWMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Ej14LNyIgXDDZ1RuiSaUxt4Gk+a8e+k4YoSdCro/n8=;
	b=TE4VOSeuczrWje6cQNbe5l/aI6YqbZAK3T9xauHToYBD3T48yvgZ9QMF7bYJ7tg8m87X
	 ud/GpjcZWT4emB7O3tgqkn2Xcz922PiGb2iN5EcWHYtrsE1g2AsNKTKxZ8QtOD7BTIGL+
	 bZBkF0ZuqjzQstRQpy7RaRwZCyhhLR3Q5wOGWWmMY2Q0DBPVSGlePOCmAKlx7j6m1E0BE
	 MvLT3H5fJckl1xovvG0uOcQ6uXPvipLFyBwqyIqnD+wI5CJRICiCk/yzKwMfA3au1eKi3
	 tSb0ILKjYa2UUnGNLcK+aT8ko0S7eO2d9kBv2DP3sdzXXsvN+f2kRXXVJ+K1KWzu0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8PowZdk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA340606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 03:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8PowZdk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213361F000D9;
	Wed, 30 Dec 2026 03:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599616;
	bh=6Ej14LNyIgXDDZ1RuiSaUxt4Gk+a8e+k4YoSdCro/n8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8PowZdkMVPP1FaA9NVb1RsoW266vgmkW1S8mrtHuKf6QdwxnzawAa+i57HLw4H2y
	 NfV22EpDsaZr8Rixymwg1B4aQwKxNyNJLP0cgCEgHzYEMEljYm5JsYTI9B6zuQX0t7
	 1UzKuGG6UA1PnLpNGkvzfja2aPkqCLu5kW7TvNWRWjqEnwBwow53h8+qlIBgJ9Nrrf
	 7rJIIIiizu1ZSVTWY6bEIya2wrkifAwTpaQzb+Q5HkPA7UHgLkh3rfJC1digF7oL9/
	 yB7e1IPy6IDxE1WBrGSEfpz/n86/6RPvZadJZmcC1qkkEqB6z4jnFCC1JPwukXEZDm
	 qs22MKQEpasnQ==
Message-ID: <sashiko-outbox-292271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: Protect the partner's alternate mode in
 active_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230024509.1841013-1-sashal@kernel.org>
References: <20261230024509.1841013-1-sashal@kernel.org>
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
Date: Wed, 30 Dec 2026 03:00:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: TOCTOU race in active_store() calling
  typec_port_altmode_exit()
- [Low] usb: typec: typec_port_altmode_exit() duplicates
  typec_altmode_exit() logic
--

commit 774e3294911f179847a609b638748553c28ca6a4
Author: Sasha Levin <sashal@kernel.org>

usb: typec: Protect the partner's alternate mode in active_store()

This commit adds a spinlock around the port alternate mode's partner
pointer and uses it in active_store() to check whether the partner is
active before exiting the mode via a new typec_port_altmode_exit()
helper.

> diff --git a/drivers/usb/typec/bus.c b/drivers/usb/typec/bus.c
> index 587d3b06ee8d2..c0fccc2ee85ae 100644
> --- a/drivers/usb/typec/bus.c
> +++ b/drivers/usb/typec/bus.c
> @@ -67,6 +67,26 @@ static int typec_altmode_set_state(struct typec_altmod=
e *adev,
>  	return typec_altmode_set_switches(port_altmode, conf, data);
>  }
> =20
> +/*
> + * Like typec_altmode_exit() for the partner's alternate mode, but it ne=
eds only
> + * the port's. The caller checks that the partner has entered the mode.
> + */
> +int typec_port_altmode_exit(struct typec_altmode *adev)
> +{
> +	int ret;
> +
> +	if (!adev->ops || !adev->ops->exit)
> +		return -EOPNOTSUPP;
> +
> +	/* Moving to USB Safe State */
> +	ret =3D typec_altmode_set_state(adev, TYPEC_STATE_SAFE, NULL);
> +	if (ret)
> +		return ret;
> +
> +	/* Exit Mode command */
> +	return adev->ops->exit(adev);
> +}
> +
>  /* ---------------------------------------------------------------------=
----- */
>  /* Common API */

[Severity: Low]
Can typec_altmode_exit() delegate to typec_port_altmode_exit(pdev)
instead of duplicating the ops check, TYPEC_STATE_SAFE transition, and
ops->exit() call?  typec_altmode_set_state() resolves the same
port_altmode for both port and partner handles, so the two sequences are
identical after typec_altmode_exit() checks adev and adev->active.

[ ... ]

> diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
> index cbd90d36ea951..52f48e5118dfc 100644
> --- a/drivers/usb/typec/class.c
> +++ b/drivers/usb/typec/class.c

[ ... ]

> @@ -384,8 +407,8 @@ static ssize_t active_store(struct device *dev, struc=
t device_attribute *attr,
>  		typec_altmode_update_active(adev, enter);
> =20
>  		/* Make sure that the partner exits the mode before disabling */
> -		if (altmode->partner && !enter && altmode->partner->adev.active)
> -			typec_altmode_exit(&altmode->partner->adev);
> +		if (!enter && altmode_partner_active(altmode))
> +			typec_port_altmode_exit(adev);
>  	} else if (altmode->partner) {
>  		if (enter && !altmode->partner->adev.active) {
>  			dev_warn(dev, "port has the mode disabled\n");

[Severity: Medium]
Can active_store() race with partner unplug and replug between
altmode_partner_active() and typec_port_altmode_exit()?

altmode_partner_active() drops altmode_partner_lock before returning,
so the original partner can disconnect and a replacement partner without
this alternate mode can attach before typec_port_altmode_exit() runs.
On UCSI (for DisplayPort with override or Thunderbolt), the exit handler
only checks that a partner is connected, so it still schedules dp->work
or tbt->work:

CPU0                              CPU1
active_store()
  typec_altmode_update_active(adev, false)
  altmode_partner_active()        /* returns true, drops lock */
                                  Partner 1 unplugs
                                  Partner 2 (no DP) attaches
  typec_port_altmode_exit(adev)
    typec_altmode_set_state(..., TYPEC_STATE_SAFE, NULL)
    ucsi_displayport_exit()
      schedule_work(&dp->work)
                                  ucsi_unregister_port()
                                    ucsi_unregister_altmodes(..., CON)
                                      typec_unregister_altmode()
                                        devres frees dp
                                  ucsi_displayport_work()
                                    dereferences dp  <-- use-after-free

Because ucsi_unregister_altmodes() cancels dp->work and tbt->work only
for UCSI_RECIPIENT_SOP and not UCSI_RECIPIENT_CON, removing the port
frees the devm-allocated struct ucsi_dp or ucsi_tbt while the work item
is still pending or running.

The same window also affects other port drivers: tcpm_altmode_exit()
sends an unsolicited CMD_EXIT_MODE to the new partner and can leave the
retimer and mux wedged in TYPEC_STATE_SAFE until replug, while
cros_typec_altmode_exit() sends TYPEC_CONTROL_COMMAND_EXIT_MODES to the
ChromeOS EC for the newly attached partner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230024509.1841=
013-1-sashal@kernel.org?part=3D1
