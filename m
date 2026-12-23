Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996030;
	b=h5w6xe8fbKsbuBXZPpebCservjzYUggAu0oh3eFet28+dCX51fGtG/uL8HScifLpNRaO
	 lzEZu7uk5kjHW+VgZdj1HD4Ok+tu71WhuZbejiVNg9XcCtsBP8wVU7dcAf9iqBtfddnqT
	 RIvAzRHkPvK/hKG3XSkQU2diw/fuo3Uilr0Bo8wNRejHNwPQsly95KjG18s3K5uHZh4GR
	 OVrJDR0SVaxq+z7EqLJb3RttLxCTCp5cQILUwCmx+ooEw+XxjAfuy2ZiIMNe9qciAkFm6
	 KFx2VflqixUxDVGLWaWAb3YoGckZsznk1iA5sJj315lI4OLWh6ZM+NZ7vXVTkZdpU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DFdAeumlgsACol7+lzNZlr2wjfC1ONwBdzgkk39imLY=;
	b=NphAcefU1nomn0cr6mVMj/WHyO5vZ83Y7gzvcH2w8vlvVQ6RhIRcynny1NAx/KkxInH4
	 awpPcuvaX4AAl6TTVLnyqIsUtymgc3BmZwloTFdMktl6CRSelLTLfBP9F6QDBZ8h33Vx+
	 P0eOo0pqSIhgdnd41CLc2M5KYr3d/9/HWoj1NfctK3gnLLIO0mn7MtYOhCeL3MktGNblu
	 P/pJy0cSDk0Kw4ipGiUq43ZBxTpth9H/TpTAvVi2RR5ajNqPWjVo2Zb/L7EwRbk9n0RM8
	 11QfUFYqdOtO82Yu2gjuikaiR+yyo/6FPsJgFr2hhWzSfTNuPJSvItPPYPwDy4ucxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc7aY7uF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB892606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc7aY7uF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563BA1F000D9;
	Wed, 23 Dec 2026 03:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996030;
	bh=DFdAeumlgsACol7+lzNZlr2wjfC1ONwBdzgkk39imLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lc7aY7uFhSTGshZGUO5deXmaTLjtppOOmtORVuWln3Z8T5XKaKk4kYWDT8GzgJ5oc
	 IKWNYVPcFPNWS83NmXyOqYTsfQvpuEVelbuY7wF3ZQWRLoVOW6q8PKv3JxqHwN1Wc9
	 2TU3KTiJWS13tBxaL1na0cq9RdhYXw6wfuG6cp03iqhxJunuI9gYoq7Gmg4anhfHxj
	 G+zyazQ4mCjASubzutEturkF4H6i6loBB88A1sax3XA7lBa3fK016KMblKlzLlk2dc
	 T9ne04Qi7YtB8Bis1LGDZ1DGlqmUwOr1QifFCBX93VjvwfYVzUtBksFF3B1hiDHdiH
	 1pf0aSzHlwt4A==
Message-ID: <sashiko-outbox-285335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_printer: fix cdev lifetime and rebind
 use-after-free
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223030832.361-1-luob87709@gmail.com>
References: <20261223030832.361-1-luob87709@gmail.com>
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
Date: Wed, 23 Dec 2026 03:20:29 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> struct printer_dev embeds struct cdev directly and frees itself through
> an independent dev->kref dropped in printer_close() and gprinter_free().
> This breaks character device lifetime rules in two ways:
>=20
> 1. If userspace keeps /dev/g_printerN open across gadget unbind and
>    removal, closing the fd runs printer_close() before __fput() calls
>    cdev_put(). printer_close() drops the last dev->kref and frees dev
>    together with the embedded cdev, causing a slab-use-after-free in
>    cdev_put().
>=20
> 2. If the gadget is unbound and bound again while an old fd is still
>    open, printer_func_bind() calls cdev_init() on the in-use embedded
>    cdev, corrupting its kobject refcount and triggering a refcount
> [ ... ]
>=20
> Fixes: e8d5f92b8d30 ("usb: gadget: function: printer: fix use-after-free =
in __lock_acquire")
> Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function int=
erface with backward compatibility")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223030832.361-=
1-luob87709@gmail.com?part=3D1
