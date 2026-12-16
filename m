Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436014;
	b=KbhHAOTO4Ehnq7nRmInD/pUQh8FQ/9zhQTvTAZq7WPq1zFZ2Ci0js/zHjtEBjdVxFFKp
	 aKkcVNm/fsPFJJ+wTJM39xR8Xdrs11ObPfIE1mARa4nyfi8608x0eBXVwCnxO37RymFaz
	 vO/NSbPfRTMtyU57iD+O5JIKQ4svf7IKfRhVLcNQ+PhLrPz8tdNJlKDF3wQv0hjwFrUE9
	 IruGkiwWdjjJNZpT5lLk/fWIRBFf/NRrOYL9LcuAs9OZw+shBQrmeez+XEl6kR/lnCOC7
	 DmP3ZpK1UQCn+mYjik1jxcMAGA5Jz2jXp8GJNiRjzDQQSYPwK/43b+zN4DBe7123VDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qn0D8/76b3ThBRLA+o+TOtzzZx+BlgE44p/x38G/95A=;
	b=rcs2rkqzhUCo0o+myCj5EuJ1bbkT4ClbHXzMEObo74IwwgpWBIvcaGjhFqp47tZ4JcZb
	 tRStYDtoVl5jgf/QSjfuhqumhLB93b6G89vMrQOenmf5vdlg97nBYAp4hfLsDkIey6k+f
	 +ibqh9J4BWRINoF2EmqFpZYzg38zDg5HEONUQJcL3i/QmLPIH+eVLiA38FukykraU0gwR
	 5NGHlweyqnq4mvOeevK5VDP8FTwVvWvdSFfIJ/oF16msAk49iFUgKgPIPX2OCvjXQcY+C
	 qGzBLO8FrEjmN6lbQk8LVmZxU8K2m+1nf2HrmID8L3Mj3FXBpKrr1TbuvA77FS3c3YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8PNiBa1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09297606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 15:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8PNiBa1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB5B1F00936;
	Wed, 16 Dec 2026 15:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436013;
	bh=Qn0D8/76b3ThBRLA+o+TOtzzZx+BlgE44p/x38G/95A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8PNiBa1TaBSVl6XTg880OrYFiFYA3B8SvHUqihtyIiaSWMtDE2OK+TRgoISMfMxg
	 VhWoV0qOcye9WdK9yyQZVTjm1k0a/mMwzq02Q2UIOT36L/5MSaVo24j6VYyI6YzeUo
	 5A6FMrXphdELUqCe3ZeWDlTMV7jKGULLCOjZx+fX/xi1aNQwUBtsprpblvxd8Jz9hR
	 vCyXYBD9e+St4m4s/9f/HI0Xv0wIhUOmYJ8SbWojMCV4nA6Ha2pwaR1iHgDEFYRwLm
	 Hv2JW16+qqObsXzZ/EO8gElluYFrKSZcb8GLB4SHhGCzEdxRoVlXHSNTG/RRRdWGaQ
	 bW1M5UsndGD6w==
Message-ID: <sashiko-outbox-273355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb: typec: ucsi: Reconcile partner state with
 CONNECTED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingxuan Guo" <gmx472@qq.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_B99B5439BBCD2BA5DC4A3D23FDB420D09C07@qq.com>
References: <tencent_B99B5439BBCD2BA5DC4A3D23FDB420D09C07@qq.com>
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
Date: Wed, 16 Dec 2026 15:46:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: ucsi: reconciled attach/detach skips
  ucsi_pwr_opmode_change()
- [Low] usb: typec: ucsi: failed partner register repeats connect side
  effects
- [Low] usb: typec: ucsi: missing Fixes trailer for commit c1b0bc2dabfa
--

commit f88f1a2962eee41792d151e0741c780433a0cfc1
Author: Mingxuan Guo <gmx472@qq.com>

> usb: typec: ucsi: Reconcile partner state with CONNECTED
>
> After resume, a Xiaomi Pad 6 Pro (SM8475) was charging but
> /sys/class/typec/port0-partner was missing.
> GET_CONNECTOR_STATUS reported CONNECTED with a change mask of
> 0x0a44. CONNECT_CHANGE (bit 14) was clear.
>
> Without that bit, ucsi_handle_connector_change() skips partner
> registration. The delayed connection check cannot recover this
> case either because ucsi_partner_task() skips ports with no partner.
>
> Run the existing connect or disconnect path when CONNECTED disagrees
> with the presence of con->partner. Keep handling explicit connection
> changes even when the two already agree.
>
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>

[Severity: Low]
This fixes a bug where partner registration was gated solely on
UCSI_CONSTAT_CONNECT_CHANGE since UCSI support was introduced.  Should
this include:

  Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..9fe07979d9ed2 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1513,7 +1513,13 @@ static void ucsi_handle_connector_change(struct wo=
rk_struct *work)
>  			complete(&con->complete);
>  	}
> =20
> -	if (change & UCSI_CONSTAT_CONNECT_CHANGE) {
> +	/*
> +	 * The PPM may report a connected port without setting
> +	 * CONNECT_CHANGE. Reconcile the partner state with the
> +	 * current connection status in that case.
> +	 */
> +	if ((change & UCSI_CONSTAT_CONNECT_CHANGE) ||
> +	    !!con->partner !=3D UCSI_CONSTAT(con, CONNECTED)) {

[Severity: Medium]
Does this reconciliation path skip ucsi_pwr_opmode_change() when a
notification arrives without POWER_OPMODE_CHANGE or POWER_LEVEL_CHANGE?

ucsi_pwr_opmode_change() remains gated on those two change bits further
down in ucsi_handle_connector_change().  On a reconciled attach triggered
by another event such as BC_CHANGE, con->rdo stays 0 (leaving PD voltage
and current reporting 0) and ucsi_get_src_pdos() is never scheduled.

The queued ucsi_check_connection() cannot recover this because CONNECTED
is already set and it returns early.  On a reconciled detach without those
bits, con->rdo and port->pwr_opmode also stay stale.

Calling ucsi_pwr_opmode_change() on reconciliation would match
ucsi_register_port() and ucsi_check_connection().

>  		typec_set_pwr_role(con->port, role);
>  		ucsi_port_psy_changed(con);
>  		ucsi_partner_change(con);

[Severity: Low]
If ucsi_register_partner() fails, does every subsequent unrelated
notification re-run the full connect block?

ucsi_handle_connector_change() ignores the return value of
ucsi_register_partner(), so con->partner stays NULL while CONNECTED is 1.
Any later event such as BC_CHANGE then re-enters this branch rather than
only retrying partner registration.

Unlike typec_set_pwr_role(), ucsi_port_psy_changed(),
ucsi_partner_change(), and ucsi_orientation() unconditionally invoke
typec_mux_set(), typec_switch_set(), and usb_role_switch_set_role() and
emit spurious uevents on every event while connected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B99B5439BBC=
D2BA5DC4A3D23FDB420D09C07@qq.com?part=3D1
