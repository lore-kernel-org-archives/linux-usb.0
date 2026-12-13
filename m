Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159845;
	b=MJpK3XTV/muohuSaZPvN5/slKptrOXYpK/KwmxZ7lE/SNpFdFvi8PSo8RIoy14BXaeq0
	 37jalBvJI1ayV6F7qH6nSiu4QXQPz45WmT7ImW+SgMnEBEqKccoYfICqoGpf8N9hGaJrI
	 wCGQlyF84PbIneBYZTWz94EvCdE9v8tHzU2leUGfpfpJiTJB/V33dMpleghzL2jOR/H7Y
	 xKJ2hLwkZKCTbgSOmYLEkQl45vUeNDwx2gm2mgfvsMAvha1+qlhJuak2WndtLblavGnCw
	 /cUAhWQbZCdq4MB737GSKxgpepmtBu8XTU+w0nSXEfLTWtLFeGkl9caLTVOE2QZwzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GVykxrCzKxMmm37BcwtMcJTX9591bOFMamHthMLaJw=;
	b=sLRw+Odjnbsy1d6u2OgKrB9DqVM5kvAXbgcSaZmHUnCy5mPcxI+DTwTEd4Dk7z6/gIUx
	 MnGkT/ej0R6JK14pwS7ciEOxRW8L0Y/R6x5ZRbzPuMjwQ0o2Wt/TQ1Sn815KH4FKjmvAG
	 S4h6piaRsOq6BJRQ1h5GiLewIiK2NppCQGFbjtEkdFmdDEt57uyuNO7HjADLeGYH9PYKq
	 LPImb4dmKKVVvack3SloOKSGH6zUpJNgWKqlxIdL8+xbBF+oXzfee2/od+fBO6tj1glfM
	 SJkBppGKfVyAa5OQdXlKhuz7fsZSFQwSHPc+0mLO1E4ET2cyneK2pI/HyYeVDSl+aSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jboJHMEB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E4606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jboJHMEB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0541F00936;
	Sun, 13 Dec 2026 11:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159844;
	bh=2GVykxrCzKxMmm37BcwtMcJTX9591bOFMamHthMLaJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jboJHMEBB4O6RjbgbO+2LmisOP2sG5kTn/OBz3iIkUZ2PgGeQNlZZB4d8vxdXLisE
	 IQS5tPEXUgdoRFuPG47xiNg/GgyU0uOpT7DHXPxex2lhqPl/7BCRNwsnWAzQVK4YBD
	 C12epsCFxXCNsjttXg/hyHBxPpulVpxV4443CLXedTRtKDKLFjliXJPE6/q06IW+fF
	 r2SXRH8KUK1R8YmnDi/FUg65PZFy440nB8tY2boda4lodPysRYL35O3tkXRVEKJIap
	 PJDKQXl73ujIPGsqZBlk648zjuoGPxLzxnAo6dKcw8aGuBF9uz2S4l1JHJNr4W/xCJ
	 bjXMOkLyE8BaA==
Message-ID: <sashiko-outbox-266658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_ncm: reject a max_segment_size too small
 for an Ethernet header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105307.238479-1-vineet789thakran@gmail.com>
References: <20261213105307.238479-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:04:04 +0000

> ncm_opts_max_segment_size_store() only checks the upper limit of the
> value written to max_segment_size. When the function binds for the
> first time, ncm_bind() sets the MTU of the network device to
> max_segment_size - ETH_HLEN, without going through the MTU range
> checks of the network core. A max_segment_size below ETH_HLEN makes
> that subtraction negative, and the MTU wraps to a value close to
> UINT_MAX; a max_segment_size just above it gives an MTU below the
> minimum that the u_ether network device accepts.
>=20
> Reject a max_segment_size that would give an MTU below the minimum MTU
> of the network device.
>=20
> Fixes: 1900daeefd3e ("usb: gadget: ncm: Add support to update wMaxSegment=
Size via configfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105307.2384=
79-1-vineet789thakran@gmail.com?part=3D1
