Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653786;
	b=LC1VRE0SDsUN1eFgm8qFoKr9L9RgfHOW0xf9rsaAM+JlWKcOxzFz1xKQWVStSiWptugv
	 BahbILHRJ5j2cPFMf/p4jzo6i4gquB8QGw5h55t0MeBFnh1G02rMhk7jWb4fz/XSwcb1P
	 fXpJeeQOkL/E6SSAIV8p/ZIrv3j2mDb3dp1yB7kLd2ceguxBoBwUqDSlO50pVgyTrlbcv
	 /vJXqfda/zDXrRPrb6Plb3gRDcvEJ3c1lTx4BBrzTeLzyNuQb2F9IbqWSdOzQYpUqr8yL
	 AYZSeQaTf5i7Vs39/u46gi/fFsVxyMw976+m8sQUdEuQUFlrknYmrg9DM/PTS8hSgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qIrT2LQt74om3UnpyJYM2dlpyb0N4hhMT2hA7EPcon8=;
	b=VLeCEjzqHb/mEdMcUAveoV21GCqUAUD7PFZI/2uDsRcfVBnLR9E6p8TcehrScrKK5uYd
	 5ai/3Jr5z1ChUOScvutJ2+SGiKVXDm9Q96pQYys0z3ZZ4TSXby5+WP98r50U9DXQgtpJ+
	 g4x+rmAfG7K7xuy8WMihDxSxKS2T/pVReZTCbTUZ6Rms28sJTo/NuQtDPe7JkpLODqRAb
	 /HBf2tHId4ZZU8hFMXwc+jbK4hAG4uY69B+Nv0OidACoBXOqj/u5hkwZNxYeWhV9cf5Fz
	 yArvYljZB3ymLvhh+teMTX+QISFS7qJ4OIkJzR7yqh+W/t0XNun9UH3TAympSuSsQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6gMQ7Ci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F3A606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 18:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6gMQ7Ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ADC81F000C2;
	Wed, 30 Dec 2026 18:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653786;
	bh=qIrT2LQt74om3UnpyJYM2dlpyb0N4hhMT2hA7EPcon8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F6gMQ7CiE+YNNwIl08vMTH0WPvUU0NKGfbHR8lZpzKrU3traKYPbqMnUENnasOqlA
	 MDFbFMRFJopQpG0xKHN8wJ+DjdqbmcPX8EAVqOxZp/oJkNA7IUBSBxl3P2zAPGL8+R
	 nGfiEstysqzxLijuONXCo3Ld8rTtBDmS5yr3miroj+kqhXrKDXeFit5qix0UIJfOpB
	 +XtNXr1YGMrw4nocqtGLYKBxSFgKYasjWgBB06bilmyjUI5nj0G859kO+tkcDPo057
	 e+Adi9uQ30Vbe7E7C8ypdKcDTIhM8lJ/l2SVbb5XcxyxyTuBSkVjyOK7l9N3pbEi6k
	 CUmS2L+1+K/Mg==
Message-ID: <sashiko-outbox-293162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock
 outside spinlock on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230175210.1827302-1-0xbeac@gmail.com>
References: <20261230175210.1827302-1-0xbeac@gmail.com>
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
Date: Wed, 30 Dec 2026 18:03:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: aspeed-vhub: unclocked MMIO writes in ast_vhub_remove()
  on probe rollback
--

commit 92ca7b6fda52bec42176bd6cf69e91f089712c72
Author: Yuansheng Yang <0xbeac@gmail.com>

usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on re=
move

This commit masks and acknowledges interrupts and frees the devm-managed
IRQ at the start of ast_vhub_remove(), and moves clk_disable_unprepare()
and reset_control_assert() outside vhub->lock.

> diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadg=
et/udc/aspeed-vhub/core.c
> index c8a69893b584d..46ff9857faf86 100644
> --- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
> +++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
> @@ -263,6 +263,15 @@ static void ast_vhub_remove(struct platform_device *=
pdev)
>  	if (!vhub || !vhub->regs)
>  		return;
> =20
> +	/* Mask & ack all interrupts before tearing down devices and clocks */
> +	spin_lock_irqsave(&vhub->lock, flags);
> +	writel(0, vhub->regs + AST_VHUB_IER);
> +	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
> +	spin_unlock_irqrestore(&vhub->lock, flags);

[Severity: Medium]
Can these writes to AST_VHUB_IER and AST_VHUB_ISR run while the vHub clock
is still disabled or the controller is held in reset?

In ast_vhub_probe(), vhub->regs and drvdata are set before the clock and
reset are enabled.  If devm_clk_get() returns -EPROBE_DEFER (or clock
enable or reset deassertion fails), the error path calls ast_vhub_remove()
with the controller still clock-gated or in reset.

As noted in ast_vhub_init_hw(), vHub registers become inaccessible when
the logic clock is stopped, so writing AST_VHUB_IER, AST_VHUB_ISR, and
later AST_VHUB_CTRL on probe rollback can cause an AHB/APB bus hang or
external data abort.

Handling early clock and reset failures in ast_vhub_probe() without calling
ast_vhub_remove() would avoid unclocked register writes on probe rollback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230175210.1827=
302-1-0xbeac@gmail.com?part=3D1
