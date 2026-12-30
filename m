Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664539;
	b=NIMuna0DWCG3U8BDyqE9gIBaR0ZhVLjJSe1x3+O6HFf2Uf+JkYYeVv8BiyNGPaZVuKvO
	 RM2GmnsXxONyvoR51a/QHUKlVlw4TEXxiSBy8mZ2rlm8Xb5BenjWT5PjY+2oBWcAixVeT
	 +XncH/txm4Ye1FWYZbNVXMN5gYshhPwAiNHd2BYDw2Vpuo9+HoioyBu0htB2VR+lGLXA1
	 y7tCoWOAJ+IsMhBaHlTvs/n8AXSMRykcILdc7BGZTOGMgY7lL/zbStZ/ygu3TWPQY/M4V
	 ub8zX62wYMPlmI0AXCUhLKw5eWZZIQAY3be97vkH73XymAvGRh/Wo8tuzFCgS0UFy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xXbAgHa2d3OjXdKoDQo9crmXgFgmEnHf0ebc3AbvG4w=;
	b=a6KJoy9nfI7/VUnwhYrThDoTSrKXiBaAZ0XpFOa45czgkSxSWO7+vVv72hvI1dUJ1I1t
	 NzaF94DUlve+fqFo4sCUdl+y1RYZFM8F1nlP7Y+3UjvOiW40glNeY6Ui8wTiJutd2zcwp
	 ZfYhhZC8y+8LjR/gnhB4vwLorWUi7QawAi31p1z1J4jY09nX4xuEmBYqkLxmfkwXC0m3H
	 MSRM93ytM/fFDpHvmDsRfKNsCp5ZNBmDpKR5nZdtIXzKcf0TnMb31lZSLtUEw5/OWq7L6
	 DMDM1mLCtohHM6LZPYO6e3W+Ayo1jhB5WKEhIRAzFVld1zoK2DrNWROJi3GpmYCLYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRZbGOmk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB22606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 21:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRZbGOmk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E231F000DC;
	Wed, 30 Dec 2026 21:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664539;
	bh=xXbAgHa2d3OjXdKoDQo9crmXgFgmEnHf0ebc3AbvG4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CRZbGOmkQ5YRZ2g8qfY2q4WcvbVUV7tobxiN+BToJqt+SkeAxefiJYl9GXfuniB22
	 lLcdzKtmBvj2P1LzAffB6ME5j6JqFu9MWbn6cMvO9QbuWZZ7eX5Qq7yBCmDWMf3blE
	 JieZlLMAWY6yT5F96m3T7GOCiUofCXiJUUcfRA7Cyg0y4wDpM/t7PY3vdI+Jf4qzDO
	 jQ7lJKhcjKX/563HyOaq0XSOEAnnirIr9nac8VdARq8qKnIIHI0d3AKIG3hsHPw234
	 Oqv8O10HnAZjIrCIXKWe9o/LwcxBEqKSAZR1+1E581quK+LYjfYbeMWVkyGJcG/7Zu
	 5v3xhrIj6EZzA==
Message-ID: <sashiko-outbox-293306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: validate dwFrameInterval count
 against bLength
Reply-To: sashiko-reviews@lists.linux.dev
To: "Felix Huang" <akafelixab@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-uvc-dwframeinterval-count-check-v1-1-727088922b8c@gmail.com>
References: <20261230-uvc-dwframeinterval-count-check-v1-1-727088922b8c@gmail.com>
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
Date: Wed, 30 Dec 2026 21:02:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: uvc: unratelimited pr_warn() reachable by
  unprivileged users
--

commit 68c509ca4f1c8e39a6dd0224e747e6d8e4da98b5
Author: Felix Huang <akafelixab@gmail.com>

usb: gadget: uvc: validate dwFrameInterval count against bLength

This commit checks that the frame descriptor size implied by the number of
dwFrameInterval entries fits in the 8-bit bLength field before allocating
the interval array in uvcg_frame_dw_frame_interval_store().

> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gad=
get/function/uvc_configfs.c
> index 8a54a227a770a..94177590ff703 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c

[ ... ]

> @@ -1976,6 +1977,19 @@ static ssize_t uvcg_frame_dw_frame_interval_store(=
struct config_item *item,
>  	if (ret)
>  		goto end;
> =20
> +	if (fmt->type =3D=3D UVCG_UNCOMPRESSED)
> +		size =3D UVC_DT_FRAME_UNCOMPRESSED_SIZE(n);
> +	else if (fmt->type =3D=3D UVCG_MJPEG)
> +		size =3D UVC_DT_FRAME_MJPEG_SIZE(n);
> +	else
> +		size =3D UVC_DT_FRAME_FRAMEBASED_SIZE(n);
> +
> +	if (size > 255) {
> +		pr_warn("uvc: %d frame intervals do not fit into bLength\n", n);
> +		ret =3D -EINVAL;
> +		goto end;
> +	}

[Severity: Medium]
Can this unratelimited pr_warn() allow an unprivileged local user to flood
the kernel log?

dwFrameInterval is declared with UVC_ATTR() (mode 0666) inside 0755
configfs directories.  While a format is unlinked and opts->refcnt is
zero, any local user can repeatedly write 58 or more entries to trigger
this warning on every write.  Using pr_warn_ratelimited() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-uvc-dwfram=
einterval-count-check-v1-1-727088922b8c@gmail.com?part=3D1
