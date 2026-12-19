Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701226;
	b=ovHk7HZnLGkueu3u98KfMV4YkLDsw1piXshUSrCqhfcUoZnrBKMHewPV2fgT+Mv4fVST
	 ySi5ECCU/y1W6oCjFMLnwZ5LoEB1R4SL61hLcNQAmNf54KVxxwiINTQNDvrx2XTATXVIi
	 s2gCbLbJu8Feg/RjXwahzn8mtb66a9l5KISz9rtGKPQ8p1S5XQ0DfmNy+nINWZeeQG5aX
	 4cfoTiwnCOhTikCYlwAd+3WLU+HAEigHu6cBud6dDHjvTIM9omfm9MwCv5VbTViwk4f96
	 aw7oqPfJR9OoF8klaGQpdphS3KUiDdgfwb1qHZ0It1uemWOTZJd4KI+xsQ+kFlyeK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+A506oOdAng+us1aAUO9OKIxZMnM93tw021Y0iPuX74=;
	b=fBUunYLuER3ozYlM28enhGrquel19EFp2OinhRAO+XbyRuSupW+MeHBwC3c8ugH1vvEO
	 mINkeRkAgAgDiWuwpxAEuNnC89tHJFylDqPaCyQVrKIr6D2bU1cGY6VjDHqDR5QPkkpWA
	 0Cec/s9Lkqii8YL2GEN79a8EanzzbAH3ATbgFL+pTuAwvr77sBwB1/eNFgcv+m51kDwxy
	 HIOy25N04eBGcYCT0X1G3ZVA0Kkl9n9UzWwAP3Miyn05aOJtpYEPyWK7siXelPLlFqMaN
	 SyKmV+X78mth/skBweKi9FqQBeqv2GmWYk9DKiuGDDc7hTqEhKtBWv/XGxqauQ8eI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nMqR6j/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38238606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMqR6j/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAF6F1F000D9;
	Sat, 19 Dec 2026 17:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701225;
	bh=+A506oOdAng+us1aAUO9OKIxZMnM93tw021Y0iPuX74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nMqR6j/fWG6Cp3T0RgQXHt6FvbfOrHa6xOvze2Jrm1imew/AWFR/ur2h+HkAu//dV
	 qhBuivaDX1d3996bC0ebgFlhxZXQq9ypJXGb4o9rAluMNXweb4+qgRUS+sFKjs/yQl
	 YOdghpO8ccO2eh2nNnJZsPT6av5G25+P4zo+bkrxWSKfPzcJ5cMPvTBV0DCerfG4Ey
	 6yYlulS1Kqz+wrWoiNAJZt2wF6L1eUqDhBLvw7mNryH5yxjAttEdp8ZjJnWNhzrdja
	 Q7msEl8wo3jDpA3MgceZR4xF+IA9QGkC63pFHsSrY3OqLJrJ5a4qgmshZgKnjfzv1V
	 SRhgaQguzj+Cg==
Message-ID: <sashiko-outbox-279705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219171711.234455-1-vineet789thakran@gmail.com>
References: <20261219171711.234455-1-vineet789thakran@gmail.com>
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
Date: Sat, 19 Dec 2026 17:27:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] driver core: TOCTOU and data race on dev->driver in
  device_initial_probe()
--

commit df3237f532b380a085cbc56f28807cccf07bba35
Author: Vineet Thakran <vineet789thakran@gmail.com>

driver core: bind an already claimed device even if drivers_autoprobe is 0

This commit updates device_initial_probe() to call __device_attach() when
dev->driver is already set, even if the bus has drivers_autoprobe disabled.

> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 79fadbcef4718..536c6f8e3be54 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -1197,7 +1197,7 @@ void device_initial_probe(struct device *dev)
>  	if (!sp)
>  		return;
> =20
> -	if (sp->drivers_autoprobe) {
> +	if (sp->drivers_autoprobe || dev->driver) {
>  		ret =3D __device_attach(dev, true);
>  		if (ret =3D=3D 2)
>  			__device_attach(dev, false);

[Severity: Medium]
Can the unlocked check of dev->driver race with a concurrent manual bind
and bypass drivers_autoprobe =3D=3D 0?

device_add() releases device_lock(dev) before calling bus_probe_device()
-> device_initial_probe().  When drivers_autoprobe is 0, a concurrent
sysfs bind can set dev->driver and then clear it on probe failure or
deferral before __device_attach() acquires device_lock(dev):

CPU0                              CPU1
device_add()
  dev_set_ready_to_probe(dev)
  device_unlock(dev)
                                  bind_store()
                                    ... -> really_probe()
                                      device_lock(dev)
                                      device_set_driver(dev, drv)
  device_initial_probe()
    if (... || dev->driver)
    __device_attach(dev, true)
      device_lock(dev)  /* blocks */
                                      device_unbind_cleanup()
                                        device_set_driver(dev, NULL)
                                      device_unlock(dev)
      if (dev->driver)  /* NULL */
      else
        bus_for_each_drv(...)  <-- autoprobes with drivers_autoprobe =3D=3D=
 0

Because __device_attach() does not know drivers_autoprobe is 0, it falls
into the else branch and autoprobes all matching drivers on the bus,
breaking manual driver binding or device-isolation setups.

This plain unlocked read of dev->driver also races against WRITE_ONCE()
in device_set_driver(), causing a data race under KCSAN.

Passing sp->drivers_autoprobe into __device_attach() and gating the else
branch under device_lock(dev) would avoid both the autoprobe bypass and
the unlocked read of dev->driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219171711.2344=
55-1-vineet789thakran@gmail.com?part=3D1
