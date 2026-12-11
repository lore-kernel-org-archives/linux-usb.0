Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009985;
	b=z27+71O/IuBpq5Irtj6S4aT1uSepSWzx1P1PsGl6J01GmgNRSwCliH8UcGr81JWXnbEX
	 0fWyqu5h7Jfz/YoVn9VEQ96pDtW7KtT8BhJkH0eGpV3vUATuiOgJnivVQvnfzJ6/BGayY
	 6KMEM4d38n0qSSDgHRAmnHXr9AsolEXfH9LVXqBMj9gr83K6jeLrP4sle91Dma+4GNfhf
	 +WGsYBe9S/2PNFYHShPDO08rtCvhxut8j09TWGb0iG5DFAL9NamjglZVs45P5fwVVoHsA
	 r95nIZVBEF7wBqNIS0MvYcUn9H6ECM+g92yWj3Gm5+0trmixwSf49WqFhaVvCeGyYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+4XFm3e4yGFOdK/U6izx5vg4CppLyFUgLmFiQJ5MlkM=;
	b=GO7WOsDEswmmnybqf2KSo+hagGAw91kZgyB/C99HHT/dc0xYgh5TbdkXtqTjJe9lfWcK
	 M3w3vPw2GN8qlWRcsW0/9wggo3MwA/y72wyPWmF0JYwMYgC3zz3ZgXl88+/vdZ7JKVC9t
	 3dwPGU2a8DOs71p3lq5dwxLRXw78ZayNzhS2dybgbENgsr016DvJUbbsB3k1MNqsRvf3N
	 Ykzynh79WN1oryjMjp80ch0VSbYlFfOqXSwRTK2uk/wZ7aTnUxH+IiYZZi4UgehKYAdOm
	 9A+V3XCduFyV42pIGexczJfhAVLiEhQnPUqQHaZag4Rj3WWToz0GlFaba51r/Bo6v+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IkNu/wyd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E97606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 17:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkNu/wyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F2C1F01563;
	Fri, 11 Dec 2026 17:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009985;
	bh=+4XFm3e4yGFOdK/U6izx5vg4CppLyFUgLmFiQJ5MlkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IkNu/wydcEiDqQb8AF/GAdvcfLF6jH4YgQPt+D+KUiFamwAu8iywarvwdL5/AJ1PI
	 v6bnLHB2BxjZtOuBzdpMDwOO3EZpTiHm/XLo9/j72+IugvJmu3dNWBioefkAiTej3T
	 3gO2cmlkJLz+NBMnDLktehzfcuvyusI+yQJwXO48VP8mUf8ip+/hfvfYUXxNM0G9VI
	 7Xu+e9n2PS/xlsCafUzosYy6o0RbZhOX7u8c2ynBlAFeGjj8fuJPpb+kvUMeByM/7m
	 qWtNZkunzFQr8ZR8gYhoQKiad9xoF1ZuCi6+bcpsDWe7vtQBBEIta0dBMwsdOCM4U9
	 v3zqSxLy/2VtA==
Message-ID: <sashiko-outbox-264114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_phonet: don't free the net_device on
 failed registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Velten" <nicholasfvelten@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211-fix-phonet-free-on-failure-v2-1-816cfde079db@gmail.com>
References: <20261211-fix-phonet-free-on-failure-v2-1-816cfde079db@gmail.com>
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
Date: Fri, 11 Dec 2026 17:26:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_phonet: commit message misstates
  gether_register_netdev()
--

commit cc2951516f35e5a23f3ee41455ba8e0457803d49
Author: Nicholas Velten <nicholasfvelten@gmail.com>

usb: gadget: f_phonet: don't free the net_device on failed registration

This commit stops gphonet_register_netdev() from freeing the net_device
when register_netdev() fails and rejects registration if net->reg_state
is not NETREG_UNINITIALIZED.

> Dropping the free alone would make the retry hit the BUG_ON() in
> register_netdevice(), because a registration that fails after
> netdev_register_kobject() leaves the device NETREG_UNREGISTERED and it
> cannot be registered again, so also refuse to register a device that is
> not NETREG_UNINITIALIZED, as gether_register_netdev() does for the
> Ethernet functions.

[Severity: Low]
Is this reference to gether_register_netdev() accurate for the current
tree?

In drivers/usb/gadget/function/u_ether.c, gether_register_netdev() only
checks !net->dev.parent before calling register_netdev() and does not
check net->reg_state !=3D NETREG_UNINITIALIZED.  Since the u_ether patch
is separate and independent, merging this commit first would leave an
inaccurate claim in the commit log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-fix-phonet=
-free-on-failure-v2-1-816cfde079db@gmail.com?part=3D1
