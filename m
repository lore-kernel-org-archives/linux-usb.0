Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793090;
	b=SEbpeJ2+mE1rXV6xw/HYqCEeZRvaNDMealV1sntY3y03f6HIc7TsVvgcTFajvF2sryNM
	 kRgLsbJWrg6dNYZ5uWiMNz7em0r9S0Cg3Rx0tkI+EKaWffHTHlYFa+VRApZJbM94v3iT3
	 VTW64ZzflqkQHym8wv5shFwZ+fDsmBdSaFLatQtW/9tV/enKtAp6HxSKrunjSNixLaWCU
	 vcEdevmm70UEhlhHch2CUSzfZAXaSjPeAo//ZrPrZnwRcISinMIB1gce1rEyVwuWMHVzC
	 SlscbjXp+vnd+jyyZ1DxrtwMLRioOR6hvJtBIWBhvPS4+TzgQxya6tm7wziV5Lb0XyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TsVmpI43Pc+2NccfxRrNK6GEkhjmh0oWpPmb4s7ILkA=;
	b=GbLGGF+bIps4PZOTE8udJp7gkoEc9RE0AAE+u9yrZitHzRsKi2px/Tz+4RZ4ybBSXt8y
	 /X8EyvU19AUk2ngenw2DFrGiJR4GfvDUrMtJTNlW0OVzeSXhnBYibbVYvEWPaG+RQYdis
	 7hHraV/Ea88UzsQx6zj2NSkV8KzIWEV/qBkm3XMhlXQDvb782U0p3UwiKpOId+x+v9gPE
	 IRIDzXxHFAyXgmS8OcP3p4HuDxzCjlJLoQvWcj4CZTO9sJjxnUQnMDglBw7mMs6Snkd7b
	 6zLm3uYGjiCGopapns0T8krkBpM6Ui5qypXlP+zxv9f8jVkq3TTx/V3WdEzNedy9L4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dX8zlH3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9AD606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 05:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dX8zlH3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDC41F0092B;
	Wed,  9 Dec 2026 05:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793089;
	bh=TsVmpI43Pc+2NccfxRrNK6GEkhjmh0oWpPmb4s7ILkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dX8zlH3iRGBlDPyQ5usCKGTcCYJ9KLagIH6WVVWEKpVrTEV8tUTpquoDrOTAcTIMy
	 7dEF3XbwCFv2yKprI3UVoQ/XwnB3JmhOzDdkbjYaOvvzqqIkrJDDjN3kJ6iXNLKlLb
	 wn3j7QS9kNyXeNHwlsry34JBCL3VGoJbwYUxMWq1N6ml26Y0HW6fY8aOLc5asxd2NW
	 eNKJSSQKoGRd8/3kvKGXprVGUyGobuwR8kZEPkzCeCBrf5Z4zyH8RO6GFgKoX7KPud
	 7KvS9cxpT8P7zXRnJGg8a24JP+1T+mLyth62vLuVdKtDIUNXOW5X6h/f0tS98yfzyD
	 bp3Je8tkZYLxg==
Message-ID: <sashiko-outbox-258060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock
 before typec_altmode_vdm()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>
References: <20261209050231.387-1-luob87709@gmail.com>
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
Date: Wed, 09 Dec 2026 05:11:29 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>=20
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>=20
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
> [ ... ]
> typec_altmode_vdm().
>=20
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209050231.387-=
1-luob87709@gmail.com?part=3D1
