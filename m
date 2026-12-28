Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445751;
	b=bbcEjG3MtM2R1haWhQSjxYfIVL6Wf+7hWDZZoNE/qoLXRE9ADO9TzQEAq9u+0nXKx7IL
	 ZYA3vXrPORPHm8d8pZUI6UfkwAovUR64zyA6lEHEgSbwthbk4ALwTmWTZx51Yu/7RiOmU
	 53doK9tq3G/R/V0AqwdVfKvwBqRpgdHS9S/gp0/tjmSsNNTzhRimFz/lD4Aja0kdHyHaO
	 0t3m5IyGwIZ7wREa7gUUSx7JFXGQh67uLSWcbwlDLFwsuJ4mkFdwQkoW9s9qTTzjuHh+B
	 TvIuV+2/tzd315StqAfpj23itIr2wrHgTxKJiwVGoV7fJaEhHDid3KAsdeyg8/ZsSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gXg7AFiXgWcQ/iRpwnRWgfLU9ZNtoUovMGNpug9qPrw=;
	b=NjlcubO56NrTkk3ab/veafgfjN/HUbSbGDe28lp3WJgmrfPArwjV2MhD0MvJxtdJT/Yt
	 its/lKkz0D0mdtDbw330B6EyEPgR8DbYhDPYqKARMhTW8tg28+DN+J7EzvLgbOgLITxu2
	 /3xifo0hawL3RWi4ZIidSncgLHIKsGEueQzOvzuisjqJ/8sy9Y9IR/P4XQwPPClc509LM
	 eSDL0KyuXQfz+y6kHIWilHLmzir+NOCz/u9jA07QSMn9H85ADC8IP4aOOl62MN0lkWHs6
	 kCrA7jjPQH2Xvo6/hsOswssGsPYWgDp8GJqpjz+/eJgWucNrfM9r6Ew7saSZc09JVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAc9kbZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F8F606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAc9kbZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5301C1F000D9;
	Mon, 28 Dec 2026 08:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798445751;
	bh=gXg7AFiXgWcQ/iRpwnRWgfLU9ZNtoUovMGNpug9qPrw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KAc9kbZ7T+o22LeHPZP1BteUxx1WsTQ98QaGOKmfBBC8Cqb4z3LrunNxI8p4180u6
	 BNO3d3I3zbd8xjhOKyI8H77/w1IOaEskCJIq5bRat+duUvasm7syaJn5Udzb8ETpDH
	 VV2O8Sxe2XpgUjT3Y1UIJr5pvRNxXYA9UMPb88KH1Bh7ydFvHaDyc+xP1Lxcn4gbej
	 FGhIPrgVDC4h2rcHXNS3Dv2NLIJI7hupqrgFYv/mSixmp78W12G7+/nCKW+jDG+oOe
	 ILEtPfFWBiU6vvd7kN+czjpFJoYMf60p6A77p1+3opb4A0fxuNeWw1Sl31VJ2cXJTR
	 CXITraVTAUdow==
Message-ID: <sashiko-outbox-290149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alan Almeida" <alan241093@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228081024.3703-1-alan241093@gmail.com>
References: <20261228081024.3703-1-alan241093@gmail.com>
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
Date: Mon, 28 Dec 2026 08:15:50 +0000

> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> is a different part with its own firmware. It uses the VID and PID of the
> genuine board (2341:0043).
>=20
> Its firmware passes data from the host on only after a short packet or
> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> stuck until a shorter one follows.
>=20
> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> genuine firmware.
>=20
> This does not help with another bug of the chip: it stops accepting data
> when a single write is longer than 1024 bytes by a full packet or more.
>=20
> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> without this change until a shorter write follows.
>=20
> Link: https://github.com/iwtga/uno-r3-fake-16u2
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Alan Almeida <alan241093@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228081024.3703=
-1-alan241093@gmail.com?part=3D1
