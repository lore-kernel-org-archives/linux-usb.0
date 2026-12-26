Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294238;
	b=RvPJJ5VoPHB4dEJrFm10Y5iN7m2/A+L4Nh1nkNAdNMA/8Ol8pGVcMbaZq8zD5HAh1g+8
	 qKgEvARyI+Q31eGnSQPcALKdyVxUQTlZozpPNBWc+16T9a6q6A3REON6uMnIdQQ7Demv6
	 2v7/T90cfWuWAb9KlrRmObpplakr5sPmeIqEFfnMhIhtnBBlXOT3c22ZZbHBTYh+yZeHK
	 kwhdyNKm0Ah43Z+noDqWM/VgL89CJdZhX+qwmjhsYB0lViijWDUNu4IxYeCG+f9j8Bfsq
	 NuGif363quNPaHo/dJkdX/raOapnZLMN/0IDqCDztV2BKQopVxbyyN+cKOxT2L+KL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UmZoQ1qScLKbMZdY78UW/9XixBCYrMaQ73nxr33fWHs=;
	b=SHM5Wku0/ihJh202WrKlAMnTnOVjk+aFHQoFqXKTLss82A9GsYBAeR0HvA0GattnDAsi
	 3qTzI/+7d61GAXDI+6R3edm/6nL2Oq8c2p2X2YcN0s/FI1VGW+fnQttYdEFjH/5ZixoVg
	 Jmjhv849IkDaBZlQ0Irw4zljSwZ/zMyuGn5Lf73rsRnsM8stAM5oUT4QOAE0fw+lRGocs
	 ubRUcrY4GhS60AIMVb+rfVvfEequICT0SoKmSljZ2vhth8zTENw3lqR5a4fjYYFGZW8Mh
	 C3hv7r971HJ+V1C4TkpDxKPQ0vh0GFj2f1x13d+x8U1FvRukfNm6U1G7mZLUXyhk5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O5lSa/Ir";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A1B606A31A;
	Sat, 26 Dec 2026 14:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5lSa/Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0AC1F000D9;
	Sat, 26 Dec 2026 14:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294237;
	bh=UmZoQ1qScLKbMZdY78UW/9XixBCYrMaQ73nxr33fWHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5lSa/IrrNluF7AnvmaABiiiaEfBPnK93b7Da2YBIsIfqIr3ZhzRL6P88oQh8Zeo5
	 +0n3VVPtki4A2hNlh2UCaSX8izQTyIghIkL7bjRDYnTbL1NTrUyTOJMqgym2iQtbv4
	 ddqO8y/dhpM8cpfrKBlqUTkKQdYqxZLqWbmDo6FpPcr0jVCN8jTv1DkeoFHXuUPAuT
	 gLnPnUEgaMVaiknK8w2CSeGE2fRdfj8r5HLMKjdAVW2kI4wr4YAtOjKomCkaPFn1f9
	 AyoJY8drLVRUb19OAxuU8KvjH5Xsu2YdkFYXam7HKrATWrMz0EaNzUbvm/JtW+QqL8
	 +IHVWLIW0fmQA==
Message-ID: <sashiko-outbox-289022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 30/35] usb: typec: ucsi: read the cable again on a
 Supported CAM change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-30-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-30-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:10:37 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] usb: typec: ucsi: ucsi_partner_change() enters USB4 before
  role/orient
- [High] usb: typec: ucsi: cable re-registration breaks bound altmode
  plug state
- [High] usb: typec: ucsi: lockless UAF on port->plug during live cable
  unregistration
- [Medium] usb: typec: ucsi: cable re-registration leaves partner
  altmodes stale
- [Medium] usb: typec: ucsi: ucsi_cable_changed() misses plug altmode
  and ID updates
- [Medium] usb: typec: ucsi: ucsi_check_cable() drops cable on second
  read failure
- [Medium] usb: typec: ucsi: ucsi_check_cable() re-enters USB4 when
  cable unchanged
- [Medium] usb: typec: ucsi: ucsi_partner_change() leaks cable if
  partner fails
- [Medium] usb: typec: ucsi: cable query errors swallowed, suppressing
  retries
- [Medium] usb: typec: ucsi: data race on shared cable_identity during
  re-registration
--

commit ee17ba35229d21e289c3f153222eb86512f5a43a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: read the cable again on a Supported CAM change

This commit re-reads cable properties on Supported CAM changes and when
a USB4 partner is detected, re-registering the cable if the properties
changed and configuring USB4 immediately.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9f37e10a62ca9..e939ff9973519 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1086,10 +1086,15 @@ static int ucsi_get_cable_identity(struct ucsi_co=
nnector *con)
>  	return ret;
>  }
> =20
> +static int ucsi_check_cable(struct ucsi_connector *con);
> +
>  static int ucsi_check_altmodes(struct ucsi_connector *con)
>  {
>  	int ret, num_partner_am;
> =20
> +	if (con->ucsi->cap.features & UCSI_CAP_CABLE_DETAILS)
> +		ucsi_check_cable(con);
> +
>  	ret =3D ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP);

[Severity: Medium]
Can replacing the cable here leave already-registered Thunderbolt and
DisplayPort partner altmodes stuck on the old cable state?

ucsi_register_altmodes() skips partner altmodes that are already
registered, so bound drivers are never re-probed when ucsi_check_cable()
replaces con->cable and con->plug.  tbt_ready() returns early once
tbt->cable is set and keeps the old enter_vdo (such as passive lowest
speed), while dp_altmode_probe() caches dp->plug_prime once at probe.

If the initial cable lacked an SOP' plug altmode and had a zeroed
cable_identity, tbt_altmode_probe() and dp_altmode_probe() also bail out
via typec_cable_altmode_unsupported() without setting altmode ops,
leaving the partner altmode permanently inert after the cable updates.

[ ... ]

> @@ -1243,9 +1248,24 @@ static int ucsi_register_cable(struct ucsi_connect=
or *con)
>  	}
> =20
>  	con->cable =3D cable;
> +	con->cable_prop =3D cable_prop;
>  	return 0;
>  }
> =20
> +static bool ucsi_cable_changed(struct ucsi_connector *con)
> +{
> +	struct ucsi_cable_property cable_prop =3D {};
> +	u64 command;
> +	int ret;
> +
> +	command =3D UCSI_GET_CABLE_PROPERTY | UCSI_CONNECTOR_NUMBER(con->num);
> +	ret =3D ucsi_send_command(con->ucsi, command, &cable_prop, sizeof(cable=
_prop));
> +	if (ret < 0)
> +		return false;

[Severity: Medium]
Should transient errors like -EBUSY or -ETIMEDOUT be propagated instead
of returning false?

Returning false makes ucsi_check_cable() treat the failed query as
unchanged, enter USB4 with stale cable state, and return 0, which
prevents ucsi_poll_worker() from retrying.  ucsi_check_altmodes() also
discards the return value of ucsi_check_cable(), suppressing retries on
transient cable errors there as well.

> +
> +	return memcmp(&cable_prop, &con->cable_prop, sizeof(cable_prop));
> +}

[Severity: Medium]
Will comparing only struct ucsi_cable_property miss updates to cable PD
identity and SOP' plug alternate modes?

GET_CABLE_PROPERTY carries only a 1-bit active cable flag and cannot
represent active cable subtypes (optical, retimer, redriver), rounded
rate support, or SOP' VDO fields.  Both ucsi_usb4_cable_eudo() and
tbt_ready() derive their configuration from con->cable_identity and
con->plug_altmode[] rather than con->cable_prop, so a Supported CAM
change that updates SOP' plug modes or cable identity without changing
the 5-byte property payload will be skipped.

> @@ -1254,6 +1274,7 @@ static void ucsi_unregister_cable(struct ucsi_conne=
ctor *con)
>  	ucsi_unregister_plug(con);
>  	typec_unregister_cable(con->cable);
>  	memset(&con->cable_identity, 0, sizeof(con->cable_identity));
> +	memset(&con->cable_prop, 0, sizeof(con->cable_prop));
>  	con->cable =3D NULL;
>  }

[Severity: Medium]
Is there a data race on con->cable_identity when ucsi_unregister_cable()
and ucsi_get_cable_identity() run on a live connection?

Both the old and newly registered typec_cable devices point to
&con->cable_identity.  Deferred dp_altmode_probe() or tbt_altmode_probe()
can run without con->lock while ucsi_check_cable() replaces the cable:

CPU0                              CPU1
dp_altmode_probe()                ucsi_check_cable() [con->lock]
  typec_cable_get()                 ucsi_unregister_cable()
                                      typec_unregister_cable()
                                      memset(&con->cable_identity, 0, ...)
  typec_cable_check_altmode_support()
    cable->identity->id_header    <-- reads zeroed or torn identity

Observing a zeroed id_header or torn vdo[0] makes
typec_cable_check_altmode_support() return CABLE_NOT_SUPPORTED, causing
probe to return 0 without setting altmode ops and permanently disabling
the altmode.

[ ... ]

> @@ -1510,11 +1531,13 @@ static void ucsi_partner_change(struct ucsi_conne=
ctor *con)
>  			typec_set_mode(con->port, TYPEC_MODE_AUDIO);
>  			break;
>  		default:
> -			if (ucsi_partner_usb4(con))
> -				ucsi_enter_usb4(con);
> -			else if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
> -				 !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
> +			if (ucsi_partner_usb4(con)) {
> +				if (con->ucsi->cap.features & UCSI_CAP_CABLE_DETAILS)
> +					ucsi_check_cable(con);
> +			} else if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
> +				   !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE)) {
>  				typec_set_mode(con->port, TYPEC_STATE_USB);
> +			}
>  		}

[Severity: High]
Does calling ucsi_check_cable() here enter USB4 before the USB role and
port orientation are configured?

ucsi_check_cable() registers con->cable and immediately calls
ucsi_enter_usb4() -> typec_enter_usb(), before usb_role_switch_set_role()
runs at the end of ucsi_partner_change() and before ucsi_orientation()
runs in ucsi_handle_connector_change().

On intel_pmc_mux, pmc_usb_mux_set() silently drops TYPEC_MODE_USB4 when
port->orientation or port->role is still NONE, leaving the port in plain
USB on a partner transition from USB_ROLE_NONE.  On ps883x, the retimer
exits reset into USB4 with normal orientation and a 30ms settle delay
before ucsi_orientation() flips the orientation live.

[Severity: Medium]
Can this leak con->cable if ucsi_register_partner() fails?

ucsi_handle_connector_change() calls ucsi_partner_change() before
ucsi_register_partner(), and ignores registration errors.  If
ucsi_partner_change() registers con->cable and ucsi_register_partner()
then fails, con->partner remains NULL, so ucsi_unregister_partner()
returns early and skips ucsi_unregister_cable() on disconnect and
teardown.

When ucsi_unregister() later frees ucsi->connector, the orphaned
typec_cable device stays registered in sysfs with cable->identity still
pointing into the freed ucsi->connector memory, causing a use-after-free
on sysfs reads.

[ ... ]

> @@ -1563,8 +1586,12 @@ static int ucsi_check_cable(struct ucsi_connector =
*con)
>  {
>  	int ret, num_plug_am;
> =20
> -	if (con->cable)
> -		return 0;
> +	if (con->cable) {
> +		if (!ucsi_cable_changed(con))
> +			goto out;
> +
> +		ucsi_unregister_cable(con);
> +	}
> =20
>  	ret =3D ucsi_register_cable(con);
>  	if (ret < 0)

[Severity: High]
Can calling ucsi_unregister_cable() on a live connection cause a
use-after-free on port->plug[]?

ucsi_unregister_cable() unregisters and frees SOP' plug altmodes without
cancelling ucsi_thunderbolt_work() or unregistering partner altmodes.
typec_altmode_release() clears partner->plug[plug->index] and frees the
altmode with no lock, racing with lockless readers:

CPU0                                 CPU1
ucsi_thunderbolt_work()              ucsi_check_cable() [con->lock]
  typec_cable_altmode_vdm()            ucsi_unregister_cable()
    pdev =3D &altmode->plug[sop]->adev     ...
                                         typec_altmode_release()
                                           typec_altmode_put_partner()
                                           kfree(alt)
    pdev->cable_ops->vdm(...)        <-- use-after-free

typec_altmode_get_plug() (reached from deferred dp_altmode_probe() or
tbt_altmode_probe()) has the same lockless window between checking
port->plug[index] and calling get_device().

[Severity: High]
What happens to partner->plug[] when a bound Thunderbolt or DisplayPort
driver still holds a reference to the old plug altmode?

While the bound driver pins old_plug_alt, device_unregister() in
ucsi_unregister_cable() does not run typec_altmode_release().
ucsi_check_cable() then registers new_plug_alt and overwrites
partner->plug[plug->index], but the already-probed partner driver never
sets cable_ops or drvdata on new_plug_alt, so typec_cable_altmode_vdm()
fails with -EOPNOTSUPP.

When the bound driver later drops its reference to old_plug_alt (for
example during disable_plugs() or driver unbind), typec_altmode_release()
calls typec_altmode_put_partner(), which unconditionally sets
partner->plug[plug->index] =3D NULL and clobbers the live new_plug_alt
pointer.

[Severity: Medium]
If the second GET_CABLE_PROPERTY command in ucsi_register_cable() fails,
won't this drop the already-registered cable?

ucsi_cable_changed() discards the cable_prop it just read,
ucsi_unregister_cable() tears down the existing cable, and
ucsi_register_cable() issues GET_CABLE_PROPERTY a second time.  If that
second read fails with a transient error, con->cable is left NULL and
USB4 stays unconfigured because both ucsi_partner_change() and
ucsi_check_altmodes() ignore the return value.  Passing the
already-fetched cable_prop into ucsi_register_cable() would avoid the
redundant command and destructive teardown.

[ ... ]

> @@ -1593,6 +1620,7 @@ static int ucsi_check_cable(struct ucsi_connector *=
con)
>  		}
>  	}
> =20
> +out:
>  	if (UCSI_CONSTAT(con, CONNECTED) && ucsi_partner_usb4(con))
>  		ucsi_enter_usb4(con);

[Severity: Medium]
Does jumping to out: when the cable is unchanged re-enter USB4 on every
routine PD or altmode event?

Because ucsi_check_altmodes() now calls ucsi_check_cable() on every run,
every POWER_OPMODE_CHANGE, POWER_LEVEL_CHANGE, CAM_CHANGE, and altmode
poll retry will hit ucsi_enter_usb4() -> typec_enter_usb() even when
nothing changed.  Retimer and mux drivers such as ps883x_configure() do
not treat this as a no-op and unconditionally rewrite registers and sleep
30ms under con->lock on each call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D30
