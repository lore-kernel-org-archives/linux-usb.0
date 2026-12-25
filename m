Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209336;
	b=ZihT4h8gI62HJ+nPmstdhXZJy22+3mexYnV05MzesZT+msV7TADHP7O9WyZ1OtajLCVN
	 iRi7J5TQ7I3/b9mnmnTnYa25Jc2MI1hNhJbcchTwM+jBGGtisOLvLeXYYb9+nMmv6Vx3q
	 xmZN6C7hQvkYH8JSimvM+evzc2EfhohCajeBkYqEafAC0QK+bt/GWOcwebaMZK8zvAF9z
	 p93192Z78Axrv3h7E747gAw295EPQyMm895kxbxWGK8N9cJNvy5OFMHIXXCAsRJbjvdrs
	 fKXX+xs2V/AcnZ/gp9No553pZWlPDCASCZHbxHuV2fdOLA7BMwdU5QsKOQHx4i49FkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fdhUv/00qaSx12AJLdn18+qUs5aoJNeOU1kixi+3HNE=;
	b=a3qTcDVCaLDc4sq/cwFiPyWB2oH9vesLypsSwcoAthX5w0LCK5cJvQILxoNZ1q4slCAB
	 FGMUZVi+cbYnxctO4lyz8CcWf6bVzbx49nLp8f9+0PsAFGjwuLydIfBWvE1n9rv64AX7p
	 FvUjB7B9CgeTMiKI6kDTT2rBaC1ApR1FSPKbg6Wy0eWBXaWPhBVtvq/ZgwyERat8dF7Wj
	 SDMNsnKnLdJB8gh7twpVTYjGuINUdin34byYEPHtnFb4/pk9U5t746DNJVc0Z2fe5lwCl
	 MihThyQNuwnWDpYJas6948qQNTJQbgJJbFbu3b7ol7UouQxQsk1V/PF02mZtcGk/kpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtvfmO+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80880606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtvfmO+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3C31F000D9;
	Fri, 25 Dec 2026 14:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209336;
	bh=fdhUv/00qaSx12AJLdn18+qUs5aoJNeOU1kixi+3HNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HtvfmO+v0+6AU11oyq6iKDRcDUAZQb13fS7Y/NVEd+bVp/vZmxm5jTRdLKNoRDYhi
	 uWTxxvALmlVP9ZMBZC7PfF68OGKTG+5b/tXg6oDixB2qtgshqwNyFOOdQtASYlC1fM
	 EFySbotpcIZns549qC77k9srUPOPkJRIc6lzfnE4U9RigQJYaY3CUPpxC3fsT+IB9f
	 7Glq81VThQ+gn97TNLw37goCJAntDUbEGFk3B0AaVlZcCqd8T0LqOVumOO/vU5wzVb
	 FH37abn+eRhCVP8RJQkAnd0+LEh81x0a1au7skAw7AHLVZBuPCSZm/+RlNIzeDEmOS
	 dAC723yzNXI1Q==
Message-ID: <sashiko-outbox-288320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: snps_udc_plat: fix extcon, work, and IRQ
 lifecycle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225142402.1193905-1-congnt264@gmail.com>
References: <20261225142402.1193905-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 14:35:35 +0000

> udc_plat_probe() registers the extcon notifier before initializing
> udc->drd_work, leaving usbd_connect_notify() able to schedule an
> uninitialized work item. On probe failure and in udc_plat_remove(),
> drd_work is never cancelled and devm-managed udc->irq is not freed
> before freeing DMA pools and powering off the PHY. In addition,
> udc_plat_remove() unregisters the extcon notifier only after teardown.
>=20
> Initialize drd_work before registering the extcon notifier, unregister
> the notifier and cancel drd_work before teardown, and free udc->irq
> before freeing DMA pools and powering off the PHY.
>=20
> Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225142402.1193=
905-1-congnt264@gmail.com?part=3D1
