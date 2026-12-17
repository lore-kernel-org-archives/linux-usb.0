Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509470;
	b=MUn/Mm0Gy7PePnG9PCLxYC+bR3gXPpGyHkqboisxNMyPfKeMNRo3GkBjOwiweGvQS1Hq
	 xmGBLRWgavU+tOZenYMQ6H4RsaG8EIX+bJ9LrvtBiT9CZ/fWmC1tMoBHOg3hhXsxR2ilO
	 bqIxGIdWrwNLmxJ6dyGU8xw1nLerZW3gOhl20IsSqAlSC8NcoYp6fFJH2wtoVz4YJrxwD
	 EsNRvwYHszdZxNa+uZE6g3QlEXYPqoFTOeCwJzgwf6rxhrrESYwyOf68FCBLnDMr5sxsq
	 D8/qZA4FGuf1UDNQpYs+ReyvbyoHOEfikhRNLwPbKnqWmT7tNtVgQqfnt4LsasZ8fag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R7CHR0DAST5LV8KY1DaB8/ngAwoBWkncCY3+ioAXTkg=;
	b=mwjc4nb+vPbUCai7jRxbF9CAVMMllE/JXVGr/sNkoMNO0MbfaIUp5eRUAltXPpJgvuv/
	 +yJkk+tAElN/nYu8UvjLLmqlZEIirWuLgj7wUF1wHXbOt5BECUfzcHt4digQqBU1IP2eB
	 z0bBzWh4xVMNbMA/9208NjM8c6HVsk7kKH34aX2BpuxtbYxN3xTG4tFd+FMX1bvNpCA0d
	 frD13VqCGf8lS2YtpFXNhbV/WmV8L67SaV6cgN12GcsCJQUHTPDc4FvbS2A8E/9ZgKOgE
	 Yn2omw7ZmK+RXzSJ1f48NOs/XNxQRMD7mne124qajUYt+U5K5oWtjyQyH4YN5ovFTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPo3heHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8CC606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 12:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPo3heHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B0A1F01564;
	Thu, 17 Dec 2026 12:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509470;
	bh=R7CHR0DAST5LV8KY1DaB8/ngAwoBWkncCY3+ioAXTkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dPo3heHWYy0IV0RBDXQoCkOxJgKvEB7DqALKu9KM5LBRPnvaXLclxlkE0cuW+y/Yy
	 sT/7BjQTUmONkRc/01UwNKbgS7Y7iVqgy8W2TZe49bZWIXwW5f+sDezc8MAheQxd18
	 mMHHAYk05P2DPewgtk8jycKobUzWy6DVPJPgE7eHO/e9ySdnmb42DGxfhdZp2k2WAq
	 HvqtUA/9zGRxPfG8WGGQbEhv3kYyG3k6dQoEymsmc9vcYqAmoT83Ml008RnTcxK6Ac
	 ASnxM85zAirO9GDECO44fH8xSnPkvFya9ilw85nON8r3sr+kGaSZkQujwuJ4giEL4S
	 8I7V7LIul05Cg==
Message-ID: <sashiko-outbox-275191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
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
Date: Thu, 17 Dec 2026 12:11:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: get_cc() drops CC events before
  debounce done
- [Medium] usb: typec: qcom-pmic-typec: get_cc() still maps zero
  SNK_STATUS to Rp-def
--

commit 6b369b9fda2fd09b8e8c9e431fce4516f811fb94
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()

This commit checks TYPEC_DEBOUNCE_DONE in qcom_pmic_typec_port_get_cc() and
reads TYPEC_STATE_MACHINE_STATUS_REG when debounce is incomplete, returning
-EBUSY if TYPEC_ATTACH_DETACH_STATE is set or TYPEC_CC_OPEN otherwise.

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
> +
>  	if (misc & SNK_SRC_MODE) {
>  		ret =3D regmap_read(pmic_typec_port->regmap,
>  				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,

[Severity: Medium]
Can returning -EBUSY or TYPEC_CC_OPEN here silently drop a CC event and lea=
ve
TCPM stuck in its previous state?

tcpm_pd_event_handler() clears port->pd_events before calling get_cc() and
only calls _tcpm_cc_change() when get_cc() returns 0, so -EBUSY discards
TCPM_CC_EVENT with no retry.  Returning TYPEC_CC_OPEN while TCPM is in
TOGGLING likewise schedules no retry timer.

qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN, but
pm8150b_port_res omits or-rid-detect-change (IRQ 0, which delivers the
tCCDebounce done notification) and pmic_typec_port_isr() only notifies TCPM
on PMIC_TYPEC_CC_STATE_IRQ and PMIC_TYPEC_ATTACH_DETACH_IRQ.

Because TYPEC_MISC_STATUS_REG and TYPEC_STATE_MACHINE_STATUS_REG are read in
separate SPMI transactions, debounce can also complete between them after t=
he
attach IRQ has fired, returning -EBUSY with no follow-up IRQ.  Without anot=
her
cc-state-change edge, TCPM stays stuck in its old state until manual replug.

[Severity: Medium]
Does guarding only !(misc & TYPEC_DEBOUNCE_DONE) leave the zero SNK_STATUS
fallback to TYPEC_CC_RP_DEF reachable during Try.SNK?

qcom_pmic_typec_port_start() and qcom_pmic_typec_port_start_toggling() put
the PMIC in EN_TRY_SNK mode, where PM8150B can set TYPEC_DEBOUNCE_DONE with
SNK_SRC_MODE clear and TYPEC_SNK_STATUS_REG reading 0x00 for roughly 130 ms
before falling back to source mode and reporting Rd.

If get_cc() runs during that window (for example from tcpm_init() at boot),
TYPEC_DEBOUNCE_DONE is already set, so this guard is bypassed and the defau=
lt
branch for TYPEC_SNK_STATUS_REG still maps 0x00 to TYPEC_CC_RP_DEF.

Once TCPM enters SNK_DEBOUNCED on that reading, a later Rd update does not
satisfy tcpm_port_is_disconnected() and vbus_present stays false, leaving
TCPM stuck waiting for VBUS instead of powering the hub.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217115826.6605=
5-1-vladislav.poplavskiy2004@gmail.com?part=3D1
