Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407152;
	b=byl6UP6fOcSHRcfO26tNG2qp9RkgAg8XUoDI44QcE3X4Ju6PcxcR6JK4KmQlxuTXawzE
	 ryra9Oe6iVk/PIVYQ2oQrqEPluI44rLGOnWtRKVXk6eXmY0REGFtXSFMMjZ4PNWQTtrSJ
	 fF5bfib3IjJKYrYMUptepJ4aQcC6PbDkpxewyIPIZzWIHt/8AmCVTJKN3jdD/1pIqC1wp
	 /oujvXOa/xZ8UPCBBXNnNH3IWE39asr3PJyZ/HRyL9VGmTx4iuIZfSVFjZKtTnUlSyhnP
	 Z9JU4UNudwJanvlNyGWXDYkRYlNlrB3FcngmQ4wT/HVe3eNrHtZykccURav2LHvzVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SXVa0WV2hEpnBRemyu9rmChkI/519alsaoWf1iy1BVo=;
	b=LoKWD6UN7MT3kBzSE01hQn2hx3xcgYdkCzzwTta75Csw4B9h2GajQpfUWvC6Ie0UvGG/
	 3sUmMkESf2T5YymXmFP+1kGlGybt3qcwMzgHAQ/NHDs3cq9dbomGrzRZrCLtjph1MGPWU
	 ET+5hWktyUSepUurb/E+qJJRsoxa6+RvJ6hZm/8hPIE4ZN/xubQeW3U4BGQKzemKHNLE3
	 i033iHwlaSHMtCE4CkWPSZb8fHgQlvCasanvUgpH+o4+Xs0WugF9vEpz3X9vVWAEJHaGq
	 x3gtY7kLBrJ9iNuL0qc4oxWCBJMDo/QsEQIEmuJhFXdzH6xYfD4v01ExL6yuS5eFKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOzyhN6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AE7606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 21:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOzyhN6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB97A1F000DA;
	Sun, 27 Dec 2026 21:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798407151;
	bh=SXVa0WV2hEpnBRemyu9rmChkI/519alsaoWf1iy1BVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOzyhN6uyi1i7d3pGTXi639eFRRL9f1wK+2Ni0+t+tJpImk3ByvE7XbK89qt0k6T3
	 1nsRgIbj/CpAPeIF+gFbMrXSY9NMeeJQeXbm0NSRa15+zhn8ymueWVRcvv3Eknvf6U
	 ZGcq2G3mXb069gYU8IcrvS4queEykT5LcuoXxgZ6+vX51yMtjamJ7QpZyg/uX+clVU
	 iWOzEUddcbchYETd3oHoXkenr5/K4aBzCTD3MJkMAzFoQIFOjs7NCSYD/R0311bT1c
	 8Rycge1zk+zi+nAb93Okj/0KUsnGz3GJFr7sC+ydcHqsGt1h3reKlBcgzbi1fm75Y6
	 bL//NO/iKq1lg==
Message-ID: <sashiko-outbox-289805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alan Almeida" <alan241093@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227212808.836130-1-alan241093@gmail.com>
References: <20261227212808.836130-1-alan241093@gmail.com>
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
Date: Sun, 27 Dec 2026 21:32:31 +0000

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
> genuine firmware. The entry has to be above the generic ACM entries,
> because the first match is used.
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227212808.8361=
30-1-alan241093@gmail.com?part=3D1
