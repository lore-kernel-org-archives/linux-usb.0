Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884355;
	b=cqRNiQz+A3BHE5xQWz+DdBhdrlVTK4D7CVg9dTjODVa8/ZbO0NUm/TyWINGnDzPuyzW5
	 FXk+BeAulFta/rLJo6uijgk7K0fBC+mDG042rmmPigO7N0aOlyGwbFiBJzHAAmbsihJ7d
	 JjeQqSTLnvuhcmuvxO8oQIwUxhO5+ebt2TsbGEUmCi0DiVDYFlEGEM+FG5ZUK0IlQWaAe
	 4wlUl49gLR8ETgRfTSuw9wr8QlD6BeAe4NY5u64OMhSh/1zFDgp/zFd9Ikb2dPYmCUuu6
	 EuHCNxX/PG6JC3C9TIxSkzD5Ht/FTMJsIphSQz4wlx40kECflzrtRVSpfqGgGk5FjCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3HAcLzkAF8ypD0LeWViCCwxXo5Tq7SJpdG3JSD0hNlg=;
	b=42ihTIOphcnNRWDzraVSwC0RZFBO1SycMXt4x2Beo2xzPkneVNxmcZUJkUTFxC1ALjVJ
	 PrK0tCNeq3m+WE9y4qmKELvQ29GAS4paoBCcPokA8+4QVYp4BVJwrgx7f15amhToQXpab
	 RbNgHg4CkIncLjCGVz7SHaDkEB8fK+8GwOJpY6ukB4IFIl9ZdOfFBlr3NO8W1W7AMgHEB
	 NAjHts9jpnARqGO21uSSNC0Bh2MzziTtf+y8gOufDdNGf5ekOi18kaiE/haS0bBDepFaJ
	 nxPh7uqQB2/HdNPEn336q29yyF9df1x+MF7kYND+5SUQPesMsODqYFQCnjAPLIYnN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utqn4Hen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFEC606A334
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 20:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utqn4Hen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874331F000E7;
	Mon, 21 Dec 2026 20:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884355;
	bh=3HAcLzkAF8ypD0LeWViCCwxXo5Tq7SJpdG3JSD0hNlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Utqn4Hengcp8tuLM4Nu+ANfJBmD8GPRKMz6gy8FhS//f/YFLeA7X74pAPyKYp6IXf
	 ND2jAbzOE/9FsWlFGen3mhNC+5vzZM3IwNIVHDHf6fHaK+/scLNVXJ+K5AKh+woPV+
	 LV8CR5r7C66HlaR0zCiONjPABCW6kN8xXIUiLBal2OJWE/QfewwP4W1wyRvUdOGs7O
	 sPF/T6Vg0NVdemFKQfcfQbRsJzymv1wsaihQnAwCbmcR0Cm+OvCgiZayWXUoB8PmBx
	 j9Oco4AqfGG9UMK5vA0jihcUHJkZAlMXK0kLg4w4rsMoKTPIGXVvN3JQAjFs7QuR/G
	 82Eeod4i7uNTQ==
Message-ID: <sashiko-outbox-283224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: max3420_udc: do not hold udc->lock across
 kthread_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179787986387.243262.892579999336965583@whu.edu.cn>
References: <179787986387.243262.892579999336965583@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 20:19:15 +0000

> max3420_remove() acquires udc->lock with spin_lock_irqsave() and calls
> kthread_stop(udc->thread_task) while holding that spinlock.  Calling
> kthread_stop() in atomic context is invalid because it sleeps waiting for
> the kthread to exit, and it deadlocks whenever max3420_thread() attempts
> to acquire udc->lock (in max3420_start(), spi_max3420_rwkup(), or when
> re-enabling IRQs).
>=20
> Remove the spin_lock_irqsave(&udc->lock, flags) and
> spin_unlock_irqrestore(&udc->lock, flags) around kthread_stop().
> usb_del_gadget_udc() has already unregistered the gadget before
> kthread_stop() is called, and udc->thread_task is set once during probe
> and never modified afterward.
>=20
> Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179787986387.243262=
.892579999336965583@whu.edu.cn?part=3D1
