Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579467;
	b=xjJZbHqm3vvJx8dGcuSvcTImntNYKddBmfiPW+kLrPqv9nxyxGOlcw3kGKqQ1upLw3Mc
	 JIRqvKwtu8cLR8Lv8WFDeZyojSQSxb40kXCF+gqVHVmkSj2Iub6OQfKlWiUR4XLXXNfCR
	 sTwZit8mN4TSoJylG3qCtUFvFn7RzkIMZ54DI7RAVJyYRkZlF+auZfdbdO4FXX6Qm6ZH5
	 J6WAC4ydf/PEJ8ea9d+YKn8lv54Z7YeZqb8gQNsyjYwTK4BoCcsUxC7qIcivAAfLt5Z0X
	 Z4vP7CJmu/29l6meuMA+FRw46XfNj9/DUiX4p5Mt1O6ja/HxJwvH+3xs1iebxlfeknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3mr37ncofuFiCXQ340tOLKtE5h7O/CdRTT9659RaDX4=;
	b=39EVEXIN8d1NAAsFuxM99abWXbEiP/xHmwyXO0JVENWyO81dR26n5jXjG/hPwWYuoWPy
	 B74BqjHFlr/15XDfyre4FvzK8vr5xwX4ySe54GI9Q92gxKa5iG/6XlPcMvnfUxjFU3thy
	 g615yMxu057ckqoOt1cepEKoElx7xly3/ljuUbBBxfXh/pp4RA1PXVG/tDvchqAk16qn7
	 B5zYmGu0w59E9buIuYEMNqCjQr+uOvuqpQHyzuSWXK/J0dAHceGxwEeYCksHLOutMH6p0
	 GOAmpMwSgl9I3ijEjj0R0IT7l7UI9n3oKlCHd+7hsasGJUSghpVE7687McZlM6tpJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxKTMbrT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58309606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxKTMbrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CC61F000D9;
	Fri, 18 Dec 2026 07:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579467;
	bh=3mr37ncofuFiCXQ340tOLKtE5h7O/CdRTT9659RaDX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HxKTMbrTINAOlarhhuzTFkdolbmg7pgG+WcYX6jPvkDiSs05TBxILuGfYMtupTkho
	 dvzMG1xolQilSNSdEHpXbiKDvyJb+r9e5E/h831Vrw38UGq4C/DaFCiOt+9Ee4cDLM
	 8m/tXNUa1NxewPtX4nVDMhDCO7K4gkcvkPmOEPzl4SPH6VLScOwQaEKMVcaph5P6jZ
	 ZReF/MeGQ0cAlFhlBgGEsTYhWDEO3A8NBtYfgPDdEwjc3ySEtTsUFOVCN2I24X8WuI
	 Xm5R+dBJIZWEevFuO8m1B/KA1i+cVSk/cz0TvcXqhN2vaizAil5TEZn+edh6JEJvSc
	 4aZB0l/HN9A3A==
Message-ID: <sashiko-outbox-276927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: cdc_ncm: ensure low-mem NTB size forces a
 short packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218072728.3477353-1-william@wkennington.com>
References: <20261218072728.3477353-1-william@wkennington.com>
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
Date: Fri, 18 Dec 2026 07:37:46 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072728.3477=
353-1-william@wkennington.com?part=3D1
