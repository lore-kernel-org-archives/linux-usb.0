Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907616;
	b=Q/9xpPS2IXeUzVkHk3TWcVc8zamsXFUb3LHvnaog8/Q/Yqoy0s7yIfRAfg/yk2AtD3Xi
	 TvTAU3ExF1FpYRIXdaQC1jf1twgnFMUut/3hjmNvqKxatqeIsmSx/crPSeiI9u62GJFs+
	 +8LkFqBCway6UVZ+i19leLaTtvk5buk1qfV/KGjujBaZylsFzl4CB5I4WGTpyApWOuYah
	 trtDquLH183t81QMI/wW0QO5jnFHy2tIK8BCkwU1XTAUxHPNhvNodOMUoh8pcLZysNPcT
	 dkMUHf6/u0NJwHA/ilzUs7/4s5+TDg1DiP0CaotYHNyJHBJB2VusLRXMctOFhsWUeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j/eELih+mT4KJIDxth0H9eRnxdmtcD9HHO2wQQGLiEg=;
	b=SsW6AvgBKyuk8XgVj8QTGJ3YtuIvYAo7DSE/mapoz5ArEfN78s2jUpXU+4HdonDpJ/j7
	 EIcNDobNwrJ05JAj9MO/NsdJQjWsQRPxTrI4RVHayZdA33heMmiqv9UHZ9zVqR6v6+QnK
	 q2rJB753AENis+NjsrNzLuj2mVT0NDE/OilnreWvbfnCCC36MuM31T+fUqmu182agRvyu
	 lyW86lLZPOT0ES8v3wqffM4KjyM/RwIdDnGrv7A5G0c4H/iqR7uSNhjwzyfU4k7MF0/tL
	 vJ7jpcxyHRq4wLMUnlrJIOfFxS4E/5VSS+fqXWQxbHkbM5yoLVY1fMfAkPg+7urn7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EntG5s1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936D4606A680
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 13:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EntG5s1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFF21F00A13;
	Thu, 10 Dec 2026 13:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907616;
	bh=j/eELih+mT4KJIDxth0H9eRnxdmtcD9HHO2wQQGLiEg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EntG5s1Uzt9OXuRIXoHuuLWeGtzHV6+u5yAar+sdbvxB4jGPSMSA+d1XJP1X73oQO
	 1Y6skzUS3Y5ddnvYYxMDGGT5iEwV8QoG4dybhTjk1kfOJaCEk2sJA3KOIC5G/RWMYU
	 J/GhYAREwRr9lrtUYtBaU0CgnQv7WGrHFqFHMaDEU1xsGAYM3FdENA4xYzzgZ4ywP4
	 zNGb6TwvXCJEaZNuBJfoLCIU0E1KLXiyDcA4xzUMxchWXFVQoqGkx+7ErSZ0JTUmlD
	 MLcXpuU9MPsz92xuBDOdarx3/x5UkETKzHLdd0zyQM5glOo9ynCSdaG7OvpStxp8hm
	 K0PuCeR9cjFqQ==
Message-ID: <sashiko-outbox-261106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: hub: disable autosuspend for Cypress CY7C65642
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabio Baltieri" <fabio.baltieri@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261210125530.3376-1-fabio.baltieri@gmail.com>
References: <20261210125530.3376-1-fabio.baltieri@gmail.com>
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
Date: Thu, 10 Dec 2026 13:00:15 +0000

> Add the Cypress CY7C65642 (04b4:6572) hub to hub_id_table with
> HUB_QUIRK_DISABLE_AUTOSUSPEND, matching its sibling CY7C65632
> (04b4:6570). Without this quirk, the hub can enter runtime autosuspend
> before downstream devices finish powering up and enumerating, causing
> them not to be detected.
>=20
> Signed-off-by: Fabio Baltieri <fabio.baltieri@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125530.3376=
-1-fabio.baltieri@gmail.com?part=3D1
