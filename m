Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167408;
	b=nuxp5MWbdE7OfEPPIFiLH47LNUHyD7NiXkXwZc4tk5x24OeHDM0hHptUYROhAzz8c5tT
	 PVw6oqlBmyBPK3QzBfhzArgA7Cl97BKsnIYWh/ZkzbN2MqjDiDaukBqP1lwftDOCnSRAs
	 pp/+tCk2vxkMKDPilRKyqTsdNn4sEIAQACVCIYjNVwsMykW2fhavtvV/7/FmhtFV1Fbcm
	 Vm6UgrWv+qEcM0IPSHo9lN/Sl91fnL+lKcw5Ep56B6Vn33oPqnUcARaNBoN9zQ7Yx2JU8
	 T/jmBOxR9EdumTDzs1oYBMdd4mXFugnjDH/k4CRFUec080Nwdf4bqvIzxYZxcLh8+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k3S4FYCodjnA37ZxeHhFjBO8TV7W6ZAnxgS1FN9bZ98=;
	b=HhWFImns0LiFVqWfrKtAI/4Z5XWcpSHuNvDD5KEbh6V9/3JGAUO4DDkaYoZ/+M0fQlwm
	 UoYplAoS/fE2gtbxxDXLWBdZxnwjOh1ut3g2PhsqY4l6+JhButwm3SxofxqDOMAq8jT2H
	 ZKulVfndotog1S3QkDKt6g+5r8jYyNx/PnT8CdffwIy6Xlde5eqRm28G3DdZh+jGhjJCt
	 TQwkwG8Hbkwsuq3XZNXzYLg/fPXslGRmcjVXkH4MRJ/tY8eB6sZcTmeELSawBepaM9rbo
	 CI0m9o/EbazZY/Rc6qhCFP7oa1+f/fFYotLkT4HOuEzNz/qFAWP485IrpCfoJRiAxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grQTGp0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A6A606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 23:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grQTGp0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D635B1F00897;
	Tue,  1 Dec 2026 23:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167407;
	bh=k3S4FYCodjnA37ZxeHhFjBO8TV7W6ZAnxgS1FN9bZ98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=grQTGp0+y+ZMikpW8A5p6V9EchXRN/6CbEMz68DAg4NEE465TzoUreh/Lrz0t3s38
	 u2tNxg+I5mIHSrn7fZsGjtzQGqBVZ2FOLHWEaDj3/9wV91IhpKgmp4RMe4UQ1+1zOd
	 hExVcu6z4TZsmqEVRaC79tDypHjmBuzGsbYG2HxidIZoRewVa5DO+ShP5aaIbGFNdZ
	 +6JAY3jegyH1PDyhULojsGJzfAh4AJrqENhohN1nsq80Vn/Cn+B03RhbDbF1Qb/6PG
	 qIiXWg3svDT8Y8/8XzaIrZT4d1rs+O3L97Cu/n3PUDwovOgUhKkGBxWa7ih5EQQQXF
	 i7VMXmKtlyBeA==
Message-ID: <sashiko-outbox-244379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBLcmFjw61r?= <petrkr@petrkr.net>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net>
References: <20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 23:23:27 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Petr Krac=C3=ADk <petrkr@petrkr.net>
>=20
> Like the CH343, the CH9102 (1a86:55d4) does not advertise
> CAP_BRK. Apply the existing MISSING_CAP_BRK quirk to restore
> communication with DS2480B 1-Wire adapters.
>=20
> Tested successfully with DigiTemp and OWServer on Linux 6.12.117.
>=20
> Fixes: 66aad7d8d3ec5 ("usb: cdc-acm: return correct error code on unsuppo=
rted break")
> Cc: stable@kernel.org
>=20
> Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-fix-ch9102=
-break-v1-1-ff254915e57d@petrkr.net?part=3D1
