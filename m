Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878013;
	b=2vCT0Ua72V1H2Pnx7MoJb9cGeN3nNSN5U4yXEewCRRlsGyUpbZ1cv8X8mI5hgAakFL9I
	 Jw8JOm2EA8MkUu7fR2Orn8iAZBp0nZ5h7MfuDZGPNuCbqnZyaxJsZBrXLugjmgQSQc2/f
	 uQlnITsW4tlutnkaFVS5KR3V8Qu05JAmrxPN+YrngMpIQYXqBANxq8oLfg1JMPj75QOjG
	 2hX1FCqwOLQYKnUSMbgANWOu8ARw4TS3nSgaTsULCYo3kSsCGR58bhE71mLq96P3hXXeM
	 BephzZkm0EWGEYhjW5k1r1pwlekL7zAQ2mYmQao4MM5vtY7Gwrnw+XnftPKViRz7jKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PKZrc+jNC2fGge6vQgKnNw2uVews3s9SWH6W1AumQ5U=;
	b=BjdJm2k9488hLutCGw1ybY1mshtL2Ni02zfxtRdvXMP8jnZb5EOGjJLxr9IQkY2Lxyi8
	 Kh4E5M4sVsOi2qjeveFnKeHWuJE36BTN0HrWGlkJ/Il5gEDYq/EoJM0zamKhYps+qmjm7
	 f79HkVC9Ntk5o53qGuZiQXSDGnzIq7kRGOfVORHADD/IjSBriUJcZ6ARUn82BSoU7FASQ
	 +h/lBJyl8O86t3XcUbQMeq18ZowAEOiPspeqQptiYxPIlnSSXmhOyUYLAMbcSwjnGemFH
	 x6ke3I0J7hXG1BLRR6tmBdYKeICZkk/5jI6171EhimwJYOQPZvCwfOjxqmzkXZtDDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L49tMz4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02B3606A6A1
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L49tMz4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A7B1F000DE;
	Mon, 21 Dec 2026 18:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878013;
	bh=PKZrc+jNC2fGge6vQgKnNw2uVews3s9SWH6W1AumQ5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L49tMz4C5S7M/H53glJ6Q52Tyz6OuIBh6xxX0tZgUAlNSY2HaKTid9ODPNzWUwJMD
	 V2KKQ4mVUZVe5RXAFfwiyE2rwvOoZ3lMTyIw1LIJ+09JgkO1tPRP5x+W8oa5B5wcXw
	 T/guzCnrtzdGYge68CWLSni3S4G9whKiMNLixKTyqMguzPdYL2NOVBBfsPc8cYJvY4
	 xonC5+2246DaEYlvmxKqlpt3P9wS4TsgDLxuu2O+F41UlmLwP3v/M4MAEKOrfUR08+
	 QAVNzfQMQwidj6GPfvOU7ZMe5bljejAh0L3GNxLAYP4PYJlj+J20S3fHnNRDIhIRU/
	 J6qwg02iqb+yQ==
Message-ID: <sashiko-outbox-282466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] net: usb: cdc_ncm: add Apple Silicon
 MacBook Air (05ac:1903) device ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-491-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-491-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:33:32 +0000

> From: Divyanshu Jha <divyanshuj2006@gmail.com>
>=20
> [ Upstream commit a8d0451967fc0a34c4b0c21368986a81b4e14862 ]
>=20
> The Apple Silicon MacBook Air exposes a CDC-NCM interface (05ac:1903)
> when connected host-to-host over USB-C.
>=20
> The device tested is an Apple MacBook Air (13-inch, M1, 2020), Model A2337
> (MacBookAir10,1) with an Apple M1 chip. Unlike
> commit a5148bc2fa27 ("net: usb: cdc_ncm: add Apple Mac USB-C direct netwo=
rking quirk")
> which hypothesized all Apple Silicon Macs share PID 0x1905 ("Mac"), this
> M1 MacBook Air exposes PID 0x1903 with iProduct string "MacBook Air".
>=20
> Like other Apple CDC-NCM peripherals (0x1902 and 0x1905), Apple's
> firmware omits the CDC status interrupt endpoint. This causes the
> [ ... ]
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> Signed-off-by: Divyanshu Jha <divyanshuj2006@gmail.com>
> Link: https://patch.msgid.link/20261024122051.14427-1-divyanshuj2006@gmai=
l.com
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-491-sashal@kernel.org?part=3D1
