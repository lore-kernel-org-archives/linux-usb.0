Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827669;
	b=HTKEwmpGLdt2Hf97XdiHUbKsMAPdns//vUlsL5v8fWq1a31CFD05vsm4wewB3ZQHT1ii
	 yoyWkCzTSPvgSdEAiJUTMxBn4g3bUxfER7XSEdzdVsshAQik3vW5+xKikuuFuzhkE6eGH
	 jO/+TYlFartdjxTBqG6PoswO2ag3yuvCZFa3D1AWasuxAdiykmj6z29oORlU+D2TKZmbK
	 PMSSCsyBCDxT4HzphNAXThDseSDMSRA8isW+9UyypDsXwPw/qEi4aERFYbJiIkIwntZRu
	 /SWUis/pLQLc58Z8HSWBu+X0ePu1JrQCtsUrMXvmXyXsAGFQRb8zS1Gj4nbAhQ1Tgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gEjAjRqnYOu/EoRFWVLm2JjhmfQ6PnNqducaoP0BdhQ=;
	b=KtxF9/q6n25O38DgNiwwGUrhAOKE7XpTSX+YPxlzB5kalqIBTmRkTMHkv4e7Ew27ZXiR
	 l5Zzvrng1VpLtuiiqmxlxGJoBh+iPuvQqh/+d6lKgqWbIrXtZy7SmbRXwgESuHirhRrVX
	 zvmLFuetFjZq/IKHwBTGo3eQryXAiH4lBiF+/rwnhGADLX6UHTOqRuwK3mntFwGXexsn5
	 Klh4FmtJUKP73Zd58uoy/2Rsbyig5UR5wjyM8PsQpwNatYd0ZT10oI0kmdohvEQvd8fGC
	 B365BSmLd0QSI5obVpy3Oi4ezuzRlVVr6QpbiwOGNy3PTfKjKJfB9gzg0uf50k5IJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPoihwZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC22606A31D;
	Wed,  9 Dec 2026 14:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPoihwZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E431F00A07;
	Wed,  9 Dec 2026 14:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827668;
	bh=gEjAjRqnYOu/EoRFWVLm2JjhmfQ6PnNqducaoP0BdhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPoihwZFXJCPM/kTtb6tlfJN2uxjSDZzEBUdrtfHgW15yNBqQs2LlFQH4XS2FAMqv
	 6hj/6YFre7dpAw8zKNdS7wLIyPo/XODNCfxrokXPBxUbYfsvTBY2Ce5gqezdIATjFd
	 bIZC7M8aBolXXK1E0mI/NVjkUOH1cqx2M+G+plMyUYKORcTD50zdU75hc5s1JauGOP
	 s0BnVW2YQa2QZuAJLujKRitZruX0jg1JAiNLAFHq/n7UgSGTwVOL9XT/MRDqhV8NfE
	 oKbes5pSZwMTfZwWRK4xi1113oX53uGlpoqkINKgB8O8k79DVVGF+rlRlIgD1xyTms
	 sf8TUuUjI4djg==
Message-ID: <sashiko-outbox-258966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/7] usb: dwc3: qcom: Support firmware-managed
 resource states for power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-7-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-7-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:47:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: qcom: unbalanced power domain votes after failed
  system resume
- [Medium] usb: dwc3: qcom: runtime resume races with
  dwc3_qcom_pm_suspend() PD put
- [Low] usb: dwc3: qcom: use dev_err_probe() in
  dwc3_qcom_domain_attach()
- [Low] dt-bindings: usb: qcom,sa8255p-dwc3 example reg size smaller
  than QSCRATCH map
--

commit da11a3b2c75148e0b7fff3d7029b0653947b40f4
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Support firmware-managed resource states for power managem=
ent

This commit adds firmware-managed resource handling for the qcom,sa8255p-dw=
c3
controller by voting SCMI-backed "power" and "bus" power domains through
runtime PM instead of managing clocks and interconnects directly.

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 7ce007085e68a..fa4a410ab7e7d 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

>  static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data =3D {
>  	.power_lost_in_suspend	=3D true,
> +	.fw_managed		=3D true,
>  };

[Severity: Low]
In the binding example added earlier in this series by commit
"dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources",
is the reg size in qcom,sa8255p-dwc3.yaml too small for what
dwc3_qcom_probe() maps?

The example declares reg =3D <0x0a800000 0x10000>, whereas dwc3_qcom_probe()
maps DWC3 core up to SDM845_QSCRATCH_BASE_OFFSET (0xf8800) and QSCRATCH for
SDM845_QSCRATCH_SIZE (0x400) bytes beyond that, requiring at least 0xf8c00
bytes (lemans.dtsi uses 0xfc100 for the same controller).  A DTS copied from
the example would declare an undersized memory resource that does not cover
the QSCRATCH registers.

[ ... ]

> +static int dwc3_qcom_domain_attach(struct dwc3_qcom *qcom)
> +{
> +	struct dev_pm_domain_attach_data pd_data =3D {
> +		/* Runtime and system suspend need different supplier states */
> +		.pd_flags	=3D PD_FLAG_NO_DEV_LINK,
> +		.pd_names	=3D dwc3_qcom_pd_names,
> +		.num_pd_names	=3D DWC3_QCOM_NUM_PD,
> +	};
> +	struct device *dev =3D qcom->dev;
> +	int ret;
> +
> +	ret =3D devm_pm_domain_attach_list(dev, &pd_data, &qcom->pd_list);
> +	if (ret !=3D pd_data.num_pd_names) {
> +		dev_err(dev, "domain attach failed (%d)\n", ret);
> +		return ret < 0 ? ret : -ENODEV;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should this use dev_err_probe() instead of dev_err()?

devm_pm_domain_attach_list() returns -EPROBE_DEFER when the SCMI power
domain provider has not probed yet.  Calling dev_err() unconditionally logs
a spurious error on probe deferral and skips recording the deferral reason
in devices_deferred, unlike the other lookups in dwc3_qcom_probe().

[ ... ]

> @@ -401,6 +586,15 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom,=
 pm_message_t msg)
>  		 */
>  		if (dwc3_qcom_is_host(qcom) && !wakeup)
>  			dwc3_qcom_disable_interrupts(qcom);
> +
> +		/*
> +		 * Runtime suspend dropped only the bus domain. System suspend
> +		 * must drop the power domain too, so that system resume, which
> +		 * votes both domains back on, stays balanced.
> +		 */
> +		if (qcom->fw_managed && !PMSG_IS_AUTO(msg))
> +			dwc3_qcom_power_domain_put(qcom);
> +
>  		return 0;
>  	}

[Severity: Medium]
Can this double-put the power domain after a failed system resume?

If dwc3_qcom_resume(qcom, PMSG_RESUME) fails in reset assert/deassert or
dwc3_qcom_domains_get() (which rolls back power_dev when bus_dev fails),
dwc3_qcom_pm_resume() returns early with qcom->is_suspended and
qcom->pm_suspended still true and both domains at usage count 0.  Because
device_resume() clears dev->power.is_suspended before invoking the callback,
the system continues running.

On the next system suspend, dwc3_qcom_suspend() hits the qcom->is_suspended
branch and calls dwc3_qcom_power_domain_put() again, consuming dpm_prepare(=
)'s
reference on power_dev.  When the following resume succeeds and dpm_complet=
e()
drops its reference, power_dev usage count reaches 0 and powers off the GDSC
while the controller is active (and a runtime resume in between would access
qcom->qscratch_base with bus_only =3D true while power_dev is off).  Tracki=
ng
whether the power domain vote is still held before dropping it, and re-voti=
ng
both domains when recovering from a failed system resume, would keep the
references balanced.

[Severity: Medium]
Can dwc3_qcom_runtime_resume() race with dwc3_qcom_power_domain_put() during
system suspend and leave the power domain unvoted?

In device mode, dwc->irq_gadget is registered with IRQF_SHARED and remains
enabled until dpm_suspend_noirq(), while runtime PM stays enabled until
device_suspend_late() calls pm_runtime_disable().  Because pm_wq is not
freezable, an interrupt on dwc->irq_gadget after pm_runtime_barrier() in
device_suspend() can run dwc3_qcom_runtime_resume() before
device_suspend_late():

CPU0                                CPU1
----                                ----
dpm_prepare() (power_dev cnt 1->2)
device_suspend()
  pm_runtime_barrier(dev)
  dwc3_qcom_pm_suspend()
    dwc3_qcom_suspend(PMSG_SUSPEND)
      dwc3_qcom_power_domain_put()
        (power_dev cnt 2->1)
                                    dwc3_interrupt()
                                      dwc3_check_event_buf()
                                        pm_runtime_get(dwc->dev)
                                    pm_runtime_work() (on pm_wq)
                                      dwc3_qcom_runtime_resume()
                                        dwc3_qcom_resume(PMSG_AUTO_RESUME)
                                          /* bus_only =3D true */
                                          qcom->is_suspended =3D false
device_suspend_late()
  pm_runtime_disable(dev)
...
dwc3_qcom_pm_resume()
  dwc3_qcom_resume(PMSG_RESUME)
    if (!qcom->is_suspended) return 0
dpm_complete()
  pm_runtime_put(power_dev)         <-- power_dev cnt 1->0 while active

Because dwc3_qcom_runtime_resume() votes only the bus domain and clears
qcom->is_suspended, system resume returns early without re-voting power_dev
or restoring the controller reset and VBUS override.  When dpm_complete()
drops its reference, the GDSC powers off while the controller is active and
the bus domain is still enabled.  Disabling runtime PM in
dwc3_qcom_pm_suspend() (or moving the power domain put to suspend_late)
would prevent runtime resume from running after the power domain is dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D6
