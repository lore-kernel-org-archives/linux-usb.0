Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997679;
	b=TAolEZswmCRpdUbbrJWn9/ZbsmNuk0ZDLFheZAl4ERRC5UUBgKGPnoUXKObATM3bu/b9
	 JqlNLI/RORDQT1wgt1yWG/E229gn3HcyUyW7eoI5coWG+vrlvWqVplDO57W8rCYViY7B3
	 ZcVnuJqZkWW2UWXTdu1qFJrnIqnI8W+5EXLzD3Fdq7sLdqMSQlphon61diLH4hDnEsUyu
	 lWpnsnXBenA5LWPtjYWbdnoYLFetRXy0ZuRmisCqNf2ybfXmxRPFJoRT+0NDUfxL7zhbM
	 wB0kIPV1/OICMthO5v5RTA9JPny1nTx7BVl5HYAlmEsogRAXZkwtu9xbwRZRCr1LWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tLO1xwvOb4eAEyAoAJO/4gAYVPVKI3Gku02nOcUmL5s=;
	b=ayMn08AVT6ddIyv+yHicupHhwh+8wpma+mZXlTxIJO64Ex3Os/Fn8ZUR3+BD+XlOHPmY
	 yMkwUz86iehSr+VsoskVjbhwmsou59b3/3rIonrGaWZ7/hJ3doKEjqgRlS2/BDt09ZC6X
	 lV5QaBevQl+4yRX9ee33ogTaj17qxPzjtd9zlLDft2PrmVcxAA9NZgLT2BQMlthM3h4Tv
	 Ae7BE0ZKICHqihpZGNofECh2mT07l4Gm4kAuCLjKbc/D9LJfk3ada8WPgA6MwbQG4ZfRg
	 1Un/rnM6XDnD6Ql7VQaxwVVmLgSEvnFayNh3gBAQM7U5x8J3E3jWgMbQ0seQ+hgY+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI7mFvKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A206A606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI7mFvKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372281F000D9;
	Wed, 23 Dec 2026 03:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997679;
	bh=tLO1xwvOb4eAEyAoAJO/4gAYVPVKI3Gku02nOcUmL5s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SI7mFvKTRiXWetTjg3GTC4oLNRAoAnoR0/YOEsdoYcKW1Seand4Jb6WkW4c2Zw65i
	 M3cWhlNJPrmB2HT6MdqiX6t2N2IpuECO0ZMsGfBzGepCn2dGm5P9K9VjUUmBnSHj+v
	 2ZjCd9ASZ7XkXqfkr6jbNHfT5a9vGKr5sGtpKSKL9LJjDHGz43pvkEGVXn//IqtnlW
	 Z0pzinT1CAp2OCScz1y9GX4Fyenw1b+feYSUa7cDJdqy9YS10U8uy5wBY3oCkwjhM8
	 AixFsTZA+KU7nCnqJj3/8bqtoy5CNRQxbFhPS9+7mr+b7yroKsoVzLlcf0+0gl4Lcf
	 xG3Oi9f77lSyw==
Message-ID: <sashiko-outbox-285397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdc-wdm: do not let a blocked write() stall
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261223033311.4106362-1-zhenwenliang@google.com>
References: <20261223033311.4106362-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 03:47:58 +0000

> A blocking write() waits for the previous command to complete while
> holding desc->wlock, and checks only WDM_IN_USE. wdm_disconnect() sets
> WDM_DISCONNECTING and wakes desc->wait, but then blocks on desc->wlock
> until the device completes the earlier command or the writer is
> signalled, so unbinding a device that stops answering hangs.
>=20
> Commit 1426bd2c9f7e ("USB: cdc-wdm: fix race between write and
> disconnect due to flag abuse") stopped clearing WDM_IN_USE on
> disconnect and made flush() stop on WDM_DISCONNECTING, but left
> write() unchanged. Do the same in write(); the writer then returns
> -ENODEV.
>=20
> Reproduced on next-20261210 with a raw_gadget CDC DMM device on
> dummy_hcd that never takes the data stage of SEND_ENCAPSULATED_COMMAND:
> a sysfs unbind during a blocked write() hung in wdm_disconnect() in 11
> of 11 runs; with this patch it completes (7 of 7). Not tested on
> hardware.
>=20
> This problem was found with AI-assisted search for siblings of recent fix=
es; I have reviewed the analysis and the patch.
>=20
> Fixes: 1426bd2c9f7e ("USB: cdc-wdm: fix race between write and disconnect=
 due to flag abuse")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223033311.4106=
362-1-zhenwenliang@google.com?part=3D1
