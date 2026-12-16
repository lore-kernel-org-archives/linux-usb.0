Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391675;
	b=ONxsWS3+CCR4B0LAQAddCxNCpXWE28fVtxrhu29mN9nt2bsnbHiQUnJUIfzya81M7ilD
	 saNLzIkfk5a5pKsZYyerEJYKUKSc2U1VWLShpZZrJRa2cBF+hzegUHmwgycj38hqBllBB
	 uo6TUDieDh1Fe6HocWu3kR67InYcUQVp5aqoOZdNDHSxF13HBgnk41jP9CuuLG4a7fMBX
	 TuDeRhSoJvyiXs9dopSQnQ/A+QPfBK8wRC4NOTZO8L2j9Ej7MYOxBOf9RESnRBtRtddGG
	 xSBJy3pxO/BKfAAj7OoA396iFbHNfYb6FG7ZpJsp3Gzgu0iYryJUa+pT1S7PJspWgbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=buW9EMy4K/EM+QFInS93vuDQET96aJQt5AR+tsZIllI=;
	b=29loWpw3jBOwzWlC4iUmD/OwXsL19XFJOZyLSNmQPT2FK2xAjdCMShumlb9GVlwvTrty
	 rJ50arHg82ooqz63fWF1Pjq+rsKF3oRe3+N7YrQWZAAWlT3BKQohScOdu82hYIxakOQZp
	 5Z+cmsOcAyZ42MmKVJi1AntlvLuMUyskbAZVcDGao4gEXBtsbsozPbsXT5mcfjeiuyzg2
	 bL44etKkovGAAJB1oq9/Alcw/dA1fKko9NlV+R7Wx77K4UWz7u0B9TMkO0nsmymIQtAWc
	 EdOUaOeSX2M+Vg9MxZ86mxzbwKzezo6l9TpD7pmmMzRhkOffds7JqzlSTNCq3F/AfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQuW76M0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E62606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 03:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQuW76M0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5E91F00936;
	Wed, 16 Dec 2026 03:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391675;
	bh=buW9EMy4K/EM+QFInS93vuDQET96aJQt5AR+tsZIllI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GQuW76M0pw9R2VJjX6Kr9eOrP8d5DSjm/+cznxwWmICPPQ90eDj3+8cOy2xTeMy67
	 b4sPIUd3wK46lGGHZhE9oNgfHwher1D4qqAbsG26PH5P9OYX3VBeD91DjZ3zGoFciX
	 YgTX1VjCrQKmKJht0kCRGBgIYkSHVkQ7QE/47QXTihYVPYWCjAlynYgdNCtQbtvgco
	 q+NGzUNYO5yaIBST1GQ6l+/uEmeb32oLAKV8EnALM3RrM4aTlTUUnbKKL0cY2WndYu
	 71IWNo8Tv9UcmSZWK3xUya2JyZIvx+ap31beloDgJwwoWoqaa98tTxiopPM9qsw6vs
	 1X8+xJ//llvmg==
Message-ID: <sashiko-outbox-271976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: common: usb-conn-gpio: skip charger registration
 without vbus-gpios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-b4-usb-conn-gpio-no-vbus-psy-v1-1-6cb77c8cacd5@proton.me>
References: <20261216-b4-usb-conn-gpio-no-vbus-psy-v1-1-6cb77c8cacd5@proton.me>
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
Date: Wed, 16 Dec 2026 03:27:55 +0000

> From: Devon Openheim <devopenm@proton.me>
>=20
> When vbus-gpios is omitted (for example, on boards with an ID-only
> gpio-usb-b-connector where VBUS is sensed by a separate PMIC charger
> driver), usb_conn_detect_cable() falls back to vbus =3D id. Whenever no
> OTG host cable is attached (id =3D=3D 1), last_role remains USB_ROLE_DEVI=
CE
> and the registered usb-charger-N power_supply permanently reports
> POWER_SUPPLY_PROP_ONLINE =3D 1 even when unplugged. This prevents
> userspace power managers such as UPower from detecting battery state
> and triggering idle suspend.
>=20
> Skip registering the charger power_supply when info->vbus_gpiod is
> absent, and guard power_supply_changed() on info->charger.
>=20
> Fixes: e3ee0e740c38 ("usb: common: usb-conn-gpio: Register charger")
> Cc: stable@vger.kernel.org
> Signed-off-by: Devon Openheim <devopenm@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-usb-con=
n-gpio-no-vbus-psy-v1-1-6cb77c8cacd5@proton.me?part=3D1
