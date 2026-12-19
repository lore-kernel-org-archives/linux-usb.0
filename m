Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703414;
	b=QquWEuezzDd2thZDjKFQCCl4cxYqhb1JCw6GJ746C46j5LCUQHDN+g/VkNOd4pXuZnZQ
	 4G686n+GkuYREiILla8JKDN8cY6imjth7nPru3Jw4CmZgxM8dxG/dv3ymZoCsFV1o/fYA
	 g5M/u6sW9cvxRm0TGaajnEteYEjyCph/mTBKgMQwn4y8e1D2i2a52efB2R5UL0glCigZU
	 Xi0nbs6sg+1uUTWTkquqyfFZagb507MkI0cnhjd5yAVLI6Xg8quIVD4kewhkKrb0aCUz3
	 bGSRQpE+TKgXBvvGY2oRtnzaG7/K+ZnCL91zxLOiEOB+JC/OEhzf9IfdsjQL7tzQ/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LR99stYx+FiOFkN56oxsTXo2gpyRom3AXS85tKC5Bl8=;
	b=KP/uG3MXEWMR4YYDfI//3r1UqENaAEkTLnAWdQ5l7Lo2hBqcFkfObOKkrznQTW4/KcHk
	 czaE1zMngW9qLtkCLR4Jm87fYnFY/FwolhXCTCTAE2lPX6J0aK3/c0TcwD7Fo9Nr+f2Xw
	 UbJluVVyw8ZwOl9ZTNaEvSVWXsRHo4pNR8Dtn66IwKT2KzSgsGlhQJETZDAwP5CSprbOw
	 ZV+6yz0cl4aq/c5iWJ3AtxihO22Ve9H6ndyZZdZ+dr40mS9PTMFyQvoNyH4xXl5YC5mdT
	 7Mv7sPReun7rf6t+wXDuz/dGwKH5hqwtoRtmEgNSwRFYpz8/qSD4igjjZHp+C7EuVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLJyigqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93012606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 18:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLJyigqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66E61F000DA;
	Sat, 19 Dec 2026 18:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703414;
	bh=LR99stYx+FiOFkN56oxsTXo2gpyRom3AXS85tKC5Bl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLJyigqt2J/q+rDWJUlhSK4SnNgpnqJ/4mSOJBB9mDSc4Eyn6hUGlm+i5HfMPwewH
	 twNotKIkEI9hiucCMF2GAzzlcy+ex4H9ceQtaf4VbzmKf+l8f43Df2DldMduq2fooC
	 8E25Rzyjh3UGKhKAu6HDW11g1WF2YcfZozLNMY/0Elo2ehvmn3jFtxaW4ZtmB4deNu
	 9q7ay5fLh8YgwiL7jIlTVQknDS8SmEmHUj/Bsvxwx6ErfPD/fHM1KyCLDwHZGEY4c6
	 IMGSD82EGdfw4Xlwp/w8KO9qwCz4rRWbhayW54z7cvB7y81JXE3zMeTUlDotKSyENc
	 o6yKd9R6VMoMw==
Message-ID: <sashiko-outbox-279741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: ftdi_sio: fix memory corruption with zero
 max packet size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kaixuan Li" <kaixuanli0131@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179770294335.4150581.8754083128200359473@gmail.com>
References: <179770294335.4150581.8754083128200359473@gmail.com>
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
Date: Sat, 19 Dec 2026 18:03:33 +0000

> ftdi_set_max_packet_size() replaces a wMaxPacketSize of zero with 64,
> then sets priv->max_packet_size to usb_endpoint_maxp() of the last
> endpoint. For a high-speed interrupt or isochronous endpoint,
> wMaxPacketSize may have only the additional-transaction bits set, for
> example 0x0800. Because the raw value is non-zero, it is not replaced,
> even though usb_endpoint_maxp() returns 0.
>=20
> The driver then uses a max_packet_size of 0 as a loop step:
>=20
>  - For SIO devices, ftdi_prepare_write_buffer() computes a length of
>    min(size - i, 0) - 1 =3D -1, and kfifo_out() copies the whole write
>    fifo into the bulk-out buffer, writing tty data past its end.
>  - ftdi_process_read_urb() does not advance and loops indefinitely in
>    URB completion on the first non-empty bulk-in transfer.
>=20
> A device can present both such an endpoint descriptor and a bcdDevice
> below 0x200 to select SIO.
>=20
> Check usb_endpoint_maxp() instead of the raw wMaxPacketSize field so
> that such endpoints also get the default of 64.
>=20
> Found by a static analysis tool; the patch was written with an AI
> coding assistant. Both the slab out-of-bounds write and the hang were
> reproduced with KASAN by emulating an SIO device with raw-gadget and
> dummy_hcd, and neither occurs with this change applied.
>=20
> Fixes: abb621844f6a ("usb: ch9: make usb_endpoint_maxp() return only pack=
et size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179770294335.415058=
1.8754083128200359473@gmail.com?part=3D1
