Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997836;
	b=ZOU+Xbh7ATx80NkJjHFlx+wFcE5THzGHKJqnu8VlcwU/N+OSnszgeOZ7V1L4SEwrP8Tl
	 iyR7aAL/OkYxb6qzl8sYH6HakWUb+YZYST8HqQvZHlVmroVhdD7vmCbETdKmWDLwKT0dx
	 SlyVlSR1cIvVIK5fMPgiVq/PswZOkE6IaDPQXRLO5CE4JqF1WLDuO2Xr7v1aA0MbuhPz4
	 7/EDVwQEg+5fG8S/TtBGfN3F4ZE6GEAxQW4X42WXk3MYR6ITbGlI8FWM144tgQ6nKQnbA
	 uDNXJ2U4GMHvOov1RWoHIS4sX4E2rNZymFu3GK8wNntVJRSWtgqmOJdsc2hbGh1GiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WmZ8JztwHA1vmNQV8StgauKvHOuRL5kZftrIV1Entn0=;
	b=EcjeqQTtanQfdYr9JPhQFCRTLEenqVgTsRpb/ylO++UO17eJ4KifI4j98lAbu7XTzLCt
	 tXPPVivhFvN7+SV0PTVNEsOIXgZ7NI+n5OWMLitz0q8ZSJ5moX2OVOEXDY9/8/bUiCCN9
	 ZWPDKqEMp43FOVgiLM0iiS9nK8EFb2r181gwr6uwmR4XBJ0aTTGLTe5C6oKdh7Kn9EMS2
	 hU+iDHkw8oCvnKJDBa9LscgTh4mo8wM4R6/4BkQTJ61xFfepT+e7lLujxEUHiyhd2bQRp
	 yxKC7UsfbX9l+J6lNLB62wn+MxvJcTgwAmhqz7Nlhmp+iXRZyxHE2sFAKB+N9E6HIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGD4jVx3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59432606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGD4jVx3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D421F000D9;
	Wed, 23 Dec 2026 03:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997836;
	bh=WmZ8JztwHA1vmNQV8StgauKvHOuRL5kZftrIV1Entn0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FGD4jVx3o1ScchvW+LXxabJ2joQxCSrBarbBnlq/ieeWzf4Krb2F/OBwKmfSawUDP
	 cP0OFWrlj0pm6AZSp+iclcsPoqkCBv6DseKSsplJ5krU4C05NSL3eHB2+0f+ktbvc/
	 mPG3gdXin5yD0QOx/BPn4ZWiPrfZj5/s1vZtyyVEDA9S782nIQIdDwOUAF19kI468p
	 GyQGomdL895fNOri1w2+68wtM3izHW9aAzsJfxtUfdvI05Gi+HvljQUAkHJPespViG
	 mnqcFiXhAPhEPygesVgkhTbjBVHGrpigGItOEOxsvOLOuv60k7NJzcqVxMYED2CVhZ
	 D5EUjc5KhOmYg==
Message-ID: <sashiko-outbox-285402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: fix NULL deref on bind without
 full-speed descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261223033316.4106703-1-zhenwenliang@google.com>
References: <20261223033316.4106703-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 03:50:35 +0000

> The FunctionFS descriptor format allows a function with high-speed and
> SuperSpeed descriptors but no full-speed ones. At bind time the
> high-speed pass allocates the endpoints, and the SuperSpeed pass then
> copies the endpoint address from ffs_ep->descs[0], the missing
> full-speed descriptor, so __ffs_func_bind_do_descs() dereferences NULL.
>=20
> Take the address from the first descriptor that exists, as
> __ffs_func_bind_do_nums() already does.
>=20
> Reproduced on next-20261210 with dummy_hcd: binding a configfs gadget
> whose FunctionFS function has one bulk endpoint described for high and
> super speed only oopses (3 of 3 runs); with this patch the gadget binds
> and enumerates at high speed (2 of 2).
>=20
> This problem was found with AI-assisted search for siblings of recent fix=
es; I have reviewed the analysis and the patch.
>=20
> Fixes: 8d4e897bd015 ("usb: gadget: f_fs: Add support for SuperSpeed Mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223033316.4106=
703-1-zhenwenliang@google.com?part=3D1
