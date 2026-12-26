Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293430;
	b=V7z7aIzry3G6agB8inHkARdyZs+aoU2yXJUaDjHOFQhUKH53ipSEKKiXrRXXYk5EXwlL
	 EFYZ8ZUd9BKUBlL9D4FfoKdwrncMnNfKuOWu0JDIkacn4QKtzNkQ6+j9teU3moHgGxYPH
	 ckQtsU0YmQMEj4IZJQobWo6GJNGunWKu/YfXG2ftvGrse+R6RZExjh4v0sK1usjJvP2JS
	 t6seqjqLAQ4BaRjRe4n6FTqCahhHql3D0OYFEaRRu7vqeTnzVaajbY5lv8p0j8SI+UtTO
	 SS7IAcu4PQa8EVF1XrljYKBkLM8j7uuwWNwdiH70TxBtMwvOJ9azVtWFrtaTVnJps4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wY+lhro/OUaDT5VlTDnLKF2LozHBubaB73OsAjHjhlw=;
	b=oAmO0NyRTSj6IjQzQ+bqOHsa96QpDkLpUateLigjzSaLxJPbLrhxwO01rCD2f9+KLF5j
	 oA+8rpQHon5YlEXYoZxVMpiDngPsVSQ0Jcame68mgV7yxyx4HdHoKCfaN68uZ1W96G9T2
	 GPpI6B+UBOO9NhT6tJSF/hf0odI2hj9U7Jk9ktlhBlhbaD/kWV9Mw2MT1DkJYaVj9x8oC
	 kB2WZM8Y0juDPno94bkaDJveg5FViSXaRosjfzmm4jqzuoRbXo1CxhwPGYuFzZ+fM27ur
	 thdqeE7GUXTSQCnM+UJ2W5X//FpA+zz+BhUaQlGi0lfNPOH0u0BWmIJma/8YYuzZ0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i15fZqGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD07606A31A;
	Sat, 26 Dec 2026 13:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i15fZqGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BE41F000D9;
	Sat, 26 Dec 2026 13:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293429;
	bh=wY+lhro/OUaDT5VlTDnLKF2LozHBubaB73OsAjHjhlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i15fZqGqIRXIoMPSI53eJ3rr0GZ0kweojXP3f7l40t87bMJfk+Ns9VBj42En9bskR
	 vSechAPUq08WdwBtz9IlfgzQ4anS37ubxw/UAkUy10xbQcrNrUTmvFcp0HMFw3BJ+I
	 KhVDM8IvWO7rOFMFHn+UxBSGCDy4h9LBXOIW9+tMiz3Axaa05n/KahNuGEe28vBBav
	 nCunoZtxEFh4GOYFfL4bybz2IE2H9SESv4qTjd9NM6PCoMjVAeZg2I3tavkTlW+fro
	 KbHU6vfvTl38M/YTGhtgTo91JDNnoelfnWSWXasm1sfd9sAW9Y0eqMupH5DDHCDCqp
	 uitwFARiN3ZSA==
Message-ID: <sashiko-outbox-288995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/35] platform/chrome: cros_typec_switch: skip the
 modes the EC isn't asked for
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-12-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-12-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:57:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/chrome: duplicated mode filter leaves dead -EOPNOTSUPP
  path
--

commit ce77e8f1af249216e13b648b506b11565d394a3e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

platform/chrome: cros_typec_switch: skip the modes the EC isn't asked for

This commit makes cros_typec_configure_mux() return 0 early for modal
states other than DisplayPort, instead of returning -EOPNOTSUPP from
cros_typec_get_mux_state().

> diff --git a/drivers/platform/chrome/cros_typec_switch.c b/drivers/platfo=
rm/chrome/cros_typec_switch.c
> index 81e2857ab4523..69d7e1a89fa4e 100644
> --- a/drivers/platform/chrome/cros_typec_switch.c
> +++ b/drivers/platform/chrome/cros_typec_switch.c
> @@ -113,6 +113,10 @@ static int cros_typec_configure_mux(struct cros_type=
c_switch_data *sdata, int po
>  	u8 mux_state;
>  	int ret;
> =20
> +	/* The EC has only been asked for the safe, USB and DisplayPort states =
*/
> +	if (mode >=3D TYPEC_STATE_MODAL && (!alt || alt->svid !=3D USB_TYPEC_DP=
_SID))
> +		return 0;
> +
>  	ret =3D cros_typec_get_mux_state(mode, alt);
>  	if (ret < 0)
>  		return ret;

[Severity: Low]
Does this guard duplicate the mode check in cros_typec_get_mux_state()?

The condition is the exact inverse of the branches in
cros_typec_get_mux_state() (TYPEC_STATE_SAFE, TYPEC_STATE_USB, and
USB_TYPEC_DP_SID).  Since it is static and only called here, its
-EOPNOTSUPP return and the if (ret < 0) check below become unreachable.

Adding a new mode to cros_typec_get_mux_state() without updating this
guard would also silently skip it.  Handling ret =3D=3D -EOPNOTSUPP after
calling cros_typec_get_mux_state() would avoid both the duplication and
the dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D12
