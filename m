Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710893;
	b=ZSyCC3sycGSbvHmkKgFKUu+7V75yKusl8nME/dYmzANTP5XU0dce1Pw+EY2oyZ0p6j7Y
	 hAG4/hq9i9V6QyR9rVTAK1kirgbZ3H4CdhC2SMNuVmRn2t525/QL1lCD07EKp/xvy0LJg
	 Cz0esMIHQEBtY4Nj0Z5BR148YQYEY3MiOiQa7+8E6N/xHNoRJGiOly5TaUFweUJN0Hfjs
	 PIEMMsTQkc3jSaVSwMzPNNvbmRAXzm2mRpYWwtdkwkhADEQ5sAUoV2nN61UZ1VvZatWTQ
	 bQM29acrciZDrqhZWpUXa095+h/APRGHx2SRndCGiYIiqeW6pPheMPFQPYALfl+Pmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rHTpKVtaQSJJ+6j5l7EbahRrOv0vREqUxbfsijRI/i0=;
	b=0QynF7FkwcfKJyqY76c22VJTOPeTM8w7dvGGgOy7jxYoKFIGSxAYKCFu77Pse0WPQFyX
	 SjVm/Rbso/BTfzZ+pnxyWpOEH0EJJ8TWgE3kalHmgRl23tZrFMPSUJmnzt6M+u1M/htHY
	 /yj2IlB3GWiOLAEs28JbsIEQykC7huto39uNKm8q6GNo4j3sd+3vG6tjrF7oH+2Z41tnn
	 C0biFQ3Fc1Nmx9tzqYnEe/miLPPC3jNnajWlpcJr+upPm2nlZGI3456Qxzy/PDyIT9n9A
	 M9xL5ZjhVqL1JA09JUhHJTy+pifaWe/0jK3Nj2CdG7qaxn7v/t61kRh/60OCzxpFgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDipFKCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461FD606A31D;
	Tue,  8 Dec 2026 06:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDipFKCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7DF1F0092B;
	Tue,  8 Dec 2026 06:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710892;
	bh=rHTpKVtaQSJJ+6j5l7EbahRrOv0vREqUxbfsijRI/i0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PDipFKClsjLBCmFv44B+N5hunyE9vpNCFPldaVsyYnebmbwN6vzf5AIb4CSVyISY6
	 o2pjJJ8EyTDUjfuGmHm9BWC+8d+8Y8qJ8QIRO7k79sncbLyjQSRTr5CLH4ssF+E/te
	 W50NO3VUM9imogOf7/vCwAzIg5ISMppmE0eBouRtbDheDPY0J0JsWyY/3G4FpwX+U0
	 AGqrOKxF7vsWm59wwoJbjjlwDsaYahygLV46JkN3NHqgISOy5gpSUuu1RiSeQSGAuy
	 aMFzZAOSyKoNruRr0BxIr0BDYdfrZVy8+wxycnov2YJm6kKPwJ/LhyFGQT964w3Lni
	 T88OFlYi9d8bQ==
Message-ID: <sashiko-outbox-255864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device
 adapter port enable quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minda Chen" <minda.chen@starfivetech.com>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208060048.53286-4-minda.chen@starfivetech.com>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-4-minda.chen@starfivetech.com>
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
Date: Tue, 08 Dec 2026 06:21:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: starfive: adapter port enable bit not cleared on
  probe/shutdown
- [Medium] usb: dwc3: dwc3_gadget_run_stop() omits pre_run_stop rollback
  on timeout
--

commit 29eef584c132c358309ac1e5cea0741d4c2cc5e1
Author: Minda Chen <minda.chen@starfivetech.com>

usb: dwc3: starfive: Add JHB100 USB device adapter port enable quirk

This commit maps the optional adapter register region on StarFive JHB100
and toggles the USB 2.0 adapter port enable bit from the DWC3
pre_run_stop glue callback.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index ca69ac0eb07ce..ebcd43442fc4c 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c

[ ... ]

> @@ -42,6 +45,44 @@ static void dwc3_generic_reset_control_assert(void *da=
ta)
>  	reset_control_assert(data);
>  }
> =20
> +static void dwc3_starfive_jhb100_pre_run_stop(struct dwc3 *dwc3, bool st=
art)
> +{
> +	struct dwc3_generic *data =3D to_dwc3_generic(dwc3);
> +	u32	val;
> +
> +	val =3D readl(data->regs);
> +
> +	if (start)
> +		val |=3D STARFIVE_JHB100_ADAPTER_PORT_EN;
> +	else
> +		val &=3D ~STARFIVE_JHB100_ADAPTER_PORT_EN;
> +
> +	writel(val, data->regs);
> +}

[Severity: Medium]
Can STARFIVE_JHB100_ADAPTER_PORT_EN get stuck asserted if
dwc3_gadget_run_stop() times out waiting for DWC3_DSTS_DEVCTRLHLT to
clear?

dwc3_gadget_run_stop() calls dwc3_pre_run_stop(dwc, true) before polling
DWC3_DSTS_DEVCTRLHLT, and returns -ETIMEDOUT without calling
dwc3_pre_run_stop(dwc, false) or clearing DWC3_DCTL_RUN_STOP and
dwc->pullups_connected.

Because usb_gadget_connect_locked() leaves gadget->connected at 0 on
error, later disconnect paths skip pullup(0) and never clear the bit.
The host then sees a connected port on a halted controller, and a later
connect retry returns 0 early in dwc3_gadget_pullup().

Rolling back dwc3_pre_run_stop(dwc, false), DWC3_DCTL_RUN_STOP, and
dwc->pullups_connected on the timeout path in dwc3_gadget_run_stop()
would avoid this.

> +
> +static const struct dwc3_glue_ops starfive_jhb100_glue_ops =3D {
> +	.pre_run_stop =3D dwc3_starfive_jhb100_pre_run_stop,
> +};
> +
> +static int starfive_dwc3_jhb100_init(struct dwc3_generic *dwc3g)
> +{
> +	struct platform_device *pdev =3D to_platform_device(dwc3g->dev);
> +	struct resource *res;
> +
> +	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "adapter");
> +	if (res) {
> +		/* usb device controller with adapter */
> +		dwc3g->regs =3D devm_ioremap_resource(&pdev->dev, res);
> +		if (IS_ERR(dwc3g->regs))
> +			return dev_err_probe(&pdev->dev, PTR_ERR(dwc3g->regs),
> +					     "failed to get adapter regs\n");
> +
> +		dwc3g->dwc.glue_ops =3D &starfive_jhb100_glue_ops;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can STARFIVE_JHB100_ADAPTER_PORT_EN remain asserted across a BMC reboot
or kexec and break host enumeration?

Neither dwc3_generic_driver nor gadget_bus_type implements a .shutdown
callback, so the adapter port enable bit is left set on reboot or kexec.
On the next probe, the resets property is optional and separate from the
adapter block, and starfive_dwc3_jhb100_init() does not clear the bit.

Inside dwc3_core_probe(), dwc3_core_soft_reset() clears
DWC3_DCTL_RUN_STOP without calling dwc3_pre_run_stop(dwc, false), and
dwc3_gadget_soft_disconnect() returns early while dwc->pullups_connected
is false, leaving the port asserted on a halted controller until bind.

Clearing STARFIVE_JHB100_ADAPTER_PORT_EN in starfive_dwc3_jhb100_init()
and adding a .shutdown handler to dwc3_generic_driver would handle both
transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208060048.5328=
6-1-minda.chen@starfivetech.com?part=3D3
