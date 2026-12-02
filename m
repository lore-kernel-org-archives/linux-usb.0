Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207969;
	b=cKEumBCvvZbE4Ju4/1vEdrJko3dOFDaHzVRdLIE4VsoFdv/TOBlmUBoGDVtL1fFkJ7jK
	 aT90yB53GZyJBw9q2nvzUbz/3xfKGGdyM93c9ZN/K8TYZ1NF5E7BcjIGOFcLJ4wIffGgK
	 HJasK8vJIkzG79VqUEqKKD2bpWRptghbFCst0czxjBcdi2q2xv2JLVQYED0ANgy62CQkp
	 gKooUubC6VqfUkII98xY7+6Ds65yi4lfNMogy0tug9kqGJbng3FatIBc0oLSw8+IhZfHb
	 KpDYBFOvck9r/5xTBPxDdwER9LwFswTo7K3gYqphCfBDAMaD13To3RA888FJBr85XRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IM7YgoHijsbCyGvu0DQnPdsFRqZMdue12vnnwDBCFpA=;
	b=TqQo2q5Yzo93x7XGfrEp8g+2ke4FILeNoNzeHBsoJXqtmQJyONcpSi4C0MtUoqIh2US4
	 fyRyMVsVJZZMA0cgT1A2QIqmV0YAb1vJNfRcLEajdY/MzztRyYk1zd/gt366chzHfxuZh
	 2aQ75cRJfu1mq1SRRff+OGkz/Ps2+satkTcjVJRhXMpxrXg8uREkjOtQBZAEC27cDYN9U
	 cG7Y6uHoUNT71n8lq1UOeEaD9d6/whNQGxTP4tNMTJ26FmkxQ/9KOJUS7nhMEG02qh2ew
	 7WAT4WedYnzr+yJ+ycKNy++Zso1OP6deMx2hZSDEq7BowzyHEOtocoktAfzt9+mf25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oSCQ/yty";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928C5606A323
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 10:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSCQ/yty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DB71F00897;
	Wed,  2 Dec 2026 10:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207969;
	bh=IM7YgoHijsbCyGvu0DQnPdsFRqZMdue12vnnwDBCFpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSCQ/ytylqrpecAtsbh82NC0uEQodskwaoL+rAY2r2XciR3G/cufBKLSK+6zgDOXh
	 8MAQpqMH+sFX1x3Vr8QJ+A//BeKpz/yBWBJLTLhSXlubjwEH2wlNRCiRFe5OIwono1
	 lCjbbzQJe4pqyLuEEWc3CxKyDFFijB9EIkNS44juQRhilmOHF2boepO4ROt7nC6ubM
	 fn3kLVN4ikzUyibRD30D3dwNKinMAvBiN/Thy4wQcGuserLasnfZsKzl1KI3pqeaBj
	 Xay5pupf8d3YhzGboiBdOyznZvrMhgVjvd8Mvn/FYaH9WOCNJjYG5rH08LzyJWk/6j
	 u4k5nMjLqzP/g==
Message-ID: <sashiko-outbox-245485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: xhci: Work around the ASM3142 bulk UVC bug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Pecio" <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202113051.7587a314.michal.pecio@gmail.com>
References: <20261202101200.726fc9e3.michal.pecio@gmail.com>
 <20261202113051.7587a314.michal.pecio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:39:28 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> ASM3142 occasionally generates no event for a single-TRB bulk TD which
> is directly followed by a Link TRB. This affects USB3 UVC devices and
> makes them stop streaming within a few seconds with logs like:
>=20
>   Event dma 0xffe5e000 for ep 6 comp_code 1 not part of TD at ffd0cfe0 - =
ffd0cfe0
>   Event dma 0xffe5e010 for ep 6 comp_code 1 not part of TD at ffd0cfe0 - =
ffd0cfe0
>   Event dma 0xffe5e020 for ep 6 comp_code 1 not part of TD at ffd0cfe0 - =
ffd0cfe0
>   Event dma 0xffe5e030 for ep 6 comp_code 1 not part of TD at ffd0cfe0 - =
ffd0cfe0
>=20
> Only one line appears if the Link TRB toggles cycle; it seems that the
> HC fails to toggle its cycle state and stops processing queued TDs, but
> it ignores cycle of the first TRB in the segment and produces an event.
> If subsequent TRBs are stale and match the wrong cycle state, the whole
> ring is executed again - reliably triggered by keeping 2 URBs queued.
>=20
> [ ... ]
>=20
> Reported-and-tested-by: Alfie Frost <alfie@nightmail.uk>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222328
> Cc: stable@vger.kernel.org
> Signed-off-by: Michal Pecio <michal.pecio@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202113051.7587=
a314.michal.pecio@gmail.com?part=3D1
