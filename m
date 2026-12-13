Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159491;
	b=vRCDpXsmht7q4nO/oqLN9xK8Vi1uDY98/vxOnl94+petzXOYzPq6MPZlXRHUrsgU2Du6
	 XoUG8xmkiC3cs+XVv0u+LlUNORmbI6sNvmNArCnIy5dDBAgoLA57bBLbDRC9hddNKTyeO
	 Zj51Uw2bE1AHj8hZvsXIFKq8rrqFWxdYfHMzV2JrkUcz6onfiJ2BTKswascfYRQrHVp5t
	 IZe9c9tGIJq0Pv+ky/9GKYLfX0h3BbChS93T5fDm/DtGblwlNnXwR73NtqzQAfYuEf3BB
	 +uABipmIDbh/43kRH25BSa2nYtao5bqbfCagmn0xMO3NffqCnUYkQTevzaVN/PU93Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xZUlz2yU/D8oovGDx7uxSFnokhHnT6SY3kyRGmXy5S0=;
	b=wxdnNaIYL9Ajwg8M01V+lmLtrEEiLvIFpic0KvsKQQ/Er/VlztW/Zb5KgqHBiDQL6mIr
	 uH9uIGgZosm6UuG89f789hGP9V6fdGu+KbQ4p5HgVufOdZduMmIHNTH3+o3v7tyT8Rsbr
	 QxjrkphXyKCdPye1eRcZX4tvJYUTh5O2gTRXk00mPavmeuI8Wj1P266lOKFX83H6a3pck
	 1nArPFjtaEvCa1Y4vWg6PuojkLdEM0+ggvz93C4rtBCuD65dgou8oDK9fBble0GZqpmUK
	 L2ROzTEVWdDH4a2lEo80uBzl12igM9RSIcn/ZkMWph8oBzAlK0tejhvfiSqghEk3CeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIVkAzC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270DC606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIVkAzC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC5F1F01562;
	Sun, 13 Dec 2026 10:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159490;
	bh=xZUlz2yU/D8oovGDx7uxSFnokhHnT6SY3kyRGmXy5S0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EIVkAzC90p1puYp71Yo4lODnc1/NdtKWN5mv8iLdbRCRqKjnC1nLvZlrakvhT/1Y8
	 kq7aGlqAJ1eXjpcMNoOF6TXEELVLUhgwsYlfcEIhZHJwcf+wD3589gEKV56h5FLa+5
	 6i8j7X5ptIFG95qwD/XC7IvPXyI9ROrNHkf1pdh9arw27Iz+CKvXZtYv3Kf6TYsXGZ
	 yUIH3FVa2RTxlZOEBsKYFnV2hTYauENeXsPS8B9XpspPjgjUFrvyFzmIX6z2sWwz2r
	 JYL/5mt0lVK7Izpz6dL4e0dKOAtT45cVeiTs+KgM/vWc+sAK2kRPhXabgkEmA4yZ/A
	 sI0x29BNdrYgA==
Message-ID: <sashiko-outbox-266651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: typec: tipd: fix stale connect error in polling
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
 <ax0fmBcws5hfstzR@stanley.mountain>
 <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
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
Date: Sun, 13 Dec 2026 10:58:10 +0000

> If the connect callback fails, tps6598x_probe() logs the error but
> continues with interrupt setup. In polling mode, it queues tps->wq_poll
> and then jumps to err_disconnect because ret still holds the connect
> error. This leaves the work queued, so tps6598x_poll_work() can run
> after devres has freed the driver data.
>=20
>   BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
>   Read of size 8 at addr ffff888010dce8e8 by task kworker/u8:0/13
>   Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
>   Call Trace:
>    __asan_load8+0x94/0x100
>    regmap_raw_read+0xa4/0x8c0
>    tps6598x_block_read+0x12b/0x200 [tps6598x]
>    tps6598x_interrupt+0xf1/0x540 [tps6598x]
>    tps6598x_poll_work+0x4a/0xc0 [tps6598x]
>=20
> Move the ret check into the client->irq branch immediately after
> devm_request_threaded_irq(), so only IRQ registration failure takes the
> error path. Polling mode no longer inherits the connect error and probe
> can complete successfully.
>=20
> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling inter=
rupts status")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_319874A444E=
7B0FD78BCE3267E6221ADC109@qq.com?part=3D1
