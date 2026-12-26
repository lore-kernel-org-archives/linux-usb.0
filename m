Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293418;
	b=0xyXBJMTUQ29DGGQHWk2lfJku/BQ5Cn14kPJ/Eyenq79KZc2Pi3EhcWAj8p9SKQvpAfx
	 2+Cmj79QGfHx/pxRUdfJbQnd6mLyd4cu8GRxXJ/heGDZIQjbJJH/rqlsjzbsIG7Wjd7Yy
	 AY3SU+hptT9lzm6ZrvMq7Z78wYrYynfn57Sj9xDFMOdXCxrI8PK2i19iIB49+K2egFYsJ
	 lUXi5ATWe6oSBzYORYNqTSl2nv1SDCqYEy1a3LpY2zccxWbRsdciYZqbGS30rmM8I9UVe
	 Vhzt+fzfhk2GwsHEJVqXo6k52rS0xrP/mROjsxy10eHNnJd0DnNfTTW51mXTIjP564A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=29eSAEi0gMCuvyEKf+2yQ66fQlQZvkTKR2BjAU4gP7Q=;
	b=oXR8XLrbFCqJYDrAnpcEIRFTo/V3vOAgTuhTCkMEFOO21TfkJAWR2nRXIWJa1295bpgR
	 s3X2GWneij4s5n9hy/xxFNQqHGt8EYmYeWaYrIJ/xrMibrw2iauv59X6Y57saIyzPcZCf
	 IRZDUt/YUAQhAspgB+7g59rsEtWx+uZI+QMvW98PcnFrBRrOVUDKKGUQ3hV3zV33QBbKh
	 5azDpupQFms6Z/Im+P3VmfteTuC79ssrAxQorHsqzk4Wo4Vx5HfDkS+arcY0y/M75/fLf
	 ZZo2Pd47OeATMC3MwwLzKuVXb2asLfxdSmgxFkEF+a2iVoD5hC2W3Rng3ycqLX1N/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEexxC1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14299606A32D;
	Sat, 26 Dec 2026 13:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEexxC1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96F11F000DC;
	Sat, 26 Dec 2026 13:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293417;
	bh=29eSAEi0gMCuvyEKf+2yQ66fQlQZvkTKR2BjAU4gP7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEexxC1Yu7V+tD/1K3YHcRN31bZJvVQA+mw06j9KfYRrwwjpVfTv7s5jFth5/3NNV
	 kPUUM+s+YYN4ssCIMumkTpJ2LpMRVnYMNIYjzvL/jL39Ik2vw4ZJcAhlWxCy1C62yS
	 6nPw2bZmtBoKtYIulL9EBEwCqtzZj4ziK38nyXGERCqe6QBKmNMK2iaMF+q8a+oXYJ
	 R7gyXMamUfAkgyXMcccLHZxToQbaPaNYTUfeorHR5Cm+FzJSBX+lRtgxak+k4wdXZL
	 P31bjG+0iJuSR92LnUimOMALweBNyhDEYcK+tI+VVqE4voSehdWX2nOC2DSiwiEcqF
	 MPk/w+CbXsJjA==
Message-ID: <sashiko-outbox-288994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/35] usb: typec: altmodes/displayport: set the mux
 before signalling HPD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-1-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-1-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:56:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: dp_altmode_configured() ignores
  dp_altmode_notify() error
--

commit c3555ec86636e66f5b2244b7f81e84dd084a44f2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: altmodes/displayport: set the mux before signalling HPD

This commit moves dp_altmode_notify() ahead of the pending HPD
notification in dp_altmode_configured() so the Type-C mux is switched to
the negotiated pin assignment before signaling HPD.

> diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec=
/altmodes/displayport.c
> index 0b4ed1d41f2b2..7708a3dddd289 100644
> --- a/drivers/usb/typec/altmodes/displayport.c
> +++ b/drivers/usb/typec/altmodes/displayport.c
> @@ -203,8 +203,13 @@ static int dp_altmode_status_update(struct dp_altmod=
e *dp)
> =20
>  static int dp_altmode_configured(struct dp_altmode *dp)
>  {
> +	int ret;
> +
>  	sysfs_notify(&dp->alt->dev.kobj, "displayport", "configuration");
>  	sysfs_notify(&dp->alt->dev.kobj, "displayport", "pin_assignment");
> +
> +	ret =3D dp_altmode_notify(dp);
> +
>  	/*
>  	 * If the DFP_D/UFP_D sends a change in HPD when first notifying the
>  	 * DisplayPort driver that it is connected, then we wait until

[Severity: Medium]
Should dp_altmode_configured() return early if dp_altmode_notify() fails?

dp_altmode_configure_vdm() puts the connector in TYPEC_STATE_SAFE before
DP_CMD_CONFIGURE.  If dp_altmode_notify() fails (for example on a mux or
retimer error), the switches stay in safe mode while the pending_hpd block
still signals connected to DRM and clears pending_hpd and pending_irq_hpd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D1
