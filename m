Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661884;
	b=l/o5uWTvf7WEws+Q+Yn5ggyFLCJkEjTc5ldvJaqHo+8BVwrTT9VBTj+Lmqn/eZ9KB8M/
	 jnFdDvl2691yf6xbN6rohPg6HKPNhmGRmlPbG604MPy1kQaoh2p6c7hEEfZ28SYYdsxt6
	 zbSow9MngcekTCqlGsz/KZ7vHgxKzBTjv+fYpWm81pkWuzhZHyLysDn9QE8bW39yaRysI
	 tSjMv5pvjlSsJCWuGnW/P54/S9FS1hJox1krKTF8H3c4zn6Fls/GvHTvsZZClWG785bQk
	 mEKimMqF4vUAb7J6JtPXR9nNp+s5chM8jt4ER+vwiRULbg4kIVS8GR/jrs+xXI2WdUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mud39IOQauDwaekh/4pX0MgLsIZwjNSFknRyh8icqgU=;
	b=PM6vfPecQB0Q1/Cxyaf8BtFANtjoJ8RhaTNUyZDyfeRpEaXk4PFlkVUYHI3IRoEEm8Ag
	 O/ezU/omP8k7yo7Q3DqA1iGLn2o74Lg61soalrQQKkjTPthinl4w96FzIFNG3fe46m5pi
	 Y7kEpDloULPwZeIxR+8nMkjF5ymB2nS/K4d7OaIcoJTtKsL31tuha1vibQ9gdySDwuDKt
	 MKMO1JfW7A73d3Y1ddYanpsrUxXh/4A7pxwUfnsiG1WGTtyGjRbvE+apQCiAIPlLVfomg
	 xh6aLX1Nb1iFBX0a33ib/sIfGzvNXwFWXnjSGmzM4LwnHH597HGN+eYJvImLySkFsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOTOtufQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FAD606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOTOtufQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509311F000D9;
	Sat, 19 Dec 2026 06:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661883;
	bh=mud39IOQauDwaekh/4pX0MgLsIZwjNSFknRyh8icqgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOTOtufQholesrtWHW8xO/u7dcKy8kGquef7PP8VQ7R+S9u5OdRSzzx2ilE4uQZvP
	 nuBCl23DFENyGpf4DCHfvo1g16dRY2fWMivxif+yMSS7Cs6RfHDBw7x1NEKxBa2NYT
	 AL4Qhcdaoh1BkfxPfAd2srXAHXeO6S4GIO2ViSind70S5xy2wmnt7/PWKyJoqnhwJ8
	 RAgqo1vVy/wcUaUeBI5RGmmG9huxBQKQ1AupkjWwVXPeiuzlNGSwf2MZu6ZvGsMZSN
	 98ZOJ2dg/EpOF6FCNO3FsKeeUvIS8UceX/KpkS8mp9hqgq7LNz851bdLJfaTbOJ2i1
	 XY7qyPSUFPdiw==
Message-ID: <sashiko-outbox-279107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] usb: dwc3: Add glue hooks around the core soft
 reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-11-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-11-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:31:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: missing DWC3_DCTL readback before
  dwc3_soft_reset_asserted()
--

commit c4a05b356f48bebe5bb4dcdd74a9b00cafbaa95b
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: dwc3: Add glue hooks around the core soft reset

This commit adds soft_reset_prepare, soft_reset_asserted, and
soft_reset_done callbacks to struct dwc3_glue_ops and calls them around
DCTL.CSFTRST in dwc3_core_soft_reset().

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576c..504f266f1af48 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c

[ ... ]

> @@ -381,11 +382,15 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
>  	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_HOST)
>  		return 0;
> =20
> +	dwc3_soft_reset_prepare(dwc);
> +
>  	reg =3D dwc3_readl(dwc, DWC3_DCTL);
>  	reg |=3D DWC3_DCTL_CSFTRST;
>  	reg &=3D ~DWC3_DCTL_RUN_STOP;
>  	dwc3_gadget_dctl_write_safe(dwc, reg);
> =20
> +	dwc3_soft_reset_asserted(dwc);

[Severity: Low]
Should dwc3_core_soft_reset() read back DWC3_DCTL before calling
dwc3_soft_reset_asserted()?

dwc3_gadget_dctl_write_safe() issues a posted writel() to dwc->regs, mapped
via devm_ioremap_resource().  Without a readback to flush the write, a delay
in soft_reset_asserted() can start early or a glue/PHY write can reach the
PHY before DCTL.CSFTRST hits the core, defeating the reset workaround.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D2
