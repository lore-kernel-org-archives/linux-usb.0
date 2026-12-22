Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967143;
	b=g0oj/WdIg67vmBIcHpeF1dXH9DCq8+p/5n2DEtEnFSbFDEaMPQRpEQe/MqXX3lH3DTjR
	 i4TCRyYDl0EzM6hjHy7QE20uN2i2oQQu0Fe9LDkIgEVYQHANcwjcVKIde/R3qD1njYhxo
	 mNe6/BAlfbp1iz24b/qk9ag1OjiHytUyDqdQ8EP+mkiHPvTpdLK4/gA9g9TCGmbdHExA/
	 dw9Ag3MAub55ibwBTBIDAahZzx4zBkp4ayhOicKoRw4qtTRYQoCaQrstHvouAeOANQI4j
	 KC6YcN5kdYheNQrnSBt74gm+g8/8XGLmItHi3yU1PxdEBPf1ZwSD0TJMAjeh5ObZCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+kV0dHdR7WUFVxYy9TZ5vN7+M7Vk5I7A1Qlv7WzBw/o=;
	b=ayhpSIZHHn2uqb6bEvQTpsLRGyNArvdwkeWRjS+9yRd21/acgrVGQdnwEuw8lKOxU7fS
	 Wz2MVhVL9VRq6kxr0RauPR+D+OQxA74vsUXvdRWHoFGUSi6BVrVXnG5QIeDpS9TuTLItp
	 +jRiAPgRtTMhcUfYirNYEk979ratf897iG8Mo/2Mz+bMeMy0MQAFZV9hqgqSwNVbOMCCb
	 C4xiR65DYhEiCwnL/waekNPoF9/TwsUn9kbpudQ50+mTfdjamCsTrtPj52Yoe7m/xMZO6
	 pKEAOZeCssiYVJO6PlDeDDzDbV+iq/51dhh5qfeWNW8e3QKccGQhDFmAhyhmvA1VWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRjkwCHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1189D606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRjkwCHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB1B1F000DA;
	Tue, 22 Dec 2026 19:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967142;
	bh=+kV0dHdR7WUFVxYy9TZ5vN7+M7Vk5I7A1Qlv7WzBw/o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dRjkwCHp3SOmJ2X0bEAHkY7valtWhslPaYKk4p7jfTc1K/2f0pKpLANBAtypmLT/W
	 Dycfbehek5tpMbpSGH9zbYh3MMoVy5BNkXdVOLBj3ewTFB8cIxkm4YA+LzhXlgbcSJ
	 XC51Rxt0jZmoLCfSTFrUhKuSrptt/qgedJdeSiIY+zLoiB7cSp0bUpj9X0M97qxM6m
	 p11wzUzS7IuPfq+LcyfpcHaljFFn7K99lqY2S4/sJDPfnhIElkNctl0Rsj9mh6h3vh
	 Gm9o3Is2Drazfqv7VeytItCkJ605G6Tkp1SWvmMWQ9sSBytfqt6S/Ubxef4+s2pMaV
	 pn+NyKgoXpUdQ==
Message-ID: <sashiko-outbox-284868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: fsl-mph-dr-of: don't fail probe without a
 vbus-supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lefteris Koutrakis" <lefteris.koutrakis@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
References: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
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
Date: Tue, 22 Dec 2026 19:19:02 +0000

> Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
> the probe calls devm_regulator_get_enable_optional() and gives up on any
> error. That function returns -ENODEV when the device tree has no
> vbus-supply, and none of the PowerPC device trees in the kernel have
> one. So with CONFIG_REGULATOR=3Dy, USB stops working on these boards:
>=20
>   fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulat=
or
>=20
> The supply is optional, so just ignore -ENODEV and carry on, the same
> way dwc3-generic-plat handles its vbus.
>=20
> I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
> carries the same regulator patch on 6.18.
>=20
> Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191322.8921=
9-1-lefteris.koutrakis@gmail.com?part=3D1
