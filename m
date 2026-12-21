Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879510;
	b=c73VevgxkX32w2djBZuk2QLfEOyzXjLR1t1DM532eeDmwzdbq/G4X/8JpuAXMmCUWijI
	 bZZy/a3UAy8EyIDrmDobF2An2RvpA7ZQXFhm92cD37oYktaFLcVjLmBlVK2z3hKktPMDD
	 4XHCvTIb2rDTpLG3Xx+oU0fZbZUXaHX4GxIVhX08uknp9oKSYqs+mWha8vusWLeyDatir
	 iQK6+qIe2FUVl8a1eSW4y1HHOkHRQ9bDUvGcpXwGVByJxSJV9C39LIYHzwY3ijmR+Pukr
	 TOX2qsHJmNHGXqMf3i9B4D+RNEX9Y4JCWAWLI+7k62Pz365ghuV0T8ZGbhjt1hJZ6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgJLvIULNwlSu34l9pJZCmfCyzn+PoWMzMXJax1qoZ0=;
	b=R+qUzFj95A+UAapOhgzWW/Q+wIi/IRg1HF4UbGdoVNmzpw80TCsyX3DzV4loeYZHZAgM
	 /Of5HNLDK8d52wgKtidJHOpAZziPRcJEzC//xos3ocgOkuhECvZ5AUc9NhfnjA79jKGB+
	 3ZKCxm13rdRf63BR/ay4+MYVdWIWdYEy47jFlzEcP03BUhRKJAvh4AQwy2Zk0xZHyMid2
	 CN6Xp5+ByaZMr8TtGz37Yq6Mc7NShnzqAjNkzscnWapI5Z78fuBCXnck/FNSfte0YABI+
	 zMW4jqKtn0jGOIGDHzt/HXu2EuHXeL3ZAZIofYDM1MeYu9yUt0gX+VNu0opRUkGoJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLeQm0NR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A963606AF0B
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLeQm0NR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 106591F000D9;
	Mon, 21 Dec 2026 18:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879510;
	bh=SgJLvIULNwlSu34l9pJZCmfCyzn+PoWMzMXJax1qoZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WLeQm0NR5DBBsQ1y/387JyoctMyd2dEYVxfWegTgVdT+5+Usm91Wy1IHp4dZVljEa
	 CqGpseFbTjvvhwXN1jRkZASfeM+4oFSb4Ru5yu30gFtuanFWYOsN+1gwoRlOB0APP5
	 nyXzoYXgcMDD5X+3tCO6zhpDfTrp7YiWNK71Ed99vIRFExXSAa3wakgBIUBbO3DS7f
	 0BMeYesLY/7bTs9xfvi8F0U3Sq2vVPF9zrv2knLanH6bT4f6u5JEzIKoErDOmFVogI
	 M59+YTuO65IiBKptzkfbVI/ZrSOTvqC6Ne3U1iGkH/act+35RoiWkt19njGbvfknQz
	 4+m9nC16XWxiA==
Message-ID: <sashiko-outbox-282636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] usb: typec: mux: ps883x: support
 TYPEC_DP_STATE_F
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-668-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-668-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:58:29 +0000

> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>=20
> [ Upstream commit 42411ff1a7bbd1da609cdc18c0f2c43cd39d2b31 ]
>=20
> Several docks, including the Lenovo 40B0 and SSK SC220, still send the
> legacy TYPEC_DP_STATE_F mode request (deprecated since DisplayPort Alt
> Mode spec version 1.0b).
>=20
> Group it with TYPEC_DP_STATE_D.
>=20
> Assisted-by: Grok(xAI):4.6
> Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-1-02c04149=
78e6@oldschoolsolutions.biz
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-668-sashal@kernel.org?part=3D1
