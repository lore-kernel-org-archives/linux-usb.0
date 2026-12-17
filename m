Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508166;
	b=ZgR3iF533gnMcb0egKK6A4UoRvkWyrFxyKXh4u7GhHupuXu6x7TWbBdo102YQKZ8dr6C
	 HZBOjAxa7KC3+RYTu80DhPsggiUmdGegsWJOYnKLZ1RdRrQ2OLJAjGvD+tGmJDJk0jgvb
	 9RWAKRMixZeaaBcgQnoeVweyPXSsVTBF/S7EfRErl1dmc4cowokNt1SmwTgR04vG+nx6p
	 0idLTW2zpqbxywe4pU9tML7vvdLK/HpDawQzgy+mAFxAanwxcEOC9LIfzVgq6+MTgQipL
	 PeX9VdlhqVWciLZNp+ue1KjKCPPHvv54zqfA00ft04rNPq3EbjtSrapa2w4duq47iqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6BeZssgHOOHaXupVdp6tTqOYjQMcdPMLxq4EE5KD5Zc=;
	b=MGv9Wrf2kx1HYqBElsH2kafmMxk1RcbYIrvA8gkFbiEYBa/UCB9x5O66LguSXJgt9eM6
	 2jacaKcof/CptfkDlfqYrZUG4LNA7+GPEh4Aq6ZaKd2Dy4cKxK9SYNjIKNxv14jDQ1DV0
	 nstMBdvhIyU2HYoOxn4v+eAmYmpZaq5sQ+1yeIPKsdFTgs4w87YroBYs1kpuOmDrTAjpC
	 JluD0p8KOeM0o/30eNXuzeqzVL1iCdyJZccDFwWw8s+VDiUtvB3GpeJPAToDDkph7sVa5
	 Cy8PspCAcvR3qsHLWhJ/z/OfU8IvttgWjCToUrmGv+00q9p4w2Ad9sGhU2MvzXjNgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUTvKltE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E1E606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUTvKltE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946CB1F00936;
	Thu, 17 Dec 2026 11:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508165;
	bh=6BeZssgHOOHaXupVdp6tTqOYjQMcdPMLxq4EE5KD5Zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SUTvKltEKDBKh2I0KZiR0aXXgZ56Q0iuX3qIuE4cASU6Mt+OykhUzd+OKU929zmzP
	 uVnWOM2kQzlNK5tFHLLnSzK8w8exD2eC2tWGZDYN3ueFIVq1T/P+QvA04zDr4d7MRs
	 lwq4vxU5RtIq2f1HM4D5HmPZXStJWjM7d5gYsolBvW1jZ+hZwHWLyaI0eOr6xWk7un
	 Qkhm/8RBcQXldJZKeyFbGCCviAcEy6+nvsLFfB1WgtkTmmhwOZLpQVFA951BxQEdDe
	 DgISy4gAxuYl4Nvmx7AbfsUWp7vUniIwqTiumTqtOOE4UPyJkif833ryyPdEXTpW7L
	 dFzF9RJApRn2Q==
Message-ID: <sashiko-outbox-275156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb: xhci: Split the last isochronous IN burst on
 ASM2142
Reply-To: sashiko-reviews@lists.linux.dev
To: hi@yasunobu.dev
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179750761244.7.16958346693573846025.1869202912@yasunobu.dev>
References: <179750761244.7.16958346693573846025.1869202912@yasunobu.dev>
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
Date: Thu, 17 Dec 2026 11:49:23 +0000

> A Logitech StreamCam on ASM2142 delivers no frames at SuperSpeed when a
> service interval carries more than one burst.
> xhci-hcd logs "Event dma ... not part of TD" because an event arrives for
> a later TD than the pending one.
>=20
> The stall occurs exactly when a TD can end in a data TRB longer than one
> burst, (bMaxBurst + 1) * wMaxPacketSize bytes.
> Longer TRBs earlier in the TD are harmless.
>=20
> Start a new TRB at the last burst of SuperSpeed isochronous IN TDs.
> Every advertised mode of the camera then streams.
>=20
> ASM3142 has the same PCI ID, so the quirk covers it without a test.
>=20
> I developed and tested this patch with AI assistance.
> Codex and Claude Code helped draft the code and changelog and run tests.
>=20
>=20
> Link: https://lore.kernel.org/linux-usb/20261122235325.3526f7bb.michal.pe=
cio@gmail.com/
> Signed-off-by: Yasunobu Sakashita <hi@yasunobu.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179750761244.7.1695=
8346693573846025.1869202912@yasunobu.dev?part=3D1
