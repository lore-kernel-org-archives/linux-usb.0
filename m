Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628418;
	b=DkFY9lcWVm4MfwljcBeRDQyLjbyCS5TNIH0w2fHjRDGJJbdrwjDGXjf86oVD3ZFoCr6V
	 7J2VJ53QP3t4wvp6hqVUo0LjOMNYcxwGpj8qsb2BD/CL8ExGx1fG4+thJ8Emi4tEak36v
	 fnBLuwk54RwKnvPoTNq83MvSD6T5klpMCKttUfqDDogI0nIwTeobooVl9Josml2MbiJoS
	 iLx+RHnVVFHAJnoQezLdfER7NFZg6Ua7S5B1c/vySq1ElJVFDfowJxYBDEtJHBtC2riSv
	 82umtfyzajsnEcOolDt6++qWo3jAsI+PqPDu+q5o3nSl5evBGnIfdniDHZ8u+DDwEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yJceMwLEM7L2gsrgwZ7sUTS47QaYkCxNXqu9c14qbZI=;
	b=ek1yAYrk630pTUhmXemeo3HUhf5PG2eIfHvB1eA0mXfbZeBqzlcmD0izQ3v/kFYqgTsk
	 nnz1CPvejC228YJWGm3xf/LSIWQOQ41upL0OTCDjc8h7ny2UlU0SzXPSbv5pagXwUYHrN
	 aWoZ+vgDSuR+HoEq5D6a5uS+J5g2mq/rFJ2iMFn1bUcSOga3Rp4S0rx8jKEFEqs9hk/QC
	 HadTMMGdwbsDY0JC7lzCrULnjHcoTs4K8EVgxuvFuFOnEzvJaEF8WNefzLZl5GGK8KLhA
	 Yyn2WsF5PY5kywR5a1RT8XvC1Pd8H6jn02D4qTLF0PeCRpxdHExrcSrVeVEk3GKPutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLAjN5Vn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE35606A682;
	Wed, 30 Dec 2026 11:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLAjN5Vn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF5F51F000D9;
	Wed, 30 Dec 2026 11:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628417;
	bh=yJceMwLEM7L2gsrgwZ7sUTS47QaYkCxNXqu9c14qbZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZLAjN5VnlSGDHpJ1nr8TMt9yaiD711EwWWNinVcHZsMBcz/bXBuFvoUfmTxV7wozZ
	 D17bAHLjFuzZOnxJ2aYBHJJseFMsqEAXPVDkQol8BNvJhl/9gb5pc/qOLVsu8/1xt4
	 EFCxV6XaTc6qfvFpv4F2XWaBrNQHoG7D4d1oE2HwqdLL0EAR5kG8iEXMSqwDDcdtRv
	 KlM9IbkEJhjBFQHjvOSBVbXVfzOwTbQ+zZ6JVJyKBtyrDL/3JVndoMlAETlf4wO6MJ
	 UQkqZW6x68g0kICg6ppPokU+cZMPVGx0cwS3o+emDGwdDhV/vVP5pWnDeNSZJbTspa
	 8+Uoq/ZSrQM/w==
Message-ID: <sashiko-outbox-292739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/6] usb: typec: qcom-pmic-typec: wait for CC
 debounce in get_cc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230120000.62001-2-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
 <20261230120000.62001-2-vladislav.poplavskiy2004@gmail.com>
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
Date: Wed, 30 Dec 2026 11:00:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: qcom: missing TCPM re-notify after -EBUSY in
  get_cc()
--

commit f7f07d072ff089c00deb156f8cf32af0361f4168
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()

This commit updates qcom_pmic_typec_port_get_cc() to check
TYPEC_DEBOUNCE_DONE and TYPEC_STATE_MACHINE_STATUS_REG while attached,
returning -EBUSY if hardware debounce is still in progress or reporting
open on disconnect.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e563..ea2376e681543 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_d=
ev *tcpc,
>  	if (!attached)
>  		goto done;
> =20
> +	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
> +		/* CC_ATTACHED can still be set after unplug. */
> +		ret =3D regmap_read(pmic_typec_port->regmap,
> +				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
> +				  &val);
> +		if (ret)
> +			return ret;
> +		if (val & TYPEC_ATTACH_DETACH_STATE)
> +			return -EBUSY;
> +
> +		goto done;
> +	}

[Severity: Medium]
Can returning -EBUSY here leave TCPM stuck in its previous CC state once
hardware debounce completes?

tcpm_pd_event_handler() clears port->pd_events before calling get_cc() and
drops TCPM_CC_EVENT without retrying when get_cc() returns non-zero.  In
this driver, tcpm_cc_change() is only called from pmic_typec_port_isr()
for PMIC_TYPEC_CC_STATE_IRQ and PMIC_TYPEC_ATTACH_DETACH_IRQ.

Although qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN
and TYPEC_STATE_MACHINE_CHANGE_INT_EN, the debounce-done interrupt
(or-rid-detect-change / PMIC_TYPEC_OR_RID_IRQ) is omitted from
pm8150b_port_res and unhandled in pmic_typec_port_isr().

If no further cc-state-change or attach-detach interrupt arrives after
debounce finishes, the port stays stuck until another event such as
replugging the cable.  Should the driver handle PMIC_TYPEC_OR_RID_IRQ to
call tcpm_cc_change(), or schedule a deferred retry on -EBUSY?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230120000.6200=
1-1-vladislav.poplavskiy2004@gmail.com?part=3D1
