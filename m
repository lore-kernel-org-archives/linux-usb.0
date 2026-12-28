Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452538;
	b=HbjPS+CY7gADdK1MJvEzA8YeEK7a5HfRlAWw9KYB+fRt3QnpIO3mdmu0ajItCfYISAN7
	 SgIIpxr15N/5u3v0qARXNpeFu0OROHTxTOiOkWD0l/iLSZetEeMMDX14zXw2KS5USppV4
	 EyFcBxtRcjxaafMUA3v8MUmujAXkKMIM3hsTNfR7ZVb8suEoFtRjPFFy52+8iM1yMWdm9
	 pv3wrH8+0nPJyTvJHstVZ2nk1SLaCEvB0lBBuHGkjtS7uvBJe/wNlURtnHB3fOVckRKVW
	 m1nCslwyJ5VK0UgLhxfAgMONBO9etyFIMDAImJ9x9cReVFdMQL1z8DySyzRHXTYMoBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrAoLhZjKhrBAdeuMfLCzUdqG/Usiua/lxg+FCrCyS4=;
	b=OeYO5ZeyTV2ag5S2lGGJzqmXoc/e6YysYJNcKcb52m9avgeipGdCk+7+VdA8mzWJX0IP
	 4+nUOnq6Y+uMXCrB8rwtWLN8BG7KHVBXprlmTOgwD5U8kxWxF3IMrIyjTj4eFnSKxo2lB
	 NN5c0D90s1uMRnssT6a0yAOvKo+pzMcj0EuBNCe+lYWWOCXs1I+9W1TtaH3p7L8Sox0sp
	 HfvgMUl+sRDtdab99DvyDMewe73KAE1f+AE/OWWGL0SMj02Xg0VGMWEhwN/WgMLl10tKq
	 mn5t/BeQdKst1hOt2PlLHEqQcskhVnMBf1AnEWxtyMCTnrLsa7nCy5Ab1kXLkw+lQsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmaz87HP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5F3606A31F;
	Mon, 28 Dec 2026 10:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmaz87HP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F091F000D9;
	Mon, 28 Dec 2026 10:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452538;
	bh=MrAoLhZjKhrBAdeuMfLCzUdqG/Usiua/lxg+FCrCyS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nmaz87HP3iOyF0cCjKYXu6IRaS07/NpClsrR/j2wZRLdoEvdsCdg/1rLmFoijwKKx
	 eoO6gXykZ6jdrtuA7zcyns2HsvGn4hGdQFMQX5JU5ysIBIGD84VviwCSLKLM2+1aBy
	 MedDDare8bjksZllxuz9xuXwpAB7BXKqMB6+wiiqgQgDCldKeuuL+sFdP6uoMjJKUs
	 snMu1liyNb7eTIESGeFCXXZb9DLQ9JK9u+Kv7WlzeLolmkUHhLaGg256Ykgo4XdAJd
	 C1RUTsaI9cPvqMNDHBu5wnDtROWAzUrdCVl9rhtKc8xF2ENYVYjjbrs5rzIrOihb5V
	 9CrN2VIK0TPbQ==
Message-ID: <sashiko-outbox-290202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] usb: typec: qcom-pmic-typec: support waking system
 from USB events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:08:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: leak wakeup source on probe
  error and remove
- [Low] usb: typec: qcom-pmic-typec: port suspend/resume callbacks
  should be static
--

commit 9152ade43ea10aba4c4b4e47ed1ab418e3fe1371
Author: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

usb: typec: qcom-pmic-typec: support waking system from USB events

This commit adds system suspend and resume callbacks to the Qualcomm PMIC
Type-C driver to enable and disable IRQ wake on the port interrupts when
the "wakeup-source" DT property is set.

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
> +
> +	return 0;
> +}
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
> +
>  int qcom_pmic_typec_port_probe(struct platform_device *pdev,
>  			       struct pmic_typec *tcpm,
>  			       const struct pmic_typec_port_resources *res,

[Severity: Low]
Can qcom_pmic_typec_port_suspend() and qcom_pmic_typec_port_resume() be
marked static, with their prototypes removed from qcom_pmic_typec_port.h?

They are only assigned to tcpm->port_suspend and tcpm->port_resume inside
qcom_pmic_typec_port_probe(), matching qcom_pmic_typec_port_start() and
qcom_pmic_typec_port_stop().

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
> =20
>  	return 0;
>  }

[Severity: Medium]
Does this leak the wakeup source on probe failure, probe deferral, or
driver removal?

When "wakeup-source" is set, device_init_wakeup() allocates and attaches a
wakeup_source, but neither the later error paths in qcom_pmic_typec_probe()
(such as -EPROBE_DEFER from tcpm_register_port()) nor
qcom_pmic_typec_remove() call device_init_wakeup(dev, false).

Because device_unbind_cleanup() does not tear down unmanaged wakeup state,
the wakeup_source remains attached and device_wakeup_attach() returns
-EEXIST (silently ignored) on a subsequent re-probe or rebind.

Using devm_device_init_wakeup(dev) when "wakeup-source" is present and
checking its return value would handle cleanup automatically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-add_wakeup=
_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com?part=3D2
