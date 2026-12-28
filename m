Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448307;
	b=U7Na1C0OInCoGD4epCu/nAmo5k0JDFSg1Y3pipdJ61McU46bQmW0hAabiiPYM+xIhE0L
	 KwOYLMODLnPr81SI1SqMGk2h7qfTWQXJYLEyS2PS/2/IIW9X0AUdANSxkKreyTATvURqA
	 usWSX1Ax5yZ9Qwt9psIaorCy7F17QvtytsoKQnap+8QiGeUD+gAJpPhBb7PXYrLoA572P
	 cFQceTf9dzuSvi2IMWueUn5ZqtsBqhrIMFSj9IvW1sR0npocIe44qJ/bbijhKQByDM8n9
	 wimfdS1Xvu5qkgtZSxIiwADtMzP1GHKjIes02Fr4hGDrcaUdrP/rDVIanXW+lGoVgdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DZViY2Ub1jRTzVGouWJhs98+ec/P39mQF4heLHuV6Gw=;
	b=aQ/Y7yaboTFrwgaADzg4T6RpVh0x0XF13xj8Pn4zRhL7RDJ7317sz17qqSYxPC9LZ5FN
	 6d7MHw2NW2FR5zFbTEtWVT/TzujKShIVRZ8TiTfVg/wPbLpoOZlG4Qv8iL1U1eq9IopWE
	 l8a+q5eBPJwbDI2Wd9POH4EfIPy7lJwQlSAkLE9Kjs5+jNJHFzI751Aizj9oQyt64GWuK
	 6OueQ5r0fvJQeel++RgXbWnKNMMfIjSVSwmH4CtL/pLXlPwni4wrBEvfE+5PDjZKB7bYI
	 U/CqnBBhNTjpM3C+bt97hdq4md9Bkv9qo7u7csqhHqYiA72g04lQdrSu2UX828kg6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBlu9i5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF27D606A31F;
	Mon, 28 Dec 2026 08:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBlu9i5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5031F000D9;
	Mon, 28 Dec 2026 08:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448306;
	bh=DZViY2Ub1jRTzVGouWJhs98+ec/P39mQF4heLHuV6Gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jBlu9i5uxsCHhEXZwC/qJwRaGsMfSbcsGnDsP4yUFDf2kdiuwlh2QWMjTqnKaq1m3
	 T8zBFNNHiSlNCFZzpu3tx6F6D63FmMR3RG1S7wFUIAkTgOufy7Wnl5rY9d8DlXq9pd
	 5RNeRoQuo3/WEIWo9EsoF+KMM6/m5NqPOamQyhJhQTMa8DX9RclKcJ2yZfC5NYzSKc
	 N3XLfY1FJMOKmpomlVsg6HiJVm/y41nLvNyESM/ZYDf2HoZzXNwuZD8nkcLcNsYFEz
	 L6MZ+4Jrq0+TBLC+aNYvto3ZSzl4XfV4hFZkp0V62QBcwiHviB8rsmtx6suxTrSalH
	 sMSDw3P0MKnLw==
Message-ID: <sashiko-outbox-290168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: qcom-pmic-typec: drop the software
 CC debounce
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228084245.30213-3-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
 <20261228084245.30213-3-vladislav.poplavskiy2004@gmail.com>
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
Date: Mon, 28 Dec 2026 08:58:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: qcom-pmic-typec drops CC updates due to unhandled
  debounce IRQ
--

commit a1772c6159c26c3a8b6159a350a1287f0522256d
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: drop the software CC debounce

This commit removes the 2 ms software CC debounce work and interrupt filter
from qcom_pmic_typec_port, relying on the TYPEC_DEBOUNCE_DONE check in
qcom_pmic_typec_port_get_cc() instead.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index ea2376e681543..b5d9ef4d24b6d 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c

[ ... ]

> @@ -257,8 +241,7 @@ static irqreturn_t pmic_typec_port_isr(int irq, void =
*dev_id)
>  		break;
>  	case PMIC_TYPEC_CC_STATE_IRQ:
>  	case PMIC_TYPEC_ATTACH_DETACH_IRQ:
> -		if (!pmic_typec_port->debouncing_cc)
> -			cc_change =3D true;
> +		cc_change =3D true;
>  		break;
>  	}

[Severity: Medium]
Can TCPM now drop CC state updates when hardware debounce is still in
progress?

When PMIC_TYPEC_CC_STATE_IRQ or PMIC_TYPEC_ATTACH_DETACH_IRQ fires before
TYPEC_DEBOUNCE_DONE is set, qcom_pmic_typec_port_get_cc() returns -EBUSY.
tcpm_pd_event_handler() then discards TCPM_CC_EVENT without retrying, so
TCPM relies on another tcpm_cc_change() once debounce completes.

qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN, which is
routed to or-rid-detect-change (IRQ 0), but qcom_pmic_typec_port_probe()
discards platform_get_irq(pdev, 0), pm8150b_port_res omits it, and
pmic_typec_port_isr() never handles PMIC_TYPEC_OR_RID_IRQ.

Without that interrupt, the port can stay stuck with stale CC state until
an unrelated CC event or replug occurs.  Requesting and handling
PMIC_TYPEC_OR_RID_IRQ (or scheduling a follow-up check on -EBUSY) would
avoid losing the transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228084245.3021=
3-1-vladislav.poplavskiy2004@gmail.com?part=3D2
