Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729696;
	b=xtHZiTUYoYg2FfY831lmH8Y7tttUBnG1xPwrON4QGr7z2CXtQkYZtNxCbNDWvfiQwNrE
	 +Hx694r4x65lkYX686B6W+UtX2DVIi6wYNE2eBIg9zqzJedzdZth+nrmCQi5U3RmcFe9E
	 Od8PQdKZ4Zxjvm7agI/Ubzjc96EEzez7H53P8jTs/cHx8i0INvDRqAibJ2vrCKeW5SD/l
	 36BluqOV8PhhPv20lsxmqIczuydeX5bEPEBDjpUXkYCxk9NlK/G78QwMXhHYgttMD9tuN
	 vRpFgoUwCI4XU6JjIbOuD6ODBVruDG5oMd1HCn/7t/r3XefEwKJnLg78erZapDuLzcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=23iUPsvIRfurIWtQBmaXCIO8maf+Z3LdTy4rYDh8Qos=;
	b=inZ2awvoA+Jd3yCm/e3/cwFJbnjZynYnF46Z048k0ikyVJRMz7jDP6JqE5LP5AZwX+FO
	 rx39sBEB2Yfy3fjeynFGwUvZm+HghRyHKNqyclcr80X5BXPtquwGL55XxZ8avUteoTkkB
	 klapise5heDx/L1O8rtmgsh3H3ut9gQi/zCTO4zzcMQjJk0+pSD2GfIDAwP/bP64feKNM
	 I+i0j08ebh3Ko8ZfdA4Ct309Hc2//OtqSPMdigC8MIY9tQS8Wl/1J1NdViztAWCJLnF/T
	 nDQyBKWuk0xO2HL/FOxsKQyKEbEukyPSAXw+rJHGni7NxkedWQa++w8ti/FW80tEPFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeECvYv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA2A606A31F;
	Thu, 31 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeECvYv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52391F000C4;
	Thu, 31 Dec 2026 15:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729696;
	bh=23iUPsvIRfurIWtQBmaXCIO8maf+Z3LdTy4rYDh8Qos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MeECvYv8ktJmz+Fv2A02JaDJVddVt6ILGHNtM1lmQCkDZ+R/3/JYDEVwo+/Py3m4w
	 0meHJagu8Kv2PmzBLPYWE871dCujX5AFDPG3jGrNrgKc6WD86qrgYFJ0PXjVhQKsA4
	 eNgs1E/rQVeXi0nmikGctvWjrBf4LdQ0oGVW49HeznpHuxnP2k/ImQXKf6apxjcFcP
	 7KSSiSdUTWzb1SRa0Yw+2RcqRDkDKGcqt3JfemBrPB/DlU0Ei+l+RB7/K0/gg51Tu4
	 OF0mz6feoeAybEL+ZW7gYS85PA+dCQAd5q4IuxGLhBUu3t9y58wB6I7Ab7vbypKg1d
	 jFoeC67p34tZg==
Message-ID: <sashiko-outbox-294048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-4-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
 <20261231-msm8974-hsic-chipidea-v3-4-dcf4819fa96f@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:08:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: chipidea: host: missing STOPPED_EVENT on phy_calibrate()
  error
- [Medium] usb: chipidea: host: phy_calibrate() races with root hub
  autosuspend
--

commit 93770f1f07862e3580a11ccb3a85dfc42f21d7d2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: chipidea: host: calibrate the PHY after starting the host

This commit calls phy_calibrate() in host_start() after usb_add_hcd()
succeeds, removing the HCD and failing host startup if calibration returns
an error.

> diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
> index 3862aebccb231..840c0ce6e9c4e 100644
> --- a/drivers/usb/chipidea/host.c
> +++ b/drivers/usb/chipidea/host.c

[ ... ]

> @@ -180,21 +182,26 @@ static int host_start(struct ci_hdrc *ci)
>  	if (ret) {
>  		ci->hcd =3D NULL;
>  		goto disable_reg;
> -	} else {
> -		struct usb_otg *otg =3D &ci->otg;
> +	}
> =20
> -		if (ci_otg_is_fsm_mode(ci)) {
> -			otg->host =3D &hcd->self;
> -			hcd->self.otg_port =3D 1;
> -		}
> +	ret =3D phy_calibrate(ci->phy);

[Severity: Medium]
Can phy_calibrate() race with root hub runtime autosuspend here?

usb_add_hcd() registers the root hub, which enables autosuspend with a
0 ms delay and schedules hub_init_func2 for 20 ms later.  If host_start()
is preempted or takes over 20 ms before phy_calibrate() finishes while no
port connect change is latched yet, the root hub can suspend concurrently:

CPU0                              kworker
host_start()
  usb_add_hcd()
    register_root_hub()
      hub_probe()
        hub_activate(HUB_INIT)
  /* preempted / delayed >20ms */
                                  hub_init_func2()
                                    hub_activate(HUB_INIT2)
                                      usb_autopm_put_interface_async()
                                  usb_runtime_suspend()
                                    ci_ehci_bus_suspend()
                                      ehci_bus_suspend()
                                        ehci_writel(... | HOSTPC_PHCD)
                                        ehci_halt()
  phy_calibrate(ci->phy)          <-- PHY gated / host halted

This puts the PHY into low-power mode (HOSTPC_PHCD) and halts the EHCI
controller before or during calibration, which can cause ULPI timeouts or
missed HSIC device detection.  Holding a runtime PM reference on
hcd->self.root_hub across phy_calibrate() would prevent the race.

> +	if (ret) {
> +		dev_err(ci->dev, "failed to calibrate the PHY: %d\n", ret);
> +		usb_remove_hcd(hcd);
> +		ci->hcd =3D NULL;
> +		goto disable_reg;
> +	}

[Severity: Medium]
Should this error path notify CI_HDRC_CONTROLLER_STOPPED_EVENT before
calling usb_remove_hcd(), as host_stop() does?

usb_add_hcd() invokes ehci_ci_reset(), which sends
CI_HDRC_CONTROLLER_RESET_EVENT.  In ci_hdrc_msm, that calls phy_init() and
phy_power_on(), and under CI_HDRC_OVERRIDE_PHY_CONTROL the PHY is only
powered off and exited on CI_HDRC_CONTROLLER_STOPPED_EVENT.

Clearing ci->hcd here prevents ci_hdrc_host_destroy() from calling
host_stop(), so a phy_calibrate() failure leaks the PHY init and power
counts and leaves the PHY clocks enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-hs=
ic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com?part=3D4
