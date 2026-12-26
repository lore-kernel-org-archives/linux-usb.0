Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294704;
	b=aN2FyuJOmup7V50zUz7QBdGEuKaZYTaf4flcM48f6ghnG+wiQGZ1OWEok852sE3GqceQ
	 gvy/qi0ng0L6Ah2wrVIS/HUICUWuqJPL198vozI3+KxqSzMUFliuJ9iYBjDDc3I+/M5D+
	 v+GG0aXqdo6H+nOzvNsZaQxDJM7ErfZXRUzdazGSTfhz5feDrklb5EEkH7T5F51JTov22
	 mVuMNrI/OqR8NZJUDPGoI/YIMiVacGXfngEpfoo1bmv3ZjWwvxTWI82NysnyltzBHw/FZ
	 WfaLGdEnaQhe0u+W2wRnellaFuDDCVuncBL39jNMV7qFZXEm8fRt95NRTFh/I0LnJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oBZihidQmPksV0Odyl/8MjttiAnm/CXfi/Om6iFnMbY=;
	b=QadJjERhwYxgeUs2L2WXN2vXwPUCTbpOerNJxHoTVCXe4wNAfDg5PSHw+gZrpqLj0yCV
	 xmGGOrUG8pBiRXx8taev5j9ZO2mpcP1RYwZ5BIK/tQh8eBqlSt/S0NwrrKW9nO/OCq6Zw
	 MS4UiKmwYRiAaGdC0lF1igNJ3oYYVY4mXf8PbzkG++PS9tBAsyu50fVS2FIHLQX8pbwiP
	 //nvUG8A5Ah+SdZnzV7X//Y7rLP7sM3a2W4nxSwmKIRZwT9dVYD13K52cm8NqZ/ZQb/ES
	 Y41XklSv6Pa4/Ss2q1jWsoJtEspZMdSFnBNtSqblhgA0r31DzLIf3adtd2oye/jQDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxC5nudx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C6E606A31A;
	Sat, 26 Dec 2026 14:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxC5nudx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7F51F000D9;
	Sat, 26 Dec 2026 14:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294704;
	bh=oBZihidQmPksV0Odyl/8MjttiAnm/CXfi/Om6iFnMbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VxC5nudxDawo5Pt3wOyxFGEMlplV6Pih/wsqK5fEQjx1bltCj9qTTYJKCjKw4ZwLe
	 tkaP4ura1VLtKiKTdqHpPlrrF+O2Bof++9XQ+oc2b2xo2gQd/F0lBynX3VcPxoKrHh
	 Bw3nxzbo45wHJYzKByY5E30HkaeHpJKRcdyKi3ATp0UDWwURF6UIfYK8fgHZfVfv7W
	 rEr7xGKTB4XoZdkKs6zAFeqhgLIrHEbOV943bWaV65k3tefnDdWgdEskhUTADr5dVg
	 yIH9umN5ZkIHD4tWgc/kVpMpBKQl2cjlDwD4paBK9LIH69HMZFxZCLOQilu7m+8clU
	 oymR5KUl7mp1A==
Message-ID: <sashiko-outbox-289026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/35] usb: typec: ucsi: configure the port for USB4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-29-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-29-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:18:23 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] usb: typec: ucsi: ucsi_enter_usb4() runs before
  usb_role_switch_set_role()
- [High] usb: typec: ucsi: ucsi_enter_usb4() lacks TYPEC_STATE_USB
  fallback on failure
- [Medium] usb: typec: ucsi: early errors in ucsi_check_cable() skip
  ucsi_enter_usb4()
- [Medium] usb: typec: ucsi: ucsi_altmode_update_active() clobbers USB4
  with USB mode
- [Medium] usb: typec: ucsi: ucsi_usb4_cable_eudo() misclassifies PD 2.0
  and TBT3 cables
- [Medium] usb: typec: ucsi: ucsi_usb4_cable_eudo() ignores cable active
  property flag
- [Medium] usb: typec: ucsi: ucsi_enter_usb4() omits
  active_link_training flag
--

commit ac59d363a9ff544102ff1319f09c9f6c4a954ae6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: configure the port for USB4

This commit builds an Enter_USB Data Object from the cable identity or
Thunderbolt plug alternate mode and calls typec_enter_usb() to configure
Type-C muxes and retimers for USB4 partners once the cable is registered.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index f06c4fdd384f5..9f37e10a62ca9 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -1408,6 +1410,76 @@ static void ucsi_unregister_partner(struct ucsi_co=
nnector *con)
>  	con->partner =3D NULL;
>  }
> =20
> +static u32 ucsi_usb4_cable_eudo(struct ucsi_connector *con)
> +{
> +	const struct usb_pd_identity *id =3D &con->cable_identity;
> +	u32 speed =3D EUDO_CABLE_SPEED_USB4_GEN2;
> +	u32 type =3D EUDO_CABLE_TYPE_PASSIVE;
> +	int i;

[Severity: Medium]
Should type fall back to an active cable type when
typec_cable_is_active(con->cable) is true?

ucsi_register_cable() already records UCSI_CABLE_PROP_FLAG_ACTIVE_CABLE on
con->cable.  On a PPM without UCSI_CAP_GET_PD_MESSAGE and a native USB4
active cable with no TBT3 plug alternate mode, defaulting to
EUDO_CABLE_TYPE_PASSIVE leaves active-cable hardware bits unset in retimers
and muxes such as ps883x and intel_pmc_mux, risking USB4 link instability.
Falling back to EUDO_CABLE_TYPE_RE_DRIVER when typec_cable_is_active() is
true would match cros_typec_enable_usb4().

> +	if (id->id_header) {
> +		speed =3D VDO_TYPEC_CABLE_SPEED(id->vdo[0]);
> +		if (PD_IDH_PTYPE(id->id_header) =3D=3D IDH_PTYPE_ACABLE) {
> +			if (VDO_ACABLE2_PHY(id->vdo[1]) =3D=3D ACAB2_PHY_OPTICAL)
> +				type =3D EUDO_CABLE_TYPE_OPTICAL;
> +			else if (VDO_ACABLE2_ACTIVE_ELEMENT(id->vdo[1]) =3D=3D ACAB2_RETIMER)
> +				type =3D EUDO_CABLE_TYPE_RE_TIMER;
> +			else
> +				type =3D EUDO_CABLE_TYPE_RE_DRIVER;
> +		}
> +		goto out;
> +	}

[Severity: Medium]
Can this misclassify PD 2.0 active cables and TBT3 cables?

PD 2.0 active cables only return one Cable VDO, so ucsi_get_cable_identity()
leaves id->vdo[1] zeroed; VDO_ACABLE2_PHY(0) and
VDO_ACABLE2_ACTIVE_ELEMENT(0) both evaluate to 0 and report PD 2.0 optical
and retimer cables as EUDO_CABLE_TYPE_RE_DRIVER.

Jumping straight to out also skips the con->plug_altmode[] TBT3 lookup
whenever UCSI_CAP_GET_PD_MESSAGE is supported, losing Gen3 speed and
optical/retimer type from the TBT3 Discover Mode VDO on PD 2.0 TBT3 cables.
In addition, VDO_TYPEC_CABLE_SPEED(id->vdo[0]) is read without checking that
PD_IDH_PTYPE(id->id_header) is IDH_PTYPE_PCABLE or IDH_PTYPE_ACABLE, so
other SOP' product types like IDH_PTYPE_VPD have non-speed bits decoded as
cable speed.

[ ... ]

> +static void ucsi_enter_usb4(struct ucsi_connector *con)
> +{
> +	struct enter_usb_data data =3D {};
> +	int ret;
> +
> +	if (!con->cable)
> +		return;
> +
> +	data.eudo =3D FIELD_PREP(EUDO_USB_MODE_MASK, EUDO_USB_MODE_USB4) |
> +		    ucsi_usb4_cable_eudo(con);
> +
> +	ret =3D typec_enter_usb(con->port, &data);
> +	if (ret)
> +		dev_err(con->ucsi->dev, "con%d: failed to enter USB4 (%d)\n",
> +			con->num, ret);
> +}

[Severity: Medium]
Should ucsi_enter_usb4() also set data.active_link_training from
TBT_CABLE_LINK_TRAINING in the cable's TBT3 plug altmode VDO?

Mux drivers such as intel_pmc_mux rely on data->active_link_training to set
PMC_USB_ALTMODE_ACTIVE_LINK for uni-directional SBRX active cables, so
leaving it unconditionally zero can break USB4 link training with those
cables.

>  static void ucsi_partner_change(struct ucsi_connector *con)
>  {
>  	enum usb_role u_role =3D USB_ROLE_NONE;
> @@ -1438,8 +1510,10 @@ static void ucsi_partner_change(struct ucsi_connec=
tor *con)
>  			typec_set_mode(con->port, TYPEC_MODE_AUDIO);
>  			break;
>  		default:
> -			if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
> -			    !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
> +			if (ucsi_partner_usb4(con))
> +				ucsi_enter_usb4(con);
> +			else if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
> +				 !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
>  				typec_set_mode(con->port, TYPEC_STATE_USB);
>  		}

[Severity: High]
Does skipping TYPEC_STATE_USB here regress SuperSpeed USB when
typec_enter_usb() fails or con->cable is NULL?

typec_set_mode_data() aborts before typec_mux_set() if typec_retimer_set()
returns any non-zero error, and ucsi_enter_usb4() only logs the failure.  On
Qualcomm X1E80100, X1P42100, Hamoa, and Purwa boards using Parade PS883x,
ps883x_set() rejects TYPEC_MODE_USB4 with -EOPNOTSUPP via its disable_usb4
quirk; without falling back to TYPEC_STATE_USB, the retimer stays stuck in
reset and SuperSpeed USB lanes remain disabled.

[Severity: High]
Can calling ucsi_enter_usb4() before usb_role_switch_set_role() break USB4
mux configuration on Intel PMC mux platforms?

In both ucsi_partner_change() and ucsi_register_port() (via
ucsi_check_cable()), ucsi_enter_usb4() runs before
usb_role_switch_set_role() updates the role.  In intel_pmc_mux,
pmc_usb_mux_set() silently drops TYPEC_MODE_USB4 while port->role is
USB_ROLE_NONE, and on a data role swap the subsequent pmc_usb_set_role() ->
pmc_usb_connect() disconnects USB4 and reconnects the port in plain USB
mode.

The later commit "usb: typec: ucsi: read the cable again on a Supported CAM
change" masks the ucsi_register_port() boot case for PD connections, but the
ordering in ucsi_partner_change() remains broken.

[Severity: Medium]
Won't ucsi_altmode_update_active() overwrite TYPEC_MODE_USB4 with
TYPEC_STATE_USB when a partner exits an alternate mode into USB4?

In ucsi_handle_connector_change(), ucsi_altmode_update_active() runs right
after ucsi_partner_change().  When a partner leaves an alternate mode into
USB4 with PARTNER_FLAG_USB set, ucsi_altmode_update_active() sees
exited && !altmode && UCSI_CONSTAT(con, PARTNER_FLAG_USB) and calls
typec_set_mode(con->port, TYPEC_STATE_USB) without checking
ucsi_partner_usb4(con), clobbering the USB4 mux and retimer setup.

> @@ -1519,6 +1593,9 @@ static int ucsi_check_cable(struct ucsi_connector *=
con)
>  		}
>  	}
> =20
> +	if (UCSI_CONSTAT(con, CONNECTED) && ucsi_partner_usb4(con))
> +		ucsi_enter_usb4(con);
> +
>  	return 0;
>  }

[Severity: Medium]
Can early errors in ucsi_check_cable() skip ucsi_enter_usb4() even after
con->cable is registered?

Once ucsi_register_cable() sets con->cable, any failure in
ucsi_get_cable_identity(), ucsi_register_plug(), or
ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P) returns early before
ucsi_enter_usb4(), leaving the port unconfigured for USB4 even though
ucsi_usb4_cable_eudo() has fallbacks for missing identity and altmodes.
When ucsi_poll_worker() retries on -EBUSY or -ETIMEDOUT, the retry hits
if (con->cable) return 0 without re-running the failed steps or calling
ucsi_enter_usb4().

The later commit "usb: typec: ucsi: read the cable again on a Supported CAM
change" changes the early con->cable check to goto out, but non-retryable
errors and boot-time calls in ucsi_register_port() still return before
ucsi_enter_usb4().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D29
