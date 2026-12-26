Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293582;
	b=xKV6Ssay767gkgEVT9H8a5KzZcc+oZW2KBBWHmmXRqqipyxeEMcEzS0AHEeRt/kHy8tE
	 uKriNvqz/52nvxLZwB2OFs2+8JFuZKsRBJb7Iwqe8ezC8inINPgxk1fAQgmJTNeyEBEY1
	 NvQV8brIvERuy7En6+zV7yxxcAevcoQcoINYPGPb8U9XuMxmPI4l5GdAJVYopODp9JfMP
	 UzqV/WBTvyT0bCJDhX8DpgR91jSqqlW9NH9gfKxjl0YXMOAt7I4Dxj4PqDC/4hpI3OQ+l
	 uVROqccTajLME/DZNOepQeP6uvN30YZbu3a0ZuGKJdJiCHH0nKkc7bqxZOjCQw/h93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZmsTxtc2yHq+An35Y+UHr16evjFcMc94hcsYu2f6lyg=;
	b=rXTkDOjjrzQxd9H1hTEblJLEeFM27FYhfyriqVI3vzbohQCE9uJHXLTi/hkI5SbyCo9/
	 fwH69gLGs9SbYHnmuMLlXov/PXC9R/NH7/PAu2nbMkHsyoMZUV1z+WCzPF203jW8BBEk3
	 htPxmRGx1FVs6DBJLPMrZ4IbMRIuDOwVC1+BXkmvVDHxtwDFOesym2ZbiJiWcucSiY93k
	 UWPxoJYOZEzhsd/+iABA07RQFs2aGGX0ZzKu1RDIykZWCMQ3uxt3Vivkj+MlLGFaJTb+Q
	 on+OfO0CkPd5kJuDBfAUraL28ScWJvHpI9qlKVGFJJ1LAZ2uDL4Ri+lYgAMEQKix/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROd6ZLEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEAC606A31A;
	Sat, 26 Dec 2026 13:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROd6ZLEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8532A1F000D9;
	Sat, 26 Dec 2026 13:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293581;
	bh=ZmsTxtc2yHq+An35Y+UHr16evjFcMc94hcsYu2f6lyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ROd6ZLEZg0lCdYGI5M1fP6Irj4qN2n2QCihAG0iF9XcXhyLmpH4hAChAHr4HOYpQb
	 hXI43i5YxBKDZ5ckxMaza3idcIk4MicMygOycMF/5hcROcs6Lem6rn+HRvomn+iJay
	 OQ7x/DJ+PPte2VrxAbOxQIV+ukE6wwK6XRM5Znb9dGVyewHcDIpI4bCD2OwQvPTUYr
	 ADvNvkSoVDwrfwPIRv5LFx7Gkeecy9LzSC+8F/8Adzk/HnFqagrxwh+L8XHzuKWdVj
	 XnUfm+ORbv+a7LwVDXgNQ29+ZUI2cQyEqsdNMDR2/ar26mMv5qgCKhnRzqbBvRcGud
	 /LJIlpepwu99g==
Message-ID: <sashiko-outbox-289003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/35] usb: typec: altmodes/displayport: reconfigure
 when the pin assignment goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-14-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-14-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:59:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: displayport: pin_gone corrupts HPD disconnect and
  drops IRQ_HPD
- [Medium] usb: typec: displayport: pin_gone uses raw status con instead
  of active role
--

commit b677f34100a8e53905c2ff91d467ec8c4db769cb
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: altmodes/displayport: reconfigure when the pin assignment goes =
away

This commit extracts pin-assignment intersection into
dp_altmode_pin_assignments() and reconfigures the DisplayPort altmode in
dp_altmode_status_update() whenever the currently configured pin assignment
is no longer supported.

> diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec=
/altmodes/displayport.c
> index 0e05df9424ecc..0dee4faf5d636 100644
> --- a/drivers/usb/typec/altmodes/displayport.c
> +++ b/drivers/usb/typec/altmodes/displayport.c

[ ... ]

> @@ -161,12 +181,18 @@ static int dp_altmode_configure(struct dp_altmode *=
dp, u8 con)
> =20
>  static int dp_altmode_status_update(struct dp_altmode *dp)
>  {
> -	bool configured =3D !!DP_CONF_GET_PIN_ASSIGN(dp->data.conf);
> +	u8 pin_assign =3D DP_CONF_GET_PIN_ASSIGN(dp->data.conf);
> +	bool configured =3D !!pin_assign;
>  	bool hpd =3D !!(dp->data.status & DP_STATUS_HPD_STATE);
>  	bool irq_hpd =3D !!(dp->data.status & DP_STATUS_IRQ_HPD);
>  	u8 con =3D DP_STATUS_CONNECTION(dp->data.status);
> +	u32 conf =3D dp->data.conf;
> +	bool pin_gone;
>  	int ret =3D 0;
> =20
> +	pin_gone =3D configured && con !=3D DP_STATUS_CON_DISABLED &&
> +		   !(pin_assign & dp_altmode_pin_assignments(dp, con));

[Severity: Medium]
Can passing raw con to dp_altmode_pin_assignments() break dual-role partners
actively configured as DP_CONF_UFP_U_AS_DFP_D?

dp_altmode_pin_assignments() treats DP_STATUS_CON_BOTH as
DP_STATUS_CON_UFP_D.  When a DP_STATUS_CON_BOTH partner is configured as
DP_CONF_UFP_U_AS_DFP_D and its active pin assignment is not in the UFP_D
intersection (for example on a UFP_D-only port), pin_gone evaluates to true
on every Attention.

dp_altmode_configure(dp, con) is then called with DP_STATUS_CON_BOTH, which
either flips the role back to DP_CONF_UFP_U_AS_UFP_D or fails with -EINVAL
and skips HPD updates.  Should this check and reconfigure using
DP_CONF_CURRENTLY(dp->data.conf) when already configured?

> @@ -174,9 +200,13 @@ static int dp_altmode_status_update(struct dp_altmod=
e *dp)
>  					     DP_STATE_CONFIGURE;
>  	} else if (dp->data.status & DP_STATUS_EXIT_DP_MODE) {
>  		dp->state =3D DP_STATE_EXIT;
> -	} else if (!(con & DP_CONF_CURRENTLY(dp->data.conf))) {
> +	} else if (!(con & DP_CONF_CURRENTLY(dp->data.conf)) || pin_gone) {
> +		if (pin_gone)
> +			dp->data.conf &=3D ~DP_CONF_PIN_ASSIGNEMENT_MASK;
>  		ret =3D dp_altmode_configure(dp, con);
> -		if (!ret) {
> +		if (ret) {
> +			dp->data.conf =3D conf;
> +		} else {
>  			dp->state =3D dp->plug_prime ? DP_STATE_CONFIGURE_PRIME :
>  						     DP_STATE_CONFIGURE;
>  			if (dp->hpd !=3D hpd) {

[Severity: High]
Does entering this branch on pin_gone while dp->hpd is already true
misreport HPD disconnect and drop IRQ_HPD notifications?

If the Attention that triggers pin_gone deasserts HPD (1 to 0),
dp->hpd !=3D hpd sets dp->pending_hpd =3D true, and dp_altmode_configured()=
 then
unconditionally reports connected to DRM:

drivers/usb/typec/altmodes/displayport.c:dp_altmode_configured() {
    ...
	if (dp->pending_hpd) {
		drm_connector_oob_hotplug_event(dp->connector_fwnode,
						connector_status_connected);
		sysfs_notify(&dp->alt->dev.kobj, "displayport", "hpd");
		dp->pending_hpd =3D false;
    ...
}

When HPD stays high across pin_gone (1 to 1), dp->hpd !=3D hpd is false so
dp->pending_hpd stays false and the else branch is skipped.  Any IRQ_HPD in
that Attention is silently dropped, and DRM receives no OOB hotplug event
after the pin-assignment reconfiguration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D14
