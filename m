Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115954;
	b=r+cfMCNodQoL4yGmgkNzbFpUNPSNROoDdkL8gf3OdI/Tvt7Pmx+zV40/oQDeMG65CN05
	 3kuzU+28HDeG2LpjRuRu05JAqyE1R8k9XuIK8ErVbdx9jg0Op1fLFADNdxuv5y7w2+OKE
	 V/uRSBkzpUWxCe8h2SjFj2zuTE5Esmq1jIWAHya1L6tB6U1OEPlz+4tB6h4FE4Edrq6IE
	 2oNOQh6YvbsilHbwJzqNGuNHxhR7Qs0Smm7j/vtsgl9uPxRm/ziajPZP1Y4t/+HnSL7Fs
	 iRaFzBBMPU2bCDUAuCubYw29VynoPBSKi9giFsZF5T/b62c7VygJHYSBggPVCWprHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QyrweWAA060ZGz8oZi6ZInb5jwSkqrtyv1OOnL5APas=;
	b=Ob+ecpjRWVE1R2hcAGHkr9amr6vjS7GsFGnP7vFwXCBJ+TV0qYQVr7yV8p3zr4DOx931
	 PhKF2XZGpwdwQQoTTq9qU4SKoOCV0VG90r3s6WrwCSZd4wyf3omFDR/pY+NRziPGJrwJx
	 xuElAzmjx6yzuWkrEGCg9HzzwusoiH6stdkCJjxMH4MthI3m656jXKrjkVT2cEqGN4kzL
	 aWybWFBTk+hW7EXP8CzFg9kw4assjrudPw+j6sp5YbJa8FfQG35gs3b4t7ldI7yWP1yFS
	 v6X5TJWidefWr14T+TqwIY84Oa5XT+G8q4KggzxCJ62BT3d5o1JVMQjBKahjLFlGTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VtF/UW6O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5054E606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 09:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtF/UW6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3071F000C1;
	Tue,  1 Dec 2026 09:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115953;
	bh=QyrweWAA060ZGz8oZi6ZInb5jwSkqrtyv1OOnL5APas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VtF/UW6OtwStP/8kTGq1laVsj8+DcR2t5IVydoN1cemWAdCDnPvSOo7frBRLEHECc
	 V9VR2lmLSD+Sey1KpljRN0ksgdZa1CogbcQgTMWqJrlZFwQOkhQ/CSYpwbjCCRMFky
	 cfmzv1yqHvfcKslb5v5z2yiLSlFqkjBeg7UtdQI3YxXSKiVWd7hXZsBfIVrq71SGeO
	 ZfyYhz7EaOQsy3EqB6NM02V//Y6S/1vK6N/Z9q29BN4P50sKMqsS/D8Tc6ErouXNow
	 PYuYm6uR2lidqFjZu7nnU+ZpHxv9nyZ+R+8sipeDo2++x3OPQkUGzRB3NwRt0srRHK
	 mkq7o1fK8gLtA==
Message-ID: <sashiko-outbox-242908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] usb: typec: qcom-pmic-typec: detach the port on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-3-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
 <20261201-topic-tcpm-qcom-fixes-v3-3-8dca0188915e@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:05:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: qcom: NULL deref in tcpm_vbus_change() on shutdown
  with VBUS on
- [Medium] usb: typec: qcom: missing port_disable() on
  qcom_pmic_typec_probe() error path
--

commit 4cd6e3b2d4452793cc04ed00c87bc010696a9646
Author: Neil Armstrong <neil.armstrong@linaro.org>

usb: typec: qcom-pmic-typec: detach the port on shutdown

This commit adds a port_disable callback to switch the Type-C block through
sink-only mode to disabled, and invokes it on probe, remove, and a new
shutdown callback.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/=
typec/tcpm/qcom/qcom_pmic_typec.c
> index 58d1e6aae637d..be7508936796e 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> @@ -132,6 +132,17 @@ static void qcom_pmic_typec_remove(struct platform_d=
evice *pdev)
>  	tcpm->port_stop(tcpm);
>  	tcpm_unregister_port(tcpm->tcpm_port);
>  	fwnode_handle_put(tcpm->tcpc.fwnode);
> +	tcpm->port_disable(tcpm);
> +}

[Severity: Medium]
Should the error unwind path in qcom_pmic_typec_probe() also call
tcpm->port_disable(tcpm)?

tcpm_register_port() and qcom_pmic_typec_port_start() re-enable
TYPEC_MODE_CFG_REG after qcom_pmic_typec_port_probe() disables it, so a lat=
er
failure in probe leaves the Type-C block active presenting Rp or Rd with no
driver bound.

> +
> +static void qcom_pmic_typec_shutdown(struct platform_device *pdev)
> +{
> +	struct pmic_typec *tcpm =3D platform_get_drvdata(pdev);
> +
> +	tcpm->pdphy_stop(tcpm);
> +	tcpm->port_stop(tcpm);
> +	tcpm_unregister_port(tcpm->tcpm_port);
> +	tcpm->port_disable(tcpm);
> +}

[Severity: High]
Can calling tcpm_unregister_port() on shutdown while sourcing VBUS to a sink
partner trigger a NULL pointer dereference in tcpm_vbus_change()?

tcpm_unregister_port() destroys port->wq and sets it to NULL before calling
tcpm_reset_port():

drivers/usb/typec/tcpm/tcpm.c:tcpm_unregister_port() {
	port->registered =3D false;
	kthread_destroy_worker(port->wq);
	port->wq =3D NULL;
	...
	tcpm_reset_port(port);
}

When VBUS is enabled, tcpm_reset_port() -> tcpm_init_vbus() calls
qcom_pmic_typec_port_set_vbus(tcpc, false, false), which calls
tcpm_vbus_change(tcpm->tcpm_port) and passes the NULL port->wq to
kthread_queue_work(), crashing before tcpm->port_disable(tcpm) is reached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-topic-tcpm=
-qcom-fixes-v3-0-8dca0188915e@linaro.org?part=3D3
