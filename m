Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985235;
	b=V4gqGiZlIs8+LP5itmkLd6TemGkKlCxWV2hxYH6lP9Xl0SK3kwGFp8HgTYJcJxTiRdaW
	 F6w4plBbf1K6LG5CynmUEVI8AbZnoK6PD9g8mxDlMtE9CBZGEZHoP0dZgBZtLLUdD1P/x
	 /0KJ+gjFC72uCGgStzJlPItas5OjJm4N0PRx6JMl9fV39C+O2QuYP+QEdVdlJRJt3Wy+W
	 fWIRbGnr5CZeTZPlykxSWFK1dH03VCUuUQwcUa6hJEdvIJh2qtoduc2yIIOfetITsPzlc
	 o2rIpU/Xv92+sjETzdYJ3L69AOFFWe0rvVviP3YlA1MzH9gz5tX33I8IDTmQ84FGUqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ioOir9qwUWwC2JHt7DUi0ZqXGibxVlTyDe8Rr2U9FiY=;
	b=lb6phK21k1CkzUNK9mVJAg7/UnRygfX/Sa5HHb/wEk940yK2tAjz5mKbit8Q+R5pda9/
	 X2/smNE0/zOi/XlBNe4fNhua9prEDejtniLKPY2416vnO3ToekQwDmSVnYevNOylloHOA
	 lZKXFV+ZQ4VpSmozXZP6A9xPGoXApg0iipgdv8tsZkPLIa/9mZ8Qo6Ypcb86GDS5iA9vM
	 b6XWo6IdTTi/+35fLI9tF3KZeXGdouPBuejGVz4Ex90xt9qmkME6zvABmvnGyWSnesdhw
	 KzlmBp+/+MqsQXwohdGB7RUkh6FE1kXljFHKip8oUKjS24gX7syyrIMvqkoxU3hHkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nr8i0Lga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6380C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nr8i0Lga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54F61F0093B;
	Fri, 11 Dec 2026 10:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985234;
	bh=ioOir9qwUWwC2JHt7DUi0ZqXGibxVlTyDe8Rr2U9FiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nr8i0Lgadph7galo4TrLsn88zRPs1XhLqkFFIHPQykH+PyTcAX+1mJnQEFh5CCe4v
	 LGX79Y4RwUGnAJ3y6UPWn5EBvvFgTSNPuWnADHo+ZPAe8TsuY76q++Kghk0R5A6NzY
	 tEUhX5FuYu9xzf4BelCAMoQvSEoP98QIEBKYyYmI2Q6tDaaVlV4lvQb7wkw7Dt5Mcr
	 VHahxP3Ab6T1Uybzu/mDFSs+Iy5BguZ92kBloArxEIZs7vRdHqcsbXbqhBiVTisrNk
	 VeQ+pySLY21IyC1kzGAHcHsaCWngLYvbRE5O0sJ7PcNvn3pOkeHJt7k/ZKxP+mJQ6v
	 j6op16S8L9xvA==
Message-ID: <sashiko-outbox-263102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <b8939799776df266f96c0efc8b7b5f412365e124.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
 <b8939799776df266f96c0efc8b7b5f412365e124.1796979655.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Fri, 11 Dec 2026 10:33:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: resume drops tcpm_cc_change() if
  CC debouncing
- [Medium] usb: typec: qcom-pmic-typec: zero timeout in
  pm_wakeup_event()
--

commit 7596faa0ade2acd20195c067d70a43babe034dd0
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: support wakeup on attach and detach

This commit marks the Qualcomm PMIC Type-C device wakeup-capable, arms the
attach-detach and CC-state interrupts as wake sources across suspend when
wakeup is enabled, reports CC interrupts as wakeup events, and re-notifies
TCPM of CC and VBUS on resume.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/=
typec/tcpm/qcom/qcom_pmic_typec.c
> index 58d1e6aae637d..e024f9422743c 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c

[ ... ]

> @@ -134,6 +137,36 @@ static void qcom_pmic_typec_remove(struct platform_d=
evice *pdev)
>  	fwnode_handle_put(tcpm->tcpc.fwnode);
>  }
> =20
> +static int qcom_pmic_typec_suspend(struct device *dev)
> +{
> +	struct pmic_typec *tcpm =3D dev_get_drvdata(dev);
> +
> +	if (device_may_wakeup(dev))
> +		tcpm->port_set_wake(tcpm, true);
> +
> +	return 0;
> +}
> +
> +static int qcom_pmic_typec_resume(struct device *dev)
> +{
> +	struct pmic_typec *tcpm =3D dev_get_drvdata(dev);
> +
> +	if (device_may_wakeup(dev))
> +		tcpm->port_set_wake(tcpm, false);
> +
> +	/*
> +	 * The PMIC interrupt controller masks non-wakeup interrupts across
> +	 * suspend and drops what latched meanwhile: re-read CC and VBUS.
> +	 */
> +	tcpm_cc_change(tcpm->tcpm_port);
> +	tcpm_vbus_change(tcpm->tcpm_port);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this tcpm_cc_change() be silently dropped if cc_debounce_dwork is still
pending on resume?

qcom_pmic_typec_port_set_cc() and qcom_pmic_typec_port_start_toggling() set
debouncing_cc and schedule cc_debounce_dwork on system_wq, and suspend does
not flush it.  TCPM runs on a non-freezable real-time kthread worker, so it
can preempt system_wq on resume.

If tcpm_pd_event_handler() calls qcom_pmic_typec_port_get_cc() while
debouncing_cc is set, get_cc() returns -EBUSY and TCPM drops the event.
qcom_pmic_typec_port_cc_debounce() later clears debouncing_cc without
notifying TCPM, so a suspend-time attach or detach stays lost until replug.

Flushing cc_debounce_dwork before tcpm_cc_change() would avoid this.

[ ... ]

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index 97eb45259f7ae..849681c0bd7a6 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -268,8 +268,11 @@ static irqreturn_t pmic_typec_port_isr(int irq, void=
 *dev_id)
>  	if (vbus_change)
>  		tcpm_vbus_change(pmic_typec_port->tcpm_port);
> =20
> -	if (cc_change)
> +	if (cc_change) {
> +		/* Report it, so an attach while suspending aborts the suspend */
> +		pm_wakeup_event(pmic_typec_port->dev, 0);
>  		tcpm_cc_change(pmic_typec_port->tcpm_port);
> +	}
> =20
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Is passing a 0 msec timeout to pm_wakeup_event() enough to let TCPM finish
CC debounce and PD negotiation before the system re-suspends?

With msec =3D=3D 0, pm_wakeup_ws_event() immediately deactivates the wakeup
source before tcpm_cc_change() queues asynchronous work.  Under
CONFIG_PM_AUTOSLEEP, that increments the wakeup count with no event in
progress, so try_to_suspend() skips its HZ / 2 delay and re-suspends.

Neither TCPM nor this driver holds a wakeup source across the 200 ms CC
debounce hrtimer or PD message exchange.  Re-suspending masks the non-wakeup
PDPHY and VBUS IRQs via spmi-pmic-arb and stops CLOCK_MONOTONIC before
debounce finishes, leaving an attached charger without a PD contract.

Passing a non-zero timeout, as tcpci_maxim_core.c does with
PD_ACTIVITY_TIMEOUT_MS, would keep the system awake through attach handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796979655.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D4
