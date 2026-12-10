Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890457;
	b=uD6IZWGsopXEnE9bFxl0lacOiuF4hobjB6gKupH+gaH4eSBy49hJ7XsaJ1JVf7Mn4D1i
	 A1Pd9vrfVYNejL11myp2gXdGvbdWS9a8BInhenYDthiZFR1rjg5slveC6rx2FFR0Og09r
	 ZvSFZ2G3IUoeJjzQGTVfQrUAvD1fIFrqxlOSlIjIC+zvhkg6/ospt9jUqpj5Rku4yCTDt
	 GVG8S2mLnfyb46uQCbMZP/9Dgd20gIiIvM2o6KhpU3obWvrri81HkZgHaL9WfEx3yQAPF
	 B1i5WfL96K+PYLN/qAQlepMkfELGb9l7UxNYGYuBqfye9QO8ikjet2jZPEm1U1iz7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PfMsBW4cQIprJfM5QMExMsUYCPj9/D4G8IXYcQWR35k=;
	b=PI/l0v7m0IG2vZTYdVMG4rIz5oQX1fDdLeORwWN0Fld4SEOp9JLY9jnZdIEvBilfTEHB
	 +6+o+HKZkodk57HVQ5mKHtKlkW8V3JhalPt5SGmCVpWzAuOw9JB8jOlFLQTgxJzXE24Pf
	 KWdFcimkfbBBQRClixyNbk7//qYqX5LN5czjKB1bY2mTPdYkk5HfNEYgPs7QiJK0Lf8WT
	 +PGAUnUvW1xu6Lcc/DnRo7oZgjtLjyGGdShu1A08LowznQZtQ/vToiyx+b7tAiOW/R4h0
	 SUlqUri27du9FbO8GS7f3EYcGO+EsUHLOfJgq/OfoBHXPew00dPcPhiDplzfJY5DsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TifVkC1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7E1606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TifVkC1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3CB81F0092B;
	Thu, 10 Dec 2026 08:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890457;
	bh=PfMsBW4cQIprJfM5QMExMsUYCPj9/D4G8IXYcQWR35k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TifVkC1MCmoYkfwD02Ip8nOWovUEYmZ8LNKm1mRb2G/bQWYQSs0wL52KaazneUxpZ
	 m7epHxj1eFBrYBjYf+BPc6ziMPcjYETr4U2v7gEi5ZnjkcjWdYmfJT3u0V+DsgqPIs
	 U1sryUAYIIIVTSmQML4Q0RH/WzFfwuAiI+zNFDlvuxCulwtYRZkW5VTfFU7Ox80guR
	 1CdxXAW5rWMode0CCuoNcgKLPAyq+a2uxFZWVuKdoHlWrTcAoD0PO4ZPzONorq0Vjw
	 txazYdsEfQaBTTdgrD6nx1C1Q2enhY12oCYDdRWii7hZhHuh9eb6vtAx/8qRWMe9iX
	 woed4Vdai+aDw==
Message-ID: <sashiko-outbox-260504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: core: hcd: Remove unused set_mode() of
 PHY_MODE_USB_HOST_SS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-hcd-remove-setmode-v1-1-b1f6e77609cf@oss.qualcomm.com>
References: <20261210-hcd-remove-setmode-v1-1-b1f6e77609cf@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 08:14:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: core: hcd: breaks Marvell COMPHY probe without PHY
  prerequisites
- [Medium] usb: core: hcd: breaks Qualcomm QMP wakeup mode on
  dwc3-qcom-legacy
--

commit 8db76041de9f817d2f23c45b86fe751ebe9d641a
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

usb: core: hcd: Remove unused set_mode() of PHY_MODE_USB_HOST_SS

This commit removes the PHY_MODE_USB_HOST_SS attempt from usb_add_hcd() so
it only calls usb_phy_roothub_set_mode() with PHY_MODE_USB_HOST.

> diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
> index f7def9b116e03..f5f5d9d145da7 100644
> --- a/drivers/usb/core/hcd.c
> +++ b/drivers/usb/core/hcd.c
> @@ -2829,10 +2829,7 @@ int usb_add_hcd(struct usb_hcd *hcd,
>  			return retval;
> =20
>  		retval =3D usb_phy_roothub_set_mode(hcd->phy_roothub,
> -						  PHY_MODE_USB_HOST_SS);
> -		if (retval)
> -			retval =3D usb_phy_roothub_set_mode(hcd->phy_roothub,
> -							  PHY_MODE_USB_HOST);
> +						  PHY_MODE_USB_HOST);
>  		if (retval)
>  			goto err_usb_phy_roothub_power_on;

[Severity: High]
Does this break USB 3.0 host probing on Marvell Armada 3700 and CP110
platforms in this tree?

The Marvell COMPHY changes referenced in [2] are not present here yet, so
mvebu_a3700_comphy_modes[] in phy-mvebu-a3700-comphy.c and
mvebu_comphy_cp110_modes[] in phy-mvebu-cp110-comphy.c still only accept
PHY_MODE_USB_HOST_SS.

When xhci_plat_probe() calls usb_add_hcd() without skip_phy_initialization
set, mvebu_a3700_comphy_set_mode() and mvebu_comphy_set_mode() return
-EINVAL for PHY_MODE_USB_HOST and abort xHCI probe.

Merging this ahead of the PHY changes also breaks git bisectability across
the USB and PHY trees unless the COMPHY drivers accept both modes first or
both changes land in order in the same tree.

[Severity: Medium]
Can removing PHY_MODE_USB_HOST_SS here also regress Qualcomm QMP runtime
suspend wakeup on dwc3-qcom-legacy host ports?

Contrary to the commit message, dwc3_core_init_mode() only passes
PHY_MODE_USB_HOST, making usb_add_hcd() the sole caller of
PHY_MODE_USB_HOST_SS.  On dwc3-qcom-legacy.c platforms, child snps,dwc3
devices leave skip_phy_init unset, so usb_add_hcd() sets the QMP PHY mode.

With PHY_MODE_USB_HOST set instead, autonomous-mode suspend in the QMP
USB3 PHY drivers (such as qmp_combo_enable_autonomous_mode() in
phy-qcom-qmp-combo.c and qmp_usb_enable_autonomous_mode() in
phy-qcom-qmp-usb.c) takes the else branch:

drivers/phy/qualcomm/phy-qcom-qmp-usb.c:qmp_usb_enable_autonomous_mode() {
    ...
	if (qmp->mode =3D=3D PHY_MODE_USB_HOST_SS ||
	    qmp->mode =3D=3D PHY_MODE_USB_DEVICE_SS)
		intr_mask =3D ARCVR_DTCT_EN | ALFPS_DTCT_EN;
	else
		intr_mask =3D ARCVR_DTCT_EN | ARCVR_DTCT_EVENT_SEL;
    ...
}

This drops ALFPS_DTCT_EN (SuperSpeed LFPS wakeup detection) and enables
ARCVR_DTCT_EVENT_SEL instead until the follow-up phy_configure support
lands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-hcd-remove=
-setmode-v1-1-b1f6e77609cf@oss.qualcomm.com?part=3D1
