Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642165;
	b=Cvhs48U0W8ryDzQJhxkPr8GFXxsAOflydw/6nLQQg3+m4XNYESKhhUUOyOmksqkUPRqD
	 zVONi8CZxYtaWnXooKbEVHBJYXSjkbQmaRz23GVFTHVK1NEhwsU6GUz7mpRdNsF4txHaW
	 8eaqL2vQBrPGa7zCQ0uFwDhV4CxfZgWuSA8dbGYJmBFiq1AwNjpcdrLHEwF1yGe5Uyu3N
	 AAx58tE5ASlSr3veiddRRanzPvwetJ+D62bnLVZlVB64vRNGfdPLj+0fjHpro5w2YZOnS
	 qUhHkbHWaSX2mQhungAbEwCgB9ee1fIJM2f7Qrd+CABiI4N9MTJLiJmSDbcg38TU5CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mxMr+SNrFAQUm2p1cgQlx7+S7SlYL/aP6Dd16pnksMg=;
	b=ks2BEbCXwSLL0sy9z81zziLIu0EVzw1JILZL95M2/w69DyBKq4JOv65tpkPFvrAhv84T
	 k0IgICqynOl1hkMMReWHXdbaTFPj3BkFTniYSDcuiXFoZEea+wpTIo9sDnh4aGoe1BDuC
	 rB/V85J05BEevUMeDub5DBxXySynk8IJORr3MJfPFPfayJg7vsSy4Yj4kJUhZpnJv6dz0
	 By0+juN+2CceMpIE3zRgR3KPSeXpeSjLL5t1s7KCe6LgBuSGmC2HShk9u2fUk1ZO5RgAA
	 5Q9lVAchqO2oK2O5MRpJTkhoDgWTqBgj4NTWpK/8uBPs7Vl1rW29F3pqd84IJBDSs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXfQw1E7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10421606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXfQw1E7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0721F0093B;
	Mon,  7 Dec 2026 11:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642164;
	bh=mxMr+SNrFAQUm2p1cgQlx7+S7SlYL/aP6Dd16pnksMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZXfQw1E75rrnzAJYzKHZi5Wyd4lcLpL90dzZJFVh/29w70GEG9Axhy/V/xvSE7J64
	 Yno/O9Y88rIJv0Eu5wSRVHvxjW0V010xzN9yt3c+uc47JDFyq+XEOMZFrt7iC330Eo
	 cZrCIm8kRRIt9zFlEb6dMnLmurageqD1WvTnYGO6Zn3JRgslLB6aKRAu7GkP2R+uzl
	 YCIOgIqAgwkPz9JDBfUOVgj/Dy5daM1UfQdP3RaM+jaD+m/24JRPyq8cXZavV22YeP
	 uIGxmG8vJZmU0RNTug/lkqGKnI2nO92emlhq9euotAvvJUSMDFNhQr1xosi2IzoQ3k
	 RiULRLIKZb6pw==
Message-ID: <sashiko-outbox-253879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/12] usb: dwc2: fix a possible interrupt storm on
 stm32mp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-4-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-4-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:16:04 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc2: inaccurate Fixes trailer citing ef5e0eec4764
--

commit cfaf1a79db4bd48c722f1f2bfe7883b8d54c2cb3
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

> usb: dwc2: fix a possible interrupt storm on stm32mp1
>
> On stm32mp1, upon resume from low power (stop) mode, in host mode, a
> port interrupt storm may be seen before the hardware is accessible.
>
> The core is able to generate interrupts during system resume in
> platform.c when calling dwc2_resume()->__dwc2_lowlevel_hw_enable(). As
> the PHY and clocks become available, a resume IRQ can be seen with a
> Host Port Interrupt (PrtInt).
>
> The wakeup interrupt handler make the controller to exit power down mode,
> but the HCD handler returns IRQ_NONE, due to the HW accessible flag has
> been cleared in _dwc2_hcd_suspend() earlier. It ends-up with the bad_irq
> handler.
>
> So set the HCD_FLAG_HW_ACCESSIBLE flag when the resume IRQ is handled to
> exit from power down mode.
>
> Fixes: ef5e0eec4764 ("usb: dwc2: Add clock gating exiting flow by system =
resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit ef5e0eec4764 ("usb:
dwc2: Add clock gating exiting flow by system resume") only modified
_dwc2_hcd_resume() in drivers/usb/dwc2/hcd.c and already sets
HCD_FLAG_HW_ACCESSIBLE there.

In dwc2_handle_wakeup_detected_intr(), the partial power down and clock
gating wakeup exit paths were added earlier, while 50fb0c128b6e ("usb: dwc2:
Add clock gating entering flow by system suspend") began clearing
HCD_FLAG_HW_ACCESSIBLE on suspend.  Should this use:

  Fixes: b77b0d0021ec ("usb: dwc2: Add partial power down exit flow in wake=
up intr.")
  Fixes: 5d240efddc7f ("usb: dwc2: Add exit clock gating from wakeup interr=
upt")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D4
