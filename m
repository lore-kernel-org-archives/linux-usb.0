Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082235;
	b=P13FvW149iqX5ZzqsxRRiupGGbFzpOq4NQxZJnMySwsLoW4iMlE9FVzCv9aNQ9uSTzqb
	 UERzI0kEcdouViANcTZE5hTPWONrmU9sCfvGFpJ9M16Mu08e8DfkWBx8RnAOufE7mXRnE
	 tsQEBDf5vMyIXkAPojlFqsUrxU4udUtHr3mFLj1vwNyNQILOafoHLNodMKuzl3rPlbaMs
	 QByxy7zV6xvUwiWc5DZ+nNj5ea3KqVZE0gggRZfzRx+9ZXWJM8FcSWrwH1VO4NfR0bMax
	 td6tsRu1N1iZmipfsEsxCaUTpAahnxJKeo15VAMyH36xuwHFs/pDCeYLFbgmzLRfYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RgP21ZIs7Xrf+DzWPDMn9yxvmWr9f8J3ExLcPy4OO2o=;
	b=U+Gru6zyMl8diEqP9MSeeU8qXuZSVVTOjNbWoPxCa6QntmUrqK+jkiTL0UoCT1lTXBDE
	 1g68k2a5BC5tVt6R2lvRs7Wgp5eIveANqSYQ3YwySLGDy/e/pOwXvsGnZeoT5+NKlQnzM
	 Na+ccE5e+Ux39RwauygqqRAMmTytsyZbl+4UaVJYd2QhLri+k2MNKpAzoU2iiTOSzjg0E
	 Rwjex8bGwvHwwWnubuuuf2SngquHGJl7LWRNBp3brMVW0+CJzs7rQ5QE/f26rMX0rV/9H
	 872vLrktM38h/9xAwW27fIS/3u4nM+Xcb6mUEoCHSRcc790UYfrzGhymYzdbaM5EXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRz0yHib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783B4606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRz0yHib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1A21F00936;
	Sat, 12 Dec 2026 13:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082235;
	bh=RgP21ZIs7Xrf+DzWPDMn9yxvmWr9f8J3ExLcPy4OO2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nRz0yHibsP7o5BzGI20RiyCaAoKzIbLK4VBYS+0z2GIFldQpnW06SUrdrS5U9dRLO
	 XQ8QusRUtqGUzJ7nWuViUrH3/mG3N5YwZ9minJ0yGP7bm5rvrJwPTcBiONjQhbmjEO
	 NEuDrSAkdn2mBB/gtJok8zcqKTMBm8AZMram+R6rxLYYxLWox5YLEThPZ+2MFc3rjn
	 cVMtwSldIztUftLtCgLzLsw++tdAjauo9YgxR/aTHZk9SBtda8lzV3n2IUWu7tpNAb
	 MKylyI04omLW9uJzqM6NMREnymyR3GkG8V0oyaNL8ClQ500ZBEDRWbzraPr04yGjuJ
	 Kt+alQIj68dsg==
Message-ID: <sashiko-outbox-265588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: udc: renesas_usb3: free IRQ before EP0 and
 PRD cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_E871791CE3147F7820FDC18474844511B009@qq.com>
References: <tencent_E871791CE3147F7820FDC18474844511B009@qq.com>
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
Date: Sat, 12 Dec 2026 13:30:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: renesas_usb3: unchecked platform_get_irq() on
  remove
--

commit bb6ebf9605cc00253075609debcef9ef092e9bf9
Author: Lingfei Cheng <chenglingfei@foxmail.com>

usb: gadget: udc: renesas_usb3: free IRQ before EP0 and PRD cleanup

This commit frees the primary IRQ with devm_free_irq() in
renesas_usb3_remove() and the renesas_usb3_probe() error path before
freeing the DMA PRDs and the internal EP0 request.

> diff --git a/drivers/usb/gadget/udc/renesas_usb3.c b/drivers/usb/gadget/u=
dc/renesas_usb3.c
> index 22d9839ce4cca..7d8fe7b77bba7 100644
> --- a/drivers/usb/gadget/udc/renesas_usb3.c
> +++ b/drivers/usb/gadget/udc/renesas_usb3.c

[ ... ]

> @@ -2669,6 +2667,7 @@ static void renesas_usb3_remove(struct platform_dev=
ice *pdev)
>  	usb_role_switch_unregister(usb3->role_sw);
> =20
>  	usb_del_gadget_udc(&usb3->gadget);
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), usb3);
>  	reset_control_assert(usb3->usbp_rstc);
>  	renesas_usb3_dma_free_prd(usb3, &pdev->dev);

[Severity: Medium]
Can platform_get_irq(pdev, 0) return a negative errno here and pass a bogus
unsigned int IRQ number to devm_free_irq()?

For OF platform devices, platform_get_irq() parses live DT properties rather
than a cached pdev->resource entry.  On DT overlay removal,
of_overlay_remove() strips the interrupts property before triggering
renesas_usb3_remove(), causing platform_get_irq() to return -ENXIO.

Passing that negative value to devm_free_irq() fails to match the registered
devres entry, hits WARN_ON(), and leaves renesas_usb3_irq() active while the
PRDs and usb3->ep0_req are freed, re-exposing the use-after-free.  It also
calls probe-only dev_err_probe() during removal.

Caching the IRQ number from renesas_usb3_probe() in struct renesas_usb3 and
passing it to devm_free_irq() here avoids the lookup during removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E871791CE31=
47F7820FDC18474844511B009@qq.com?part=3D1
