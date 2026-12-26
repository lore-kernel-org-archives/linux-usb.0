Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294042;
	b=hs+wMrsSxqou69nD5t+Gxq71flLG1qDsoIoHYRldvkqL+liFXfkUnoU6lMmaXFF9gK1c
	 gNDf3f+X+Md1Jeqp9WEQ9adnrMt16mVL9d+B6T+lIxAZtqgucvcCEa8Q6tGtcLF2JRNJr
	 91493Q7Rs5jcWExOpVOQuoNdccVbcaMJD15D9zHJ/14AG0ErQJwJtJnkmXcjgozIgGk9K
	 T2aTba5isaiPiOaEziz+swDjeRny6n1HG7Zh7ESW8CijlthX/lxqZH3Gi3McQyEAV5Fi6
	 IQ20SKWFJDGrjvxcTC/oArjyBnmLNzj3SilowD2SFMUind6cKMG3AwQ4KDeaP7itMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjGYFD7P+ER6G1iYZrhw1Bw57WXRk9iWDbjkqXJuv6s=;
	b=yV6R9vlAlCEBR0Gm/Q+Wh6P5BmcyEFXPzDEk9dAA04VOH3b1IRVjLLKFwq+aHZes1tgK
	 jpcLstbyhetCjKFJc703tViTN/FeW/adaxKvTqD+GSafakZxQs0O+x4R3xpQ+wBEeJfvi
	 UFENjF2FqeguQ83rKdIsIAUBH5BFaNgKq7i2SCJPcwYoY0oTDx9B0i3zhIHagdxwzXZHn
	 6Endh1bVuVkQQtWmPyn4XlnqAHnbTf5grEYGUbepqBbl1SDmTFSscB4Z1H46oT42W2o2m
	 /HZP4w8T4ttB59vG/isXLpSqDngFZsSV8IGWo2T/3J0p/vYHfwTQSuy1duK/6E4ENug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUQ2sKej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9AA606A31A;
	Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUQ2sKej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195811F000D9;
	Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294042;
	bh=tjGYFD7P+ER6G1iYZrhw1Bw57WXRk9iWDbjkqXJuv6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUQ2sKej0UomWXOXKBQ4qglPfkzwr1YhSsN34SOp3VFPV3igzh+vQRjYSVlL3O660
	 h8n5uwNRTpLh8YPr/KJx16hf+27HGyt+vGRo/Vw/gSuPHAKt4km5Fg07SnKP/Qw5/H
	 YMkcsrxofcl0Q/b/TzgL6gdSt0mUYACbsggLrEUM9j6L672ARhktuM8N3IH8/YaeWr
	 d59UX8CMAPFy4mPC1y7bpatnND9/ApAqff8V3jTKnLC3Fko1FGMFW8dgmvY5mMyKwk
	 Nx0dOLKTxo/6/Ogp/TLpbxL+QgKFc/6aIdvDUkkajm+3HAsMWlwwMhVh/Zf2kMrUao
	 TyqW+jkfkx9ww==
Message-ID: <sashiko-outbox-289018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 35/35] soc: qcom: pmic-glink: drop separate altmode
 driver support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-35-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-35-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:07:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: pmic-glink: stale TYPEC/DRM Kconfig deps after
  altmode removal
--

commit 755e22b649c58dc7fad16e9d5386a5a05988737c
Author: Dmitry Baryshkov <lumag@kernel.org>

soc: qcom: pmic-glink: drop separate altmode driver support

This commit removes the separate altmode auxiliary device and client mask
bit from the Qualcomm PMIC GLINK driver now that altmode handling lives in
the UCSI glue driver.

> diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
> index 0e354fcd87c9f..797931a2d0cdf 100644
> --- a/drivers/soc/qcom/pmic_glink.c
> +++ b/drivers/soc/qcom/pmic_glink.c
> @@ -19,7 +19,6 @@
> =20
>  enum {
>  	PMIC_GLINK_CLIENT_BATT =3D 0,
> -	PMIC_GLINK_CLIENT_ALTMODE,
>  	PMIC_GLINK_CLIENT_UCSI,
>  };

[Severity: Low]
Should QCOM_PMIC_GLINK in drivers/soc/qcom/Kconfig also drop its TYPEC, DRM,
and DRM_AUX_HPD_BRIDGE entries now that pmic_glink_altmode is gone?

CONFIG_QCOM_PMIC_GLINK now builds only pmic_glink.o, which uses no Type-C or
DRM APIs. Keeping depends on TYPEC, depends on DRM, and select
DRM_AUX_HPD_BRIDGE prevents enabling QCOM_PMIC_GLINK and BATTERY_QCOM_BATTM=
GR
on headless or non-Type-C configurations.

At the same time, UCSI_PMIC_GLINK in drivers/usb/typec/ucsi/Kconfig now cal=
ls
devm_drm_dp_hpd_bridge_alloc() in pmic_glink_ucsi_probe() without declaring
its own depends on DRM || !DRM and select DRM_AUX_HPD_BRIDGE if DRM_BRIDGE =
&&
OF, so it relies on QCOM_PMIC_GLINK to keep DisplayPort HPD working.

Moving the DRM_AUX_HPD_BRIDGE dependency to UCSI_PMIC_GLINK and dropping
those entries from QCOM_PMIC_GLINK would complete the cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D35
