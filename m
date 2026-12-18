Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592692;
	b=ECVVtTJOwOCKJShnkcyGYNUQ3NdpNK7KW7LIy1Ou1ugrqWr+wnUre30hGaHd807TTm+E
	 keJb8uyumJrVxiKwgrTzbJN27smVadj8DfWDrrCKFSwub/mbMIAC44GO1vi5yOAN7S++B
	 v9HPa1t+wIQ2m28huc2sT0e3KGTmxP92DRo9B0yILzsOyQWr2MZQo8m9rcsLkpCYnRUJe
	 LSUNSIHLR7DkOGB8VXRNYR64vxAl4H6nekyMfXvQBcHcir7igo3A40h89yd5rqHuWQD0j
	 L/jxbUQUmj9a5dZ48cQhUWb98vhEyUZb5hdfS8mvp7mCgxA0Y635nYUNbP53amfxv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=91dDWVuTU2RmlQ1UboClFC1iAi3zEm1h38c6stHJOas=;
	b=OieGy8nEtz7ANK8oNKCM/7NUVKYzY38Ag5ATOK+CKbfTxYzcwQiS/KIY2EYmkovJ9Sw0
	 IV2TSOE6rXRwFKRP7wxJdECBZ2xqmpBZENt3jXpLtuqYfC0bytAHkHrfbIR/q6wv+hiix
	 NUzV6svneGTZZ+x6Jtok/6fviSw/JGr14SWNf8IdWJ4Dz5L4M4+nJES6Orpi0AnABsZGP
	 X2/rOaA1oJDSBZ3Z9iGCrX1GBM0hfvlv8TxTnXieutuC80ksk/0x45oJE1OXNJT+q8v+9
	 XyIZ8ezq/ExnonwfYJuvG3OOuIcSdDtMWB4lBYfp8V1GzAr7cIe/9Pqsp0B+hPysCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzDAKYU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBE0606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzDAKYU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583361F000E8;
	Fri, 18 Dec 2026 11:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592692;
	bh=91dDWVuTU2RmlQ1UboClFC1iAi3zEm1h38c6stHJOas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IzDAKYU1k2reXnqLo6k2n0VCN5IMO8tY/DhoR+EF3t+vfB8wGMYMuWnr/Rx+QE4nU
	 4gcAZV1ix3hJrPPCX9BjalEf+GEHs7THcpDUK1bD9KJvBf3rqVNxXXss8GDtwqx/cD
	 51KUkoPzFzwpEQYLwlNRae5PT4TF/dzIy3hQbYcuE6Nq15w5de73+H3qT/XDk4gLw5
	 C6E5yyBJCZFTQ9VOCFJnU3AuGmayNIoH+rzxYDvYwPXfEOl8weWN/8/perG1K9Fm40
	 O2W/IDd1cHZ+SkzIsegqdR1v12Koob2oR9ZefWToDWJuIF6ep/cB3lH+pL9+1xRam1
	 ewW5A4p7owAGQ==
Message-ID: <sashiko-outbox-277426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/14] usb: dwc2: hcd: don't disable external vbus in
 system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-2-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-2-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:18:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: hcd: vbus_supply enable refcount leak until patch
  3
--

commit d7a58b6996d6f6772369f91d903183edda729984
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: hcd: don't disable external vbus in system suspend

This commit removes the dwc2_vbus_supply_exit() call from _dwc2_hcd_suspend=
()
so external vbus is not disabled during system suspend.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index 2d1ae507f0cea..e01011c172753 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -4400,10 +4400,6 @@ static int _dwc2_hcd_suspend(struct usb_hcd *hcd)
>  		goto skip_power_saving;
>  	}
> =20
> -	spin_unlock_irqrestore(&hsotg->lock, flags);
> -	dwc2_vbus_supply_exit(hsotg);
> -	spin_lock_irqsave(&hsotg->lock, flags);
> -
>  	/* Ask phy to be suspended */
>  	if (!IS_ERR_OR_NULL(hsotg->uphy)) {
>  		spin_unlock_irqrestore(&hsotg->lock, flags);

[Severity: Medium]
Does removing dwc2_vbus_supply_exit() here leak a regulator enable reference
on hsotg->vbus_supply across suspend and resume?

_dwc2_hcd_resume() still calls dwc2_vbus_supply_init() when resuming from
partial power down or hibernation, and at this commit dwc2_vbus_supply_init=
()
calls regulator_enable() directly without tracking enable state.  Each such
cycle increments regulator->enable_count without a matching disable.

Once enable_count exceeds 1, single dwc2_vbus_supply_exit() calls on port
power-off, peripheral role switch, or teardown can no longer turn off
hsotg->vbus_supply, and unbinding the driver triggers a warning in
_regulator_put().

Commit "usb: dwc2: hcd: fix possible successive vbus supply enables" later =
in
this series makes dwc2_vbus_supply_init() idempotent, so ordering it before
this patch would avoid a bisection regression and keep a standalone stable
backport self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D2
