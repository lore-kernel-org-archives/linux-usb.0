Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668527;
	b=n4GWucdYKAJj79aLIytPIuQ9caP6RXnXSefqUhhXmqDrCZ3MXQJvafM8oIUZ4goR2+Fi
	 72zn+2aCRkV9WpqQRuuIaYtSmhwIqPDtrmmbWIv1vvVIInxQpop0ncyuL4g8WxmUcV4by
	 BKuGfCZCInvHmwzVJ3lSx0hszSSEwi5K8blFhkSyo3Op+ad9EVt2Qg2d1DVEVvotAG1Vj
	 znFDGBmZfmrwZ2afvu0EPXVZX77svAZ7M8RxB/5LUhMjM+1pWeCqMyV2HF9ktoPG9qYGl
	 QKP8s1p0GINTCFNzvVtN7BGc+tpyjSIpmVg2rF1mgSWYYdg4F8LiBoOqACAz9FPOPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U9zgeeGheOtKtjOT5qPqq5cgPSnJip3202Jx7STsLvI=;
	b=u3jeowPr4SgTQFvuiSWZqp5hvGWtUhYghGAlSsM/ufZdtAd+O2z5MU5zzzouHCeO7Nf5
	 5pIvfii+yCr8szdJMJRMmlUud9WsWaJWO/fBN7rwlXPVhuPPrXpUnijYbQIqOHpiCH1hy
	 7EXrEUK20orRiEUrhQUX61VoT4ZunG4ID5YdExQcsECOpRXbum3MDyH0Jw0veYzhRTkY8
	 4vMSQryX/fV599aJoziTOZWTYyl7K5TgL7NdgvKaA5YKu8FPIo/OsrlNnIwy1ViyTA8WT
	 31ae1kCxM0lL5rog4CKY9/6g5WX4zCx7/dCtgp/9rHBwJKMHnL4hlkQkK1X6KzQITsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK9g4sjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1429606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK9g4sjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786CF1F000D9;
	Sat, 19 Dec 2026 08:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668527;
	bh=U9zgeeGheOtKtjOT5qPqq5cgPSnJip3202Jx7STsLvI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FK9g4sjrmcZKCubx9UCoVBrH3X5vxg1OSu3OOpPlKdMDx1TSUNCOtA/GIiHLaLSDm
	 GQmYLDO/UV3R5prw/hkjcOWkMcbA7OFcxti72hZZQ5hiGXjXSSvR9/biUKXSIjtkzH
	 ebFuaFo2kmd0L/DOLw4rw6c7oMxhcmK2a1fAaj1owwxiIs3X/lyI09beluwksiFinQ
	 zkIMdAwH9xfeQLUJro365eSLKqYUF+/kHRgzSieTDTFlnSsVHx13Q6wyeAaSvAAhN6
	 sfxt+j9ttg+yS/Z98SM4fNe1ztLRaQEO5tm1RukmH6GQA49Ub9AihPK1QBvidECeR7
	 /ZJdt98Bn29yw==
Message-ID: <sashiko-outbox-279225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS
 ownership"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Greg KH" <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org
In-Reply-To: <2026121915-grant-food-0328@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh>
 <2026121915-grant-food-0328@gregkh>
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
Date: Sat, 19 Dec 2026 08:22:07 +0000

> From: Mario Limonciello <mario.limonciello@amd.com>
>=20
> This has caused some unexplainable cases that the system warm
> resets from S5.
>=20
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.
>=20
> Cc: stable@kernel.org
> Fixes: 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
> Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
> Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e=
45dd6@delta4.net/
> Reported-by: Augusto Caringi <acaringi@redhat.com>
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596433
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Link: https://patch.msgid.link/20261215-usb-xhci-handoff-smi-v1-1-3588c43=
3ee8f@amd.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2026121915-grant-fo=
od-0328@gregkh?part=3D1
