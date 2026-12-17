Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520433;
	b=3kaonZqL3F0w+wPvmc2g+7L+Y3x1p6t1ukb9tvbCf488zVjlemWGekO1wxUHT6G2rxxd
	 dSDtjsvcbpLqWC9ZetRizvYr67a/rS8FWaZILdgwfGOBqOekBZ/rvYQyTxDQsC1YQjWRM
	 EioiLVs3ds2lMTj6PwOV6JRYtL/F2kCawd7sU6YVza0I61So6dY98CJd7wFtg8XPkkhVY
	 iaN5n1sgJ8Db7ndj1nf4z3i+rHUyXHG+hg3Ouy2oGO3pRuCgHVJu193RrSBdohG8qGTOk
	 ZG7xK130F9jLfXB/5xxTQZAvaldUTUC6A6hfqx2mopTkjBKTuMr6N3HzwxM43yDoWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YIYv/uOnqen53AvMoU5ArR6gG5Sw9Wsf/PjP29WiJ3s=;
	b=c7UAPLlN7JbMZFGoSsbGtMaa/3DEMluzxj0J4elUS760NHvcX2ycyfGWdfaIZQDa17T5
	 O3Y7lMxvUPOF1qelLYGU19NtIi2JEsbbrohWM3Z+qSPhcfBVIqWe+dxIUNJthwkI23zhS
	 ihdByiyIKVu6sX9yiBxEjDpLxNpJaBmgMi5iG1lxr1cfQBs1+EgQ1F5fxaKejy1lT6+lh
	 BQO2OPLJ24vIRV01530M2TeOroK7mmT3GGkja9k6xdU1ByhoULhK+dgQb4A2jOLgj692C
	 AuqwZumI7br/zVDJWz/8TexpyaSIV6vnaLu9OkCLLMv5btSjqp2sRohR/Pt9G7G4foA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI07BAsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722F2606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI07BAsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04BD71F000D9;
	Thu, 17 Dec 2026 15:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520433;
	bh=YIYv/uOnqen53AvMoU5ArR6gG5Sw9Wsf/PjP29WiJ3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eI07BAsJd0v56DxPxhX/0Ef/r3pJIipc63NqqeFfWnnQ1ga38SlNGrROKAbKTNnc0
	 bzNwhcTZwyKjXdcnJMy+0NicFTOnlmb3IjV1SvPdw82vNDTpROkHAcrJDkzCDLPuvU
	 BZ2cP+sXhH1MnnW9qbY56AC4auQFcVNUnXLi/QVV78SdNazZoPBT5SSZZWPatgk+67
	 2v6J78pn5RUT7Pd+/3UkscQ1FyJIH058SVdZb1HVkpzgGlMGRhjKLNkcdg8lefZtfy
	 lWw3xcY5SnIoiMS0GUIS0IbaJebUpl0V8LcmVqP0zjmNyw8j9HUxWZA/vtCt0CdYGc
	 xVyz9uL6PI/Pw==
Message-ID: <sashiko-outbox-275530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns2: fix bulk IN scatterlist request handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217145633.3923488-1-shawnq1@163.com>
References: <20261217145633.3923488-1-shawnq1@163.com>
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
Date: Thu, 17 Dec 2026 15:13:52 +0000

> FunctionFS can queue large endpoint writes as SG-backed requests when the
> gadget advertises SG support, which the CDNS2 UDC does. For a bulk-IN req=
uest
> with multiple scatterlist entries, the driver counts an extra Link TRB for
> each entry. The request builder emits only one Link TRB, so the excess co=
unt
> makes it advance past the final SG entry and dereference a NULL pointer w=
hile
> building the transfer ring.
>=20
> Count one Link TRB per request and advance through SG entries only while
> request data remains. Limit each data TRB to the remaining request length=
 so
> the final SG entry cannot extend the transfer beyond the requested data.
>=20
> Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145633.3923=
488-1-shawnq1@163.com?part=3D1
