Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115181;
	b=N1JMWTc8Dk8iS1dBI+lUCplXfx08rHU/zhdLJmj5uc/AtwUrJAOopx8bOJNvxcgBO2CR
	 /Nd+XI69qc7HznkbcCGnVat7+wm08odKxRFgHZ7Qb3bZFL10/O7d7BXFzO/zVKxkg9hbs
	 MTK+UdEynYEgoXEzESjIWqPfaItP01rn1kjAVJI85tbvMp34hBq3AqQdOf0JKLyNu2YyU
	 hV9Lp/La9DZjvoEGzeVANGlNOSK7GaVnsPDhL4ySd+K19vU4yg8omkn1fmzSfJxANh91r
	 SJhqx6R8isOz6Eq8KeJS6mnawQ6B9Cr3TTWvQuPo/aO+GfOFgXrgN4yqSjx7WLJ3luA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NcqJOeojl8AFLxmQMv1i8EIvjLkzyUaaUD7c5R6S2pA=;
	b=nmFmsrYCBZMFqCOSAkFjz/ZBaGVYMHDMlTDgVtLhJLYrAAUT4qwDEo8c36n3ofBmXhoR
	 1AmYcYEHmFtKahcSyESnBnCPR5egVtXJt0Ju5ksMsACpIL4gkLxRRL478BuGP7+DEBNgd
	 f+1a/QEwgyWU0L84bK8zKJ0Mljw7A88fAbsNE4WEtoYJINO7kAFjmrxX6Ao0ZHpub1u2/
	 QbYy90daXjOWdsDzirR2rEfH/OzmV70FsQ4tSa3QbVI2cz91p9GVTD+Jb+RFC/kNhHG3Y
	 DYF5Tznrb2AUxiphxsLZ957YaaUiBDUx7M03A2M2tv8n34oDn1ol3XRpSiJTVCDS9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLswg337;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C952606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLswg337
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD6F1F00893;
	Tue,  1 Dec 2026 08:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115180;
	bh=NcqJOeojl8AFLxmQMv1i8EIvjLkzyUaaUD7c5R6S2pA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bLswg337ACOTa5z8zKB7/Bbn+/uPK3tTEoeY2uOq42gsTRwk5ENDpi7A4umK+d4r3
	 YHuv0M5UItoTqZHvDogQ96EZz+GLVq0ePsLWZ1ST5t+GBPB6PeF14DZn58Lk/1NLLi
	 4cNRlD+7pG4NZ5VNSLf1cZnJxmpl9wOSsHx8RIuxonANyuiFHHwBARe0w9K9xrzkgr
	 GyM9gCN4IanArnUBQrNxEpfmJin0j/t5DYIbL6k2DTqKlKloXQNayWT1Vk3EwBoBqu
	 kNikNL4sPTdHu0Hp1/hL0H722HT/+uNfMhXlO2yzfFoMEBjxKTcx9kld0TqxtaUANL
	 8Tq+jULKJeh+w==
Message-ID: <sashiko-outbox-242894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: usb: correct UVC Gadget streaming header links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261201084616.4770-1-tkdkei@outlook.jp>
References: <20261201084616.4770-1-tkdkei@outlook.jp>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:53:00 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> The UVC Gadget guide says that streaming header links for unused USB
> speeds can be omitted. The speed checks were later removed from
> uvc_function_bind(). The function now creates Full Speed, High Speed,
> SuperSpeed, and SuperSpeed Plus descriptors regardless of the UDC's
> speed capabilities or the gadget's max_speed setting. SuperSpeed Plus
> uses the ss class. The fs, hs, and ss streaming class links are
> therefore all required, even on a High Speed only UDC.
>=20
> Document that streaming/class/fs, streaming/class/hs, and
> streaming/class/ss all need the header link. Correct the summary in
> gadget-testing.rst as well.
>=20
> Fixes: 46decc82ffd5 ("usb: gadget: unconditionally allocate hs/ss descrip=
tor in bind operation")
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201084616.4770=
-1-tkdkei@outlook.jp?part=3D1
