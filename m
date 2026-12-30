Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635542;
	b=ThwTk3iYSNbOxJ5oixzZCNd7b9resgvBCeAUJMVJpZ2Ul9U8FDlT50mpc0vsFIb30iTa
	 8+A3vDyDEs1A+AKvRiAkeWdtoyzAgpFZvEdBPw/8/yjP90sIZPf+GI9y9hp4yHwiJNSy3
	 MgTfQdABr5GRhzZTtLEBuS8n74LEc5OWdIn1WEUOMQOuRZWGNFBEEmZSweCb+tv7fGJE9
	 ApLUgjxK7Chdv+lyCR1cyRlwXjyiPuGAyq94OxiBNnjqC1H8qrgCb8F29hvEtGL3a5Hi3
	 DVRTqDWQ2A0iR8MzSmecocTC8B+iV1z4MJHy4Ez2421/s56HDCAufrqXyaTKB+HlT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0hABvHvW/s6rLPVyjkyZgOAhbIov6Z06kkwYTYCp0tY=;
	b=IF/W1Inbh7tOMfN6o9ci2nnzap5XU3ORB6aF+xygkPsD5dZhSaLbwAD2UflMC7tlHkAv
	 OOMt4hnZZaIgkjjej2LvIXae+gzBGy7spT94+NRYS5aFztPZvuG/aZ8C627GqRfeo4BgL
	 VjFkDAOIt0t6rdpkx3D3aENw6VXnW/wKT4OccAQnlHJTCV3pTVsbtMUt2qWFvPKEYxYEu
	 WCEX+bJHoazpauUhCirestUC58L4hmg5h3RSPxorGOGdaF7HYbThEGfg4Nf65cgXIMAn7
	 y1pp3Jr2zKeLn5DEfhyDkhueqVtep+okA46J+XEYgxPRLLqY7XsDxqCkEAAcLZj5uJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLO0WiJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E63606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 12:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLO0WiJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710E31F000D9;
	Wed, 30 Dec 2026 12:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635541;
	bh=0hABvHvW/s6rLPVyjkyZgOAhbIov6Z06kkwYTYCp0tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dLO0WiJfAVlw/W2BSRsoZ/K0IP7YmugYkIzgT1Pl15FYOaD1PkIOdOFzSz1GI4hLq
	 ie/8Cu+SGfCUa7iCIDb4EGTJVTi6wvWAvkmK6n4SMCTUQiO8Mp5SCw+A2ydRRpGf1I
	 dF8/nclkRMbBzKJmwEbAq+T/1D/zimiTad9hRX7LdOpFQD3OsPzfQZtOiKByeuc0R0
	 Ti8txUUZtKXpL6YQ5QZHy/CSIoDRmzsUzzsG2otnpxoscSaK5wPyCNZdzDlAy9fBfN
	 6vt1lPLrE7kaKacE3TVZwgaZMRG3l9gizHNzxVCZX19hApiXR2nCDCLJZNaxxiskh9
	 l0y8r8SREDteA==
Message-ID: <sashiko-outbox-292836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usbip: vhci: remove unnecessary memset() in
 vhci_send_cmd_submit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <azT-vEQ685uMHwJC@stanley.mountain>
References: <azT-vEQ685uMHwJC@stanley.mountain>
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
Date: Wed, 30 Dec 2026 12:59:01 +0000

> The "iov" variable is a pointer, not a struct.  So this is just setting
> "iov =3D NULL" but in a complicated way.  It's unnecessary, since "iov" is
> initialized a few lines later.  Delete this.
>=20
> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/azT-vEQ685uMHwJC@st=
anley.mountain?part=3D1
