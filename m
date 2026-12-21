Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875978;
	b=gdYecN25ZyOLNI25sVnMiTywAO/CUdCGC23IENAOAV+W4SFnaMSVmcjm1mPS+qJcHzlD
	 mtATruyU29hyxZfqgoD9xuVPki5qS53wbBFqOxY5ytmeDJbWsJcwHWiMdwOykb6q9vHRJ
	 q4IJ5dFT04Z75rMct0AKp9/OfPAGTX6wfnF+4feKHHTicvetPzgXd16e3ztB3ciyd5ZYf
	 KiXBBvFRFn8djCAsPtk7vHCgQ1WcB95iYn1tIuJAHeIWSPJtlEB49FksAZyuhmjbgQTPg
	 u8v7NtYSLVqe1wBYdh1DtnjSMEQSCdhWCK8205kboFNw/duOqHOuxL79O5Q37q+Qbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I4nitZ5uToXpSXCLySXUyk7AGOfaNZJN63cbEpJ+S6A=;
	b=gpqqas9MkNVNRI3LaC4WT0q11XnXnKfMJHepqMEWjJF6dQ8HFwQK2yEgNpBecV79EMWM
	 1IQ4TnbIF1+0RF7iILDCFA66Zj6cOCYsxjSlWL7OzMOGGcuk4QRPnz3q8nUtMtZGnPMzx
	 2I3RaowVfiA6vvhj7QtYXmLTaecqMccWliGdOHZSVPQ2Ge6VqT4m5HmYkIpKKV4hO05ay
	 F9dbkY04VpQq1Y5R2Ome6bOtHbXdZQah4cUVwbhiR2RmYvpn6ZedqITDAl8KZzfXxeZ9O
	 kAcy5Fc2DwiX8DiTQfDWTYsFMEEVJbDsfPn+AZ7nV5RxgcibNJYYZRZnmpt/V2vUOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma4SVKtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD726606DA4C
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma4SVKtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2820A1F000DA;
	Mon, 21 Dec 2026 17:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875978;
	bh=I4nitZ5uToXpSXCLySXUyk7AGOfaNZJN63cbEpJ+S6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ma4SVKtE5U9x8sY9wo8i8KUaMQ0wn8GdjcEfUOdEilTY7JEP7aB1l0CZ27ZzLOr9g
	 B+XK5AjseB7c6wtQ14v6kO7P+WADpXQDnIlo1SNrQKuSmGyU+HuT1kk861YoEsv43Z
	 RDBUrUyvgIZp/R1Abt4p93cWCAr4lRkM8j474BIzOZL+7A0dUsbslJ9lM1PmsNWjdX
	 +azTFga2hD+kiF6vfgfNu/EXIRvNho6pAcKx1yeqZIVKd6N/GQbOrc27yxv5xBUmYY
	 Qrn07BHEOhF+Me/s3km5jJyfrTzwmAivtfGbd6vHk6Mv9ozGo1lWGxMMBoIIw0VXgs
	 yvoO5kPjlawWg==
Message-ID: <sashiko-outbox-282226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] usb: xhci: Guarantee URB giveback on Ring
 Underrun/Overrun
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-219-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-219-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:59:37 +0000

> From: Michal Pecio <michal.pecio@gmail.com>
>=20
> [ Upstream commit 535faefca4029de000a4f76b7025e683e918f413 ]
>=20
> In this case we know that the xHC has released ownership of all missed
> TDs, we only don't know which were missed and which were queued later.
>=20
> URBs are queued atomically, so we can safely give back all TDs of the
> currently executing URB. Unlike the previous policy, this does actually
> ensure that the class driver will learn about the error and won't see
> all of its URBs still in progress when all TDs are missed on xHCI 1.0.
>=20
> Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> Link: https://patch.msgid.link/20261009151624.618967-7-mathias.nyman@linu=
x.intel.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-219-sashal@kernel.org?part=3D1
