Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536466;
	b=oTELPPO3WIvyF+5wcy2T+9tiyLQ6Zi+Fwb4E9zyIvM1s4m/odVeoYj+f0QAzdL9XDxLv
	 5E2L/bHmCC7b8A3OhwtT3IIf4v2L33s729f6+hNP6Egcr22cuQwEC2CRchYw7o+FV/Fqz
	 NTJJVcfL2UZlIIPB2KfvGF1X0u3pie69IGn/bh4xTXcH+EkF4gGfTLxSA2PaAjSO9mOx9
	 91sH/OlSmZebx29ykF8y3Zg3DGmD1PKlfw8CCxcXkdj0/mx2phzZ0Gj8KvR7EPbBixCHW
	 RCbdOztROn6T5jUS2CQeiBarwfOovWUs3t5pXGjGcPGWfI1erQ6aqInc7iz2RUrJ4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/2yUpCXqEjk9KRHi1tKUwFyP+XiEF76HAkSviqXcCKw=;
	b=JS4PkXb2SvGrb+OQDeg+pZ0eXkMWfNgXWMxp6TDSItrRGbjmjbGdKzua/lxkbqkOImDx
	 XLo5DnLAf1f0e8hkNPEh/bZxfTgX/Z0J915KuulcKeTR9Dc5m0/8JRZIE7W2idLeFjlyE
	 BQdCABRu3Pv3LO7z00Czi0s5GuXTbpWw9QvuiJRXSx3Mv23dyz+wI67e+RcgpzOWxlzI4
	 o8r7ZmjUWVeyFPXhZytXZRrU+5PN59UeqkFUh8SDbK3wiqtbPRYl1hRPUb5gSzSztY3il
	 dokQyDICx98XEqP65y09cuPjkBzVmC//Y+7T+qIVw0fKdiJgd0uyiPrJwpzTzWY1Mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDdXz4vB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138E8606A323;
	Thu, 17 Dec 2026 19:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDdXz4vB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25E61F000D9;
	Thu, 17 Dec 2026 19:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536465;
	bh=/2yUpCXqEjk9KRHi1tKUwFyP+XiEF76HAkSviqXcCKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hDdXz4vBsTUPAGHdckfzVrNjyiuKPUIoWAO4XQRfYfv/qxioV98nY426xvooARqVb
	 v4oq97Fz/FWXGbVyed7rP7MvE+hKrxZwYhfv2oX4E4usv5lCICdvOqhqzuKz0xtVWW
	 DGI7ahDW+wed6wU1apeWx0XMKOklnNyMPzTp0sSxu04uXCG05780oPefmKIAMG+WWJ
	 9V1uU9/J7wHRycVoWgqDw+6Dxq05h4HRMC9mpxqEIJl+Q69s0CaXws9GvrnsTXyijo
	 BOflgtE7oA9sRNttYVtwmHwVVHABpqT1SxwV4iBSQzk5u/RgKGo0YAcO0UN37/8P8X
	 tb2zlsVKrqpag==
Message-ID: <sashiko-outbox-276062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] MIPS: dts: ralink: mt7621: set xHCI
 imod-interval-ns to 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Herman Semenoff" <germanaizek0@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217193026.24565-3-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
 <20261217193026.24565-3-GermanAizek@yandex.ru>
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
Date: Thu, 17 Dec 2026 19:41:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mips: dts: ralink: disabling xHCI IMOD risks IRQ storms on
  MT7621
- [Low] mips: dts: ralink: hardcoding xHCI OS imod policy in mt7621.dtsi
--

commit de5cb360bc38277ed633691ce5a10ccf677a1f25
Author: Herman Semenoff <germanaizek0@gmail.com>

MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

This commit sets imod-interval-ns to 0 on the MT7621 xHCI node in
mt7621.dtsi to disable hardware interrupt moderation.

> diff --git a/arch/mips/boot/dts/ralink/mt7621.dtsi b/arch/mips/boot/dts/r=
alink/mt7621.dtsi
> index 0704eab4a80ba..c6ebdeff65719 100644
> --- a/arch/mips/boot/dts/ralink/mt7621.dtsi
> +++ b/arch/mips/boot/dts/ralink/mt7621.dtsi
> @@ -333,6 +333,8 @@ usb: usb@1e1c0000 {
> =20
>  		interrupt-parent =3D <&gic>;
>  		interrupts =3D <GIC_SHARED 22 IRQ_TYPE_LEVEL_HIGH>;
> +
> +		imod-interval-ns =3D <0>;

[Severity: Medium]
Can setting imod-interval-ns to 0 trigger interrupt storms on high-rate or
concurrent USB workloads?

xhci_set_interrupter_moderation() writes IMODI =3D 0, removing the 25 kHz
interrupt-rate cap on all MT7621 boards with no runtime override.  With a
level-triggered GIC IRQ (ip_autoclear is false), every uncoalesced
completion takes xhci->lock and adds MMIO overhead in xhci_irq().

On a USB Gigabit Ethernet adapter or queued UAS storage, this per-TRB
interrupt amplification and lock contention degrades CPU headroom on this
dual-core MIPS1004Kc SoC.  A small non-zero moderation floor or a
runtime-tunable driver policy would keep an interrupt-rate cap in place.

[Severity: Low]
Does this interrupt-moderation policy belong in the shared SoC devicetree?

xhci_mtk_probe() already accounts for MediaTek's 8x tick period by
defaulting xhci->imod_interval to 5000 ns (40 us effective), matching the
40 us default in xhci_pci_setup() and xhci_plat_probe().  The 40 us delay
is the standard Linux xHCI policy rather than an MT7621 hardware quirk.

Hardcoding imod-interval-ns =3D <0> in mt7621.dtsi bakes a single-workload
tuning choice into the Devicetree ABI for all MT7621 boards with no
runtime override in xhci.c.  Tuning moderation for synchronous BOT mass
storage belongs in the xHCI driver or a runtime interface instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217193026.2456=
5-1-GermanAizek@yandex.ru?part=3D2
