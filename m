Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612559;
	b=xOK59zUEBtw2Q/ajnIreHBWDMAcZeORsCRrF6rVF+vcqgGdA7n+5eMImi1b33MuYTeIR
	 tG4QhOjrd7CRJX3j72mC9kCapobrKYon4FW4WPq4V6tJYtpp44h5X6WnO5q35F1AbtfNe
	 TSo0CXOsvMNuS7JwwFN33x+Xh2Jt+NKlv5oWC/763hCiOWYHa8yBoxjCGpZoD9zKLksI1
	 iIL0/kQv5b3jM1/t/HILF8U32JXhFhnUwhfqUiWKC5EayE4Y0Zm667QkNkpLwhbKstiXy
	 2xTXEwwpXG85TVFMCXf39u9YvpVZPJNXUvlnWy/VmSJ2UdUFbJBlYOPDGxbNHid7Jqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7H5n84Y82uoAiYQG+iO9sNOkF176mlNW2QkOVEBctq0=;
	b=Neecuk91jAbGuPPkG9VYG3etL5n2Hy8Jfn5yvkDRdBiI7JE3/KvjMpd8a8UJ9G+ohzbi
	 pN4dblzelBQuM/1T4NQd3bU7Cc7gj91ycKENCtSyLbr00bETMtCsFJ0MtxB9KJfMQJFl7
	 AP8Thh9vOo2f4qEDfRDLtdcPCI4j5mQSkmUbRrroXI7XePf4n0tbF9FCkVCkglHxnBVz4
	 H/N+lHZ4kRRQnf3bQdqZaZh1Kq1mEXAFNC82jw9D0nMOT2NwWwPndPibFHpsfPSMnOqvr
	 wSKcUz7WJWA2H/vJAcx9U7/ciG3Ee/rGVdYHdz0ywRUP7m7KlEa91iCOhpvc8rDQCCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsMg2C3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D53606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsMg2C3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DECD1F000D9;
	Wed, 30 Dec 2026 06:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612559;
	bh=7H5n84Y82uoAiYQG+iO9sNOkF176mlNW2QkOVEBctq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TsMg2C3cSWVANF/+jbQ83gESZeY3NTJBF1euOFP9AaxaJ3/SmW1PQes26eoyyqy3C
	 MZGgbdGsz3nBEhGG4gzXPRLt3c8JjFGh3CD2q4raJxxZGNvm7Nbbm/V7AWZatJImS2
	 9g1bArelVvPmWyA/wpJXzEtheEb4iRXPrb3PPKOfsw/EQhRwbOd3EbjN0wosuDxaKw
	 PRkecz2GB/IlVfTn8rSu1XR37NV66IV/u07XYyJVXSPhTiCquvJY7Hn5LlPx4W6qal
	 HopfX7EVGUwVuVmWvVDJfqm+FpcRdaAlRlu7Bh06FtfUveWgfEI7MB7GKcjYlHgIlV
	 E4tzskrvHlC2A==
Message-ID: <sashiko-outbox-292367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_midi: build the interface string
 table on the stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizon S Arakka" <asjizon@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230062829.46062-1-asjizon@gmail.com>
References: <20261222074619.175142-1-asjizon@gmail.com>
 <20261230062829.46062-1-asjizon@gmail.com>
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
Date: Wed, 30 Dec 2026 06:35:58 +0000

> f_midi_bind() stores the per-instance configfs interface_string into the
> file-global midi_string_defs[] table and passes that table to
> usb_gstrings_attach(), which copies the string pointer into the gadget's
> cdev->gstrings. The pointer is left in the global table after the instance
> is gone, and the global table is shared by every f_midi function.
>=20
> Two problems follow.
>=20
> 1. Stale pointer. When a MIDI function with an interface_string is removed
>    (or the string is changed) and another MIDI function without one binds
>    later, the second function gets the stale pointer to the freed string.
>    The host reads it with the interface string descriptor:
>=20
>      BUG: KASAN: slab-use-after-free in strlen+0xa0/0xa4
>      Read of size 1 at addr ffff000001921e80 by task swapper/1/0
> [ ... ]
> patch each function always shows its own string and KASAN stays quiet.
>=20
> Fixes: 1c93738177d3 ("usb: gadget: f_midi: allow customizing the USB MIDI=
 interface string through configfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jizon S Arakka <asjizon@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230062829.4606=
2-1-asjizon@gmail.com?part=3D1
