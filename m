Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873123;
	b=tJtYJoixnKSGqnZyHd/NOiAzcH24YcUHpYaZ4exXygfYsWNmtMMFqa1euCooJVMIiVIY
	 2jQebFnsO31xEdl7YA12ay1TxUu+D+GtrQFXoM6TH2oqeStKmlIKpCILh4FP03efHym6k
	 UfUfqW7vPYcEWUFDU2zpCSKaIACrYzZ2OHP9yVY0YFoK3PoXd8H+NfECHrWXropRiH8ZF
	 yyTzHmaj4jOLh6Adc398vL3/VEHon1r8NH9xFpuyBQjiQGT1grFpRyZl9m6c8ZZX/daMU
	 bKUxlMqmmAyWYwCot1PWdJpDj6nPW1xLLlxbIP2aX0/A6fFUVC6gfWdKlw64iXTelEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=20r8zsY9BUl0RwdXAaktH4/p0l06GMOpJQ3zmf43X4M=;
	b=Jdt6E2H9BxzqbiJnP2GfwVFr/mmt+QZ+BB8ccZ9I5Moj5lYdBuyEK93dMaz3JqiLg/zT
	 17Q5UnjhwbN1MPELpyO9LXfongsYEbSN/M20X6y8SRoz5QQR80T4VZWPs05fJESy0L6zV
	 bLTD0pCegAxdAd8QymSqoIDkwxXOp6vyvL729YwOrHaAAXsI+ViVGPN6LR7dPDI0jSOIu
	 YeoD4EC/hcQP0EuzT6PebEw4sm1I2cikTMx3udYAJCeJtSwy42mAajCXewU3umy8azrA5
	 26MGcmLpMdN3wKjPYXQO63sH4yokMP0RiWOrSxnb5opscHsekS7ggxAMk6sldBe4wHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJCgeYAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFDE606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 06:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJCgeYAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15571F000C4;
	Sat,  2 Jan 2027 06:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798873123;
	bh=20r8zsY9BUl0RwdXAaktH4/p0l06GMOpJQ3zmf43X4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJCgeYArbvfWMiOgBbqseB6IZzjCavx229btpw8IcLpuImi/Y3iV7R8CKT8Ws+Qh/
	 fqUSeZ4aaEVV9H0Q3E3sOZJcv9phPOuQx4+pALCgmXmtfy5+hCJbKxJuT5rA6ljpTj
	 w0cUP3DbySFhySQ2+iMKlDr2AZAU9oWME7gsth9OWaSrma/QUmHQCiwz/GG9ITEsHA
	 pBOe1ViYD+OxY7iilQouz/mTiJJtG2Ust8i7pDtenuu1HI0kbZTQJeWhuffKM3WLKb
	 xxmrZuCn4/ChKS89dSlxU7ChlF5RrTa/BD41mn9RXtUgm/yiL8nLnFvwQ6CZss1Pql
	 df1D3HFJdmkig==
Message-ID: <sashiko-outbox-295227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Set orientation before partner change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunsoo Yoo" <hsyoo@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270102065302.2312475-1-hsyoo@google.com>
References: <20270102065302.2312475-1-hsyoo@google.com>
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
Date: Sat, 02 Jan 2027 06:58:42 +0000

> In ucsi_handle_connector_change(), ucsi_partner_change() currently runs
> before ucsi_orientation(). ucsi_partner_change() notifies the USB role
> switch via usb_role_switch_set_role(), allowing the USB controller to
> power on its PHY and start link training immediately.
>=20
> When ucsi_orientation() runs afterward, orientation switches such as
> qmp_combo_typec_switch_set() in phy-qcom-qmp-combo.c see an already
> initialized PHY and have to power it down and re-initialize it while the
> controller is actively training the SuperSpeed link, which can cause
> enumeration timeouts (-71) and fallback to High-Speed.
>=20
> Call ucsi_orientation() before ucsi_partner_change() on
> UCSI_CONSTAT_CONNECT_CHANGE so the Type-C orientation switch is
> configured before the USB controller is notified of the role change,
> matching the initialization order already used in ucsi_register_port().
>=20
> The race analysis and changelog were assisted by Google Gemini; the fix
> was verified with USB-C SuperSpeed hot-plug and flip tests on hardware.
>=20
> Fixes: 18514fd70ea4 ("usb: typec: ucsi: Add support for orientation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunsoo Yoo <hsyoo@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102065302.2312=
475-1-hsyoo@google.com?part=3D1
