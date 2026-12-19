Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722983;
	b=dJAD56XHqGAFuxHODSd5MIFdM5IV1cintBbKGGapKOYcmPeDTeJ9NRW9bFfkz1ztzeCA
	 UXH5w1tai4FAz7VPVMwxKXt/MD0XO0Chuero/PwRAt+OX8vQT2qWcFA4+N/CNz6sELFt1
	 Qgww7EiCpbrqUczLk1l598xSnyuOnr+bJ6VWvdzSNrlZV+6iyxX8QOoEvCmX7eExzc+r7
	 kMuKVCzM8NDwseg75hBSGfx+nyWeCmJ1q7NqeGz2m9Co7BD5ls9fjZTgzgxnb1yoDL21X
	 2ceOd1atdZWmUY/oHkojJmGocxaqfzWYEsrPP8Y/9Rjxt/5hlPTET/KxzYtNek8DoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PqjCHV0iKMZvPmINz4HPjqdKBx7b8brz9TnAcXPCGDk=;
	b=kenfJfI3cQDj/pqbEvNrpsSks1LzGr46hu9AwFCa44a6glcZQ3MWKX6ANDTOJrXaDHwJ
	 5makHiCTFY6yuxPbm3VL+niupRCypjxLL0QGmC2ld9sMGzM4S+huRj1SFoMdcnl3vqPzr
	 1F06kGMrZh4VtZ1un/RrSjJrdUx93TjweVe28KsPrG99mmDWYaif1l+eoXa+A2AFexbEl
	 pQ3u/1C4lgaqYJ67hL3OyKS2ROPt2x5P8rCT6gFfGVOcVE3av3lRgXtP9fL8Xn8M/Qrgk
	 PvHj5lke+veTAUhZ/qxwbayLX1/Ko9OzLmrxnMm6qIJwK7g/KtpRGvJHWb/EGDCqjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIbHZ5yz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488FC606A339
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 23:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIbHZ5yz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147211F000DD;
	Sat, 19 Dec 2026 23:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722983;
	bh=PqjCHV0iKMZvPmINz4HPjqdKBx7b8brz9TnAcXPCGDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eIbHZ5yzBxe39YX7qFs50qdxsq3hYpZ2vkXRd4URr7WQkeJjMaHTvTpGbULUDwdHf
	 5bK/Z5r3fe29ue9CkHZN8Wzh7d+F2ENbY5ckenrZS/KdQlDZth/+sEpmb5eAudcrEP
	 FgIxMkZr5HgZ30PMtQ/G2omJiMcUe3aOPfdgJ5S5znpV04c5U/3nsROQRnOs+fR3DT
	 K/Blul1kfkN6h4Kvjz0jJaDg5aICsCHw9ftyUlHn+c52qrPfwfV03AYd7FgGW8R7Bu
	 FDVi2GscOOJ14gZcsg5E+ki0YVY0CAF3/n6AF6finZDfncb1qPzb+iTvRKbwAjCcZs
	 UOKWnc6Ml730w==
Message-ID: <sashiko-outbox-279936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: usb: cdc_ncm: ensure low-mem NTB size
 forces a short packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219232005.94467-1-william@wkennington.com>
References: <20261219232005.94467-1-william@wkennington.com>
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
Date: Sat, 19 Dec 2026 23:29:42 +0000

> cdc_ncm_update_rxtx_max() increments ctx->tx_max by one byte whenever it =
is
> smaller than dwNtbOutMaxSize and divisible by the bulk OUT maxpacket size,
> so cdc_ncm_fill_tx_frame() always has room to append a trailing zero byte
> and end shorter NTBs with a short USB packet.
>=20
> The low-memory fallback in cdc_ncm_fill_tx_frame() skips that adjustment
> and sets ctx->tx_curr_size directly to USB_CDC_NCM_NTB_MIN_OUT_SIZE (2048
> bytes), or skb->len when larger. When a fallback NTB fills to an exact
> multiple of dev->maxpacket equal to ctx->tx_curr_size (for example 2048
> bytes on a high-speed link with a 16384-byte dwNtbOutMaxSize),
> skb_out->len < ctx->tx_curr_size is false and no pad byte is appended.
> Because cdc_ncm_info sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP,
> usbnet_start_xmit() neither appends a pad byte nor sets URB_ZERO_PACKET.
>=20
> The gadget keeps the bulk OUT transfer open and merges the start of the
> [ ... ]
> updates ctx->tx_max without netif_tx_lock_bh() when shrinking, so the cla=
mp
> and short-packet check observe a consistent bound.
>=20
> Fixes: e1069bbfcf3b ("net: cdc_ncm: Reduce memory use when kernel memory =
low")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219232005.9446=
7-1-william@wkennington.com?part=3D1
