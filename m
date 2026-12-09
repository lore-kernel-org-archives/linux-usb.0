Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796208;
	b=IWavePT2ZLuMtYufD5ssieRvgKNVH4GigjBIwg1r2yv5VXW273/p3mCsjQh1L5cyj7Ry
	 j/24ezPGlxPy0xDUFygCeJzEJarhnU5sRvqbTyPSt6IA2McViDoKipXh+LepUqZa31F7W
	 H07z/cz8IEPCDRk3hLs1CHWDfr+49eiz61Q+gAXMsG8h6bs5M/3QT6nWaz77F7ZPBWFYc
	 +2yIm6pBDXl1iJH4l3Dcp7SRiSgxIDU3wVrfBXW0vbEQAqXvzbXB1awWFOJyq5PXpz4fS
	 ClQBtZCP6RJcbA8e0kp2rce5XL5VIPyuC3E9DuyVOdTO48zJsXVVLBtaEfdal99efig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QlLCsYcBV7ZFrh37zr/4nTBtkLnciGpnT9yzkysu+t4=;
	b=lSVazDAIkFReT/bdJEXj8Mr/0Z9BTCuOu0oM4Az9pnebBw5t4VqSD/YkGU9YO0PY35eZ
	 7PMgBFsl1pdX9XOUR+df3bor13BLoPuksvjCog3dd6jvzqq1RGyNxIHIBpvIwP/3opQ95
	 P4f+6R6BAbRrWs2yHwu6MphsHDmyBN58YX70EEB31tvHTvqXdbBsr/dBb8Wp3iwQUa6qA
	 PDsTd2tKwSBXHMF7GU9zJuglzcVeOwdTI4jUDjdcJnqlFEIPl0FAwTaO6Ww9M3REb4nki
	 +BPUkzOKmaAU1yFb+aGEgnJYAnK67CfGzw6Bmc6t68/LBy9vKMxTFFYDQadqphN2Lww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsiS0Nhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D77606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 06:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsiS0Nhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52BFE1F00936;
	Wed,  9 Dec 2026 06:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796208;
	bh=QlLCsYcBV7ZFrh37zr/4nTBtkLnciGpnT9yzkysu+t4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsiS0NhnL8Ox088UyMitVAi/78YRVDtNZeUZH4WZ5xY8UD9U21Wj/oRR7DybbUbVX
	 r+cLEEOM0XGKRbfN8NdXGCragQSYssZGclQxlLkuaoEVl0RWuHox9JMzaNC/VMkhQI
	 AwvuwdyiacZF59dXgOVUJ6MrsRdZyfT5NMSjROWaCC5gpiZ5BsBUTn8hSd0t+GRVkm
	 f276O+dj7DN4NmnJSdtiU+1o2H/KPDMbkLdqbNsaajZSrO9XGpdTMkLVjKAvDs0Kzh
	 C4D7KswfBDikh3xdao84LCfwzPFGW7chJbn0Vw0VQS/mcRuhOLjD7GFotKmXK1Yhsm
	 FVIxJnjXde3rQ==
Message-ID: <sashiko-outbox-258086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: cdns3: restore fast OTG timings on power-lost
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209054708.1878244-1-yongchao.wu@autochips.com>
References: <20261209054708.1878244-1-yongchao.wu@autochips.com>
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
Date: Wed, 09 Dec 2026 06:03:27 +0000

> cdns_drd_init() sets OTG_CFG_FAST_SIMS (OTG simulate bit 0) on CDNS3
> v0/v1, which reduces OTG timings, and cdns_power_is_lost() uses the same
> bit as a power-loss marker. After power loss the bit is never set again,
> so role switching becomes slow and every later resume is treated as
> power-lost.
>=20
> Set the bit again in cdns_resume() when power loss is detected, to keep
> the controller in the same state as after cdns_drd_init(). Clear it if
> recovery fails, so the next resume still detects the power loss.
>=20
> Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resum=
e")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209054708.1878=
244-1-yongchao.wu@autochips.com?part=3D1
