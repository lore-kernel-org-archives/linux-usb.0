Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686048;
	b=aOzxB3Xz4qzcQfllZkSqAkTQ1iJtlPH/z6j9wSK32zP6JfnPy1BIDcbdD35jxqEUJKQN
	 ZW2/rxa6Etc1RpzZRQMcMq6/GeqBSDoraJNfByhi8Pe0lC1i1zA8k1mlIKw/G3ut91tSR
	 xJEqOQeWAQClLJUS8jgshBAkLByzLmP6JjbQVz2o8kQ6zJXHxfauu0RqtwSt9aZOrj81d
	 YTv8ew7qWUkXNZCbzXydA14vPEYFJ6GfFNSSOnqfmPoWhAgJUgyWHDZzuApyWKfbtSrHr
	 Wn3bRXB+zU51loYNJPIP2MH+EOaAC/PMY6E8b4oLxpTobLR2pviaAzGKHJ6Hy9z/1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e24frV5fIHe3TK+//oHp2GpTdJIOZBb1jAK3JYJSdzQ=;
	b=cfUx/ADbozHsD8da29x3Zt2Y8rX592T279uEt3r05Qe6K5Vy2W0hlTAlOM7fR+dUaCyz
	 rXFmGVsY9lRuZmc8rWnLwEiLThKX8/t/DLiTOA0/viD7PQ92iVzBY8PjuD+Q38Wv4GZ/+
	 hRSn8DmhaySrj5qgXP0jCni7LDcpW/b93emJs8lo7dwGvTrY4HzUiLZpku3xGviPkXBr+
	 VffKuMGnNHW5U12rg80uLvMz8JLH7dSEFyL+3/gp/3nsIe7c1cVHrHXd68Hne0tFXyOqU
	 kWaS32tyV2si++vZqmx/rc3MO4ezRZ2rh0vkXeRehbco2SlC2IxoD7rG4BJpJHwhVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhVL3NSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF18F606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhVL3NSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6391F000DA;
	Sat, 19 Dec 2026 13:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686048;
	bh=e24frV5fIHe3TK+//oHp2GpTdJIOZBb1jAK3JYJSdzQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhVL3NSCtEA8V5V967aQh2wAvEKf2ZEMd6P6zvTWyMjpdtyCfw5WERFtdJm73rWpf
	 yky0vju1shf9gU72+4xTU5RNXfifesj6yyjcym1IBcVU40PSgxNbLsLMYyfRTnJzsO
	 5Gs4BABUEnq8oUrr5493jY5qDM4OSQD/Sx9k26+0NJ4WAsQpH9RwOgyt+g2yDdutOe
	 8Fyi+t4k+2B+HQlCQHi+7Ut1Xgbrqe68c1SLLsgTlBTD4OZOdck7YKMjKlE6uVSTHa
	 zcqpb5SPbDAFUjMmvbpcmGDkAuj/lB8t9dsXlPk5HDlbA2mzGV24a4WrFxspMxO8Lx
	 6slVJCTMJE9Dg==
Message-ID: <sashiko-outbox-279467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_rndis: prevent double-free of OS
 descriptor table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
References: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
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
Date: Sat, 19 Dec 2026 13:14:07 +0000

> rndis_bind() only allocates f->os_desc_table when cdev->use_os_string is
> enabled, while rndis_unbind() frees it and resets f->os_desc_n to 0
> without clearing f->os_desc_table.
>=20
> Because ConfigFS reuses the same usb_function across bind/unbind cycles,
> if os_desc/use is toggled from enabled to disabled between binds,
> rndis_bind() skips the allocation and leaves f->os_desc_table dangling.
> A subsequent rndis_unbind() then frees the stale pointer again, causing
> a double-free.
>=20
> Set f->os_desc_table to NULL after freeing it in rndis_unbind().
>=20
> Fixes: de7a8d2d534f ("usb: gadget: f_rndis: OS descriptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-usb-rndis-=
double-free-v1-1-820c88ed226f@kernel.org?part=3D1
