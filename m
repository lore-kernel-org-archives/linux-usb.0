Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629105;
	b=LgbEARrNnj3r5bADSzF+ICZoK9zmiO/Y8WVO/I1FkbnO3VRVZ5N2RYQ4S4ot2+hUi8SU
	 cXtEqx3kzAadxriApj+Jki43BKeSLnCP7VObDCjQay+4Gfci9+4tLEizaPlVaIXHH//oL
	 DjMcE5H026BlvdTERl/2TXPfUGW0jw0vVGOv19wJnRgHn3dY0AvM5zN7HF1WH9cFFKuWw
	 FyCKl4sO8YOmr2KfsVCmlfi176gQH5uu1ch6uCwJk8ZW9y1LzNLGP1jyGJq0t1v3uOyD0
	 5lN0ykH4Q1p6jF2fZWbtZKczjqRKoWYyx/bENUE8AXcDjQRhhAUZMUNgWyW7ABaAMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZIC6ukOCOTkMXCekkZpgiPWOWkVefLtboJhEBRMBCk=;
	b=ILhB95m6q6P1YbkpfyzgUGQK30tvMcP/KK1bJQQFRxMnY/9uTYwPqN4rlBYGvUMtHgkx
	 zVfHIMObKreYfPO0jYwtDbiZIxNrvUQApWI4Od/V248PZ90Pc6Wk9CtwtX1HBs7IEje8u
	 AMOmFIrT/E43OVUayVaIj57sInR6e0hwrTNG9sJj+78eVc/cz4YBhKKyvKOqtUzo5Mo9M
	 0jN9OOsX/XG1S8b/kzpu2MMFWmWApf89dmNaOQDeDxdt0pwikDC19/MGHXkjHGncVDIv0
	 XCvvcG8R5sVvVqAk1aVkfyQ/bAZadm8in4Fw58NrzRpqIhAZ1Ws8mi8onlFrmbLET4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgzWJxbJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4093E606A31F;
	Wed, 30 Dec 2026 11:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgzWJxbJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB96A1F000D9;
	Wed, 30 Dec 2026 11:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629104;
	bh=lZIC6ukOCOTkMXCekkZpgiPWOWkVefLtboJhEBRMBCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgzWJxbJglH8cP3RqdgCQyJBLh/Dcaf2KiJgdhWeaTMj6NVmv/X5KJMA3ciRZvzRf
	 hRvlTdUxbCpih4+xUxqwf2VJrqLsBigUE3T4bG7Up/FcVj+SIJyqrikabGzA5YoDvW
	 IoaiC+8D9w+kamfuRT/t0yAZkBp7v8jdaXhb0vkvL5UU5M9TDoNWUOb2686FKlg1Rm
	 4j0XlNwaT+WxB+Gct0BDkiAZA/dTVR93Z3NX165Utevw4VRVxDpTawlNMWvVgZ1Wdx
	 AcpxPKgBkbeKm2h0CowFGA7R/E7PjmIiJRh3RlMMEaJzTe8CFj82t1oJ7KCYkKWQCM
	 7fj4QSjgHSRPA==
Message-ID: <sashiko-outbox-292746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] usb: typec: qcom-pmic-typec: pdphy: turn the PHY
 off with RX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230120000.62001-7-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
 <20261230120000.62001-7-vladislav.poplavskiy2004@gmail.com>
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
Date: Wed, 30 Dec 2026 11:11:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: set_pd_rx(false) breaks Hard
  Reset TX
- [Medium] usb: typec: qcom-pmic-typec: sig_reset_work races with
  set_pd_rx(false)
- [Medium] usb: typec: qcom-pmic-typec: pdphy_enable() leaks
  CONTROL_ENABLE on error
--

commit 597a624f38ad9b3e24ae3dd71be0e9b31c140b6c
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX

This commit changes qcom_pmic_typec_pdphy_set_pd_rx() to disable and
enable the PD PHY instead of only toggling USB_PDPHY_RX_ACKNOWLEDGE_REG,
and leaves the PHY disabled in qcom_pmic_typec_pdphy_start().

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/driver=
s/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 07eedf2805abc..d63e0fc6b34a3 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c

[ ... ]

> @@ -462,14 +443,14 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic=
_typec_pdphy *pmic_typec_pdph
>  	if (ret)
>  		goto done;
> =20
> -	ret =3D regmap_write(pmic_typec_pdphy->regmap,
> -			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG, 0);
> +	ret =3D regmap_update_bits(pmic_typec_pdphy->regmap,
> +				 pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
> +				 CONTROL_ENABLE, CONTROL_ENABLE);
>  	if (ret)
>  		goto done;
> =20
>  	ret =3D regmap_write(pmic_typec_pdphy->regmap,
> -			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
> -			   CONTROL_ENABLE);
> +			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, 0);
>  	if (ret)
>  		goto done;

[Severity: Medium]
If the write to USB_PDPHY_RX_ACKNOWLEDGE_REG fails, does this leave
CONTROL_ENABLE set in USB_PDPHY_EN_CONTROL_REG?

TCPM callers of set_pd_rx(true) such as tcpm_src_attach() do not call
set_pd_rx(false) on error, and tcpm_src_attach() leaves port->attached
false so tcpm_detach() skips tcpm_reset_port().  That leaves the PHY
enabled in a partially configured state.  Clearing CONTROL_ENABLE on the
error path would avoid leaving it enabled.

> @@ -493,17 +474,25 @@ static int qcom_pmic_typec_pdphy_disable(struct pmi=
c_typec_pdphy *pmic_typec_pdp
>  	return ret;
>  }
> =20
> -static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pd=
phy)
> +static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool o=
n)
>  {
> +	struct pmic_typec *tcpm =3D tcpc_to_tcpm(tcpc);
> +	struct pmic_typec_pdphy *pmic_typec_pdphy =3D tcpm->pmic_typec_pdphy;
> +	unsigned long flags;
>  	int ret;
> =20
> -	ret =3D qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
> -	if (ret)
> -		goto done;
> +	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
> +
> +	/* TCPM can repeat "on" after a Soft Reset. That leaves the PHY running=
. */
> +	if (on)
> +		ret =3D qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
> +	else
> +		ret =3D qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);

[Severity: Medium]
Can disabling the entire PHY in set_pd_rx(false) break Hard Reset
transmission?

In tcpm.c, HARD_RESET_START calls set_pd_rx(false), and on the sink path
set_pd_rx(true) is only called in SNK_WAIT_CAPABILITIES.  When
port->vbus_present is false in SNK_DISCOVERY, TCPM bypasses
SNK_WAIT_CAPABILITIES and transitions straight to HARD_RESET_SEND, which
calls tcpm_pd_transmit() -> qcom_pmic_typec_pdphy_pd_transmit_signal().

qcom_pmic_typec_pdphy_pd_transmit_signal() writes TX_CONTROL_SEND_SIGNAL
to USB_PDPHY_TX_CONTROL_REG without enabling USB_PDPHY_EN_CONTROL_REG, so
the Hard Reset cannot be sent while the PHY is powered down.

> +
> +	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);

[Severity: Medium]
Can qcom_pmic_typec_pdphy_sig_reset_work() race with set_pd_rx(false) and
re-enable USB_PDPHY_FRAME_FILTER_REG on a disabled PHY?

CPU0                                 CPU1
                                     qcom_pmic_typec_pdphy_isr()
                                       schedule_work(&...->reset_work)
qcom_pmic_typec_pdphy_set_pd_rx(..., false)
  spin_lock_irqsave(&...->lock)
  qcom_pmic_typec_pdphy_disable()
  spin_unlock_irqrestore(&...->lock)
                                     qcom_pmic_typec_pdphy_sig_reset_work()
                                       spin_lock_irqsave(&...->lock)
                                       qcom_pmic_typec_pdphy_reset_on()
                                       qcom_pmic_typec_pdphy_reset_off()
                                         <-- re-enables FRAME_FILTER_REG

When TCPM has already moved to TOGGLING, ERROR_RECOVERY, PORT_RESET, or
PORT_RESET_WAIT_OFF, _tcpm_pd_hard_reset() ignores the late notification
without calling set_pd_rx(false) again.  USB_PDPHY_FRAME_FILTER_REG then
stays set while USB_PDPHY_EN_CONTROL_REG is 0, so the next
qcom_pmic_typec_pdphy_enable() asserts CONTROL_ENABLE with the frame
filter already open before clearing USB_PDPHY_RX_ACKNOWLEDGE_REG.

Tracking whether the PHY is enabled under pmic_typec_pdphy->lock and
skipping qcom_pmic_typec_pdphy_reset_off() when disabled (or canceling
reset_work on disable) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230120000.6200=
1-1-vladislav.poplavskiy2004@gmail.com?part=3D6
