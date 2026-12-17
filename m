Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513046;
	b=cA/L0kW170l75l/RCCUpd0JIeDJ6Zx3gdkMijD9sGPB97mtG/vC5KDj14HupAbZyfnQs
	 dsxjMAwRYloTDV1aHF5W/Xiz+DXpH+x1pxnhwpa7zhodrK003tEi5L9MuSixAJf9bHELX
	 jE2wWIhsVu06H6gt7GZfS1cGmQGWbF+lLIrr2I6WfvoJw1nGyx2hxBWWHFiLeFuFfU8G/
	 WeSVyB/MumBGYrShu8/MXOC5J89mD6r8kjnPL8wxrkRpOD1BG0KOsW1oxof+UqhUjlsYw
	 eXEofJ48OlZM4JVjeAscNRlPCNqsHq2DvZ43mo+h+kTf9O+oeREcAPNTjlyO3xZ0fIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kv5QRmY64m70vGvsTXTlAvAaMJ3bISYFPL8DOoG9BKc=;
	b=euieDPJvNiYkk+KMvY3AR2r/+d6qAnvOKuysAmR4iHaFujyrhmsZntao9IFJ98ai4mEs
	 o4FPe+14iqiYUt0JVLol19o2skF8qNgKIOWVx9YH+AyJbxrL04R+J2TTQMiG+OAkMecHD
	 XgnyLv8E3BJzQwLtPpaZuDXxiW3mSQxelHKr4fwkbYrvtRORLDZ0CG+R5lrGQhGun0FDj
	 /8MJgpIqnDvXjh53yXAf2k/J/ZoIVyVvKXEGHlOl3hFeV6u7xClwg2FrmFkYXLSHHLn4Q
	 o7BbakGTVTynLT2rrwPpdDVkz5sOTAAKp59xDenS2KYh/oYcza41ZLb0YqJHC7yALVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmmxcvY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5EC606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmmxcvY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB541F00936;
	Thu, 17 Dec 2026 13:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513045;
	bh=kv5QRmY64m70vGvsTXTlAvAaMJ3bISYFPL8DOoG9BKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XmmxcvY+MZhPEtt74NHn0jR5aT5GL5+zUHLu15rM1aCZlfHiGDIxxU/UfBOn6Tc5N
	 nuBYDv5+9Vc2Du5wBxGf0d+xnPs0m59606hV9Buh/F1TclpN2SE5dpblBdKErzaAoU
	 pM0EgIRWbnmVyhSGKdzQ6O27msOBcak3ziZ1H74rdssM164LywURnbo9E4KRB4FhS8
	 dKHHcgN+uklxdHkMHxqrIpXwkjG0go06Sqe2mMOXT/zUMKSEFTVvMnCwauvMnm6OdN
	 u51w+tQBY9GmxrSlWWZ8Iv0tc/GRWgbbHJUw08xOehRvUKGBOE1h+i0PI7vY1vTehJ
	 V/jNJuLk3W5Iw==
Message-ID: <sashiko-outbox-275301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] usb: gadget: tegra-xudc: Quiesce IRQ before
 powergating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-tegra-usb-v1-2-a6a357e33dd9@nvidia.com>
References: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
 <20261217-tegra-usb-v1-2-a6a357e33dd9@nvidia.com>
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
Date: Thu, 17 Dec 2026 13:10:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: tegra-xudc: late disable_irq() in
  tegra_xudc_deactivate()
--

commit 5381055c54f6af95fef44103927e02d060f00ad4
Author: Jon Hunter <jonathanh@nvidia.com>

usb: gadget: tegra-xudc: Quiesce IRQ before powergating

This commit requests the tegra-xudc IRQ disabled and enables it during
controller activation, then disables the IRQ before powergating or
freeing buffers on probe failure and remove.

> diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc=
/tegra-xudc.c
> index 9d16cccedddd6..7506129d8763f 100644
> --- a/drivers/usb/gadget/udc/tegra-xudc.c
> +++ b/drivers/usb/gadget/udc/tegra-xudc.c

[ ... ]

> @@ -4150,6 +4153,8 @@ static int __maybe_unused tegra_xudc_deactivate(str=
uct tegra_xudc *xudc)
> =20
>  	spin_unlock_irqrestore(&xudc->lock, flags);
> =20
> +	disable_irq(xudc->irq);
> +
>  	val =3D xudc_readl(xudc, BLCG);
>  	val |=3D BLCG_COREPLL_PWRDN;
>  	xudc_writel(xudc, val, BLCG);

[Severity: Medium]
Should disable_irq() be called before acquiring xudc->lock in
tegra_xudc_deactivate()?

tegra_xudc_irq() reads and clears ST outside xudc->lock and calls
tegra_xudc_process_event_ring() without checking xudc->powergated.
An interrupt already waiting on xudc->lock will run against the
powergated and zeroed controller state while disable_irq() waits:

CPU0                                  CPU1
tegra_xudc_deactivate()               tegra_xudc_irq()
  spin_lock_irqsave(&xudc->lock)        xudc_readl(ST) / xudc_writel(ST)
  xudc->powergated =3D true               spin_lock_irqsave(&xudc->lock)
  saved_regs.ctrl =3D xudc_readl(CTRL)      (waits)
  saved_regs.portpm =3D xudc_readl(PORTPM)
  xudc_writel(0, CTRL)
  spin_unlock_irqrestore(&xudc->lock)
  disable_irq(xudc->irq)
    (waits for handler)                 tegra_xudc_process_event_ring()
                                          ...
                                          tegra_xudc_ep0_set_address()
                                            xudc_writel(val, CTRL)
                                              <-- clobbers CTRL / stale save

Handlers such as tegra_xudc_ep0_set_address() can overwrite CTRL or
PORTPM after saved_regs was captured, leaving saved_regs stale for the
next activate.  Event processing can also trigger gadget callbacks that
fail with -ESHUTDOWN or schedule plc_reset_work after clocks turn off.

Moving disable_irq(xudc->irq) before spin_lock_irqsave(&xudc->lock,
flags) drains any running handler while the controller is still active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-tegra-usb-=
v1-0-a6a357e33dd9@nvidia.com?part=3D2
