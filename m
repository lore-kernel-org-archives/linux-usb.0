Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293367;
	b=aImD4o7ras//jfy979Bu346Yyur8jbQ35QBR90faMIxCOMDhFcIjNhptsW2YM9uXAo+B
	 HADtu0xap/w+bZCvJ+lxF2EtzGxJhuuhk+oJs/y469TGmCm9ha3ac/QpzNd6/jIJHIQve
	 E//61uv8FxGpZmrcNAOS7b3DoLwQtmT84hLflHbQEKiGMLAvXjVIn3narwLhWyYWlT061
	 qG+2VQYCLRlT36uLRNVn/ZVGFwwqthfq/FzgO4H1dPpBbhJtPAaZi1114uzmwZOCv5/Jn
	 K2PHu3luAnsPUEDbuN2qRUl2EiAfpkHYNH24FvmsedcIJ3lAzoJwFJdaYgLuR5MUE6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L1AOF1nCn8HDWGyKWS2bmeFHkRgCcrBr5FjXcA9UrfQ=;
	b=46B38WSZW1FveO56yROLpVOdUME6W34I3dxQTYSYLhpbULLtYIMAz/EAG9zblj2Msfe5
	 eCYC4scWQwDizg9SjLamwEBVND426BUlBfZRwAsV9tc7sjiSILyCOqeLKy6B7HGgIAQJK
	 KGYEBIFtKSSU4P0DuV70/Z2B9R03C4QG9wyWS4j/WunExVHR2PvGNRQLbshgfdTxbV6MK
	 jTc7rvoCAWMlHYAt/VL4td2R9qbjZoStogcAb18U0CFPzAg+8MM+TOSi8Kua5kl6UjSVq
	 7i7zB4C6KyAZSyqfsEEMbFRBX8aYmXs1WxOTuNthjfIhrbe5LeIEOcE0HKoCTexXsyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV9Ecihc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3FA606A31A;
	Sat, 26 Dec 2026 13:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV9Ecihc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29ADA1F000D9;
	Sat, 26 Dec 2026 13:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293367;
	bh=L1AOF1nCn8HDWGyKWS2bmeFHkRgCcrBr5FjXcA9UrfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BV9EcihcMciXoE74Acnn5rpXa42qVAKGIKQ732L/qtFCs0Dwp9nYHlzNCZW/G07JM
	 j0RmhywN6cGFu3HJq1UlH3IBBTjOLWRMVaqANeeKNmZQnMqIcU3gkXtrAewA53oY9B
	 jd+t0XGIJqahdIY5oqywb404E9Ex3K2CE99YT84VuVze8rpwfs+q56+lVabH5hj5nB
	 P1hw7CSszc6qbSytqSPU6YLmJVVfXnDEyPdlKdRdhM4Kt5kMAV4F/mUK4bAqz2owyQ
	 EyeOszGkHpom2ByOfwsG8Ti7ATsAmsuHo+zbm0GO6iOF//ducxBy8kb82YtOB5DD+v
	 eepBhBrdaxD4A==
Message-ID: <sashiko-outbox-288993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/35] usb: typec: mux: nb7vpq904m: handle the audio
 and debug accessory modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-10-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-10-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:56:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: nb7vpq904m: non-DP altmodes misclassified in
  nb7vpq904m_set()
- [Medium] usb: typec: nb7vpq904m: nb7vpq904m_retimer_set() ignores SVID
  changes
--

commit f76bca3dcfc273d10f330ef78c46e588ce00d515
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: mux: nb7vpq904m: handle the audio and debug accessory modes

This commit maps TYPEC_MODE_AUDIO and TYPEC_MODE_DEBUG to TYPEC_STATE_SAFE
in nb7vpq904m_set() when the SVID is not DisplayPort, so the retimer does
not reject those accessory modes before forwarding them to the port mux.

> diff --git a/drivers/usb/typec/mux/nb7vpq904m.c b/drivers/usb/typec/mux/n=
b7vpq904m.c
> index d1856a3fd60cc..f710e14028c63 100644
> --- a/drivers/usb/typec/mux/nb7vpq904m.c
> +++ b/drivers/usb/typec/mux/nb7vpq904m.c
> @@ -107,8 +107,14 @@ static void nb7vpq904m_set_channel(struct nb7vpq904m=
 *nb7, unsigned int channel,
>  static int nb7vpq904m_set(struct nb7vpq904m *nb7)
>  {
>  	bool reverse =3D (nb7->orientation =3D=3D TYPEC_ORIENTATION_REVERSE);
> +	unsigned long mode =3D nb7->mode;
> =20
> -	switch (nb7->mode) {
> +	/* The accessory modes share their values with the DP states */
> +	if (nb7->svid !=3D USB_TYPEC_DP_SID &&
> +	    (mode =3D=3D TYPEC_MODE_AUDIO || mode =3D=3D TYPEC_MODE_DEBUG))
> +		mode =3D TYPEC_STATE_SAFE;

[Severity: Medium]
Should this check !nb7->svid instead of nb7->svid !=3D USB_TYPEC_DP_SID?

Accessory modes are set via typec_set_mode() with no altmode (svid =3D=3D 0=
).
Checking nb7->svid !=3D USB_TYPEC_DP_SID also matches unsupported non-DP
alternate modes whose modal state happens to be 5 or 6, such as
USB_TYPEC_NVIDIA_VLINK_SID via dp_altmode_notify(), causing nb7vpq904m_set()
to reprogram the retimer to TYPEC_STATE_SAFE and return 0 instead of
-EINVAL.

[Severity: Medium]
Does nb7vpq904m_retimer_set() now need to check for SVID changes as well?

drivers/usb/typec/mux/nb7vpq904m.c:nb7vpq904m_retimer_set() {
	...
	if (nb7->mode !=3D state->mode) {
		nb7->mode =3D state->mode;

		if (state->alt)
			nb7->svid =3D state->alt->svid;
		else
			nb7->svid =3D 0; // No SVID

		ret =3D nb7vpq904m_set(nb7);
	}
	...
}

Now that modes 5 and 6 have distinct hardware configurations for svid 0
and USB_TYPEC_DP_SID, a direct transition between TYPEC_DP_STATE_D/E and
TYPEC_MODE_AUDIO/DEBUG (such as from ucsi_partner_change() without an
intervening TYPEC_STATE_SAFE) has an unchanged state->mode.  The guard
skips both the nb7->svid update and nb7vpq904m_set(), leaving the retimer
in the wrong mode and nb7->svid stale.

Computing the incoming svid before the check and testing
nb7->mode !=3D state->mode || nb7->svid !=3D svid would handle this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D10
