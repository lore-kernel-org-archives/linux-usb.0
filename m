Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641559;
	b=V1OniMq7kH3seTkynhVlrEox9b3lrxn//NTs2HD6McTXIH0lgk7Ug2Y4zO2mLaS6zHK/
	 vWxMIlTIYoSCmYIWhAwvMzae5cJZ6ntClXSdNjicnvGZBSwkodCSob1PHyiuZGEWqknH4
	 2Lf5+7pMWYvzjWmzi7EWwxhr2Ou//tyehQw52CqYa4wi9uJtRpgTIVPGSoCdpEaB5fRdM
	 zvxFFuQpypmQtm5Rl56qUJkO+WUgYuw5xWvkpnH7xxoodYU+qdY6rl8G5sS1DIre9xYsM
	 +5Y6SQTN0uPynQ95AabpZ+6SrLLL5Uinf0qgiI+6kQ4xONgpdgROFOAu7L+8PLGs0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Lb1WV0socTiQAV80WTAQrDiVbAtvN1PEJpHC1Azvgvg=;
	b=Ixfnikn5wO/ezacMEsDvicswPQyKesHVI+S3t+KAdt7FgVwkYbos3S7d8Rh2MyVAT3YA
	 xzIWmU71YTUhqFt58ZKBkXDZGqULKRhdTPgq2HslD+Jk3Fe0fJflkbk56qWOBv12DdMrK
	 kvCZ3v/9pJc5EuGvjunhTCio2GGSZXKvUuyRiX4lrjDxdFP8iGDvFR6/gb70o9MR8gqm8
	 3Z8PbqaZQomFrQ0KNBqNHWQgnJLbxPe9K9Mkd4NfA6YjPhq2vOsZZrWagyWrwlQV1zvxR
	 o/Fuhv7qswxWbmpnU3h+GZhAD12IGo8RdxsD1nk0UGhnLVzTjx5x7dL3Ue2QoatRhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd3vg6Ne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA45606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd3vg6Ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D65E1F00936;
	Mon,  7 Dec 2026 11:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641559;
	bh=Lb1WV0socTiQAV80WTAQrDiVbAtvN1PEJpHC1Azvgvg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vd3vg6Nehx+MhYuP0dMeIgMY221eFQ7AGrOnz1bW3IzcUxOoofb3krckuvs6ocfSK
	 KdGkzUW1NeshyUyy60URgZfEs+SHpdWjt+ZHZXzxmEF6/RJup7RQqYtEZGBlVCHmIZ
	 c8DV4vfSNI6aryo1gz3DyLFlH7Mqu+oOmi7ZrqMrdo6AzVtusGezpL7HHEjlEImbvl
	 lRzPSVKxypjZZLceQfJCmOH8ny4+96FFbXaQDok+tyfHyZONLu4Q8iRbN+0JNRGQFp
	 saUhTFBoSfwSGq0g0fZ3M2WvNZDeaSk5I3dY/OBXk2tF4TQs5Jndf5lc9KwGsYb34E
	 h590vkLbcA6rg==
Message-ID: <sashiko-outbox-253850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/12] usb: dwc2: drd: restore overrides when no role
 is set on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-2-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-2-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:05:58 +0000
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
- [Medium] usb: dwc2: unlocked GOTGCTL RMW in dwc2_ovr_session_none() on
  resume
--

commit e295b5e8323c1c6ee777fc45d4d80edd03c7672c
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: drd: restore overrides when no role is set on resume

This commit adds dwc2_ovr_session_none() and calls it from
dwc2_drd_resume() to re-enable the GOTGCTL overrides with no valid
session when resuming with USB_ROLE_NONE and no default mode.

> diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> index 1ad8fa3f862a1..4d53d70a2de9a 100644
> --- a/drivers/usb/dwc2/drd.c
> +++ b/drivers/usb/dwc2/drd.c
> @@ -39,6 +39,15 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
>  				(hsotg->role_sw_default_mode =3D=3D USB_DR_MODE_HOST));
>  }
> =20
> +static void dwc2_ovr_session_none(struct dwc2_hsotg *hsotg)
> +{
> +	u32 gotgctl =3D dwc2_readl(hsotg, GOTGCTL);
> +
> +	dwc2_ovr_gotgctl(gotgctl);
> +	gotgctl &=3D ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> +	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> +}
> +
>  static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
>  {
>  	u32 gotgctl =3D dwc2_readl(hsotg, GOTGCTL);
> @@ -235,6 +244,8 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
>  			dwc2_ovr_avalid(hsotg, true);
>  		else if (role =3D=3D USB_ROLE_DEVICE)
>  			dwc2_ovr_bvalid(hsotg, true);
> +		else
> +			dwc2_ovr_session_none(hsotg);
> =20
>  		dwc2_force_mode(hsotg, role =3D=3D USB_ROLE_HOST);

[Severity: Medium]
Can this read-modify-write on GOTGCTL race with a DWC2 interrupt or a
concurrent role switch?

dwc2_resume() calls dwc2_drd_resume() with interrupts enabled and without
hsotg->lock, and dwc2_suspend() leaves hsotg->irq enabled.  Other GOTGCTL
read-modify-write sites (dwc2_ovr_init(), dwc2_drd_role_sw_set(),
dwc2_resume(), and dwc2_handle_otg_intr()) all serialize on hsotg->lock.

dwc2_resume()
  dwc2_drd_resume()
    dwc2_ovr_session_none()
      gotgctl =3D dwc2_readl(hsotg, GOTGCTL)
      <hardirq>
        dwc2_handle_common_intr()
          spin_lock(&hsotg->lock)
          dwc2_handle_otg_intr()
            ...
            dwc2_writel(hsotg, gotgctl, GOTGCTL)
          spin_unlock(&hsotg->lock)
      dwc2_writel(hsotg, gotgctl, GOTGCTL)  <-- clobbers interrupt update

The stale write can clobber OTG/HNP bits updated by the interrupt handler
or lose override updates against a concurrent dwc2_drd_role_sw_set(),
corrupting role or OTG state after resume.  The adjacent dwc2_ovr_avalid()
and dwc2_ovr_bvalid() calls in dwc2_drd_resume() share this missing lock.

Acquiring hsotg->lock with spin_lock_irqsave() around the override
restoration in dwc2_drd_resume() and releasing it before
dwc2_force_mode() (which can sleep in dwc2_wait_for_mode()) would match
dwc2_ovr_init() and dwc2_drd_role_sw_set().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D2
