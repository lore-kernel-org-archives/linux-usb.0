Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491145;
	b=c4Itgw5hzREaMkwigLt9EYm0e3gKUns/tDJAXM/hPjniXtJ3mrcKDPdPGbxLU4XfWbja
	 7nDGFpoe+x5T5E7IS5CxenuDYScgqxb/L3HGN5mk4zPRWc2OAEcCii8JRdDrKpc6iZFQD
	 e63bEzQ9qY4xBikGLyhPScXkiWSbwHt+3oFlnw4uGLms9e168C4aCxmC8NWTN6QvY27Vp
	 epxbVV4gOWquxJatPhqJr+2t21zSApougSgVivDeGbl6A7GJ8DUIhVF3dbJUBntXUKqjf
	 SND/cMbB1l1K54wD+FX3U0Wj26UvqgCG5v2HX7m/vgANZhjlTggDTBFxCfxtGupda1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W/wT/Myfl48P0gx+UVpqws8DGvvg9IkFHmqeUG22/j4=;
	b=TnE/l7/32bnbpu6s3pQZPiuPJUblE5cmCTvJDnRK9PgRNCdfQ4TShxKvv2e20nU8axpE
	 fR0MHHH5UgwhVjbycn6KS1W1VgyBvifqa9e+3sc7V5Ohj7EuV5TVTU1N6ciHPGWWhn86t
	 IpIqm9m7SmHgrAydNGqIiPK6aMyHhtI9q3jiJAAYacnBbody9t7UldPliIJAeHJLwxAke
	 +WNrvaTpW77Mz6wmu0/gbVDRgu9pnrfHI1Fo4kmYCemm/HlFfXUvZrFal/YovhSGDbhD8
	 AmkmTxzDYQy7GQD1FIVxbTXHrj2QBmcqzKuHucROG5d+hpEX7ENFAgAsjbWS1Zsj+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dlaTcF/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45864606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlaTcF/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB3B1F01564;
	Thu, 17 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491145;
	bh=W/wT/Myfl48P0gx+UVpqws8DGvvg9IkFHmqeUG22/j4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dlaTcF/HLHKxKAiMPeZeZVOkwnYnG8qvKhN27GyrvIIeCLP7txVmANzji2wlNYTYr
	 ZD0gzsgIyoVtpZ2shL8+839FrnI9tlnn4B04akIKhdrstsK+XdXMWRV5zJza8zQkze
	 NlRrq2PNZKy251FOQ7l5u8SQpIsFm2oJSzEpc1x8PVqRZjMKqvpJ+gR1zxHOsuJZ4I
	 CDRPuzQVZx/nTv5qvRz5VCfgFOK1/VZpZzdbHJDou5bxJXTWzyyZAFXXE3dd0imJ17
	 93r1AZtCaFcTBLtnMQSeGRvMdvx2g2LynRC9ixHCS4CPFdooCztauAX6UgmzITzAUJ
	 o7PrEsbTpuq7g==
Message-ID: <sashiko-outbox-274655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
 <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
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
Date: Thu, 17 Dec 2026 07:05:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: qcom-pmic-typec: missing PDPHY suspend and resume
  synchronization
--

commit babacc683d30b65e03dc1b3e3f8b34b8f2e125e0
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: support wakeup on attach and detach

This commit adds system suspend and resume callbacks to defer Type-C port
notifications until resume and exposes wakeup capability on attach and
detach events.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/=
typec/tcpm/qcom/qcom_pmic_typec.c
> index 58d1e6aae637d..1f126798f3490 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c

[ ... ]

> @@ -130,10 +133,32 @@ static void qcom_pmic_typec_remove(struct platform_=
device *pdev)
> =20
>  	tcpm->pdphy_stop(tcpm);
>  	tcpm->port_stop(tcpm);
> +	device_init_wakeup(&pdev->dev, false);
>  	tcpm_unregister_port(tcpm->tcpm_port);
>  	fwnode_handle_put(tcpm->tcpc.fwnode);
>  }
> =20
> +static int qcom_pmic_typec_suspend(struct device *dev)
> +{
> +	struct pmic_typec *tcpm =3D dev_get_drvdata(dev);
> +
> +	tcpm->port_suspend(tcpm);
> +
> +	return 0;
> +}
> +
> +static int qcom_pmic_typec_resume(struct device *dev)
> +{
> +	struct pmic_typec *tcpm =3D dev_get_drvdata(dev);
> +
> +	tcpm->port_resume(tcpm);
> +
> +	return 0;
> +}

[Severity: Medium]
Should qcom_pmic_typec_suspend() and qcom_pmic_typec_resume() also handle
the PDPHY sub-driver's IRQs and reset_work?

Both callbacks only suspend and resume the port sub-driver, leaving the
PDPHY threaded IRQs enabled and reset_work unflushed.  TCPM's port->wq is
created with kthread_run_worker(0, ...) and does not freeze during sleep.

If a PD Hard Reset (PMIC_PDPHY_SIG_RX_IRQ) arrives after
qcom_pmic_typec_suspend() or during dpm_resume_noirq(),
qcom_pmic_typec_pdphy_sig_reset_work() -> tcpm_pd_hard_reset() runs
immediately.

That drives TCPM into tcpm_set_vbus() and tcpm_set_roles() ->
tcpm_mux_set() while the mux bus or regulators may still be suspended,
causing failed bus accesses or broken Type-C/PD state after resume.

Disabling the PDPHY IRQs and flushing reset_work on suspend, then
re-enabling them on resume, would prevent TCPM from running early.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217064441.5449=
6-1-vladislav.poplavskiy2004@gmail.com?part=3D4
