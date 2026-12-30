Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628690;
	b=hZr0xnurZN53RS/w36lVbGIMwNZGdF1fPfhia8HjU9VF7a1Od9M6ITJl5USPPK1kmZ5Q
	 ycz4LxPekeQq91Zz9AyecExIe71StY668AlZuIhQzigxYNu5DUSm0gVAcui3Yswf5k5iS
	 FQSJ+T5RURaVCiVZizE6ozZJqc07If7gjYWW+RqV95VxeD7AVeYuS4EMFTRHYaeN7u8D4
	 irX68c5hffb8E2sRj6uUdKgv/ZFYkPQdL1VdfZnh+hA+lV5huVIoU7iHfzAQoWrONtZmk
	 YyKQBrdi2YF2IEdbq4E4/0W0CVNXCOiXtkJOJenHjoBA0c28N8NAvSgN1bRq5+lhKbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=av5MPcdQz003oAIv06hdGEtJmarcY3JI7mm/5m78Ww8=;
	b=b4nasmc+jEPEJPxB2a/XIS6OsuEpP5Gqv8urkfeN37XhXISIH/DnDI8y5iwZK/3j47ne
	 T/CPiZoiRjuOwSR8soz5nCSnw8nFeLgJ39G5NThu353PjzCjiUhYPSMwh6hCozSDBA02X
	 Y08GNKvDwARw3dAvwVFpNFAhpP/f3J9M+ybfJIBjwwEIdR1XTZZTCtx5mQBSxll5oyTQN
	 pWjbpiHTExjqVAiMHF18kj8Myj07VXCsHu/TzBq5Yx2XDfjGstLyn5vRg7Qidn4k0yXzA
	 qx2Z12kMQuFHyF/BmIC/u35z6yBbXwEn3eg7Pc7LiTJevzYfeOXoPQoWc1sz4kw1LMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcNvzjIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4D1606A31F;
	Wed, 30 Dec 2026 11:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcNvzjIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9577E1F000D9;
	Wed, 30 Dec 2026 11:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628689;
	bh=av5MPcdQz003oAIv06hdGEtJmarcY3JI7mm/5m78Ww8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lcNvzjIvJHgdsjYjxLNm+a6Le9x5rkavsHra77A7oRQ8P88obnDTxJHlCFrPOK0Hj
	 cn2VuP+rQ5cOaiNErr1qHOTAaoZU11325IOlZf0XYcHhcf1V4gBu15nNTwsY4PU6kr
	 A1JriocNIIHbBr/Z6FLYir7Av4WSWnpvB93Cmcx5XHjl40YPzTTpSwyGNlwrw8YbRl
	 z9zAGShV0s26Q1zQ8zLOlu+7z052gcFOwnF3TFZWbaCpugAsF0ijVQ2daWrK7OE5uy
	 z4y8AWwGdynQ1v2AuMAWZFJ5d7RQKptC/hJCl7k/wYeGoMmERTOOA167L1BAz6tdXN
	 PbjvDr38WEfUA==
Message-ID: <sashiko-outbox-292743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] usb: typec: qcom-pmic-typec: drop the software
 CC debounce
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230120000.62001-3-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
 <20261230120000.62001-3-vladislav.poplavskiy2004@gmail.com>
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
Date: Wed, 30 Dec 2026 11:04:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: qcom: missing or-rid-detect-change IRQ for
  TYPEC_DEBOUNCE_DONE
--

commit 7d70625bd0d72a3302812496000344f9f4459b01
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: drop the software CC debounce

This commit removes the 2 ms software CC debounce timer, the
debouncing_cc flag, and the CC interrupt filter from the Qualcomm PMIC
Type-C port driver, relying on the hardware TYPEC_DEBOUNCE_DONE check in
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
Can TCPM miss a debounced CC state indefinitely if a CC interrupt fires
while hardware CC debounce is still in progress?

When qcom_pmic_typec_port_get_cc() returns -EBUSY because
TYPEC_DEBOUNCE_DONE is clear, tcpm_pd_event_handler() discards
TCPM_CC_EVENT without scheduling a retry:

drivers/usb/typec/tcpm/tcpm.c:tcpm_pd_event_handler() {
	...
		if (events & TCPM_CC_EVENT) {
			enum typec_cc_status cc1, cc2;

			if (port->tcpc->get_cc(port->tcpc, &cc1, &cc2) =3D=3D 0)
				_tcpm_cc_change(port, cc1, cc2);
		}
	...
}

qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN in
TYPEC_INTERRUPT_EN_CFG_2_REG, and
Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml documents
IRQ 0 (or-rid-detect-change) as delivering tCCDebounce done.

However, pm8150b_port_res omits or-rid-detect-change
(PMIC_TYPEC_OR_RID_IRQ), qcom_pmic_typec_port_probe() discards
platform_get_irq(pdev, 0), and pmic_typec_port_isr() has no case for
PMIC_TYPEC_OR_RID_IRQ.

If the hardware does not separately re-assert cc-state-change or
attach-detach once TYPEC_DEBOUNCE_DONE sets, attach or Rp current
changes can be lost.  Wiring or-rid-detect-change into pm8150b_port_res
and pmic_typec_port_isr() would notify TCPM when debounce completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230120000.6200=
1-1-vladislav.poplavskiy2004@gmail.com?part=3D2
