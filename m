Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723805;
	b=k6h4U7s0IbzAhTmjiFp3PtntAo8CNIbaKC2x/pgBkOKWzcS91gsglALTWsAe8bBT04mF
	 biVBncTKGH0yEw/yyAgXS/YkKhQ6mrDHCZHSusbOJ0HNJeYFgJjEpcJrZolGSachRJ1M6
	 fMgGE27ClzJ+gv0SKF8ZLJEzqU3OzuKHvoHU79r9eCBQkTvCcxhBEhtJxjC/ODd9fn8cy
	 pgdjYcWnflXNsdRJkfkukLah+5/ACxDs/HOv5FWYnlwJAUMmvWNZ9mYMjamqGIuZLrmfw
	 fcGyl/3EHN0rFuM7gmbZWlFWDxN4mztVPgvVIER6iGpQ9erkOihHt61XG0Wrt1qwmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BTnRTW2hA6Ic5R8aPikrPq5s+3dmXNR+UZQjP/vN454=;
	b=tbP5izjcbqIYG7FEf0UEvD3GpIvrv/NjtuF//N4TrSyjIjFCFA7kbVC4uTJGX8Fiq1T1
	 LHdiX1xpCURH+15CGuwizO0QPz+IzIuAzSwFHrro1tUleEMRL8EiUFcqN7gp/LOa8QrMM
	 vpDIfSUw/sHby5EZWovUksoIPW+XysdW0UsSwLRLfImBd4aRv/2El2iQuWoIkBzJIkCJU
	 zFkgMe/fuHYmnppzGvvKCnYORj3bTbkfmFMMnxbK8qEoDhp56LccrRhnFsEsDA3zVO1OZ
	 U8Aml3iJgHfcSuJvq5YRVEDR4ICtXM1qkVICsydtmNJjqWe8XrhSr9tMi1Ivun/0t4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5hkqTD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCE3606A685
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5hkqTD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499791F00A04;
	Tue,  8 Dec 2026 09:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723805;
	bh=BTnRTW2hA6Ic5R8aPikrPq5s+3dmXNR+UZQjP/vN454=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=a5hkqTD9FeExXow5ihGCfERpvkXUJMvK37m1GNJqgA3vWmMPALaNBCuY20TqHadZE
	 sckRasACFvNZpWMRD3rxwq0skPGDrMPPWaQ1CSWHOTSOg1tYyB4lHmK6yuk+RoQUaN
	 y3pnnsYw/wKurdYGFqYoN8EWQ7bEUuQkj6Z8psJg3PiN3Zse9nbZflKqijKzxqcSU9
	 TsxgQPlxs13/xNZIkpNGe94m/4jNrR1VKebync5p+tmL3UgkhU09ZREoo8D82HyWj5
	 TcijGXMS+8myTLoFZcS1//YJjMb/bwHW696LOKTOtq+yQVpcM8ywL1JXoa8CUfqWur
	 2iST2JrB5VLFA==
Message-ID: <sashiko-outbox-256127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "usb: dwc3: Resend full Data Packet for
 non-compliant USB3.1 devices"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261208094516.1347828-1-m.szyprowski@samsung.com>
References: <CGME20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5@eucas1p1.samsung.com>
 <20261208094516.1347828-1-m.szyprowski@samsung.com>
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
Date: Tue, 08 Dec 2026 09:56:44 +0000

> On SM8250 the DWC3 node has reg =3D <0 0x0a600000 0 0xcd00>, while the
> DWC3_LLINKDBGCTRL(0) is 0xd058, past the end of that mapping, what
> causes the following access fault on Qualcomm RB5 board:
>=20
>   Unable to handle kernel paging request at virtual address ffff8000809de=
058
>     FSC =3D 0x07: level 3 translation fault
>   Internal error: Oops: 0000000096000007 [#1]  SMP
>   Workqueue: events_unbound deferred_probe_work_func
>   pc : dwc3_readl+0x30/0x198
>   lr : dwc3_core_init+0xb90/0x1148
>   x1 : 000000000000d058   (offset passed to dwc3_readl)
>   Call trace:
>    dwc3_readl+0x30/0x198 (P)
>    dwc3_core_init+0xb90/0x1148
>    dwc3_core_probe+0xd10/0x1764
>    dwc3_probe+0x78/0xc8
>    platform_probe+0x5c/0x9c
>    ...
>=20
> This reverts commit 1a6a25d7e0121d611c536276034c81073245c258.
>=20
> Fixes: 1a6a25d7e012 ("usb: dwc3: Resend full Data Packet for non-complian=
t USB3.1 devices")
> Closes: https://lore.kernel.org/all/97c447d3-0577-467f-bc38-7417d0909623@=
samsung.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094516.1347=
828-1-m.szyprowski@samsung.com?part=3D1
