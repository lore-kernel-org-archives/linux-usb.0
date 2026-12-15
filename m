Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350583;
	b=y3gqvR3pbj9a0k8fOM/SBRc1hIHA+sccCnsTsqsrWaMPPA58uZ5x9datkDGZC1uHkTCu
	 iC11lS8ub5EJHxZ4o1W+lLOtJyD4E+O+W6D6I5UZBw45rf2yFJ1FghTT587C3f7rmhb9x
	 8lrZdI6s85KsjbUwPkT5b+5WswUWZP11Mm55CS8IYbPVNtmKoTePYibeXLJAksL3nTtiL
	 2wjCWBKZM4V5LpuaJv9kle78eCuoNh33RPsoFHBToW9j7284aiHNVgG1uT/qQnQypHUNS
	 /FHwKVkZp7AzE4gMGWhhxPbO+Qev9jAAqg0firgnB2gVjK5ahUIyqRccDyjszFAeSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EgWpCp7/L2tLKYHyaTuSdrAKLvsWBDbCmgzs2JNOzdU=;
	b=LVjDOrWZ7VrDp5A7AIdbuTyG5HHjF32NgCmqMeg/rBNPtvyjZ/CIkIeDR9knGObvt2vX
	 3aZ9x5f5Mf9SSS867uu9TBxIk4+ALeMy26Dj2pUGUGT7hAT1zCW0IAJJZxqDmTlmz9Oa2
	 erGONivfkVt/n+B+uZlAi2wwC94HF2pvlxc6GlxqGYi3/gfR3ni1Y9ihzgnzKVVHDKZ3F
	 7L2+YFwg+dZ+OnMh/Lmjsvyd8Qyg9jbuNhpvBneMRbGlxsCM0n2Uug6c1xaT0XG3qppk+
	 K9bsHpEnPrGB2xmM9nTnBaozpAQ5sE0Zxs13QjU1mf/6oye2Soe+8IzeKJGBwnLYX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd8KFzJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951FB606A322
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd8KFzJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC431F00936;
	Tue, 15 Dec 2026 16:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350583;
	bh=EgWpCp7/L2tLKYHyaTuSdrAKLvsWBDbCmgzs2JNOzdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fd8KFzJqXCGDiLmZ49LkWSlqGSXHbHAXBpJTSeV6/TranHDOK6fNjFYBni4qqr+5A
	 /iGBreB7ou7FY/8ltmuUol92eKExpTGCX1pRYy1vNbnDEQYzhuMudCS7E1MWDakdVf
	 wIXKe4cf0xpuKP2JellPyszhRvhIB9EZV5PwuaOYOFgN220oKuAnlos4eYfVQpTXR7
	 d8gIWaqm0z6oLnj7uKCDr+TrUutgSPJn0ElKOvKHN1d2pUywGUr7az9twTJT4TeY/S
	 4Y6qjTRyBlj9/FmAkmw5Vjme9L5dMulpQl8Ueuo5cqRCOoSQBgBBpAqpNfbHFqcgNl
	 ZmGNAOf3CFS+Q==
Message-ID: <sashiko-outbox-271036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS
 ownership"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com>
References: <20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com>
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
Date: Tue, 15 Dec 2026 16:03:02 +0000

> This has caused some unexplainable cases that the system warm
> resets from S5.
>=20
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.
>=20
> Cc: stable@vger.kernel.org
> Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
> Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e=
45dd6@delta4.net/
> Reported-by: Augusto Caringi <acaringi@redhat.com>
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596433
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-usb-xhci-h=
andoff-smi-v1-1-3588c433ee8f@amd.com?part=3D1
