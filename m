Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182345;
	b=yNHWEIbvSyLFqrVqdz1TEaJzZBe+5BoYR8JtTM3U2dPF7Z6NYe3+q9nqXKht7KuZm9Oq
	 L1bOL71/Tz5F+qtTJYKBWcU+wDt4vbj63qm1e7iu6KKnXgIpVPG4O9NJRFto36AxVbg+/
	 A4AguH5BAqvHeSyhbZOIZCLJjmEj1agXBk+zoph5E6n3oRRDcqhPkyqm48JdtPri52Zth
	 qxFZ0cmaEBwo/mVn53ELQUTRiIv7p6qOcRLtDZ4EAFA+xvEyuBsqViyCM2xmmQ2nH3y25
	 bMf/cB0F5bar8tySBpgFf286Qy9922hdFyIa1q3MWTEeOTU2gzr/EzxZvQVLBiZDGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Fs0lFntWLuQ7lZXr8/lggwwfEgKVrzyWfZlYs+TbJM=;
	b=Ak0jLd5FnwpRpoQ1U/nGXsm5pK1mwbRcsZeOedhJ5vkOePkH8d12TU9aORpnEU3stG15
	 7Kd9Ek1NgRlPjAVyDs3t1pOSCCspCZ9RRRc1bmr+OFJ7c4cFz6jQEjHgg6MjU7eY2gizZ
	 rJSF9eeJkRl8eB6LrSbGxgaHCiLZ8zhXqTRD7NYrLlPNy2GD5704zvY8vo/GlVZalmV5W
	 fGeDyAZWBrVna1o2UP6s6ERmWOcVgbk3K2d20Os5KTtuECQJDdu3koxnnVV6beJhF4EWx
	 rjp3qX3K6iTkWXSO4OQPd9YMrPaidsWo2AEtLlPjOK91YfvMa4tTXiYLmcsZqRyHsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAFIXoZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA3A606A31D;
	Sun, 13 Dec 2026 17:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAFIXoZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D681F01562;
	Sun, 13 Dec 2026 17:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182344;
	bh=7Fs0lFntWLuQ7lZXr8/lggwwfEgKVrzyWfZlYs+TbJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAFIXoZZorZANdU3NX4fANivqgyw8ckX/RN58Y1+DUM2n8CaqJQk+uAXVXjmJwYk/
	 pGqc62gAXHOL6vFUqlDfqB8t76snnQOaX9R70+rKJxdML7Dn1RckWJgZo/7s5JjjpB
	 STinfMf/MTxLLWTJw3C+b7A5KZCGgO7wTgmZDs0T2xhVoV4FCy5xPOAcWSegKKePRf
	 hOjyw6qQ6PIGvse+qLXVhPmb6CobHsRCesR2oHyKLeSa3OjI80t/l1BFbyNM9xiV4n
	 3kDQEhTxaUCHrun8pF7P7fa+aOpyeeFjQn2CfSY6iHkvmUgwDc2l7bZJf9iS4lOiFR
	 3pyyWSj/Jb4jw==
Message-ID: <sashiko-outbox-267055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/12] usb: typec: tcpci: Add MediaTek MT6375 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-12-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-12-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:19:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: typec: mt6375: USB2 PHY left in BC1.2 mode after stop or
  start error
- [Medium] usb: typec: mt6375: mt6375_tcpc_init() does not restore
  TCPC_ALERT_MASK
- [Medium] usb: typec: tcpci_mt6375: race between bc12_irq and
  regmap_irq_thread()
- [Low] usb: typec: mt6375: mt6375_tcpc_probe() fetches PD IRQ by index,
  not name
--

commit 49980ae55085c23c944df5afa49c8bfc9ed13f67
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: typec: tcpci: Add MediaTek MT6375 driver

This commit adds a TCPCI driver for the MediaTek MT6375 SubPMIC Type-C
port controller, including vendor register initialization and BC1.2
charger detection using the shared USB2 PHY.

> diff --git a/drivers/usb/typec/tcpm/tcpci_mt6375.c b/drivers/usb/typec/tc=
pm/tcpci_mt6375.c
> new file mode 100644
> index 0000000000000..298557b1031eb
> --- /dev/null
> +++ b/drivers/usb/typec/tcpm/tcpci_mt6375.c

[ ... ]

> +static int mt6375_tcpc_init(struct tcpci *tcpci, struct tcpci_data *data)
> +{
> +	int ret;
> +
> +	ret =3D regmap_multi_reg_write(data->regmap, mt6375_tcpc_init_seq,
> +				     ARRAY_SIZE(mt6375_tcpc_init_seq));
> +	if (ret)
> +		return ret;
> +
> +	/* CC open for 40 ms on PMIC system undervoltage */
> +	ret =3D regmap_set_bits(data->regmap, MT6375_REG_SHIELDCTRL1, BIT(4));
> +	if (ret)
> +		return ret;
> +
> +	/* Auto discharge timer */
> +	return regmap_set_bits(data->regmap, MT6375_REG_WATCHDOGCTRL, BIT(6));
> +}

[Severity: Medium]
Should mt6375_tcpc_init() restore TCPC_ALERT_MASK after a runtime TCPC
hardware reset?

When tcpci_irq() detects a hardware reset (TCPC_POWER_STATUS_MASK =3D=3D 0x=
ff),
it invokes tcpm_tcpc_reset() -> tcpm_init() -> tcpci_init() ->
mt6375_tcpc_init().  Core tcpci_init() only updates tcpci->alert_mask in
software and never writes TCPC_ALERT_MASK, while mt6375_tcpc_probe() only
writes MT6375_ALERT_MASK once at probe.

Leaving TCPC_ALERT_MASK at its reset default (0x7fff) lets alerts outside
tcpci->alert_mask fire and cause tcpci_irq() to return IRQ_NONE.
Reprogramming MT6375_ALERT_MASK in mt6375_tcpc_init() when priv->tcpci is
non-NULL keeps the hardware mask in sync without unmasking alerts early
during probe.

[ ... ]

> +static int mt6375_tcpc_start_bc12(struct tcpci *tcpci, struct tcpci_data=
 *data)
> +{

[ ... ]

> +	/* Ignore a result left by the previous attachment or bootloader. */
> +	ret =3D regmap_write(regmap, MT6375_REG_BC12_IRQ, MT6375_BC12_IRQ_DONE);
> +	if (ret)
> +		return ret;
> +
> +	/* The PHY may not be in use by the USB controller yet */
> +	ret =3D phy_init(priv->usb2_phy);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D phy_set_mode_ext(priv->usb2_phy, PHY_MODE_USB_DEVICE,
> +			       PHY_USB_DEVICE_BC12);
> +	if (ret) {
> +		phy_exit(priv->usb2_phy);
> +		return ret;
> +	}
> +
> +	WRITE_ONCE(priv->bc12_done, false);
> +	enable_irq(priv->bc12_irq);
> +	ret =3D regmap_update_bits(regmap, MT6375_REG_BC12_CTRL,
> +				 MT6375_BC12_ENABLE | MT6375_BC12_DCD_MASK,
> +				 MT6375_BC12_ENABLE |
> +				 FIELD_PREP(MT6375_BC12_DCD_MASK, MT6375_BC12_DCD_600MS));
> +	if (ret) {
> +		disable_irq(priv->bc12_irq);
> +		regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL, MT6375_BC12_ENABLE);
> +		phy_exit(priv->usb2_phy);
> +		return ret;
> +	}
> +
> +	/* Allow for data contact detection and primary/secondary detection. */
> +	return MT6375_BC12_TIMEOUT_MS;
> +}
> +
> +static int mt6375_tcpc_stop_bc12(struct tcpci *tcpci, struct tcpci_data =
*data)
> +{
> +	struct mt6375_tcpc *priv =3D container_of(data, struct mt6375_tcpc,
> +						tcpci_data);
> +	struct regmap *regmap =3D data->regmap;
> +	unsigned int status =3D 0;
> +	int ret;
> +
> +	disable_irq(priv->bc12_irq);
> +	if (READ_ONCE(priv->bc12_done) &&
> +	    !regmap_read(regmap, MT6375_REG_BC12_STATUS, &status))
> +		status =3D FIELD_GET(MT6375_BC12_PORT_MASK, status);
> +
> +	ret =3D regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL,
> +				MT6375_BC12_ENABLE);

[Severity: Medium]
Can mt6375_tcpc_stop_bc12() and mt6375_tcpc_start_bc12() race with
regmap_irq_thread() on the nested bc12_irq?

disable_irq(priv->bc12_irq) only synchronizes on the child irq_desc's
threads_active, which handle_nested_irq() does not increment until
regmap_irq_thread() finishes ACKing registers and dispatching earlier
nested IRQs (such as mt6375-charger's pwr-rdy):

TCPM worker                           regmap_irq_thread()
                                      read_irq_data() /* 0x1d3 bit 7 set */
                                      regmap_write(0x1d3, ...) /* W1C ACK */
                                      handle_nested_irq(earlier hwirq)
mt6375_tcpc_stop_bc12()
  disable_irq(priv->bc12_irq)
    __synchronize_irq()
      /* child threads_active =3D=3D 0 */
  READ_ONCE(priv->bc12_done)          <-- false; drops BC1.2 result
                                      handle_nested_irq(bc12_irq)

Because disable_irq() returns without waiting for regmap_irq_thread(),
mt6375_tcpc_stop_bc12() sees bc12_done as false and reports
POWER_SUPPLY_USB_TYPE_UNKNOWN, dropping a valid charger detection result.

A similar race happens in mt6375_tcpc_start_bc12().  Because
mt6375_tcpc_stop_bc12() disables bc12_irq before clearing
MT6375_BC12_ENABLE, a late completion can latch MT6375_BC12_IRQ_DONE while
masked; on the next attach, a concurrent regmap_irq_thread() can snapshot
that stale bit into data->status_buf[] before mt6375_tcpc_start_bc12()
clears MT6375_REG_BC12_IRQ and calls enable_irq(), causing bc12_done to be
set prematurely for the new session.

> +	/* The PHY gives D+/D- back to USB once the controller gets a role */
> +	phy_exit(priv->usb2_phy);

[Severity: High]
Does this leave the shared USB2 PHY stuck in BC1.2 mode?

mt6375_tcpc_start_bc12() sets PHY_USB_DEVICE_BC12, which asserts
P2A6_RG_BC11_SW_EN in drivers/phy/mediatek/phy-mtk-xsphy.c and routes
D+/D- away from the USB transceiver.  mtk_phy_exit() does not clear
P2A6_RG_BC11_SW_EN, and MediaTek MTU3 (drivers/usb/mtu3/) calls phy_init()
once at probe and never calls phy_set_mode() during role switches, so
P2A6_RG_BC11_SW_EN stays permanently enabled after the first BC1.2 cycle
and breaks all subsequent USB2 device and host data connectivity.

The regmap_update_bits() error path in mt6375_tcpc_start_bc12() has the
same issue, calling phy_exit() without clearing the BC1.2 submode.
Clearing the BC1.2 mode via phy_set_mode() before phy_exit() in both
places avoids stranding the PHY.

[ ... ]

> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return irq;

[Severity: Low]
Should this use platform_get_irq_byname(pdev, "pd") instead of positional
index 0?

Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml requires
interrupt-names with "pd" and "bc12-done", and mt6375_tcpc_probe() already
fetches "bc12-done" by name.  If a DT reorders interrupt-names or omits
"pd", index 0 will bind mt6375_tcpc_irq() to the wrong interrupt or fail
with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D12
