Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880518;
	b=PSZ6Qo1x73aWw+oV4WXpFfAXxY1DAgO5UWIrwTO8jHtX6C4C8+rrrmoozm4smdCYv6wO
	 R4G2JUU64HmdFhaLWy0pkL/WF4nLVWX+bZ8BjfNvvFnWJ3X+UJgqSsOLWU+wrO6OWDyS1
	 k9TFjZFUHiL5xJ1fqC6lsDBoitUthxgYnSwpfEMHyHvLuQgW8nOPmoI5KeunIulltwcK6
	 12+C8fXy861TBtvPGHInMMBEP8YbeVwCxlv25ZjYB6h37itfGhfRD/yoRbBYP06gGhaLt
	 oBNtfVHrz/s+LIR0cVneybQL1SU0aXDGpyckJlfvpSflZNjp8x2YQQFSHXGqiTcQcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zxmAaB7AMMpaovUNRXWuZWoQXQSxhFiGhlqxZmtZmeA=;
	b=rK5qv2WZegK7KXYjT0KXD8Jb6fXx5oXHJ+YAz9bsB9oQ5j/CeWvB2WSZWgK0VGHUrvGo
	 FF3LRIWm3J0Z7S7HiGHYFronG4UqNNtmfwk17TJv7+ZyW/5625KaEN0HsYYltEXvX53sT
	 AuA5PbKS7OI+jEN51HEIl7se8SovuiaTzja8GY0WcBy+aPraPwzcsMA/lFZNOY5WBZQMA
	 ElaUJkgk4ujGNhxxJatEpKtFcVJ3/1eQRItSP/jaBC/G6cJB670h31Jn5YRJwdBJ55AFM
	 yV+F12iJxHtR7jZEVOsGpeiIiTSztVuaq1LcSivczseosSzQMoV7SgGj765O3GiBosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDStaPYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7797F606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 05:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDStaPYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D541F0092B;
	Thu, 10 Dec 2026 05:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796880518;
	bh=zxmAaB7AMMpaovUNRXWuZWoQXQSxhFiGhlqxZmtZmeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nDStaPYTE6jf2Ns0mgMFyxijv5ODAWCf4ZM91g8P2opLzR5bknz6YJYIV4ZX/aadH
	 OsSW6xlbwkmD3BeItIMni6kvtGBk/fGdldeJhdrQ5S5KqkY5/1uEOgJ7JORpKllW1Y
	 28SBqNaZ9d/iBjfAOZSkwuDqg32+A44p0sfa54FOaW1/xQSqFr5ztvyUsKKTg3XtfW
	 F22oGE2JXf0PzuCbHWEh+GRkOvy4cSvrcsCJDdeVnoCPHGTnSadsc8AVu/ZVyAJivp
	 tSoaOgN24SIItssS6u+mxuultovR41/Ud2sp/G8jDds8LGTkGrSnTjA4UCE6In2xDO
	 Er4HOUVxRa6kA==
Message-ID: <sashiko-outbox-260238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210051740.598462-1-acelan@gmail.com>
References: <20261210051740.598462-1-acelan@gmail.com>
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
Date: Thu, 10 Dec 2026 05:28:37 +0000

> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>=20
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> which does cancel_work_sync(&dp->work).
>=20
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>=20
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
> [ ... ]
> so the altmode work bails out and cancel_work_sync() can complete.
>=20
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210051740.5984=
62-1-acelan@gmail.com?part=3D1
