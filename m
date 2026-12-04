Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368465;
	b=Ygdf16Wdr/bABsonVok3DSEeWKuHzd0CsotXPknQGYVWhjBxiRmej7dKQRy3MtdyPEt1
	 Dr2Z3MakGp3fgL+TDN3A+sD8fDnKA0WETFPoY6HYaWvIacJdvE8uqd5pFdx6UsfZY01/n
	 zXKz+wnloHKkGYjTyixxAR8RCdA2S5LTH1iK+BV4SxvZIuT52ALnbcnneN0Peh+4EJMAz
	 HPZnbedXRwwuRChwTFtElj1XP/rT7i1kVduPcrHCc1WdCBfw5HvgpXQjZ2GxguHwMybHw
	 5JL2PkbEK520J76Cz+K3a54ZSQEz2PCtEJJYVxL93Hy8MFJgfKL7Jj8hWwKcmPaUVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EgV4KBKLYw/kQTf+zE3Xu6AXAqkrFs8gRisRJHTfrWc=;
	b=ur1V/VAacmEv7L668cDgsAAJv+hMQIwgxtRNKcl606MYy8XDbNsYJLCQpfQTRCBkvSRP
	 pRVXsEFnBuAp7RVv2kaG47AKLsxWUoGHUg1XdKOBst5LwIcwTV5Mft++o7zKc0+9oTBaf
	 AAZ5/m2ZTPRqZh+t746A+ICM6fQz5QaSEGseEYTbjh3zSvydh4mECzNRkZ55SN1jbKOQH
	 a+qo1n0x5AHsI2o78ViGDjHkAGSI1Br33l3MjcIT8zeBMqKMyPEldyb/Xb+BNouHVZ4Ve
	 ryimpwX3aQE9eYR3IRHiTVjwGgPKH1ED6Bbs6oXGpIxFWSWpuIXSSOmYE2pzpMAOPbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etag0RAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9774606A32D
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 07:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etag0RAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43421F00937;
	Fri,  4 Dec 2026 07:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368464;
	bh=EgV4KBKLYw/kQTf+zE3Xu6AXAqkrFs8gRisRJHTfrWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Etag0RAUEMkh11KSEmGgwclfR/9FK2WIQTHw3+US7cgPsbl7OKF6lepbKgtlKXfra
	 fIKSdipB5NJAlNZq9PPJlUa3tCCkIEzcpbJ8o7CzzWvGZRFOXLeN9JFMK2wFAuAVwd
	 oIPBa2Sv3MWbrrtqjbbDeqB21vGnDcWyTBYNm/GRGHN5Hkfk5brN7eiUaFwN2tJmuH
	 xAo8jRH1EJiFSaNvmp4D5vlJSdtrQervnKucspTbJ0rJKqFpQ6ZWAZB1Dat60NWho2
	 KMd+Roww8mmqiAChh6k8hUYHaAeiXksfBlgc4IFgDF0NCyZR+7lukH7brVjpzdm+oo
	 htz+tBbpCErNg==
Message-ID: <sashiko-outbox-249301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: preserve the interval on rejected
 S_PARM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261204070239.61791-1-tkdkei@outlook.jp>
References: <20261204070239.61791-1-tkdkei@outlook.jp>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:14:24 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> Commit 087ed08145e4 ("usb: gadget: uvc: reject zero interval in
> uvc_v4l2_s_parm()") added a check for a zero frame interval, but the
> function stores the converted interval before that check. S_PARM with
> timeperframe 0/1 therefore returns -EINVAL while leaving
> video->interval at zero. A later isochronous STREAMON computes zero
> requests and divides by zero when sizing them.
>=20
> Check the converted interval before storing it, so a rejected request
> leaves the previous interval unchanged.
>=20
> Fixes: 087ed08145e4 ("usb: gadget: uvc: reject zero interval in uvc_v4l2_=
s_parm()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204070239.6179=
1-1-tkdkei@outlook.jp?part=3D1
