Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075680;
	b=T9lgfsNIRqG9cG93NX+Xdnh2BpxAtDGI8guL0+Q2HL+p7Kt9HYnHA9TJRO+Ks8SllxPb
	 YoqB10K/tKHa9oPG8Rsf1zLDIax3QPKCoeW5zM+b6Jps0Is1sGa2O7AX+XQ+TBxDPQXMG
	 NcPpgwNGIaAGcdDbna8rOYyz0fyqqqEVscGeMrGzZyVi7Jq2y20Zyk7ednr01I+3NlwJV
	 tc68FOVexlBbp1v9NDvGLU6Xz4bKAvKFwkL4kWFOT+YfKKatGRADbAmyIBZW4g3DfBSNp
	 b/WvX7h+3AJtkID9oz5yek//BPx8stIZVmWuCeLRrrl7HBpqdcmp6IG/zmenwL2xU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CvTIzDO74nNIFuY1BIZHXfNnXdQ2okcTuVKg098lqCQ=;
	b=Ci3NQSB1WniZZowUEoQOGNNfvVW5fcCF0jXbwbXmRFHrwFE1fZmpIauLaI/ym5kZkDbk
	 J7k4HaXQm//zxup+oplNLOnfagURbaIAWZqXaiHLcqDUiNtTwjwCC4nqaW6p10vPh5abH
	 e2H8JJ2dCiLxgTIM1r3+LYjpUUCKj+vd3ZwWJ9QV9DonzMfRJX1vlrOZNWDZFOehKvA8e
	 kG97BgF4uDOTtJgZS2a4jkzi86v3ROhXyPLzGTAceZHDlhPq/RzHly0BFY9jyAX+gfr9P
	 23GqVyrlqF8VWJhgYci21kKmBIZO8RBDBp3jlSG4wQUPw3GYbTyJA6RaCjt8aaGWvug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuTCj83Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C3A606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuTCj83Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6E11F00936;
	Sat, 12 Dec 2026 11:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075679;
	bh=CvTIzDO74nNIFuY1BIZHXfNnXdQ2okcTuVKg098lqCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GuTCj83ZW3xi0dUO1PqRpicyZjCfPgIb67Kv5GL2Qw4tlw/LNMdO1Ak0i66yPwbWg
	 JLnkecLVLyWYfVi98t87j0gyBEsWhJydeqVgE/9QzRjExaUq7JVZexFSOdTDZz58EV
	 9vRsqEZUlWUdOFU/L5aZXPD3VhKaPThlfjzLJ27E61SQ9m+qVsYnOUsZpPfZYWSO5b
	 GEzIPyhQHCWUH2ZFiw+hCF1UeekoxLuMJ4Biqz3Qpxi2RRpH+3FI5D18kcZYSJgVtH
	 bKElbLSYFvWKwy2hdZNT/43zMkRPafivLu9WvO1Fa5UzzVNdxnUBScnUBLuuefUGp1
	 XLAGt9WeKZDVg==
Message-ID: <sashiko-outbox-265489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the
 PHY for each PD session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Sat, 12 Dec 2026 11:41:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: pdphy_restart() races with
  pdphy_stop() on remove
- [Medium] usb: typec: qcom-pmic-typec: pdphy_start() races with
  set_pd_rx() during probe
- [Low] usb: typec: qcom-pmic-typec: RX_ACKNOWLEDGE cleared after
  FRAME_FILTER enable
--

commit ba20760a076af8e08e73c807c1286b4f18c0c7bc
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session

This commit tracks PD RX state and resets the Qualcomm PMIC PD PHY
whenever TCPM transitions RX from off to on, keeping the PHY interrupts
disabled and reset_work flushed across the reset.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/driver=
s/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 35c30b29b4879..56c286e6dfa9f 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c

[ ... ]

> +static int qcom_pmic_typec_pdphy_restart(struct pmic_typec_pdphy *pmic_t=
ypec_pdphy)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < pmic_typec_pdphy->nr_irqs; i++)
> +		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
> +
> +	flush_work(&pmic_typec_pdphy->reset_work);
> +
> +	ret =3D pmic_typec_pdphy_reset(pmic_typec_pdphy);
> +	if (!ret)
> +		ret =3D qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, true);

[Severity: Low]
Can clearing USB_PDPHY_RX_ACKNOWLEDGE_REG after pmic_typec_pdphy_reset()
return the RX buffer to hardware before an already-received frame is read?

pmic_typec_pdphy_reset() calls qcom_pmic_typec_pdphy_enable() ->
qcom_pmic_typec_pdphy_reset_off(), which enables USB_PDPHY_FRAME_FILTER_REG
before qcom_pmic_typec_pdphy_write_rx_ack() runs.  disable_irq() defers the
Linux ISR, but it does not stop the PD PHY from receiving frames once the
frame filter is enabled.

If toggling USB_PDPHY_EN_CONTROL_REG resets USB_PDPHY_RX_ACKNOWLEDGE_REG to
0, a frame arriving in that window is received and GoodCRC-acknowledged by
hardware while PMIC_PDPHY_MSG_RX_IRQ is deferred as pending.  The subsequent
qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, true) then clears
USB_PDPHY_RX_ACKNOWLEDGE_REG before enable_irq() runs
qcom_pmic_typec_pdphy_pd_receive(), allowing a second incoming frame to
overwrite the unread RX buffer.  Clearing USB_PDPHY_RX_ACKNOWLEDGE_REG
before enabling USB_PDPHY_FRAME_FILTER_REG avoids this window.

> +
> +	for (i =3D 0; i < pmic_typec_pdphy->nr_irqs; i++)
> +		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
> +
> +	return ret;
> +}

[Severity: Medium]
Can qcom_pmic_typec_pdphy_restart() race with qcom_pmic_typec_pdphy_stop()
during driver removal or probe unwind?

qcom_pmic_typec_remove() calls pdphy_stop() and port_stop() before
tcpm_unregister_port() stops TCPM's port->wq worker, and pdphy_stop()
disables vdd_pdphy without serializing against TCPM callbacks or marking
the PHY stopped:

qcom_pmic_typec_remove()          TCPM port->wq
  pdphy_stop()
    disable_irq(...)
    cancel_work_sync(reset_work)
    reset_on()
    regulator_disable(vdd_pdphy)
                                  set_pd_rx(true)
                                    pdphy_restart()
                                      pmic_typec_pdphy_reset() <-- unpowered
                                      write_rx_ack(true)
  tcpm_unregister_port()
    kthread_destroy_worker()
    tcpm_reset_port()
      set_pd_rx(false)

Because pmic_typec_pdphy_reset() sleeps 400-500us and then writes
CONTROL_ENABLE and USB_PDPHY_FRAME_FILTER_REG, the PHY registers can be
accessed while vdd_pdphy is off and the PD PHY hardware is left enabled
after teardown.

[ ... ]

> @@ -520,6 +565,7 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_ty=
pec *tcpm,
>  		return ret;
> =20
>  	pmic_typec_pdphy->tcpm_port =3D tcpm_port;
> +	pmic_typec_pdphy->rx_on =3D false;
> =20
>  	ret =3D pmic_typec_pdphy_reset(pmic_typec_pdphy);
>  	if (ret)

[Severity: Medium]
Is qcom_pmic_typec_pdphy_start() racing with qcom_pmic_typec_pdphy_set_pd_r=
x()
on rx_on and PHY resets during probe?

qcom_pmic_typec_probe() calls tcpm_register_port() (which starts the RT-FIFO
port->wq worker) and port_start() before pdphy_start(), and pdphy_start()
writes rx_on and calls pmic_typec_pdphy_reset() with no lock shared with
set_pd_rx():

qcom_pmic_typec_probe()           TCPM port->wq
  tcpm_register_port()
  port_start()
                                  set_pd_rx(true)
                                    pdphy_restart()
                                      pmic_typec_pdphy_reset() <-- unpowered
                                      write_rx_ack(true)
                                    rx_on =3D true
  pdphy_start()
    regulator_enable(vdd_pdphy)
    rx_on =3D false                 <-- overwrites rx_on
    pmic_typec_pdphy_reset()      <-- leaves RX_ACKNOWLEDGE uncleared

If port->wq advances to set_pd_rx(true) on an already-attached port before
pdphy_start() runs, pdphy_restart() resets the PHY while vdd_pdphy is still
off, and pdphy_start() can then overwrite rx_on to false and reset the PHY
without clearing USB_PDPHY_RX_ACKNOWLEDGE_REG even though TCPM considers RX
enabled, breaking PD reception for the session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796989190.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D3
