Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448100;
	b=eAaY6+KSbVHQbPzkEOhH9zQDfS8LBt7L7XTp6/yvm1HHoEE9dOvpQR0C+u/vzoiOudld
	 ICSwo4Qcj5FUQDn2gs3HxUew5ZsW8XNfPK2CEZB+oFEGWCfj6sLJtw1kmZ7zFNl/vmTWr
	 MpIQMYOM5yxaWqVPN2iusHSTaSHu/nLz9ReJ9d1Pvi9M6oY//USHaQoqLzO0R3Sv6C8/D
	 +UURtTkPfIOopLBRXJYgfyFqafZN5GCgsgas9ard99Jqp4hnYKs9ulemUIQI4oIu1H4dF
	 sMEPyoamNNZKl1WNpoTOW/aPJoNYKdMiPMY7o0IijUrT/JZSLvnij7+3Z3x5afQVdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rDfJilIO1CyJqEFV5Q6qDWrJw/KzVN4rINRezoLN0Mc=;
	b=4JsnLoankfz1mF8XVO9iW8j8Q32RfV23Z1tZB7xK2RHSdO0B8AndEyy9yGLTRSYpb//5
	 S7fodgyV4mpwrGPYsURYbNjj+jnVM6J9qM//cHMoQb/XTi2p6TdwfN0v+7Nb5Lu9I3/+F
	 Igi8l1+Pl4CnW3aaUkJ+lK8gZ2d8GBJLpE+Qmf8VOgr9kgI+T0RVn/8jItzFw+8hMciW7
	 V2C72z+KyJ4boSknogOlPz0RYKlviRr1+jXm+HDSpxN9ySRogsZGB17eS5sRRXfIpS+Mb
	 JRtjGkxt3PtNyNGk7d0a3DwxeMYykPZsOdZ7HikG6LWZY5i6J3zG1x/eaQpBp1erSPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlsW9qQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF35606A31F;
	Mon, 28 Dec 2026 08:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlsW9qQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6481F000D9;
	Mon, 28 Dec 2026 08:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448100;
	bh=rDfJilIO1CyJqEFV5Q6qDWrJw/KzVN4rINRezoLN0Mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AlsW9qQq1zttv/RtKqzONaKJSl8ctE5+7NfDQLh+oFWSEmvbAulv46/ErHN88l+/u
	 8m2guLdzLtyk0pMBXaoGYiWN/xuGE7a1DQtLbSKFqJtZtRRrlfRJTj3z2dGc6sDCxl
	 kDNAmAXyCr6aa+86HqLSQU9tQSZvsvFSQaRU31eU+a18CvFHTd71bqMFgkv5kVvOYR
	 4zHrSQNXhE2FK0ulocGWYH26Qrju+k84+DHmGm6E2d5UY19Zu9KWB5+Zgh9S8jvMTR
	 nq9nw/B6zLxZybMS66+aT1UoFCh81p5dlOMjH34eeqgND4krMlK6PahJxsynVbNgru
	 /ByrK94VoE40A==
Message-ID: <sashiko-outbox-290165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: qcom-pmic-typec: wait for CC
 debounce in get_cc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228084245.30213-2-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
 <20261228084245.30213-2-vladislav.poplavskiy2004@gmail.com>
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
Date: Mon, 28 Dec 2026 08:54:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: qcom-pmic-typec: get_cc() drops CC events before
  debounce done
--

commit 6abf31d8db900f9ac2ce371ace43ca534f57d4b1
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()

This commit checks TYPEC_DEBOUNCE_DONE in qcom_pmic_typec_port_get_cc()
before reading the source or sink status registers.  While debounce is
incomplete, it reads TYPEC_STATE_MACHINE_STATUS_REG and either returns
-EBUSY if still attached or reports both CC pins open.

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
Can returning -EBUSY here silently drop a CC attach event?

In tcpm_pd_event_handler(), TCPM clears port->pd_events before calling
get_cc() and discards TCPM_CC_EVENT without retrying when get_cc() returns
a non-zero error.  Reporting TYPEC_CC_OPEN on both pins while unattached or
toggling also schedules no retry.

Although qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN,
pm8150b_port_res omits the or-rid-detect-change IRQ.  pmic_typec_port_isr()
only notifies TCPM on PMIC_TYPEC_CC_STATE_IRQ and
PMIC_TYPEC_ATTACH_DETACH_IRQ, which may not re-fire after debounce finishes.

Reading TYPEC_MISC_STATUS_REG and TYPEC_STATE_MACHINE_STATUS_REG in two
separate SPMI transactions can also straddle debounce completion, observing
TYPEC_DEBOUNCE_DONE clear and TYPEC_ATTACH_DETACH_STATE set after the edge
IRQ has already fired.

Without handling the debounce-done interrupt or scheduling a delayed retry,
TCPM can remain stuck in its previous state (for example staying unattached
in TOGGLING without powering or enumerating a partner) until another event
or replug occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228084245.3021=
3-1-vladislav.poplavskiy2004@gmail.com?part=3D1
