Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732310;
	b=f/rlV3xjkPVbhxtsCI4Ea7YGfhQQ4eXMdhm8+oqK4SzlPwSdCbR+bZouTtM7M7C+7k6Y
	 InxI52/Sms010nlX+W3Kp8HWGXZMPrbgHM+bVA8Shx1Iuac6tpbkRodM8+zt8Vmo9ehJj
	 EFvjixCLJgxByG3GybG4/g7Qo/evbAUZlJF9a1CdzGRQTsqw4SS7fC8OgJlt5DfglsbRD
	 NMWP020HAnIOCEApwH5uTdmlr84c0qGh/Gikl+ZkQJVu1enhWqpK1mnPoLNvYJdlNNdWb
	 a1Juzq+HKcOHh2+CVwiHfriGTPrrkKL9SZgHCPCFB+YR4QzpPg3+7k8gkK4MkIdGQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/EvPs98/gbvCY7BeU6icYJ22ThriG/m/Olt7XWiZLBQ=;
	b=3vbgzTUuY6rjHESxdKpRbH1dlvLIb0GisJLUdXZhFmZMVOoLwKQjIgyXIQtn75Km3X/d
	 BF3AcMGMLXEz3J1l9YZ05LH332PN/fQyT2U5WG/KWfFRJo3TwnUmDVKXG4yHBBmNKtW7P
	 +kddo7oEANGCDFXGcXLyVneYFqIc4b9UUL21SCEhIa152LA/a1kLmOCmZr4NrfSF3/gaf
	 bXzYXAAZbWn207s/gUbPYLGrX2VPYxQ7nYbfzv21gWCr8m5S7ffmTDPPRQ+D7OnYUva33
	 wUV4MPlotZ7xZtUvPh8iB9vQ3gOR/W6U9nWZTApRs8USSThT0JqGF7UJnXZbO3+GLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CByfXdc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA64606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 12:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CByfXdc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C3521F00936;
	Tue,  8 Dec 2026 12:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732309;
	bh=/EvPs98/gbvCY7BeU6icYJ22ThriG/m/Olt7XWiZLBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CByfXdc14sl62zha6odlbD53sNRkT8lvkYQPGi/YXyu+Gi42YpAs1TneMQsYAh1vu
	 raqNebJ1X27TmguggumP3N7OX6tR3UNytIyPfWBOxM5fZlM4KfVhf1JVU6OVz3PnIR
	 K/7M1hyW6fJdI+AFXMWByA6VfGjoiBkFc6cxVR5gvV3/GPRq2P4WAW6px3kCoVOAN3
	 crVhyRZusr3CVVrOuyzfNmrZHp1VOfXZylp/5+li+hvLRjq+TdpJIxbCm9hHb8YfLT
	 hdHqoJhyJXndoUDss9XJbp3cl5aWMR0qHVZ5k+jSxzB9AOF2tCpP0BVV+eEP6a40vc
	 phhImCu2y8zrg==
Message-ID: <sashiko-outbox-256438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc2: don't drain one word too many from the RX
 FIFO
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com>
References: <20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com>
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
Date: Tue, 08 Dec 2026 12:18:29 +0000

> From: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>
>=20
> When an OUT packet is larger than the space left in the request,
> dwc2_hsotg_rx_data() reads DIV_ROUND_UP(max_req, 4) words into the
> request and then drains DIV_ROUND_UP(size - max_req, 4) more words.
> If max_req is not a multiple of 4, the word holding the last bytes of
> the request also holds the first dropped bytes, so the total is one
> word more than the packet holds. For example, a 64-byte packet with one
> byte of request space left reads 1 + 16 =3D 17 words from a 16-word
> packet. The extra read takes a word from the next packet, and later
> packets on that endpoint stay out of step with their GRXSTS entries.
>=20
> Drain only the words of the packet that have not been read yet.
>=20
> Found with AI-assisted code review (Claude Code).
>=20
> Fixes: 44969e9a46ff ("usb: dwc2: truncate PIO RX FIFO reads to the reques=
t's remaining space")
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dwc2-rx-dr=
ain-v1-1-8ad7a9051cd6@gmail.com?part=3D1
