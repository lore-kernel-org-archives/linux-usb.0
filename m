Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183886;
	b=SsTQZujFUcjMDdqopgd97UisN5Z6OlCQ/pW3DOVmswj5MigYIKrZpGynilAIoHr0Hxsf
	 7C5b2Kh2sjvmkA7NpxyqseFoj51VT2poa8nD5MU/mkn4zrygenz1moKB4xKuYKfpBuMKK
	 4T9XcPPbIuHxO9fv9+B8EWWFccJplO43RhM1FuqJksM4d5DGiBv8ZCbzVHHEKBewghLvM
	 1v1nbg3+WJaceGO2Zs9aabpB43/5aHXAwjLX7IBYfRNt4ihKX6bx2UiZrZi+JvA2d7Gad
	 cJfnWQ3L9gldVH8n8Xf4JaC/wyQC6YI+1d/+3yx/JbnbvHQhpZ+TCFkyKgBfv7i9new==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FQLAWza9AXiezFr568mu9aqnDYzgpszGEE3mlURVASw=;
	b=cON4btqbkcvMRQJ2sa9RNTb4PG9LsjRt5wYfghujuWHsRVuhcKsxQveVrSCxGRaWebrJ
	 yRX4ynxuLbXWzm0746jkUvbYATtEtPQ5+UTsIhm5/hX4tN6E0v82dAzoiSa2hRQGs7AEy
	 ry73uENBJUg2aVlE2rd/Wg+P50RGsXoyRW9fnFFPvSICE/La/9Jh0QGfvAWtE5AkqkYkQ
	 Ra/urUUMHq7A/H9YTsX6rYdSFrRz8yhuuq4cJrTeum25gdE6tk3z2DKlDHZzQnaKOT4kJ
	 9hZpH5jpKMZXNOBfFNT6QPS4T93pdRMVBx4IUSnm1ctVhMxLAqyW3Ls02nUfstsLmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEpiTZg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877BE606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 07:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEpiTZg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DAB1F000DA;
	Fri, 25 Dec 2026 07:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183886;
	bh=FQLAWza9AXiezFr568mu9aqnDYzgpszGEE3mlURVASw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VEpiTZg05YRO2uArlf38JMw5ZqHo0FOK7c5v4QIpyiz5DHY0RMaP2c3FxV2L0Himm
	 Jhs3+68E7EB225NggB3DFVQYZGVEsqfU37GRHuppzgxs+F1YuUr6d4AVKE+G+xLg2y
	 3I/o7TxVTkl9HjAL8C8KiY78khmNlXFNzEDZMbrSYdEpdgoP4S+pk94lzp/Y1f5af6
	 cWzvlKJ7WQ8aDHEOp2fw8sNhSIJ+ynNCYAy91U+kA5ulxMcQqH9sHzC56DPwDOc14G
	 6BVML9OEgRy8gqwXvgiIkUnpkBfK8K9ft9CHNHJDL2EqKDdBDrQh339xSs6Aozk6Uf
	 v+Oq9gNjXZ+ug==
Message-ID: <sashiko-outbox-287995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: lpc32xx_udc: Disable interrupts in
 lpc32xx_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225071951.34237-1-ginger.jzllee@gmail.com>
References: <20261225071951.34237-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 07:31:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: lpc32xx_udc: sleep in atomic clk_disable_unprepare() in
  lpc32xx_stop()
--

commit 0c512a83ee8d7ef8b3cf5247a124f173a0b251a7
Author: Ginger Li <ginger.jzllee@gmail.com>

usb: gadget: lpc32xx_udc: Disable interrupts in lpc32xx_stop()

This commit switches both spin_lock(&udc->lock) calls in lpc32xx_stop()
to spin_lock_irqsave() so hard-IRQ handlers taking the same lock cannot
deadlock against it.

> diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/ud=
c/lpc32xx_udc.c
> index f692ee46f8281..d460c284504c3 100644
> --- a/drivers/usb/gadget/udc/lpc32xx_udc.c
> +++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
[ ... ]
> @@ -2929,9 +2930,9 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
>  			wait_event_interruptible(udc->ep_disable_wait_queue,
>  				(atomic_read(&udc->enabled_ep_cnt) =3D=3D 0));
> =20
> -		spin_lock(&udc->lock);
> +		spin_lock_irqsave(&udc->lock, flags);
>  		udc_clk_set(udc, 0);
> -		spin_unlock(&udc->lock);
> +		spin_unlock_irqrestore(&udc->lock, flags);

[Severity: High]
Can udc_clk_set() sleep while udc->lock is held with interrupts disabled?

udc_clk_set(udc, 0) calls clk_disable_unprepare(udc->usb_slv_clk), which
takes the sleeping prepare_lock mutex via clk_unprepare() ->
clk_prepare_lock().  Using spin_lock_irqsave() now disables local
interrupts across that mutex even on uniprocessor non-preempt builds.

When lpc32xx_stop() runs with udc->clocked set, this triggers a
sleeping-in-atomic warning and can deadlock the CPU if prepare_lock is
contended.  Consider calling clk_disable_unprepare() outside udc->lock
with interrupts enabled, or using clk_disable() under the lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225071951.3423=
7-1-ginger.jzllee@gmail.com?part=3D1
