Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075662;
	b=iinvmUf4UAtJSbyb4YxFTuyuojsVoX+YrKOwN8UxmcH5Zuf9nEyVe8jPohfqOtREx+B3
	 G5j/m87JkbW+E3pBFPX9NxYxIrBPH+Om1DPMrvECRm+PEivqLvTK5Oe5Vz8YaKWi9po7i
	 bf6dnIy+dgeHbYwRuakTilW7NLsvnnWppyp0iPg4wbHZAaJ/7D+IoicyzE/mat9e7SIJS
	 8nbKZreKNorPVeykCEHpadC2sMgFyOAZNl4rukW8xunotNWW1B9+kmamotzIiGnjC/O4U
	 BTjhM3xh9YINScNBVp+MUzZv5i3efjgfksrKouzYg/tVk2Hh773bI/OPVeeJWBOCo1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0rTz5z3PWY0TxHo7vfA//cwwsrpsLyrX0dZHn4tZLNo=;
	b=ZObPmdPrfxfWge/tHc7hNDwMz2DY2bBkVE8ZXTgpN7IA0nViN0JbD/+lWGQSxoNAXRS7
	 lzc0MoAjRPzS5RvcB0Y/PLlqxiZ9f6kkkwFlssUlAIu1tcrCZfAaY1Ek7goVKPEOc0VOX
	 FNd3D0RMuZ2VJLJTsYzicwT/1a5ZmgXdO9KaodwS+hihAaPdhEagJZBIxldVU9yj5vY1J
	 hTiAYc5z6IvesTCNj8tlgvLrOYG156UC0hWzN6VFORiXQHueSyMK0caNF5dA+59Y5mdX+
	 /Okspfech62ADtaQO1wGYdLwe3LqzopnjHdVGg6HA7SJjGxoZZ5Ld+K9IwrZMpBVekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/XmHtrP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFC0606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/XmHtrP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC131F01562;
	Sat, 12 Dec 2026 11:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075662;
	bh=0rTz5z3PWY0TxHo7vfA//cwwsrpsLyrX0dZHn4tZLNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/XmHtrPjmpo4KKCPGUKgHm32uAmne9K1nGufTwhWP33IP5z6fULeMxONKojJSdbt
	 0qcWTtJDkZtC7WPCk5W0rklukSTR4wqZpMQVm8wuaI/A0yJSk+HwMLT6hp/Z6IIYBB
	 AoM3yrwytskccPqmmMS/heVBwYRO9UkXnODTF+A/54wMttyjsSoFDGiO+wb4ZgJw2w
	 p7oNr0iUYeQrc4WLy/bRBRqqOWdBG3qUJqecfl5geRLJ9NViTSzUe8ZgOI1mG6aOcy
	 eW3p6ML7nWrA+zmLDCXslUQhGBH1TWj5qx8z8MpIf/MilVjzcyo+2pDvgtO6eGAI2S
	 DtboQQ6CUurCQ==
Message-ID: <sashiko-outbox-265488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Sat, 12 Dec 2026 11:40:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: qcom-pmic-typec: wakeup IRQ runs TCPM before
  dpm_resume_early()
- [Medium] usb: typec: qcom: flush_delayed_work() cancels CC debounce
  early on resume
--

commit 1145f33b2250d1fde2b30b0b339ee79b92416a5c
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: support wakeup on attach and detach

This commit marks the Qualcomm PMIC Type-C device wakeup capable, arms
its attach-detach and CC state interrupts across suspend when wakeup is
enabled, holds a 5 second wakeup event on CC changes, and resyncs TCPM CC
and VBUS state on resume.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index 97eb45259f7ae..2f065e42c8599 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c

[ ... ]

> @@ -707,6 +717,51 @@ static void qcom_pmic_typec_port_stop(struct pmic_ty=
pec *tcpm)
>  	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
>  }
> =20
> +static void qcom_pmic_typec_port_set_wake(struct pmic_typec_port *pmic_t=
ypec_port, bool on)
> +{
> +	struct pmic_typec_port_irq_data *irq_data;
> +	int i;
> +
> +	for (i =3D 0; i < pmic_typec_port->nr_irqs; i++) {
> +		irq_data =3D &pmic_typec_port->irq_data[i];
> +
> +		if (irq_data->virq !=3D PMIC_TYPEC_ATTACH_DETACH_IRQ &&
> +		    irq_data->virq !=3D PMIC_TYPEC_CC_STATE_IRQ)
> +			continue;
> +
> +		if (on)
> +			enable_irq_wake(irq_data->irq);
> +		else
> +			disable_irq_wake(irq_data->irq);
> +	}
> +}
> +
> +static void qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
> +{
> +	struct pmic_typec_port *pmic_typec_port =3D tcpm->pmic_typec_port;
> +
> +	if (device_may_wakeup(pmic_typec_port->dev))
> +		qcom_pmic_typec_port_set_wake(pmic_typec_port, true);
> +}

[Severity: High]
Can arming these wakeup IRQs without gating pmic_typec_port_isr() across
suspend cause TCPM to drive downstream Type-C muxes before their buses
have resumed?

During resume, dpm_resume_noirq() calls resume_device_irqs() before
dpm_resume_early() re-enables runtime PM on devices disabled in
device_suspend_late().  A pending detach wakeup IRQ runs
pmic_typec_port_isr() -> tcpm_cc_change(), waking TCPM's non-freezable
SCHED_FIFO worker (port->wq), which can preempt the resume thread:

resume thread                     pmic_typec_port_isr / TCPM wq
-------------                     -----------------------------
dpm_resume_noirq()
  geni_i2c_resume_noirq()
    pm_runtime_force_resume()
      (disable_depth =3D=3D 1)
  resume_device_irqs()
                                  pmic_typec_port_isr()
                                    tcpm_cc_change()
                                  tcpm_detach() -> tcpm_mux_set()
                                    fsa4480_switch_set()
                                      geni_i2c_xfer()
                                        pm_runtime_resume_and_get()
                                          -> -EACCES  <-- mux not updated
dpm_resume_early()
  pm_runtime_enable(gi2c)

On boards with an I2C Type-C mux or redriver behind i2c-qcom-geni (such
as fsa4480 on sm8150-hdk/sm8250-hdk or nb7vpq904m on qrb5165-rb5),
geni_i2c_xfer() fails with -EACCES while runtime PM is still disabled.
Because fsa4480_set() and nb7vpq904m_set() ignore regmap_write() errors
and still update their cached state, the hardware stays in its
pre-suspend configuration even after qcom_pmic_typec_port_resume()
notifies TCPM again.

Deferring notifications from pmic_typec_port_isr() while suspended (as
fusb302 does) and letting qcom_pmic_typec_port_resume() notify TCPM
would avoid running TCPM before dpm_resume_early().

> +static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
> +{
> +	struct pmic_typec_port *pmic_typec_port =3D tcpm->pmic_typec_port;
> +
> +	if (device_may_wakeup(pmic_typec_port->dev))
> +		qcom_pmic_typec_port_set_wake(pmic_typec_port, false);
> +
> +	/*
> +	 * The PMIC interrupt controller masks non-wakeup interrupts across
> +	 * suspend and drops what latched meanwhile: let TCPM re-read CC and
> +	 * VBUS. get_cc() fails while CC is debouncing and TCPM then drops
> +	 * the event, so let the debounce finish first.
> +	 */
> +	flush_delayed_work(&pmic_typec_port->cc_debounce_dwork);
> +	tcpm_cc_change(pmic_typec_port->tcpm_port);
> +	tcpm_vbus_change(pmic_typec_port->tcpm_port);
> +}

[Severity: Medium]
Does flush_delayed_work() cut an active 2 ms CC debounce window short
rather than waiting for it to expire?

flush_delayed_work() deletes the pending delay timer via
timer_delete_sync() and queues the work immediately, so
qcom_pmic_typec_port_cc_debounce() clears debouncing_cc right away
instead of waiting for hardware CC settling.  When a wakeup IRQ during
dpm_resume_noirq() causes TCPM's worker to call
qcom_pmic_typec_port_start_toggling() or qcom_pmic_typec_port_set_cc(),
this flush ends that fresh 2 ms window early and lets
qcom_pmic_typec_port_get_cc() read unsettled CC state.

Because resume is also not serialized with TCPM's worker,
start_toggling() or set_cc() can re-arm debouncing_cc right after
flush_delayed_work() returns, causing TCPM to drop the resume
tcpm_cc_change() with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796989190.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D4
