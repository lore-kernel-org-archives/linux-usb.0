Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539971;
	b=lDwFeo/pP1tscN4KYbZeh4xMA5jBmHIr7Eil4rLLB/Ths86sLSaCiDJ8uzleAl5u7GO7
	 wZWPCcy8FKiJoWbWScv72kyAMJI6sdGHu6NcMoXmUaTQg/5dGONlsnwzJZx92bs7vk8cf
	 WaXZOJ8f477gI95HSTbMjBDySGNZTTzj22iMYRDBouw8KkTBtcr3wYQVIz1mkTY3SzLfK
	 6oCGHlJ8N6FH0FS2FIm4/c5QQLRRyqcD7+xu33vZYZRgLZsViGzXVPbq971eVesuHVbuF
	 ctdg0K93YkFFxkj+VReOpL6lzL8dm512zGhXrc9oTLTY5Id2yvFPrsxUfHXg5UkMvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WZvt1lvpi613TRing3rU1LpFnOGsdwjlpVL0M+UQW7U=;
	b=1D28WHC1U+MO0uV9oDshR+ceSk2/tfn1jEVguMKJaYFKstC7Di6omHcbY8mSr2DbvhJU
	 dEt8FftowLtMcnxzkFbUAlYUBnlmhxpLQGeJx0DW/cNB2+6KbgaThYPQYSl1LttX5urBm
	 glcapK23byymSCG/Bmv8jBtdcCL556foXLK0SHWGvbtUvxLYF2JFPKzYenDRInlwwrVXi
	 bjWtJxPFjoS1qrNdMoh1yXG8uoJ6ydzhNVm6ToRi7cBnoQO0sG6H9FdZjsk+OPKZ5dAbO
	 +DqsQus4GdKryuqw+8KMlGEtPx/OlCxeLV/57Myke9gE9qVIZv0Kl0jZ7G4v+Hm3ljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jweCwh1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B17606A31F;
	Tue, 29 Dec 2026 10:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jweCwh1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F092D1F000DC;
	Tue, 29 Dec 2026 10:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798539971;
	bh=WZvt1lvpi613TRing3rU1LpFnOGsdwjlpVL0M+UQW7U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jweCwh1K0cdkhE/dTZh3N+hZ4m9DZCnVQC3kXkJ6gotqjst/kU008XHSjZpSEgq8L
	 b4boLV4OesOuTg2UHapy78EgIGAx8hSIe6/SY2+RokTxE0sr9N46mknAP7EbmtN2eB
	 Z2+osCWxdlJTPXagPtcvILN1b5uWq9tmopMqldP1V4C9e0eMJbSFuhrs+sRov9LW+S
	 Z9teoVfJQFS8eQ99LfAUz9pzyigNA9RMWXeRhFke/4n5cN1QrT4J0Qv4R6+Vr6dRjC
	 2BXWOkpwyj1+YzoN8V8O8i5AYZeoIwN9oc6hJ9gkwHvVb3Uva8YisWoXvK8F8VbrDK
	 dHhyjx6JDYZuQ==
Message-ID: <sashiko-outbox-291348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking
 system from USB events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
 <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 10:26:10 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: leak wakeup source on probe
  error and remove
- [Medium] usb: typec: qcom-pmic-typec: unchecked enable_irq_wake()
  errors in suspend
- [Medium] usb: typec: qcom-pmic-typec: enable_irq_wake() on unhandled
  port IRQs
- [Medium] usb: typec: qcom-pmic-typec: suspend omits cc_debounce_dwork
  flush
- [Low] usb: typec: qcom-pmic-typec: port suspend/resume callbacks
  should be static
--

commit 842690c31a3bd685a201b9acb4484a8edd5350ed
Author: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

usb: typec: qcom-pmic-typec: support waking system from USB events

This commit adds suspend and resume callbacks to the Qualcomm PMIC Type-C
driver to mark the Type-C port IRQs as wakeup sources when the
"wakeup-source" devicetree property is present.

[ ... ]

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e563..599ad1a945ba4 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -701,6 +701,34 @@ static void qcom_pmic_typec_port_stop(struct pmic_ty=
pec *tcpm)
>  	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
>  }
> =20
> +int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
> +{
> +	struct pmic_typec_port *pmic_typec_port =3D tcpm->pmic_typec_port;
> +	int i;
> +
> +	if (!device_may_wakeup(pmic_typec_port->dev))
> +		return 0;
> +
> +	for (i =3D 0; i < pmic_typec_port->nr_irqs; i++)
> +		enable_irq_wake(pmic_typec_port->irq_data[i].irq);

[Severity: Medium]
Should this loop only call enable_irq_wake() on the IRQs that
pmic_typec_port_isr() actually handles?

pm8150b_port_res registers 7 port IRQs, but pmic_typec_port_isr() only acts
on PMIC_TYPEC_VBUS_IRQ, PMIC_TYPEC_CC_STATE_IRQ, and
PMIC_TYPEC_ATTACH_DETACH_IRQ, ignoring vpd-detect, vconn-oc,
legacy-cable-detect, and try-snk-src-detect.

Because pmic_arb_irqchip sets IRQCHIP_MASK_ON_SUSPEND, marking those 4
unhandled IRQs as wakeup sources keeps them unmasked during suspend and
allows spurious s2idle wakeups that the ISR discards.

> +
> +	return 0;
> +}

[Severity: Medium]
Does qcom_pmic_typec_port_suspend() need to flush cc_debounce_dwork before
entering suspend?

qcom_pmic_set_cc_debounce() sets debouncing_cc to true and schedules
cc_debounce_dwork for 2 ms in jiffies.  If suspend starts while that work is
still pending, jiffies stop advancing during sleep, and a cable attach or
detach wakeup IRQ replayed by resume_device_irqs() can run
pmic_typec_port_isr() before the timer expires.

Because pmic_typec_port_isr() checks !pmic_typec_port->debouncing_cc, it
silently drops the notification and leaves the newly attached device
undetected.

> +
> +int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
> +{
> +	struct pmic_typec_port *pmic_typec_port =3D tcpm->pmic_typec_port;
> +	int i;
> +
> +	if (!device_may_wakeup(pmic_typec_port->dev))
> +		return 0;
> +
> +	for (i =3D 0; i < pmic_typec_port->nr_irqs; i++)
> +		disable_irq_wake(pmic_typec_port->irq_data[i].irq);
> +
> +	return 0;
> +}

[Severity: Medium]
What happens if enable_irq_wake() fails for one of the IRQs during suspend?

qcom_pmic_typec_port_suspend() ignores the return value, skips rolling back
earlier IRQs, and returns 0.  A failed enable_irq_wake() leaves
desc->wake_depth at 0 in irq_set_irq_wake(), so qcom_pmic_typec_port_resume=
()
later calls disable_irq_wake() on that IRQ and hits
WARN(1, "Unbalanced IRQ %d wake disable\n", irq).

Checking enable_irq_wake(), unwinding earlier IRQs with disable_irq_wake(),
and returning the error avoids this.

[ ... ]

> @@ -781,6 +809,10 @@ int qcom_pmic_typec_port_probe(struct platform_devic=
e *pdev,
> =20
>  	tcpm->port_start =3D qcom_pmic_typec_port_start;
>  	tcpm->port_stop =3D qcom_pmic_typec_port_stop;
> +	tcpm->port_suspend =3D qcom_pmic_typec_port_suspend;
> +	tcpm->port_resume =3D qcom_pmic_typec_port_resume;
> +
> +	device_init_wakeup(dev, of_property_read_bool(dev->of_node, "wakeup-sou=
rce"));

[Severity: Medium]
Does this leak the wakeup_source when qcom_pmic_typec_probe() fails after
qcom_pmic_typec_port_probe() or when the driver is removed?

device_init_wakeup() is not devres-managed, and neither the later error and
deferral paths in qcom_pmic_typec_probe() (such as
qcom_pmic_typec_pdphy_probe() or tcpm_register_port()) nor
qcom_pmic_typec_remove() call device_init_wakeup(dev, false).

On deferred re-probe or rebind, the leftover dev->power.wakeup stays attach=
ed
to the platform device and causes device_wakeup_attach() to fail with
-EEXIST.  Using devm_device_init_wakeup(dev) gated on the property (and
checking its return value), or clearing it on probe error and remove, avoids
the leak.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
> index 2ca83a46cf3b5..3bcceae3b674f 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
> @@ -32,4 +32,7 @@ int qcom_pmic_typec_port_probe(struct platform_device *=
pdev,
>  			       struct regmap *regmap,
>  			       u32 base);
> =20
> +int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm);
> +int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm);

[Severity: Low]
Can qcom_pmic_typec_port_suspend() and qcom_pmic_typec_port_resume() be
static in qcom_pmic_typec_port.c and dropped from this header?

Both functions are only assigned to tcpm->port_suspend and tcpm->port_resume
in qcom_pmic_typec_port_probe() and called through those pointers in
qcom_pmic_typec.c, matching the static qcom_pmic_typec_port_start() and
qcom_pmic_typec_port_stop() callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-add_wakeup=
_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com?part=3D2
