Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520484;
	b=nHbo/zXdQOVh1sM/M9XoqiYBl8affzO0ZxNHwsGMlw6mel0Nm+zEDUcEB5Xt28HliIlz
	 5UtO/0UTQai6BFDF/WHD2UsTp9aLzipQmURoh1GEUC/Lhpw7Cb0QDW6i8Qw6iFuTqiELj
	 WGfTYWaCssWQZcv2XS8Tq9LZrkY2dvFhr3iBUdDM2jNmoTPKzTMUC8bRcitDizQWmS9lH
	 4Grg7wUCjjQhqIn9Bq1DdEA4s9yPmeu2GJo6HayoaPn79+71Nkqeglhs5NKwhWZCzRins
	 CUTr1N9fHwfs+8hXbNOGNr8dKREx7G9dAI+8dwQA0KRyA2CiDq33/oz2TPQ0OjDHaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/W2xZFgX5Wuu3BX93UNsShH7D8OtWKz+bekUFG3vgWA=;
	b=K5jXuTNDytBM1Nmo916PVnaY+IgLgzUAhyh6PsEePNkZfAi4YvuNSKaGLViWarcK6eRP
	 Uu4bjldgdUDK9dte2Ze5stpPILQIDLHVGOaxX1culOQLoFXBBybgPGTfYIajQ88ArOI78
	 wHXbodO4RMVAL31tZrxgMzINNn9AVsrgpz0qpCMpBvqN2TgIAS5soY/oppq4Hto3tW1nN
	 U1Yb7eXdmgqisW5sQ9u4mqUmnTN4y6S1dSpVVDVEAmV9NbCPjzayLKG8AHZPm21xh7Tkr
	 CErz1hswHpaT75ZGs3HMz3Z7D3ZqVwuBnsRa0niOPo9YikuATeL0holxOVXWY5KG9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bneOAMYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493AF606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bneOAMYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2771F000D9;
	Thu, 17 Dec 2026 15:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520483;
	bh=/W2xZFgX5Wuu3BX93UNsShH7D8OtWKz+bekUFG3vgWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bneOAMYs3u+iU1q+QS28FL18AfweyJzxEaE8u1yMPa5XkEGbTWQmSKbHngHhQLO8p
	 hnH88mUBkdLNwq9htQmCYWDaIxdLW29Hq9mRPLM4+Hyr1hzlN3u+nCQj8olAvHLJqs
	 7LAQrseZuLFeEkq7V8/TqhOaF4aAeOohkALl6NT/P2wqQldgqmk1NMkScDvfuUCOl/
	 MG3LRSdOGn8Ltypy+sQOzwXRF42/Z6FX7VksVSnrs6bKXddN2k+gbZlxBX8Q/HNXZB
	 HE4ltrzxMw1XSK4de37JufKnAGI8zj4slIqJ+6rJnBBlw7xVv02ZZWESyiTLhPPBgT
	 npMeh2S4UU1iQ==
Message-ID: <sashiko-outbox-275532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: max3420_udc: do not hold spinlock across
 kthread_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217145011.3934863-1-xyangxi5@gmail.com>
References: <20261217145011.3934863-1-xyangxi5@gmail.com>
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
Date: Thu, 17 Dec 2026 15:14:43 +0000

> max3420_remove() holds spin_lock_irqsave(&udc->lock, flags) across
> kthread_stop(udc->thread_task). kthread_stop() sleeps waiting for the
> thread to exit, and max3420_thread() itself acquires udc->lock, causing
> a sleeping-in-atomic bug and a potential deadlock on driver removal:
>=20
>   BUG: sleeping function called from invalid context at
>   kernel/sched/completion.c:116
>   in_atomic(): 1, irqs_disabled(): 1, non_block: 0
>   preempt_count: 1, expected: 0
>   Call Trace:
>    __might_resched+0x13f/0x250
>    __wait_for_common+0x3f/0x200
>    kthread_stop+0x80/0x220
>    max3420_remove+0x32/0x50 [max3420_udc]
>=20
> Remove the spinlock around kthread_stop().
>=20
> Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145011.3934=
863-1-xyangxi5@gmail.com?part=3D1
