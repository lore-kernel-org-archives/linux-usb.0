Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293870;
	b=k9GoeXZ7m306O9z205TP+WkkapNBNqTNsghYmLB0sb0Fn3M/CbcVE8iEoE6CqwDse4Yy
	 dxhFrTGIgtdP3kuidDtezL1GIhCnDbyo5n+I4CuuJ8dbGls9WeRhDS4E2TgVxO937j28h
	 PVInS6kX9x8ld1RbWuuinOu6jDhLW0Yxyr93UgPb6X0TDS7ZjRCfd9dD0YaJFk9jfiJnB
	 5WN0j4kRH+1FOurPpNQj3lipP4MoHqWGwFi6jeC6ph+tkV4ZorvzgHNUXPNHqR2h2/OHF
	 ERqInBRw350R9TxTh3EZZRX28f9/z3qqxSVl+bdmhjQIGSEk+J4Gf8o4zwy4eHAxrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=owVdYTK+XxVQ+1I+fPjUzxja4nAQu5VfZh3BmDuNX98=;
	b=IQxxVMkeACTWTH36ZS2VYF8iYjKr6kg8Luhgic7snRXAstZsqoZ963jJiCR6MczvSeKj
	 hCquuomVKVfBzRgLEInalpVvB28dhFXmI+5j1b7nnBW/CRwG32wJ4OAlYKWSXtpmE+lPA
	 SFrRrXK/y4LJiji5oGvE7iGk+ExDcxmvNwzfOed89oHLOo/Hu10Ulawymh4kYJ1lI5BRk
	 ZIcLvPUr9MQqN9ApknOOK8xVuIaJ+/T7pr2jatGhy+d2ycRMn281XC2n0UrsaOylvn8wD
	 Cssr/UBbgiO7byVmRHL7mHNQEsiEDz6rk1HN0V8rgzXeuNQOhjAQiNUDnNKT5z0JYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4HTGyBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20D3606A31A;
	Sat, 26 Dec 2026 14:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4HTGyBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828FF1F000DA;
	Sat, 26 Dec 2026 14:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293870;
	bh=owVdYTK+XxVQ+1I+fPjUzxja4nAQu5VfZh3BmDuNX98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4HTGyBCdcPk3ba0xcl8nVXd3lB/87nTMV4+hCu1Meuirxye28u/JNH1hpPB+yx3n
	 +rYgtG5w9yPDf8tBMDgO7VLWbCcqLfTg9mg6zwkmD10iHnGivQzc87nEW985xaJKnj
	 idD5dSdYteygSZk0bcyov1FTtikVSljYVpJVeUfp4talsxXVSGt0RNEb5sifN5EDca
	 IHkuZcnNptWE7VCoW0fcaTZemrgvm97s2seJOYndwBmbmybeUK8+cgIvHwCvE5Lj+v
	 iEUpeVbAOdRpZ0LXVrOjoLFI43bQVt4Vr7GhMM2Ajuk0Wh7Z00yLeON73MPe/ZY99y
	 RF/VVvzRRsCIA==
Message-ID: <sashiko-outbox-289012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 25/35] usb: typec: tipd: use typec_enter_usb() for
 USB4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-25-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-25-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:04:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: tipd: typec_enter_usb() breaks Apple ATCPHY and
  caches failed mode
- [Medium] usb: typec: tipd: asymmetric retimer updates in
  cd321x_typec_update_mode()
--

commit ef4bf6c414f1e02876ec2b3c2c3ae53abb6cc6bf
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: tipd: use typec_enter_usb() for USB4

This commit switches the CD321x USB4 path in cd321x_typec_update_mode()
from calling typec_mux_set() directly to calling typec_enter_usb() so
that both the mux and port retimers are configured.

> diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
> index c9a8f28fc4b82..f4becf7af7435 100644
> --- a/drivers/usb/typec/tipd/core.c
> +++ b/drivers/usb/typec/tipd/core.c
> @@ -758,9 +758,8 @@ static void cd321x_typec_update_mode(struct tps6598x =
*tps, struct cd321x_status
>  			!!(st->data_status & TPS_DATA_STATUS_ACTIVE_LINK_TRAIN);
> =20
>  		cd321x->state.alt =3D NULL;
> -		cd321x->state.data =3D &eusb_data;
>  		cd321x->state.mode =3D TYPEC_MODE_USB4;
> -		typec_mux_set(cd321x->mux, &cd321x->state);
> +		typec_enter_usb(cd321x->tps.port, &eusb_data);

[Severity: High]
Does switching to typec_enter_usb() break USB2 and USB3 connections
negotiated via Enter_USB on Apple Silicon?

typec_enter_usb() maps EUDO_USB_MODE_USB2 and EUDO_USB_MODE_USB3 to
TYPEC_MODE_USB2 and TYPEC_MODE_USB3 before calling typec_mux_set().
However, atcphy_mux_set() in drivers/phy/apple/atc.c only decodes
EUDO_USB_MODE_* under TYPEC_MODE_USB4:

drivers/phy/apple/atc.c:atcphy_mux_set() {
	...
	} else if (!state->alt && state->mode =3D=3D TYPEC_MODE_USB4) {
		struct enter_usb_data *data =3D state->data;
		u32 eudo_usb_mode =3D FIELD_GET(EUDO_USB_MODE_MASK, data->eudo);
	...
	} else {
		dev_err(atcphy->dev, "Unknown mode: 0x%lx, your connected device will not=
 work.\n",
			state->mode);
		target_mode =3D APPLE_ATCPHY_MODE_OFF;
	}

Because TYPEC_MODE_USB2 and TYPEC_MODE_USB3 are not handled there,
atcphy_mux_set() falls into the unknown-mode branch and powers off the
PHY.

Also, cd321x_typec_update_mode() caches TYPEC_MODE_USB4 and ignores the
return value of typec_enter_usb().  If eusb_data.eudo has an unsupported
mode or typec_enter_usb() fails, the mux stays in its previous state and
later USB4 updates return early without retrying.

[Severity: Medium]
Will port->retimer stay stuck in USB4 mode if CD321x transitions to
another mode without a full disconnect?

Only the USB4 branch calls typec_enter_usb(), which updates port->retimer
via typec_set_mode_data() -> typec_retimer_set().  The SAFE, DP, TBT, and
USB branches in cd321x_typec_update_mode() still call typec_mux_set()
directly and bypass port->retimer.

When CD321x firmware switches from USB4 to SAFE, USB, DP, or TBT while
the cable stays attached, only the mux changes while port->retimer stays
in USB4 mode.  If typec_retimer_set() fails inside typec_set_mode_data(),
typec_mux_set() is also skipped and the error is ignored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D25
