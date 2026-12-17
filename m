Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489769;
	b=1yiruHSVgvb5wKNrHgXqrqg7JipHZmXsIBatfYUTMkgEaggyE9SpoFng8J1aAFsVLR7u
	 htdKYksP4NUWXR/TlpUtbNdr8qod3CCWQEqb5y5uXmr237fH/nJDc4/nF/yoKPMIPXWgp
	 qFh1t+TcIE9i5VzKoAlkQPV1ikEbUtiqK/gy5Lb02xEy5HTPui3DOX1t/GdQzjYSfLS9I
	 9BAVEtW1RcYOVQ3u8W+7D4u0fP9Rb6xxxKMSV53KS2MBVoumt/7N1RN1mH5RXCa71faWv
	 3+WV1dWXNn5N+sA6RY9g21Vl8asAEqpDkWgdU6u7U1ProWrbw2o7ttXxzTkMDCY0tyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n4iTDsbECIqy5sGYyr0aRYnJSSAb9y8KXMGTwOnX0Fs=;
	b=OrJldJ0Z7zKr94tqshpL6EFh0iFNQVhGGNQp2w79yl9A7jIUUEUWIOv9nM/kizZEV6lv
	 kIkhU83zczxgzKeMct+oIYI5XjEE87zIMFLg7Q7OLVxW2eHN5NJX8eSToTn3AquRaMRp5
	 R+8YFFN7ipFnaCHzZTglO7HkIk4KeFBSq+h2lfTMGkOBJFfnMgYR4AAvZmiKjJpWsdZhx
	 35M+ebNXUI78tiZF+xYoa4GAltie9D4wbePVZhdvZe2MCig1rSlDtwh5WQ8ZkZ4ZRr9S9
	 jrxMJ1+W7zWxhkEWSMw7yGDCHaOPlvmncTEpe/kS4hAMs2W4IVATRNuuTwiVHA+xSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WucXk0vO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3BB606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WucXk0vO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3677B1F00936;
	Thu, 17 Dec 2026 06:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489769;
	bh=n4iTDsbECIqy5sGYyr0aRYnJSSAb9y8KXMGTwOnX0Fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WucXk0vOlJbqNKaL3A6QZGs2mqdrv7QE4Qb/qQVidlh1XuqPuxELzS9tmNiSEft9n
	 6ckNnv0op5Cjdpfgsv7Ube/V4D3Vo8mOfWpb/NLLxJqc6aWruakiEbROqqOxti5qSP
	 RVRO3JgH2IQf8k0z10F067nITFEppShCn9/P14WXPoNEL/Dxb4uHm7f2moT/KyFULz
	 d61Z/eFCe3i1wW18jZSUuKNpLy34MI+r63Bck8wCd6TDpV2oSA/nQ8cEsYhc5eGcts
	 dFYP91cavrr/3YYgTwEEDs08HxX/DVDBOdIhZuGEqaz0e+tEA5JZ40iKzrL4ukS87o
	 v31lRaSJejbPQ==
Message-ID: <sashiko-outbox-274614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217062650.2954177-3-madhavadas@google.com>
References: <20261217062650.2954177-1-madhavadas@google.com>
 <20261217062650.2954177-3-madhavadas@google.com>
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
Date: Thu, 17 Dec 2026 06:42:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: ucsi: NULL cap checks re-query single-role
  partner PDOs
- [Medium] usb: typec: ucsi: ucsi_check_cable() drops remaining plug
  altmodes on error
- [Medium] usb: typec: ucsi: ucsi_check_cable() re-probes passive cables
  on retry/change
--

commit 3be1cdde1b35effaeb768bdf19c25f95b1a8c5fa
Author: Madhavadas Pottekkat <madhavadas@google.com>

usb: typec: ucsi: Retry partner tasks on -ECOMM

This commit updates ucsi_poll_worker() to retry partner polling tasks on
-ECOMM with a per-task retry cap and minimum delay.  It also stages
command responses in temporary buffers and adjusts partner PDO, altmode,
and cable discovery helpers to resume across retries.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index dbf3a80c95618..c7b9d8100846b 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -1069,25 +1118,31 @@ static int ucsi_register_partner_pdos(struct ucsi=
_connector *con)
>  {
>  	struct usb_power_delivery_desc desc =3D { con->ucsi->cap.pd_version };
>  	struct usb_power_delivery_capabilities *cap;
> +	struct usb_power_delivery *pd;
> =20
> -	if (con->partner_pd)
> -		return 0;
> +	if (!con->partner_pd) {
> +		pd =3D typec_partner_usb_power_delivery_register(con->partner, &desc);
> +		if (IS_ERR(pd))
> +			return PTR_ERR(pd);
> =20
> -	con->partner_pd =3D typec_partner_usb_power_delivery_register(con->part=
ner, &desc);
> -	if (IS_ERR(con->partner_pd))
> -		return PTR_ERR(con->partner_pd);
> +		con->partner_pd =3D pd;
> +	}
> =20
> -	cap =3D ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
> -	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +	if (!con->partner_source_caps) {
> +		cap =3D ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
> +		if (IS_ERR(cap))
> +			return PTR_ERR(cap);
> =20
> -	con->partner_source_caps =3D cap;
> +		con->partner_source_caps =3D cap;
> +	}
> =20
> -	cap =3D ucsi_get_pd_caps(con, TYPEC_SINK, true);
> -	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +	if (!con->partner_sink_caps) {
> +		cap =3D ucsi_get_pd_caps(con, TYPEC_SINK, true);
> +		if (IS_ERR(cap))
> +			return PTR_ERR(cap);
> =20
> -	con->partner_sink_caps =3D cap;
> +		con->partner_sink_caps =3D cap;
> +	}
> =20
>  	return typec_partner_set_usb_power_delivery(con->partner, con->partner_=
pd);
>  }

[Severity: Medium]
Can removing the early con->partner_pd check cause single-role PD partners
to re-query UCSI_GET_PDOS on retries and every subsequent power event?

ucsi_get_pd_caps() returns ERR_PTR(0) (NULL) when ucsi_get_pdos() reports
0 PDOs, so con->partner_source_caps or con->partner_sink_caps stays NULL
on a single-role charger or sink even after a successful query.  Because
ucsi_pwr_opmode_change() schedules ucsi_register_partner_pdos() on every
power-opmode or power-level change, each event now re-issues synchronous
UCSI_GET_PDOS commands while holding con->lock and ucsi->ppm_lock.

On a retry for a sink-only partner where TYPEC_SINK hit a transient
-ECOMM, this also re-queries TYPEC_SOURCE first; if that query fails, the
single retry is spent before TYPEC_SINK is ever retried.  Tracking
completed steps explicitly would avoid conflating 0 PDOs with an
unqueried role.

[ ... ]

> @@ -1417,33 +1475,37 @@ static int ucsi_check_cable(struct ucsi_connector=
 *con)
>  {
>  	int ret, num_plug_am;
> =20
> -	if (con->cable)
> -		return 0;
> -
> -	ret =3D ucsi_register_cable(con);
> -	if (ret < 0)
> -		return ret;
> +	if (!con->cable) {
> +		ret =3D ucsi_register_cable(con);
> +		if (ret < 0)
> +			return ret;
> +	}
> =20
> -	if (con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) {
> +	if ((con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) &&
> +	    !con->cable_identity.id_header) {
>  		ret =3D ucsi_get_cable_identity(con);
>  		if (ret < 0)
>  			return ret;
>  	}

[Severity: Medium]
Can gating ucsi_get_cable_identity() on !con->cable_identity.id_header
double the ppm_lock stall on passive non-eMarked cables?

A passive cable has no SOP' responder, so id_header stays 0 (and
con->plug_altmode[0] stays NULL).  When ucsi_handle_connector_change()
schedules ucsi_check_cable() with one retry and UCSI_GET_PD_MESSAGE(SOP')
times out after UCSI_TIMEOUT_MS (10s), the retry no longer returns early
on con->cable and runs the 10s timeout a second time while holding
con->lock and controller-wide ucsi->ppm_lock.

The same missing completion state also causes a pending CONNECT_CHANGE
after boot-time probing in ucsi_register_port() to re-run the SOP' cable
identity and plug altmode queries.

>  	if (con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS) {
> -		ret =3D ucsi_register_plug(con);
> -		if (ret < 0)
> -			return ret;
> +		if (!con->plug) {
> +			ret =3D ucsi_register_plug(con);
> +			if (ret < 0)
> +				return ret;
> +		}
> =20
> -		ret =3D ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
> -		if (ret < 0)
> -			return ret;
> +		if (!con->plug_altmode[0]) {
> +			ret =3D ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
> +			if (ret < 0 && !con->plug_altmode[0])
> +				return ret;
> =20
> -		if (con->plug_altmode[0]) {
> -			num_plug_am =3D ucsi_get_num_altmode(con->plug_altmode);
> -			typec_plug_set_num_altmodes(con->plug, num_plug_am);
> -		} else {
> -			typec_plug_set_num_altmodes(con->plug, 0);
> +			if (con->plug_altmode[0]) {
> +				num_plug_am =3D ucsi_get_num_altmode(con->plug_altmode);
> +				typec_plug_set_num_altmodes(con->plug, num_plug_am);
> +			} else {
> +				typec_plug_set_num_altmodes(con->plug, 0);
> +			}
>  		}
>  	}

[Severity: Medium]
Does checking !con->plug_altmode[0] silently drop remaining plug
alternate modes after a mid-enumeration error?

On an active cable with multiple SOP' alternate modes, if offset 0
succeeds and a later offset fails with a transient -ECOMM or -ETIMEDOUT,
con->plug_altmode[0] is already populated.  ucsi_check_cable() then
swallows the error, publishes the incomplete count with
typec_plug_set_num_altmodes(), and returns 0 so ucsi_poll_worker() never
retries.

Unlike UCSI_RECIPIENT_SOP, ucsi_register_altmodes() does not short-circuit
on plug_altmode[0] for UCSI_RECIPIENT_SOP_P and ucsi_altmode_is_duplicate()
skips already-registered modes, so returning ret on error would let a
retry finish enumerating the remaining plug altmodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217062650.2954=
177-1-madhavadas@google.com?part=3D2
