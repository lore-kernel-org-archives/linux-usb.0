Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039536;
	b=3S85+cQgC+pkqZ7Ng5EHkmqFY5aFWov6FPKCpHH6N2kmtc/dHg34ku9ga5caN7NdfYDO
	 adeUSENjQuOLTu+wRDsXDswCC7LV3AQo9rQ6b56NZIqd6keh6JlOJn5VERECX42YrupB5
	 WG6dFPvf+H49KrSFKK+GPO+C/POniw68cSbjsnvGMV3CJDiAd7vRJviwtle32oiU8q/Uo
	 9mknL1UppHtjWLZYDcf0+jA/a4DjrioNiB8kJ9oJFIOws0PYO0Nc4EzN7Zw6lGUdS6oaX
	 oF6dxiWx/QdO+RuvmNgZIfBqlnVsnsOspqGLmwQxTe5IMJ6L54b48fwfuf0TwQdj0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K5r4JcVPz4h/oveO7eAYyE9tsd22f+psTpIEX9MKRy4=;
	b=Jr2qLUwUJBzVry7RxbThvW8LWWr1wVQNZlWYJ5ftWPkpSpQuYGnrUx1kQroEUq/Nt30o
	 n7qWIBJ+H65NR1KcX/1vX1Pe7TzYicB38t9LoSEyWR1yKidq8KrwJhDqIAE/tvnXGRRRr
	 wrlx3iw8Np7R2OgH1h9P//96oBRghSxp3gPOM6N0EOkspw9cpol2CxSWD1FRr4jf69DTA
	 l/mEyjKbq7sDQBlAODSlPE0qG5f0ZnXG/+0I269P1yaAca5Ky4lkwAkjEkDMsRQkIkhec
	 9cI8B8xxey8xHd66XBtA4L536ZCqNjRFO4xeA3MSQnRfMN/oKY1pQByvTtIW/lUdPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c05rI450;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c05rI450
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DE61F00936;
	Sat, 12 Dec 2026 01:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039536;
	bh=K5r4JcVPz4h/oveO7eAYyE9tsd22f+psTpIEX9MKRy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c05rI450pXtllAFxX+tZQP++jZVOT4USddFhBwApb8I/1nEmiUkX1+6IU3eJIuypw
	 yVWg13Tizc/eqYhIlfn5BuMlXTSYV9qevvXzmUV5XD6lpZuP5LpfysYuF77PKybtrN
	 QaLF8GsOxXQzIqSpNHioVIVRlFcrKn1TF5v+nu4NnW3f7qWnKIDsAIkrM87zJD/PX+
	 l7HKUCQAUu9DXxQtIldZ70/ct6CTeDxsYxJlzwmEHA5GV52s1cK/gKIQgbA1XGH02Z
	 nH44/jWl11BBkzS60JoiZZSXsxiXvTGaqK83c4JfwRD4n10y156n2NOJnEEfRQXxFz
	 wTh+WmBbLQQ6w==
Message-ID: <sashiko-outbox-264864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: Remove duplicate skip_phy_init kernel-doc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <80563f5054d60e49c18094864a2f954f1ba996c8.1797039247.git.Thinh.Nguyen@synopsys.com>
References: <80563f5054d60e49c18094864a2f954f1ba996c8.1797039247.git.Thinh.Nguyen@synopsys.com>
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
Date: Sat, 12 Dec 2026 01:38:55 +0000

> Commit 8f25dd774768 ("usb: dwc3: Add description for skip-phy-init
> property") was based on a tree before commit ac04ce682154 ("usb: dwc3:
> Group glue-overridable properties in struct dwc3") and added the
> description at the field's old location, leaving skip_phy_init
> documented twice. Remove the stale entry.
>=20
> Fixes: 8f25dd774768 ("usb: dwc3: Add description for skip-phy-init proper=
ty")
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/80563f5054d60e49c18=
094864a2f954f1ba996c8.1797039247.git.Thinh.Nguyen@synopsys.com?part=3D1
