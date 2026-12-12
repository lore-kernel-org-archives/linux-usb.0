Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107611;
	b=AllmM/0FUIVgaMiMxrxmvbrzjMElN2GJ0HH6siqpWT1dQDNr8YPAczyEkl+9i6vZxdKa
	 CoNaJHq9Uv5pnXCEYahYQ8R+/R3hUvBqpMWEwmHuJ0xUW9m5DD4cXzQIfqQ4dHGkl+Gcg
	 /0IdqQzt45WvfPxpxdKGNIU4ADEYCXkJ5WX2scce3Ev6mwDpJ+lpLZzasdZ8O8pf+uiol
	 NbxJ8jSJC+GIPDsECGXSUJw39X5IJAs6Zp5QSrKyJDU+P6CP7DH5xrtnFNwK+8M9FBtn1
	 vhmKmZEFS9KYAf/TeskspWvBN0n9NW15BRshsOjCRZaa7fdTgzRbCZBnLgq83LaF78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GghZmruV82gMvKKHpAl7dNzCb0e1KvOUSAyIaWmshlQ=;
	b=WT/TbyFSojOqTAGH7JHE4ZaQ/t3C5VNxRgpJStqFO8iPQoqrKWwDZOQKb9pqfbKi1+1/
	 eNldNg7ucAQ4lpblLH8XPZtGstPBHOHPzBw4JkZWsleAhkmxNz4V/BuIwoXgeEae43GBo
	 v+Gje6ic2g4PrDfDcLYvYmdzDI4QSD+kmfAm9LNMCm3yVdDQzHoZaaqbU4K5ctwMq9PJ6
	 zvmC4g4BmWADpU5YD8yQ+lxGCcDZT5Bs7gan0SHzmeZCOw5UObwnYVeDch/bgcBSGMxtP
	 OlMYga869LsVDZU2sdN3v8iZtEPYSduJkM8ENrslxBIKfkMO21oFx1Wtntj3mSmH9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hPlcybl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F329606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 20:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPlcybl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9884E1F01564;
	Sat, 12 Dec 2026 20:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107610;
	bh=GghZmruV82gMvKKHpAl7dNzCb0e1KvOUSAyIaWmshlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hPlcybl/Jmz+jxKUiNXJ8hlEXgIrCTzyy0q6jiThKPtkic4G/9BYyn5jTJZcuvCPM
	 Ft+L0Fo5U8PWSG/DyNDqAmUddQYYo2SC2a+4hp41nrKS6CixSYKUJFtD4ispDcXUJk
	 wvWrBGvbLzgpYBV9Ifs7GmwdI+FoHfLjGUWX4svrC9RE+XBY95ChsSLN1GeOoi6z8v
	 x5VmZkNB4bYTlYSkxZExJkSemR/TAxF0Q5APBbI/eqDQ7/b10K7XFIbPT+3WeN1QLU
	 vlnmlji5ffjteZ59uybyvNOf2Kk+my6mGan5VBVKG9kMX3PZvmzETLSciw87k4dkHM
	 g54AhX6PU7Pcw==
Message-ID: <sashiko-outbox-265997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: add VDDIO stabilizing delay on
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
References: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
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
Date: Sat, 12 Dec 2026 20:33:30 +0000

> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>=20
> Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> off when not in use"), ps883x_configure() powers the retimer back up
> when a Type-C event arrives while it is in reset. Unlike probe, that
> path releases reset immediately after enabling the VDD IO supply,
> without the stabilizing pre-delay that probe waits before deasserting
> reset.
>=20
> Factor the reset-release sequence out into ps883x_release_reset() and
> use it in both ps883x_retimer_probe() and ps883x_configure(), using
> msleep(20) rather than usleep_range(4000, 14000) since a tight wakeup
> is not needed here. The delay is only taken when bringing the retimer
> out of reset after inactivity.
>=20
> Thanks to Josh Pozzolo (sweatshopking) for investigating the PS8830
> power-up timing on the Surface Pro 11 and suggesting adding the VDD IO
> stabilizing delay on the runtime power-up path.
>=20
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when=
 not in use")
> Suggested-by: Josh Pozzolo <sweatshopking@gmail.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-ps883x_vdd=
io_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz?part=3D1
