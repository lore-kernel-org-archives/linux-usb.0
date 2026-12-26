Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293301;
	b=xG+A/4OW4S/1L9myRGDrigc8BbLJEdreIYXhbLIZP/LG9lzgj43SiWwNvJTsEPE8Y/7v
	 n6eIwG8PLdgHpPCylPVuKESqrKFpQM8D9xxsS5QgWxCE0KlE/ixB7udo6Ec3a+WWs2ogo
	 jqzjo51G6HbRGvt/bBnY/DBhhmzCS/0j1BvAvF1DMyepHvozc/IYZO7NVmv4NkgvB7dFD
	 5TPMvsn07RIXrQAFNZEvKe9R7mSo6YlZMshgG4oClVCTBN1x9IOPZO2Xis2fs35voBhzQ
	 eZxSjjqXm2hEFHdwxrlsFKnTUgeLUD3FdNTjTMMuSiGB+UY3ZBhMEtfEuF+UTk91Ifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZdJx/feo9ReKo1Jynj/Mk7ElRdLsHhXiX2LhZt5Gl98=;
	b=vx9ufO0Z+uNmsVXMhXptd5b6ctyj6IW8aPYzi6+oCHVZpkBB5H+CisqXNfEc1l6T8xGr
	 VgFnG5wwR78iYraSpcVfuqppV18YDmh/R+85wq1FezQXXVDadAtMaR4bb0GWtf2p0+kxA
	 j+KDX6IJ8eJP4jOov2C7MU9G/R0CLDz/CxL6Ibo1yJKMUjlqulFwhM7MPx+2jeQSA0tYV
	 6B985vwLQJ9F019Moj2JrILiO2lBko2eXbrYPzckZDhEWErKn5OQrOYwwxb69XcdhH6Ni
	 XhJmGpntNBcDl82EnHhEfFpHysVOTfrjlWdqPNjFmF4rOwAwaHJh/tDPRAjSKVShjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYmqPlVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1948606A31A;
	Sat, 26 Dec 2026 13:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYmqPlVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB771F000D9;
	Sat, 26 Dec 2026 13:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293301;
	bh=ZdJx/feo9ReKo1Jynj/Mk7ElRdLsHhXiX2LhZt5Gl98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PYmqPlVMaYpcCsjBlrB78xIPD6bjLxMyFTHJLvRDd0flxp3I6J+qui540Mq6JBreS
	 WT2qoOyPVQ82lNKLS6sf2FTtVyvuAk/XnpJ8hje3832lwuhprP8PpfXVJhTAaj3P/C
	 wD5RIKPaogywue39G1RI8Iv1ra5cJablt4gfhPkAEAL+i7DlifJfD5QG13phoDwN+d
	 qZVN8CR1Vtps5kXSOZpaTbyTavuYAU04jnEoFY8YGhwoeT9mir55UGonbkN8Re2d7g
	 s1Y/Jj0D+jKR9Xi7azIxeBqYzXxZsVTrk53iKLNB7dEIDOo7ovOyRjve9fwte6tBsL
	 4Iy8Dl/Dqsa7A==
Message-ID: <sashiko-outbox-288992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/35] usb: typec: mux: ptn36502: handle the audio
 and debug accessory modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-11-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-11-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:55:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ptn36502_set() misclassifies non-DP altmodes as
  accessory modes
- [Medium] usb: typec: ptn36502_retimer_set() ignores svid on aliased
  mode transitions
--

commit 777a26d67a98954c8e70d45fea3b8723a7446cd4
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: mux: ptn36502: handle the audio and debug accessory modes

This commit maps TYPEC_MODE_AUDIO and TYPEC_MODE_DEBUG to TYPEC_STATE_SAFE
in ptn36502_set() so the retimer enters deep power saving instead of
rejecting those modes with -EINVAL.

> diff --git a/drivers/usb/typec/mux/ptn36502.c b/drivers/usb/typec/mux/ptn=
36502.c
> index 0c39bfb863fa2..7e83c098fec7d 100644
> --- a/drivers/usb/typec/mux/ptn36502.c
> +++ b/drivers/usb/typec/mux/ptn36502.c
> @@ -82,8 +82,14 @@ static int ptn36502_set(struct ptn36502 *ptn)
>  	unsigned int ctrl1_val =3D 0;
>  	unsigned int lane_ctrl_val =3D 0;
>  	unsigned int link_ctrl_val =3D 0;
> +	unsigned long mode =3D ptn->mode;
> =20
> -	switch (ptn->mode) {
> +	/* The accessory modes share their values with the DP states */
> +	if (ptn->svid !=3D USB_TYPEC_DP_SID &&
> +	    (mode =3D=3D TYPEC_MODE_AUDIO || mode =3D=3D TYPEC_MODE_DEBUG))
> +		mode =3D TYPEC_STATE_SAFE;

[Severity: Medium]
Should this check !ptn->svid rather than ptn->svid !=3D USB_TYPEC_DP_SID?

TYPEC_MODE_AUDIO (5) and TYPEC_MODE_DEBUG (6) are only valid when
state->alt is NULL (ptn->svid =3D=3D 0).  Checking ptn->svid !=3D USB_TYPEC=
_DP_SID
also catches unsupported non-DP altmodes that emit modal states 5 or 6,
such as USB_TYPEC_NVIDIA_VLINK_SID via dp_altmode_probe().

Those states are then remapped to TYPEC_STATE_SAFE, powering down the
retimer and returning 0 instead of falling through to return -EINVAL.

[Severity: Medium]
Can ptn36502_retimer_set() now miss transitions between accessory modes
and DisplayPort states that share the same numeric mode value?

drivers/usb/typec/mux/ptn36502.c:ptn36502_retimer_set() {
    ...
	if (ptn->mode !=3D state->mode) {
		ptn->mode =3D state->mode;

		if (state->alt)
			ptn->svid =3D state->alt->svid;
		else
			ptn->svid =3D 0; // No SVID

		ret =3D ptn36502_set(ptn);
	}
    ...
}

TYPEC_MODE_AUDIO and TYPEC_DP_STATE_D both have value 5, and
TYPEC_MODE_DEBUG and TYPEC_DP_STATE_E both have value 6.  If a caller
such as ucsi_partner_change() switches directly between a pair without
an intermediate TYPEC_STATE_SAFE, ptn->mode equals state->mode.

ptn36502_retimer_set() then skips updating ptn->svid and calling
ptn36502_set(), leaving the retimer stuck in the wrong hardware mode
while returning 0.  Computing svid first and also checking
ptn->svid !=3D svid would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D11
