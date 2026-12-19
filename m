Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684032;
	b=GKeHf6iYDezt04Xj1M+g4k2W9N0pq3GUsf9XdN023gMA97yGoV5lkpZcbde7LCapCwZR
	 jaL0QpXWNrEeo+TFKz/TpN4/va+UmOzULE5FJCpunmD0rb1440AHZfCJN/WDpi4B8nMjF
	 LWeyo9d3SyinYz9UF8Q6fcleGFzmHUUQydIpyRGtlN5qPHN7LeWL1pTDlhpKgdZvJ3j7y
	 UV0VH/+7QC8TAhUedUT8xsS6dDfoymw0Wp1wbg8wpxUoyCUytqFKlwa8zluzSYi9XNkSs
	 YfJaRwKJE7Nk2IVhhkaBcOZsjSVYK0/RikfEX5RwI1uta+2viFr9Bax0thVFG9Yf9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cmVHRws/HJ1LD+4PDXZjrpNqbmUC4E4cYnIKw9yTUFc=;
	b=tMq4XT3/LVJ7ZO3g7YhNNpnxJlbCC3LvDAW1VJ2Ux2Mnx/KOhJEYRlP/0IGS0R/C/Qn2
	 YS2NZJCFINkZ3OmDdY0Vj2Wve0eFYu4qhjAsV11jWJl0+pigbOhRZrLkEB4Tjn1Sdo5Vw
	 D+FO3TRBF5d6y9cr82VmS1I4dTdTR6rL4LDkcbs1N/6XhbkkwgWet35IJnZ7Nb+oZGJ16
	 3Mp2Eq8NTQmK90FGjGtUpWebOQPKZCXo65qbjSR4f4YT4hQ43F/JPq7ydF/RTrH5XHg0p
	 w6Cp4tjcPGTfGxnVMvIUUms7mjDP4SZVzeImEz3Ux12lZACSy9SauKXA4NYfW4mxIIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTx52tFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF21606A333
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 12:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTx52tFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE021F000D9;
	Sat, 19 Dec 2026 12:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684031;
	bh=cmVHRws/HJ1LD+4PDXZjrpNqbmUC4E4cYnIKw9yTUFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RTx52tFjhLoPOtnYaZ5DReaRO0Y3vjOltCqNEDk9G1C1M9HrG6Do004x/gPL2sDae
	 Dbk6Eor4YadnPD5q4WEAeK4gaTKkSOpLTNrGWKyP5wwQjAC2gmko1OIm2k7u9cUFTg
	 tZSowZbKLE4HF8q05DkaDOYHFWExkwUrxVESt2IUPWd8V6eRaBq+lyhk+HJG7VClNB
	 5xrrmzxAZDKPm7s9ePCop/72hOWNk+DkcJc3JfY3r7L6i4VdN8M9p8X5pzh8vKZ6Ni
	 qOkk4ZpTL9hL+bpZs+6q2qNi1L5+Mr54bfwl+uaeJmvfQ2a2JaONWmyarpPBFOI09M
	 1tVsmgZQGzj+Q==
Message-ID: <sashiko-outbox-279461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: phy: twl6030-usb: disable usb3v3 before
 releasing it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179768314819.672.16318086955629464168@mail.zgclab.edu.cn>
References: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
 <179768314819.672.16318086955629464168@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 12:40:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: phy: twl6030-usb: masking shared CHRG_CTRL IRQ breaks
  twl6030_charger
- [Low] usb: phy: twl6030-usb: vbus_show() reads linkstat without
  regulator_lock
- [Low] usb: phy: missing requested real-hardware test evidence on
  twl6030-usb v4
--

commit 0726d5140e0d138c6a3b05080b82290b51b23aa6
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

usb: phy: twl6030-usb: disable usb3v3 before releasing it

This commit serializes twl6030_usb_irq() and twl6030_usbotg_irq() with a
new regulator_lock mutex, guards regulator_enable() with !twl->asleep,
and disables usb3v3 on teardown when enabled.  It also drops the
twl->asleep =3D 0 reset in probe and masks TWL6030_CHARGER_CTRL_INT_MASK in
twl6030_usb_remove().

> diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6=
030-usb.c
> index e6b027c2c514b..d8f7c40155095 100644
> --- a/drivers/usb/phy/phy-twl6030-usb.c
> +++ b/drivers/usb/phy/phy-twl6030-usb.c

[ ... ]

> @@ -94,6 +95,7 @@ struct twl6030_usb {
>  	int			irq2;
>  	enum musb_vbus_id_status linkstat;
>  	u8			asleep;
> +	struct mutex		regulator_lock; /* serializes asleep, linkstat and usb3v3=
 */
>  	bool			vbus_enable;
>  };

[Severity: Low]
Does vbus_show() still read twl->linkstat without holding
twl->regulator_lock?

vbus_show() takes twl->lock, which is unused elsewhere, leaving a data
race with the IRQ handlers and contradicting the regulator_lock comment.
A sysfs reader can also see a transient linkstat value before a failing
musb_mailbox() resets it to MUSB_UNKNOWN.

Since vbus_show() runs in sleepable sysfs context, taking
twl->regulator_lock there would serialize linkstat reads and allow the
unused twl->lock spinlock to be dropped.

[ ... ]

> @@ -417,8 +437,14 @@ static void twl6030_usb_remove(struct platform_devic=
e *pdev)
>  		REG_INT_MSK_LINE_C);
>  	twl6030_interrupt_mask(TWL6030_USBOTG_INT_MASK,
>  			REG_INT_MSK_STS_C);
> +	twl6030_interrupt_mask(TWL6030_CHARGER_CTRL_INT_MASK,
> +			       REG_INT_MSK_LINE_C);
> +	twl6030_interrupt_mask(TWL6030_CHARGER_CTRL_INT_MASK,
> +			       REG_INT_MSK_STS_C);

[Severity: Medium]
Can masking TWL6030_CHARGER_CTRL_INT_MASK here break twl6030_charger?

In drivers/mfd/twl6030-irq.c, this bit maps to CHARGER_INTR_OFFSET and is
shared with twl6030_charger_interrupt().  twl6030_interrupt_mask() writes
the hardware mask register directly without refcounting, and
twl6030_charger never unmasks it itself.

On boards that bind both ti,twl6030-usb and a TWL6030/TWL6032 charger
(such as omap4-epson-embt2ws.dts), unbinding this driver silences
charger plug/unplug interrupts until phy-twl6030-usb is rebound.

>  	free_irq(twl->irq1, twl);
>  	free_irq(twl->irq2, twl);
> +	if (twl->asleep)
> +		regulator_disable(twl->usb3v3);
>  	regulator_put(twl->usb3v3);

[Severity: Low]
As reported by Greg Kroah-Hartman on v3 [1], this patch needs proof from
real-hardware testing before being resent, along with details of how it
was tested and verified.  Neither the commit message nor the v4
changelog includes any hardware testing or verification information.

[1] https://lore.kernel.org/r/2026121918-clutch-setback-7f9a@gregkh

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179768314819.672.16=
318086955629464168@mail.zgclab.edu.cn?part=3D1
