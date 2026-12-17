Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513081;
	b=2NE+Vs4H0snYr4pRi9iJo/GLD4+sd8j+QElZDEuq5YnFnBPzibJ16R1LQqR30hM+gn3e
	 ml1sPZpHRmz/qs+8OvaQ8hIIiaFupcJ+YZbBoLZn5ptwgBCChBJQzd6jWT6VU4IAmMKgy
	 PI883uEsxKSHETJONXW5bMULAvkWFnXWUKU4e5g6MiLNTU0BVdwZnESm3AWzVUuCi9boR
	 cJ9IOgzm8kHz0Fl5sdZqbPx13Ixhof0u1BMAGbaJnSGsA0GhPA37JGJux6KLXeq2PabGF
	 +xolvSYECGECXNlb0Hs9G0Ux7svYxO1lF6pbmT450/rMoumakmOA4bllGN6lYDVUvFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BvNLDRr8ySEP2CyS+zrMY53PhjWN9g4MMr4yZauRUGw=;
	b=rMa54CD1II7au/3bcASnpOFsQSPqFF8GQhKAXyZSljImsDsLrT6ujgKiH9q3BCnuaGsD
	 UeOVjdQ4gQO5ASt3RXYNtrWecezN6oPWawVtzX59OGT3PQj+TFZIUrOTIwdoW4FuowPWD
	 CG6NEDkyKEP7exfwBAEIBUHaY4eU5ais9b9Ykn84NEfWyO7SUc3+WTrOaq5qIBdlni9Yc
	 MJDgyjot/7SIzFCoRiil10ACW4m2Vhmox9lvdpn8H824rTV3uzFvgeYARHj1vcbsrP/tP
	 uzqkHX2mrx2MrZ3TBURgekttzSRw/tackTCAv0EkxU5e1PEYLpB7q2FYai8OsbUikrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNtY1aoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C51A606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNtY1aoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A951F00936;
	Thu, 17 Dec 2026 13:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513081;
	bh=BvNLDRr8ySEP2CyS+zrMY53PhjWN9g4MMr4yZauRUGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fNtY1aoUj3vCkhO/H5cKLZNyccc4KyktnrcOxleesa8aJWMxqZNRWM+3y1FYVrykz
	 bO6XAqAw19J6m/EGDuzR9SIC9od/fn0NRmU0QXgqQ/igM/NfPiQMeS/ZCthMOAa6m6
	 o0hMcxfGbistNEUxLBSME5XbMeuZBsTnW/khtzVa+9cmLl1v016kkqhbsQfTEwkjkv
	 IknxzB8PmMwlb1ABnJFgpQAA3MLPCgU+S5fTF8HcMi6vbAnoaqghC8JPkDJD7yWAWA
	 R5zSKEbhpIFpb90a7DCVI2sUGhNij4V+lMS1FI1JAVcoHdk4qEEDHUEufXyxk2gkXt
	 EBKghNecxupjg==
Message-ID: <sashiko-outbox-275303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] usb: gadget: tegra-xudc: Fixes from sashiko review
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
References: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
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
Date: Thu, 17 Dec 2026 13:11:20 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("usb: gadget: tegra-xudc: Quiesce IRQ before powergating"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-tegra-usb-=
v1-0-a6a357e33dd9@nvidia.com
