Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579585;
	b=fDpj4VmIvw9YDrQmW3gbQ+8N+3Axo6kPuSaqTmexrkJqfCGPzte6zMYTzPX2nqVBQgMo
	 ykR/U8LTn5QbWTVDdFG8DIx/e6QDVzpRTFcnxle9AZ8VnG9uIrVPEiUIeR5B9lEm/cP3g
	 oZhFr2LUC1EVz0DpteL7KQDiXW1Zr39u0kI/7rZTBn9EP29cJ6K0wNmAePwN2Co+WbFqA
	 Z0z18v+A4P0K2icGkrOo8vyRWr0B9XlsyNyffC3LjrGa6r9a3EbqYjOUU+sD7hloRcC9v
	 bICIy46e03vM68uEVsaQIETdP5M+AI4MQFwtERWU49OU9C2Nsa2vg2oG0SLTuq2qAKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=87KVCB5kF91cX4DmWa9TALH/MpaxDsmXvSrb9Bzdjd4=;
	b=tLEiOZTTRHA41/n7V9uz3HRDi8e6FLrFCM0ZvzMORqm+IthdJAmBnGhQPADGPhLAMBqR
	 p2gfAeqTj4KkMOgJCGfdfO8LEjk0Pm79fzpyCRwerA0Lq39r9tePN/upWLIjB9CYQMBWW
	 slJj4ZS/bQOh38XJt9ezZWSixRMEDGYBKilcoESyWYAqKArDuPbTihzqx7dDdqSfYOf9b
	 Cun1r06uU1/CGIhBjA/hLp55mhYzuuYzN00aamLyfATZgI0CsqYjjpBAqYPDCbImJlgA6
	 fSKH7mZJnijLeqc31s0bwoUn9EO9TZ43nIH3KxetlTd/z9WvhGUIugBFu/UV6piXYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFydo7aC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3A3606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFydo7aC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799551F000D9;
	Fri, 18 Dec 2026 07:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579585;
	bh=87KVCB5kF91cX4DmWa9TALH/MpaxDsmXvSrb9Bzdjd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFydo7aC5RJUgw480ahgbxgkJCjAOeYA752fy2tc5Z2AV5hyNdTX65WP3p+pNSo5x
	 5tFX8mITZVicmFlTy79LnmwbYn217W250o8R6oGH7pfY+GmakLWu+Pi32joXJ+pIdH
	 As/2s2RlvkA5nT0uagV/O0/wPeBcsSKD6BDNSJ6j1CqKjnYFfbu9KP0RMehe/KGTLX
	 mWnDt2wCMMOnp6CQSxRYPiWISW9aAZ8+mebEA2RJJlkd9ABR409fvRg+TT8HN0O13Q
	 hTVcw/SecGec92kk62qCdRLLty+Yveqxu7Y4PrEWmxvtN6AgTK7TAGCv3RKx+MEauF
	 Wybi5l0tDRpFA==
Message-ID: <sashiko-outbox-276933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail.com>
References: <20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail.com>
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
Date: Fri, 18 Dec 2026 07:39:45 +0000

> From: Rajan Yadav <rajanyadav0307@gmail.com>
>=20
> Unbinding musb-sunxi gives a use-after-free (v7.4-rc1, KickPi K5C):
>=20
>   BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0x2c/0x68
>   Freed by task 329: ... usb_phy_generic_unregister+0x10/0x1c
>                          sunxi_musb_remove+0x44/0x54
>   Unable to handle kernel NULL pointer dereference at virtual address 000=
0000000000010
>=20
> remove() unregisters the generic PHY before devres drops the
> devm_usb_get_phy() reference, so usb_put_phy() reads freed memory. The
> probe error path for a failed musb-hdrc registration does the same. The
> reference can't be dropped in exit() instead; see commit 498dbd9aea20
> ("usb: musb: sunxi: Fix accessing an released usb phy").
>=20
> Let devres unregister the PHY, and add that action before
> devm_usb_get_phy(), so the reference is dropped first. glue->usb_phy is
> then only used in probe(), so make it a local variable.
>=20
> Tested on v7.4-rc7 with KASAN on the K5C: 12 unbind/bind cycles, no
> report. A test-only hook forcing the devm_usb_get_phy() and musb-hdrc
> registration failures gave no report and left no generic PHY device
> behind; without this patch, the musb-hdrc failure gives the
> use-after-free.
>=20
> Fixes: 744543c599c4 ("usb: musb: sunxi: Add support for the Allwinner sun=
xi musb controller")
> Fixes: 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an released usb phy=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-musb-sunxi=
-unbind-v4-1-4c3edb431010@gmail.com?part=3D1
