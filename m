Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206210;
	b=GV+5eL8TBvB6ylDyhrMAGw9cYO5QmzdCWFogVtcr0EQdFbkoyffE8q/jrNuZMzpHG24Q
	 T3TOxmOIRqxm7Q/geNTYO3WLFa4Cm4F0guOeTBEaeCyCRv3b3XQu9epeBg+VQbUvy1JY7
	 9w7+Gwehyv6ieZoaSpfvi63cLLyzpP6zG6unqmueZsYTxanNDSGeV/yJtEoLr1y+uXhyq
	 Uabxtq8mwTsw5lwGuUHdPNXvahWBaueruc6Bhv7FtyobRsTHcEXXMTko4CaMqfzsZWVda
	 9iy1habkT1XfHAzHQ/mIZFi8N+5nJAFzPBTdsIrx2vurF3CkUXJUVuQDf7kx/hNMzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WuHHiSklJsuKgqsvMg/7AEFrMoN4JWwfWXtTBBxy8Nw=;
	b=pd7/eB0SSN9qcJd1bYIJMiFZEbJL7KzeDw0xC0WOb2UBsW/Y2/TbpdfPhmCOCbJ61ozF
	 VXTh/B52vtk4kuo+D7TRl1wE3gvnr1ueDQz8veYp0RmxNuvRuBcryNpUbYoSTyIgMl1z0
	 1n7zoV0exugJTGHEut4syaCSsBFJCvNUw90OWP9pjwv3BlmpYa1bnHXPdWXYx+nL+cb7b
	 L7i/UtbmsIkKwnnl328c0gU/DZh2jU1Tz+lqdgWK1dFeOUQYcsu+zSBo4eeRja0FBoJte
	 tezMBXESSyzDxp5r4b1mRhxacZgbYMzMZBsuh068YVVNXBASWQ62E1eV0hE3v3JM68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWGdyfzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC613606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 13:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWGdyfzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391981F000D9;
	Fri, 25 Dec 2026 13:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206210;
	bh=WuHHiSklJsuKgqsvMg/7AEFrMoN4JWwfWXtTBBxy8Nw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWGdyfzrfJ6FgvXrxrzr7XpN5+W101Km9ODUkgXvaSzOfZO3E2uxd3YkWAIKTnk0E
	 sCEADRlJ+v6KWjjTROL9NwGpQoGYZB0oCbqWmhUFGkgX0v70JhyBEjspIFBL/htuza
	 Hv+NfI+PSeqw8l+E0xrq2q5bPlGwgnpA6zKSlirSH5ILGPN8M4UM3c9oYqNsFOSvtd
	 aSbViOvfq2F2MvaBo2V1udIsIwOW8Yg1EL1YMfrCNeMnQeM0D8L8c9pzeMpCnvz7n6
	 zGYOF0HD7XR/Oi0x0kNEbMpn0ee6BSjXY960x0YvnI83RWIy6TvNAgsqkvLSKLfjYU
	 cviG5GldG9t7w==
Message-ID: <sashiko-outbox-288289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: aspeed_udc: cancel wake_work on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225133436.1077014-1-congnt264@gmail.com>
References: <20261225133436.1077014-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 13:43:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: aspeed_udc: commit message mismatch and unnecessary
  wake_work
--

commit e93c8dd023586bb5a9ef0cadee9d4c8a2cd512e3
Author: Cong Nguyen <congnt264@gmail.com>

usb: gadget: aspeed_udc: cancel wake_work on remove

This commit cancels udc->wake_work in ast_udc_remove() before calling
ast_udc_cleanup().

> diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc=
/aspeed_udc.c
> index cb0da726e45c7..dc55bea6ded9b 100644
> --- a/drivers/usb/gadget/udc/aspeed_udc.c
> +++ b/drivers/usb/gadget/udc/aspeed_udc.c
> @@ -1473,6 +1473,7 @@ static void ast_udc_remove(struct platform_device *=
pdev)
>  	}
> =20
>  	devm_free_irq(&pdev->dev, udc->irq, udc);
> +	cancel_work_sync(&udc->wake_work);
>  	ast_udc_cleanup(pdev);
>  }

[Severity: Low]
Can udc->wake_work actually be scheduled, or can it be removed instead?

In ast_udc_wakeup(), the only path to schedule_work(&udc->wake_work) is
gated on udc->wakeup_en, which is never set in the driver.  So
ast_udc_wakeup() always returns -EINVAL, and the post-remove
use-after-free described in the commit message cannot be triggered.

Furthermore, ast_udc_wake_work() only sets USB_REMOTE_WAKEUP_EN in
AST_UDC_FUNC_CTRL under udc->lock, which ast_udc_wakeup() already holds.
Writing AST_UDC_FUNC_CTRL directly in ast_udc_wakeup() and removing
wake_work would be simpler and avoid workqueue teardown altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225133436.1077=
014-1-congnt264@gmail.com?part=3D1
