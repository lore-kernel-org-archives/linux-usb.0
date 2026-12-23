Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043826;
	b=Jr7ypyuAH0yJb/5kjMcIMU6vtjnVBva5Od4jOPAf42Jw4cUz7RVe2T1RUX1DKwEN5swo
	 CDM1wuy+QOEFDFG01gws1FRGgU3HKid3wyrjM968wttlAcNQejD1CLRK62iLiN6kbkmzp
	 6L8bDxFUPuW8/4701XKVBpXT3rXJz3MhDlLZgYplvzvdqrE+4knC4AvnE1DLMQOoyWmkE
	 Kj4e921zbpBolGqMHWwZDzQ8ETvcc5BqH6TYzlScw1nuOb1/6t9G3N1NBTlpviIUUvf6x
	 VVgxCylhkvXgiEH5rOp36tCXFCIcGLtDjvRCYJtyISffjt+ukOimCVBSnRJqQkI+Bfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jWeFwneDq1sn4EL7x9Z9CzNvkI1d/ZCK/i7CtAWgPP0=;
	b=InmOe0jK7Jk3c7RC5dlGO2BeQ336EmfNcLUZcSkCyzRMWBLoFk9mceWDzGxiKSctkBQH
	 T8CQfS0HPMVj/brTtVhKWuKT6AYyE7gk2ygTJCw3JwLcdX2PwZzK08SS9LmnIbGCLf3+K
	 VxB/XojOvr3X0/LTApwK2xTT374ciVRqGT0fVakiT8hDVVdlpCv/ZLzw3Za50JdLaWt4o
	 czkhUF7OZExu7nNeMIPvBUt/GnXWPDzhBwqexjvHW86KNq/Mk1pgWIxnSXlFa9SUHboAJ
	 2y4BCg4TVREa+WHVFd3gobLNRlOry2RwiWX56zs62U3Ti5NaRDNpxhz2L9Y2LKHYFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtOtQNF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CC0606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 16:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtOtQNF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8752D1F000DB;
	Wed, 23 Dec 2026 16:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043825;
	bh=jWeFwneDq1sn4EL7x9Z9CzNvkI1d/ZCK/i7CtAWgPP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtOtQNF02/9AoHvoKxiZ8MWkKgxSficklxTvQ8ZbvY03oZwoEBdJFu5DQMAEO6qT7
	 v3/zJ0oPOY/HGyb6WIZj8QFDEoagFXxNumDEWqwA+KI+t5j3BsXeobDVGVwzi+kxsv
	 qyweBLlv2ZFpFdP26rRGHgBcEsUUS7perlOcnq51UdKR6lFi7bUiXAWaXfGBTPSNY6
	 lmeLMsRNxYgq/piyC0c9bMEruwOG2h2aGZDNgHLvyOkK/2gZxmpAD+Z3jx8WsU/oxU
	 A/U4my7RWyNVu8w/hpiRyy39imQdq5QAC2zqEM2nSmdZhNV3EWzcTUuvWA1SrY0zTl
	 SOy7gMtxlkJ2Q==
Message-ID: <sashiko-outbox-286415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tipd: Clear interrupts first for TPS25750
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223163111.3461329-1-bailuyao1997@gmail.com>
References: <20261223163111.3461329-1-bailuyao1997@gmail.com>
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
Date: Wed, 23 Dec 2026 16:37:05 +0000

> tps25750_interrupt() reads INT_EVENT1, reads the status registers,
> handles the plug event and only then writes the events back to
> INT_CLEAR1. An event that occurs again between the read and the clear is
> cleared without being handled: if the plug is removed right after the
> handler has registered it, no plug event is left pending and the partner
> stays registered with nothing plugged in.
>=20
> Commit be5ae730ffa6 ("usb: typec: tipd: Clear interrupts first") fixed
> this in cd321x_interrupt() and tps6598x_interrupt() but missed
> tps25750_interrupt(). Clear the interrupts right after reading them
> here too.
>=20
> This was found with a static analysis script. The hit was then checked
> by an AI code review agent, and I confirmed it by reading the code.
>=20
> Reproduced in QEMU with a test module that emulates the TPS25750
> registers on a software I2C adapter and removes the plug right after the
> handler has read the STATUS register: the partner stayed registered in 5
> of 5 rounds without this patch and was unregistered in 5 of 5 with it.
>=20
> Fixes: 7e7a3c815d22 ("USB: typec: tps6598x: Add TPS25750 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223163111.3461=
329-1-bailuyao1997@gmail.com?part=3D1
