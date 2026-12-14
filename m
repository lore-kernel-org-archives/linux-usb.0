Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274874;
	b=pqCVs3EK8POzXttsEZz054xMT2mlC0pFCsB3nTW/6Qi5cSlxewWQvWVzly60T5JW9QnN
	 tOS2+swzanA8bRuiHPb5UqCV9ob2PHX5iihJQsPVlnHzV/wFQ2ikmod9QYpvf2OJcgmax
	 kRXKAW8oC4R2LLcen4ENfC6lMEGlYI6ml6VQn/BDQ/k6q6kolAyteOE0iZlxuEU4+tOw9
	 6HpjPvm2MVCikJGXhgdhPLZlbh14/3AFqGuOp5UQ9avwWQ5rEo4u0tkNLfkyfDIOdKSoe
	 XEq1qseymJnrWQtz8p5YUEmGjlh7htj+3f9U3H5dJ2S8mxSDxF9TWmJE5BMruT1q3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OLkpUf1LZswbx0njge6jQCYFQYUeLSZ8dEjL7up4emo=;
	b=J+LIGSmjIENybP+kWc80f8D30lSzEEDx0QA2YwcZlQ9Q553IiudXR4Pvd8xc+DZoLF2A
	 5MCn/ru+grZi9hzXlSNgI1BuZEFWIdHoZH4L/FsSmiz6K37OK6UJbdLve1LTnfwzKWjo6
	 67M63p2rKkx+6NqIoqnKSet8AXT3kAxn2wf5krhys0i6tVOuw96+AKaHD9fL+ZaZU33F9
	 tV8Hr2yWBIyXaEN/fOWx1629/Eq5Yr7eWa0Rlhi+PTQk45jaPeiLLKcQgaznxxVZzm/oN
	 JvCCRnT08KeRYqy0AX5a5Ss+/uUasjU464cif5/dhOeYOqU14ANM6ivS2KQ+vPAfiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGSJOHts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D95606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 19:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGSJOHts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB77D1F00936;
	Mon, 14 Dec 2026 19:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274873;
	bh=OLkpUf1LZswbx0njge6jQCYFQYUeLSZ8dEjL7up4emo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nGSJOHtsSkJcnyONP2PAHit4+tcjch2V+grhb/c807Bg4ppG8GPEDpzTJ+Eih9KiM
	 fdHMmegoGYPgLEbiRcM/lNU7mH14x5687yBpL2LaDPmDEfyRbfihZDzHbXOZ5yKzbR
	 suFHjDwr17QCEgaqQV13vwbyIsys+Mxr6HlwY95fZwug8lGDuI+OcpXmwweekDlEJT
	 LDMX1AFFHbGNfhIgRiZTYVe5BbHVKShMSTNAYo/cyulMQxEPLZBElbEbhigaoDYIgu
	 TEGjUwxT6H3pXXKb4bzwWf5u2E086/pYzPzdXKSEX/4afU1iFHGyOCdgTy6NoG/MPq
	 ANn/BfeOqTIcw==
Message-ID: <sashiko-outbox-269319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc2: gadget: fix isochronous target frame check
 at frame number wrap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryan DiMaio" <bryan.dimaio@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214185119.58929-1-bryan.dimaio@gmail.com>
References: <20261214185119.58929-1-bryan.dimaio@gmail.com>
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
Date: Mon, 14 Dec 2026 19:01:13 +0000

> dwc2_gadget_target_frame_elapsed() decides whether an isochronous
> request's target (micro)frame has passed using hs_ep->frame_overrun,
> which dwc2_gadget_incr_frame_num() sets only on the one increment that
> wraps target_frame past DSTS_SOFFN_LIMIT. The next increment clears it
> again.
>=20
> When requests are queued ahead of the bus, target_frame wraps before
> the bus frame number does. With bInterval 1 at high speed and the bus
> at, say, 0x3ffe, the target goes 0x3fff, then 0 (frame_overrun set),
> then 1 (frame_overrun cleared). For target 1 the check becomes
> "current_frame >=3D target_frame", 0x3ffe >=3D 1, so the request is taken
> as elapsed and given back with -ENODATA although its frame is still
> ahead. The same happens to every target until the bus frame number
> wraps too.
>=20
> [ ... ]
> tested it.
>=20
> Fixes: 381fc8f82289 ("usb: dwc2: gadget: Add Incomplete ISO IN/OUT Interr=
upt handlers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryan DiMaio <bryan.dimaio@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185119.5892=
9-1-bryan.dimaio@gmail.com?part=3D1
