Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532869;
	b=d9G/8ofr1d91n3UnydIHecBLAVBBut6IhYubV3H2E/bAXrmcjIYMLC2GBLhDqR4Q8XV6
	 wyQw5aG6uOnjXd9nc5p+KfSc3gkLd1UO+wd8juWaEbkbpAnUQ7MREHhvAX+adCSyDW4MV
	 OLuJ/FZgm6sVPwgOPqpqeoW7IfbNedQqt1lbMFh4woRzQh93NV/aBDiKZDcMQPYtr3IBj
	 H+Gj74zHYzOIBOyt1AE43deE8zmcqGo8gNhDUSBRoyVv7GO6r5D4uGl/6e3ZW8Wog2xuz
	 kFrTd6Rd42PUbk85bDsg7s92oA07eUJIHY72KA3vMN5cQLIzwHyG9Ozl48Zx/RM25Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wncQOpHzmC8BISx1ig1LBOHi/JN4+bi72GLXftyZOVI=;
	b=yHT+Qz78ADAWsi9ZhkVyyP1ILUFa7Fswd0fv9fhK80Newv6KtvjqVoFTy/uSCtgAfeYO
	 kE2x7P/nO8VAF7T24fnYJ7TzKNc2y2go1Xc55ybRZMJjl+aBjQvTn5kOvpQmKUlXIPSIQ
	 B/W7LN1Cwyo5LVnIdcs0RLe3DUbIEbWfX6DqFRq39fJK3K/FUAqw84SI4IcTg7rMo39U1
	 kgsHTlQU5PIKHWKUZg7cc6lUTg++BCHVmccvm+wRF1DdTod2WD2zQbOmVhshRYC6qhKWT
	 ikZ4kY/WwzpG1kHHWzZp1HBBeqoVOfUEpJLfnjLZe80DJRmH1pBj9PIQY2yvfjSf1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLE2uZpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A77606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLE2uZpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D351F000D9;
	Thu, 17 Dec 2026 18:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532869;
	bh=wncQOpHzmC8BISx1ig1LBOHi/JN4+bi72GLXftyZOVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iLE2uZpZYroH0UpmiTMbH3PBzKvSP2qdfrzA9uvCSqT/Cxh1xOjZ3e00MgSMhiLrY
	 jqbiywuvKXGfNTA5dXZmMMEb0waUc1Pt+5rmCUHoRECaxv6yy9VZNJpGF+wD3T7NJU
	 cayJo5WFM28vcc4KJFnSucQe4ujpvVNplOk6YJ5a5tkrldYaRAp6/kBoV3O5hpsCCh
	 Jx3dEQZfIB73Ut1Ysi2LKgn/PJWIKi48qE4A7Qcos17yrRDDAAib6eWdFjZwUJAP1k
	 qNUUnJ94XSC0SmLn1NnDFSzQ+qoXXjvMIUo4xxT2gxVtltfLR4S/he1v63RyiaE3da
	 yabb4uYKdukWw==
Message-ID: <sashiko-outbox-275939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_hid: reuse the IN request on repeated
 set_alt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217183048.550497-1-vineet789thakran@gmail.com>
References: <20261217175938.485373-1-vineet789thakran@gmail.com>
 <20261217183048.550497-1-vineet789thakran@gmail.com>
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
Date: Thu, 17 Dec 2026 18:41:08 +0000

> hidg_set_alt() allocates a new IN request and stores it in hidg->req
> without looking at the old one. composite_setup() calls ->set_alt()
> directly for SET_INTERFACE, without ->disable() in between, so a host
> that sends SET_INTERFACE for the HID interface again while the function
> is active loses the previous request and its buffer. hidg_disable() is
> the only place that frees hidg->req.
>=20
> Freeing the old request in set_alt is not safe: a writer in
> f_hidg_write() may own it (write_pending set, between copy_from_user()
> and usb_ep_queue()), and set_alt would also clear write_pending under
> that writer, so a second writer could use the request concurrently.
>=20
> Instead, keep the request. A repeated set_alt has just disabled the
> endpoint, which completes anything queued, and the request depends only
> on the endpoint and report_length, neither of which changes while the
> function is bound. Allocate a request only when hidg->req is NULL (the
> first set_alt, or after hidg_disable()), and leave write_pending alone
> when the old request is kept.
>=20
> Fixes: 749494b6bdbb ("usb: gadget: f_hid: fix: Move IN request allocation=
 to set_alt()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217183048.5504=
97-1-vineet789thakran@gmail.com?part=3D1
