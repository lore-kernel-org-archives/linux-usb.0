Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348473;
	b=BTBrHleBHudq/OdVi2VyzxZcNsGzNHOYVdpKfEOxAfDCBGycJQ3rCXSjgtaSRUOmWPiC
	 elZta1drG+CyY7N1rzgvcYatD3dJxUAuha3EUIa71CHj+X1Cag731nS20Xo47jjzrx43z
	 EnG8ZqWN8srJlr3wlBnBMYsO0l0ReqcKil2qrGMSR3IX9yPoQ6kozhKe0NEmQl2UQSw/Q
	 JItLDOF86tmGTt5SCM0j0LDHfExm3/AM0lrdWenObU5f6xPOgJYsBce0CnRnwB3PH9aOy
	 MPkiN3sd1JY3gT7MU0jDKs8KKSprlWQ7hN3IsKCiLHIjPzCdfgynS8pCInDZu1BaTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BFzEkukDk++8jN3x8QeXbPkl6BfxRbeHgZj/ronwT+c=;
	b=wr7ZOkr5cBK8y7VTpMsdOKrFHlmPHUw9z4Y13tXVBxT6UrmX91C2EajOs+BqfGUMk8rA
	 6n576eJQR0dJiQ7RNjR8R+Y0mohVSzQgIRIbdKkZhdBjiApT44+P1ZRzpubQDohW0ORPB
	 RDrZg49l+7S5opgWQxKq14962rNzZOjjjTGY5b056Xi6PF7MnJQD1xulg88WDZ0JLWOhJ
	 kn6df0MJ1Om/cRHjpHFWYqvw1Xn2FV+bKx+hnd0YM+y79JogijEbvNT/aR4cce8YOKfKt
	 3izS/uFShpyHnD0+FzwnWRzu2f3axKWVrwZ21rB6jCAmgEUzDu4ADj/h1oBTjVOvHTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHfzOkWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA08606A327
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHfzOkWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00A41F01564;
	Tue, 15 Dec 2026 15:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348472;
	bh=BFzEkukDk++8jN3x8QeXbPkl6BfxRbeHgZj/ronwT+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHfzOkWCWHeXrB09acyTAnh0jEtQTbWqFuJNcHQZwbkQKk2suFhYul01ElXwYP0OF
	 T2YWv2mIl1xGoHjtTII8hsZARDxvjuhSw5bt3alB/9aiR00alSApnTImhwhBJHP/vT
	 EYtZsaYpozWepaD0y/nAQ5Ror+9/60cu6ZJyza43FvrYm2268vlPWvjGHcNDCL3raV
	 YjntsR7i5PbJaUsQTpGYI2V19M3TlQ9jLjxCdVIZHDk/Pucc7CXiNtRjT1bjaB+tsG
	 Sur2W+erlI+lI5XKztHSaIIn53evBBjUh+sX3F+WF6OQ+mHk4AgDKdXvuS0fEMjdr6
	 Cbsj9tnRpEjew==
Message-ID: <sashiko-outbox-270951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: common: move remaining OF helpers from
 common.c into of.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Ribalda" <ribalda@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-usb-common-v1-2-b8cf586ae8a2@chromium.org>
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
 <20261215-usb-common-v1-2-b8cf586ae8a2@chromium.org>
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
Date: Tue, 15 Dec 2026 15:27:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: common: moved OF helpers dropped from kernel-doc in usb.rst
--

commit 2200675333d01e7b84fd0bb795f5499cb78c76d5
Author: Ricardo Ribalda <ribalda@chromium.org>

usb: common: move remaining OF helpers from common.c into of.c

This commit moves the remaining CONFIG_OF helper functions from
drivers/usb/common/common.c into drivers/usb/common/of.c and narrows
of.c's SPDX license identifier to GPL-2.0.

> diff --git a/drivers/usb/common/of.c b/drivers/usb/common/of.c
> index 1ab134f45d673..73f4ec5c09ce7 100644
> --- a/drivers/usb/common/of.c
> +++ b/drivers/usb/common/of.c

[ ... ]

> @@ -41,3 +44,153 @@ enum usb_phy_interface of_usb_get_phy_mode(struct dev=
ice_node *np)
>  	return USBPHY_INTERFACE_MODE_UNKNOWN;
>  }
>  EXPORT_SYMBOL_GPL(of_usb_get_phy_mode);
> +
> +/**
> + * of_usb_get_dr_mode_by_phy - Get dual role mode for the controller dev=
ice
> + * which is associated with the given phy device_node
> + * @np:	Pointer to the given phy device_node
> + * @arg0: phandle args[0] for phy's with #phy-cells >=3D 1, or -1 for
> + *        phys which do not have phy-cells
> + *
> + * In dts a usb controller associates with phy devices.  The function ge=
ts
> + * the string from property 'dr_mode' of the controller associated with =
the
> + * given phy device node, and returns the corresponding enum usb_dr_mode.
> + */
> +enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int a=
rg0)

[Severity: Low]
Does moving of_usb_get_dr_mode_by_phy(), of_usb_host_tpl_support(),
of_usb_update_otg_caps(), and usb_of_get_companion_dev() drop them from
the generated USB Driver API documentation?

Documentation/driver-api/usb/usb.rst only extracts exported kernel-doc
from drivers/usb/common/common.c and does not reference
drivers/usb/common/of.c.  Adding a matching kernel-doc directive for
drivers/usb/common/of.c in usb.rst would keep these APIs documented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-usb-common=
-v1-0-b8cf586ae8a2@chromium.org?part=3D2
