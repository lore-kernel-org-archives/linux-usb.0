Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293471;
	b=VfmZr3nr3k7XSIYrEiFvtkmaECthis0C6KGMv6JvIHB9bBPppFGc16H8AfjJyPBGKE2d
	 tbTOEdH7DA83Op/pezQHWvrupJIU0nzWnMdofeLGHbprcpcV2TwHYg4Y2M0hgtugEtJ00
	 pLo3Cf3+h23f1NTuEBanqUMef8efCSYxseHISXLu8VT4KfONTjB+R3RiB3FHpPqK/Cphj
	 LDh84IDsxICFICgc7mACIbuVtZk5uXOqXiC/sSkQU5tvTHwbnqpWuOwtB5ZGaI8ZvA/BT
	 jInhHuDQxy0VMXi1NF+CdCMe8VfC+L9RcJqbv+uY+AouwcioRcwOww/a+uXlqM09Vgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wo4w18Emr59FCWIRPSPfECle7s7+Tm+4VY2I3Yhvqj4=;
	b=WZ7DhlX2CDG2n2cX1osEfg2g6ZfyLoiJCsJ4MNm0l9VdQk5ZtZv0Tz3PKpbuq1YmsFCo
	 HcQAicBA1/ajXBsAsHt0Udd4FgfCBCyFxTV72lsyFpob8A4r6paY4zONsedy7oxVnvta+
	 cpBnZWRuOdVBeZRUaC6PQR81QjCWIf8YigG8mhmc+sP4ZIRe31xxv+DRocKEf9b0YVyAB
	 ISOUaJnI9XhFs81XvTMESPAOl3g2HkxUz83FBKUG9VZtggCVfeNLUkz8aPRI+H8Y4IOeG
	 12yd5EpQSFTknXWP0q7oU7GxnyaafvRFCILsYDbh2B9t4E6kE606vL68wxoMOX6fOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvX6sfNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18943606A31A;
	Sat, 26 Dec 2026 13:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvX6sfNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2BD1F000D9;
	Sat, 26 Dec 2026 13:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293470;
	bh=Wo4w18Emr59FCWIRPSPfECle7s7+Tm+4VY2I3Yhvqj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JvX6sfNSwjkC/iTtXFbds8sDn4fq8ZWClya/g/tXgfa55CVS8L1Y1v+9n8RaX9TUG
	 b7hFOd9WoP4HpmCdoLOO2+YuOQMk6YxLDjFsESeqzDi/RCTSDCDQNSb/9rV4VwHCXc
	 7om5Yj6k620/Kr80VzGjJXlO6FjsF8nSGoWyjoCExlHauwizzRhmZVNbeWE8xJUzDx
	 MBTI5uhraTv9kpBiODqyFbGKFMlv2s8e5Rzla36baGjn9O4bnbgdIpzFzhGcVvlc9T
	 6ynWTmPIFHuabhgHiUtjq5uCAeg9YFAdq0CelLF4rfTVkRJUDOMiiotDSQvh7vQr5O
	 1b/8MUm4zc+Jg==
Message-ID: <sashiko-outbox-288997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/35] usb: typec: ucsi: register partner alternate
 modes reported later
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-18-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-18-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:57:50 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ucsi: late partner altmodes never auto-enter under
  mode_selection
- [Medium] ucsi: ucsi_check_altmodes() swallows -ETIMEDOUT retries after
  first altmode
- [Medium] ucsi: append-only partner altmode re-read mishandles VDO
  updates and removals
- [Low] ucsi: early return kept for ops->update_altmodes backends on CAM
  change
- [Low] ucsi: ucsi_altmode_registered() shadows intra-batch duplicate
  warnings
- [Low] ucsi: missing Fixes trailer referencing ad74b8649bea
--

commit 954c2cbc7d97267262875c8a9ad420ef3f41d7a3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> usb: typec: ucsi: register partner alternate modes reported later
>
> The partner alternate modes are read only until the first one is
> registered. A Supported CAM Change means that the list of the
> alternate modes supported by the partner has changed, but the modes
> the PPM adds to the list afterwards never get registered.
>
> Read the list again on each change and register the modes that are not
> there yet.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for partner alternate modes reported on a
Supported CAM Change.  Should this include:

  Fixes: ad74b8649bea ("usb: typec: ucsi: Preliminary support for alternate=
 modes")

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index df6f6653481fb..2cca1eab97928 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -756,6 +756,19 @@ ucsi_register_altmodes_nvidia(struct ucsi_connector =
*con, u8 recipient)
>  	return 0;
>  }
> =20
> +static bool ucsi_altmode_registered(struct typec_altmode **altmodes,
> +				    u16 svid, u32 vdo)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < UCSI_MAX_ALTMODES && altmodes[i]; i++) {
> +		if (altmodes[i]->svid =3D=3D svid && altmodes[i]->vdo =3D=3D vdo)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static int ucsi_register_altmodes(struct ucsi_connector *con, u8 recipie=
nt)
>  {
>  	int max_altmodes =3D UCSI_MAX_ALTMODES;

[Severity: Medium]
How should this handle a Supported CAM Change that updates an existing
partner altmode VDO or removes a previously reported altmode?

Because ucsi_altmode_registered() matches exact (svid, vdo) pairs, a VDO
change falls through to ucsi_altmode_is_duplicate().  When the port
advertises that SVID, it drops the update with a spurious firmware-bug
warning; otherwise it registers a duplicate typec_altmode device without
unregistering the old one, which can accumulate until
ucsi_altmode_next_mode() returns -ERANGE.

Similarly, altmodes removed from the PPM list are never unregistered,
leaving stale entries in con->partner_altmode[] until partner disconnect.

> @@ -771,11 +784,12 @@ static int ucsi_register_altmodes(struct ucsi_conne=
ctor *con, u8 recipient)
>  	if (!(con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS))
>  		return 0;
> =20
> -	if (recipient =3D=3D UCSI_RECIPIENT_SOP && con->partner_altmode[0])
> -		return 0;
> +	if (con->ucsi->ops->update_altmodes) {
> +		if (recipient =3D=3D UCSI_RECIPIENT_SOP && con->partner_altmode[0])
> +			return 0;
> =20
> -	if (con->ucsi->ops->update_altmodes)
>  		return ucsi_register_altmodes_nvidia(con, recipient);
> +	}
> =20
>  	if (recipient =3D=3D UCSI_RECIPIENT_CON)
>  		max_altmodes =3D con->ucsi->cap.num_alt_modes;

[Severity: Medium]
Can late-registered partner altmodes ever auto-enter on cros_ec_ucsi when
mode control is enabled?

ucsi_register_altmodes() sets desc.mode_selection =3D true, so
dp_altmode_probe() and tbt_altmode_probe() skip self-entering the mode.
When ucsi_check_altmodes() calls cros_ucsi_add_partner_altmodes(),
typec_mode_selection_start() returns -EALREADY because partner->sel is set.

The error is ignored, so late-registered partner altmodes are never added
to mode_selection and never enter automatically.

[Severity: Medium]
Now that ucsi_register_altmodes() queries the PPM even when
con->partner_altmode[0] is already populated, will ucsi_check_altmodes()
swallow -ETIMEDOUT retries on a Supported CAM Change?

drivers/usb/typec/ucsi/ucsi.c:ucsi_check_altmodes() {
	ret =3D ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP);
	if (ret && ret !=3D -ETIMEDOUT)
		dev_err(...);

	/* Ignoring the errors in this case. */
	if (con->partner_altmode[0]) {
		...
		return 0;
	}
}

When ucsi_register_altmodes() returns -ETIMEDOUT during a re-read,
ucsi_check_altmodes() skips dev_err() and returns 0 instead of ret.
ucsi_poll_worker() then does not retry the task, silently dropping newly
reported partner alternate modes.

[Severity: Low]
Why keep the con->partner_altmode[0] early return for ops->update_altmodes
backends instead of using ucsi_altmode_registered() in
ucsi_register_altmodes_nvidia()?

ucsi_ccg is the only driver setting ops->update_altmodes, and
ucsi_ccg_update_altmodes() returns false immediately when recipient !=3D
UCSI_RECIPIENT_CON.  Keeping this early return leaves late-reported partner
altmodes unregistered on ucsi_ccg without any mention in the commit message.

> @@ -805,6 +819,12 @@ static int ucsi_register_altmodes(struct ucsi_connec=
tor *con, u8 recipient)
>  			if (!alt[j].svid)
>  				return 0;
> =20
> +			/* The list is read again on a Supported CAM change */
> +			if (recipient =3D=3D UCSI_RECIPIENT_SOP &&
> +			    ucsi_altmode_registered(con->partner_altmode,
> +						    alt[j].svid, alt[j].mid))
> +				continue;
> +
>  			/*
>  			 * Check for duplicates in current batch and already
>  			 * registered altmodes. Skip if duplicate found.

[Severity: Low]
Does calling ucsi_altmode_registered() against the live
con->partner_altmode[] array shadow the duplicate warnings in
ucsi_altmode_is_duplicate()?

An entry registered earlier in the same scan is immediately added to
con->partner_altmode[].  A duplicate (svid, vdo) later in that scan is then
silently skipped, suppressing the warning from 67c92c6419ea ("usb: typec:
ucsi: Detect and skip duplicate altmodes from buggy firmware").

Snapshotting the pre-scan count of con->partner_altmode[] before the loop
would avoid conflating previously registered modes with same-scan
duplicates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D18
