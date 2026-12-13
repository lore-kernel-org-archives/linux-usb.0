Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154556;
	b=hqrRSj/KX+7MP1YdKP31G4xEbWjBKYThzniavcn3NTT7f1QBH0UnMeOrxIbDiH+YVRsz
	 xI/zunU0fgih4YBAfK/z6t7uMUWKSvWblh5J3AXJusa1INxLofLZUWtK87isN+yNGoOok
	 z4zkAeS5IRbdLkqopkAV99PHueB37pVLBbq2TQLSIpyYzZb9GkGD2i/jUzxXSZ1sTZkzU
	 sI8VeaFukTjnrOhL9TAnvKYPKFw4Pbrnljfjwo6t7y8LioD/ieKXyhyFBMQlJZ8X61oU0
	 /DSQ7ET9k/19ZgMGq8eJ8IaJq7GmkOEfTcNtb+p6AUwYTuBm4uiWt6m/bGo0FR3ejKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8yh4krQccZhXBQQvbmBTbrcY4o8IrH4V+NpfeHS7BRk=;
	b=uj/qlSf7ZyhlR5cDhyqBQ4vk71ZO/NmRBPfTHUR900rNgWGG+/TPzPPPJUGNSISBgmgr
	 zO62jMSKPIObJo7VRMKFYeyCKkt6wfEAin1bzaYwca1i5d8ESEd8EED2voJ7UNQZgr+cF
	 F0+pH67YBOi6wk7SVtld6VE5wu2gn0OHtxeM6Ki6VmYXJnMoJf6Sv4p753yBUjpEwCSg7
	 mV8f4gUuvrhpfEakin+QL+lqye6UFVv15R+j1CYHFN99aOdmQ1YWwh9YXllgsqhNqHgO5
	 dcFZcvab6mHMnvqkFsW/iJr/cs8KuDPTCTWKpJYWtAxilW6bFS+e5DGKyw4Ya1IcelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlD7EZrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9D1606A31D;
	Sun, 13 Dec 2026 09:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlD7EZrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C7F1F00936;
	Sun, 13 Dec 2026 09:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154555;
	bh=8yh4krQccZhXBQQvbmBTbrcY4o8IrH4V+NpfeHS7BRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GlD7EZrNehcytzKb3rc2RLWcimwe8+tV4akiWAj+fxDazWiy/uQCw+J+T3TtZ4PsN
	 ebsOwLD609ZQS9w9MaCTy++dUxW+ygA4ix2gDg81Ve6j0hOigALT/2XnEpQA5ryljt
	 WhnJ4HxszXMpMtZ4sHZJQuKG4gATFbS7yIUYXjC+vWz+/gCwY80BpnTniIWS33FZpL
	 0z1kG4MKh7LYTiWu3nDHEDZU/LL3lTXNVrp7q4RPGCfwVlziQ9/KOwZ14sDPBf7i61
	 mOq3P/u6+hQ4vCOsdzqYatIkaWubxFhxmBiuGZgfiFWrbGFu2NPPB0gPkmKt1/Vtc+
	 3MiISlsE0WfAQ==
Message-ID: <sashiko-outbox-266572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/11] usb: typec: tcpci: Add MediaTek MT6375 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:35:54 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: typec: tcpci: undeclared PHY_USB_DEVICE_BC12 in
  mt6375_tcpc_start_bc12()
- [High] usb: typec: tcpci: missing TCPC_ALERT_MASK setup in
  tcpci_mt6375
- [Medium] usb: typec: tcpci: bc12-done IRQ lookup mismatches DT binding
  in mt6375
- [Medium] usb: typec: tcpci_mt6375: phy_set_mode_ext() called without
  phy_init()
- [Low] usb: typec: tcpci_mt6375: missing le16_to_cpu() in
  mt6375_tcpc_check_ids()
--

commit 9f1cec723da33ca80647196db7ffc640d68cb60f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: typec: tcpci: Add MediaTek MT6375 driver

This patch adds a TCPCI driver for the USB Type-C port controller in the
MediaTek MT6375 SubPMIC, including support for BC1.2 charger detection using
the USB2 PHY.

> diff --git a/drivers/usb/typec/tcpm/tcpci_mt6375.c b/drivers/usb/typec/tc=
pm/tcpci_mt6375.c
> new file mode 100644
> index 0000000000000..a0dd8d751e73d
> --- /dev/null
> +++ b/drivers/usb/typec/tcpm/tcpci_mt6375.c

[ ... ]

> +static int mt6375_tcpc_start_bc12(struct tcpci *tcpci, struct tcpci_data=
 *data)
> +{

[ ... ]

> +	ret =3D phy_set_mode_ext(priv->usb2_phy, PHY_MODE_USB_DEVICE,
> +			       PHY_USB_DEVICE_BC12);

[Severity: High]
Where is PHY_USB_DEVICE_BC12 defined?

PHY_USB_DEVICE_BC12 is not declared in include/linux/phy/phy.h or anywhere
else in the tree, so enabling CONFIG_TYPEC_TCPCI_MT6375 fails to compile
(even when CONFIG_GENERIC_PHY is disabled, since phy_set_mode_ext() is a
static inline stub).  In addition, mtk_phy_set_mode() in
drivers/phy/mediatek/phy-mtk-tphy.c ignores its submode argument, so the
PHY-side BC1.2 data-line handover support appears to be missing as well.

[ ... ]

> +static int mt6375_tcpc_stop_bc12(struct tcpci *tcpci, struct tcpci_data =
*data)
> +{

[ ... ]

> +	ret =3D regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL,
> +				MT6375_BC12_ENABLE);
> +	phy_ret =3D phy_set_mode(priv->usb2_phy, PHY_MODE_USB_DEVICE);

[Severity: Medium]
Can mt6375_tcpc_start_bc12() and mt6375_tcpc_stop_bc12() access unclocked
PHY registers when calling phy_set_mode_ext() and phy_set_mode()?

mt6375_tcpc_probe() obtains priv->usb2_phy without calling phy_init(), and
phy_set_mode_ext() in drivers/phy/phy-core.c only calls phy->ops->set_mode()
without initializing the PHY or enabling clocks.  In MediaTek USB2 PHY
drivers (phy-mtk-tphy.c and phy-mtk-xsphy.c), clocks are only enabled
between mtk_phy_init() and mtk_phy_exit(), while u2_phy_instance_set_mode()
unconditionally performs readl()/writel() on PHY registers.

If BC1.2 runs before the USB controller initializes the shared PHY (or when
the USB controller is not bound), this can trigger a bus hang or silently
drop the register writes.  Calling phy_init() before switching the mode
(and pairing it with phy_exit()) would ensure the PHY is clocked.

[ ... ]

> +static int mt6375_tcpc_check_ids(struct mt6375_tcpc *priv)
> +{
> +	struct regmap *regmap =3D priv->tcpci_data.regmap;
> +	u16 vid, pid;
> +	int ret;
> +
> +	ret =3D regmap_raw_read(regmap, TCPC_VENDOR_ID, &vid, sizeof(vid));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_raw_read(regmap, TCPC_PRODUCT_ID, &pid, sizeof(pid));
> +	if (ret)
> +		return ret;
> +
> +	if (vid !=3D MT6375_VENDOR_ID || pid !=3D MT6375_PRODUCT_ID)

[Severity: Low]
Should vid and pid be declared as __le16 and converted with le16_to_cpu()?

The parent regmap in drivers/mfd/mt6375.c uses .val_bits =3D 8, so
regmap_raw_read() copies raw wire bytes without endian conversion, while
TCPC_VENDOR_ID and TCPC_PRODUCT_ID are little-endian per TCPCI.  On a
big-endian kernel, the comparison against MT6375_VENDOR_ID and
MT6375_PRODUCT_ID will fail probe with -ENODEV.

[ ... ]

> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return irq;

[ ... ]

> +	if (priv->usb2_phy) {
> +		priv->bc12_irq =3D platform_get_irq_byname(pdev, "bc12-done");
> +		if (priv->bc12_irq < 0)
> +			return priv->bc12_irq;

[Severity: Medium]
Should probe fail completely when interrupt-names or the bc12-done interrupt
is omitted?

Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml defines
interrupts positionally with minItems: 1 and does not require
interrupt-names or a second interrupt when phys is present.  A schema-valid
Devicetree node with phys and phy-names =3D "usb2" that omits interrupt-nam=
es
(or the optional second interrupt) will currently fail to probe with -ENXIO.

[ ... ]

> +	priv->tcpci =3D tcpci_register_port(dev, &priv->tcpci_data);
> +	if (IS_ERR(priv->tcpci))
> +		return dev_err_probe(dev, PTR_ERR(priv->tcpci),
> +				     "Failed to register the TCPCI port\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, mt6375_tcpc_unregister, priv->tcp=
ci);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_request_threaded_irq(dev, irq, NULL, mt6375_tcpc_irq,
> +					IRQF_ONESHOT, dev_name(dev), priv);
> +	if (ret)
> +		return ret;
> +
> +	device_init_wakeup(dev, true);
> +	dev_pm_set_wake_irq(dev, irq);
> +
> +	return 0;
> +}
> +
> +static void mt6375_tcpc_remove(struct platform_device *pdev)
> +{
> +	dev_pm_clear_wake_irq(&pdev->dev);
> +	device_init_wakeup(&pdev->dev, false);
> +}

[Severity: High]
Does anything configure TCPC_ALERT_MASK during probe or mask it on remove?

tcpci_init() in drivers/usb/typec/tcpm/tcpci.c stores the computed mask in
tcpci->alert_mask without writing the TCPC_ALERT_MASK hardware register.
Unlike other TCPCI drivers such as tcpci_probe() and rt1711h_probe(), this
driver never clears TCPC_ALERT_MASK to 0 before tcpci_register_port() and
devm_request_threaded_irq(), never programs TCPC_ALERT_MASK after requesting
the IRQ, and never masks it to 0 in mt6375_tcpc_remove().

Depending on the bootloader or reset state, Type-C and PD interrupts can be
silently lost if left masked, or unmasked bits outside tcpci->alert_mask can
fire and make tcpci_irq() return IRQ_NONE, risking spurious IRQ disabling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D11
