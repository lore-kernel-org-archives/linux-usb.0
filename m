Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014185;
	b=FbhXA6xC+AFEJUgVlarrKNktiKdPNYCaxot/ztS/ciMLfeIj8+GCjifdIKuntS2IJKoE
	 Kb0vQAPHhkszoDvzUwY/rPTJA5EV5jIJF7fyiiDPRcckR5aGpF92P3R9tnwNZJw9dJHbq
	 y8S0yQ7IejAM9RTE+rYfTTRTPf/1NNaFeJJJ8JMrVG7PvzKmvhDzUg+nzMqJix0HWAsDm
	 c8G9pkEZknCxmE5KPtyi4gWBmyKfDcNz7bC03KMIu3NWfys9OkUTzYdGaUiMWfPewMgAo
	 seLaVuPZ8LfQiIZ2A8cL+xhJnRFyKA3OdozTZ5jnouFwG82BJLLblC18oijDc2lIBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YQamOpT/1j3HlTE5UAAKjuufIM28IqfUA0ENjPVDbp0=;
	b=D8kKo6l6HK5o0Rclvjk4S+H0YyMuTgTaJN+bSZrtLNF6Cj6SDcAvbRq8p3YE1Zx2Dego
	 5Nejxmg0DBtfa9rJchLOAEhNBRrKbAcwGVLGJeuwugTwFzu+78quymXPy4Ff+Ub2pKTeY
	 Y66lJs+yWP1cVee+If2ooALX/9ImRNJVvcA1GnGrhQEnvXs0V1DzjPAwYEHKi3LMvXk0H
	 wRQjqnUUhOOH5ptCVpYCRyIo2+wVpzswY5REEwylVjwtm+5MqH9Yoop/BfIGR7bgRe1Uz
	 W2kdebE708zcRAmxFsX8simbkEuYqTIieslB+gI4c2cf34bdjgu2QFVy3HNZWl36p9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTyveBN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62B6606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTyveBN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4B81F000D9;
	Wed, 23 Dec 2026 08:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014185;
	bh=YQamOpT/1j3HlTE5UAAKjuufIM28IqfUA0ENjPVDbp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTyveBN+T7F/JgiDGcNdKv20tMJ0PXxT2VziuXG+nt/17yZ8qUaxhg/6y/ccLEWAD
	 6cTdm3/PF7P15EFbyb3RX0kc7ws2W0DZtTcNv5VrBZDmdlOC+Tc6zVAQ/5DO6pcEJ5
	 13136SbSPo3Y04eXNrupUyHtYEdyWP9Be0/sg/J+2OlSuhDLNEEvHEW+ptNYd+OD0m
	 3zW/g4SSUflfnIhGH3cGDtj37cvNVdEKw7RKZN0VL2P7soJDfV4Q+vioxY45lQLxb4
	 1fBdw76c+nywd9EVSsISJd3tj04jMUlrEOyfbLGKSJ9UXkSsIUTOSdKVza+r/9AdhK
	 Q1/8nfYRQLiLg==
Message-ID: <sashiko-outbox-285797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: usb251xb: avoid a double regulator_disable() after
 failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179801384646.3164863.6234678800608438363@gmail.com>
References: <179801384646.3164863.6234678800608438363@gmail.com>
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
Date: Wed, 23 Dec 2026 08:23:04 +0000

> usb251xb_probe() enables the vdd regulator and registers
> usb251xb_regulator_disable_action() to disable it when the device is
> unbound. usb251xb_suspend() also disables vdd by hand, and
> usb251xb_resume() enables it again. If regulator_enable() fails during
> resume, vdd stays disabled, and the devm action later calls
> regulator_disable() a second time at unbind.
>=20
> This is an unbalanced disable: the regulator core prints a warning and
> returns an error, and the consumer's use count is wrong.
>=20
> Remember in the driver data that vdd was disabled by suspend, clear it
> once resume has enabled the regulator again, and skip the disable in the
> devm action while it is set.
>=20
> Fixes: f06947f275f1 ("usb: usb251xb: fix regulator probe and error handli=
ng")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801384646.316486=
3.6234678800608438363@gmail.com?part=3D1
