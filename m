Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209877;
	b=GIUIFetTaZGDqzrEvgrCDe18wxji4xxDs37DXjCso2Z9FgVFHCqGsRvoX1gc+zo5Nng3
	 YrudHf4vozhyQWNGPIRWMBd/KQFkvRqwQdnMKsxwQdTdBxs0d967wSyKD7Lzqe5ACbBLd
	 PE1CgEguiMUagazYhPlIO4cgN3kqzaO5FR5wA1f6qCYEPuedtFGKqhHN8WivzllZkX0dO
	 jTpgkdhd0f1GPCz1Xj6NlsYQXEPmv+UWoByiv0mQ/tnplq8+5WGHwubTABkQxXOj+284I
	 eRVl7aI8L1juGo7FXknZfxOmfpDrvk6CFmR1vhQxA2s+LRqZClWmfjMDY2TmVCWABGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q3mS7JRX5a9FyhI9n4GoaVdjoxdzx6KcuyzKoNQ0NM8=;
	b=a+Iqx51Vtu83T3dkkMDpcuys+401s4rTiCvYpg0EjMkbhqmQewxhJL08ltq1LPsMbrSS
	 kYRpimaOtAURxWCFncu9q1dnGY/aRI2zcmI4xxjfAQrAweK2rKTnRE9NfWvoL9I4jg2eP
	 AEEAk+1FedhH2gjnWT71Z4hlLgGvPkb28+jyWSmJFu0MoB4aOlYgjklBSriv5/H2CdVJ8
	 oO/a1Q7ZLYUsRVUjnN9LbtKUKh88Fyf2IjGjYbkJNeLwBN1XsHOtt0cP1UVgFMjH9zq1A
	 lySyx5Ak41lsNbJ+XNHZPN8/2DyQscwBdGlLKCadWRvqAw5i2vaZnff2+6lBWfGnHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKf6aQSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCA0606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 14:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKf6aQSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB121F000D9;
	Fri, 25 Dec 2026 14:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209877;
	bh=Q3mS7JRX5a9FyhI9n4GoaVdjoxdzx6KcuyzKoNQ0NM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKf6aQShmSTI5+OatzdL3MqehfXGcEEEZzqozNkIuWmiVHf0ENq1VeQQ3iMHnU0At
	 Rjk5Xz4GmG2+IJnd1xpa5EzuI0/zPr1gn0VJBaBkaCCex/jRAKcWz95+1EVyQtrzID
	 H10619gKqbyOw76zf6LlRpPSu0b5ixbXekOqJ/I4tEXjQ3CIdDy5zuW+gOOqJ/c2bu
	 YS+jm6A2m5WAWrrcuOD0RQO1Q1rM087mk6lKXsnC9wSYTc8gjHe7PXAOJE/tbtqWgi
	 G/RMVn+A2G0CJBbZ3S6bWOPMyWyuZxQ7OMSrqUNSs55WCtVvyaFKJEEja05JFpG4va
	 7vyN2NaPc0znA==
Message-ID: <sashiko-outbox-288321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: lpc32xx_udc: free IRQs and drain
 pullup_job on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225143216.1217393-1-congnt264@gmail.com>
References: <20261225143216.1217393-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 14:44:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: gadget: lpc32xx_udc: cancel_work_sync() runs before
  freeing IRQ_USB_LP
- [Low] usb: gadget: lpc32xx_udc: cancel_work_sync() can drop
  pullup-disable work
- [Low] usb: gadget: lpc32xx_udc: inaccurate Fixes tag and commit
  message
- [Low] usb: gadget: lpc32xx_udc: manual devm_free_irq() defeats
  devm_request_irq()
--

commit ba5feac55ff39d517bbe693c200f076f1bcf5903
Author: Cong Nguyen <congnt264@gmail.com>

> usb: gadget: lpc32xx_udc: free IRQs and drain pullup_job on teardown
>
> lpc32xx_udc_probe() registers four IRQs with devm_request_irq() and
> devm_request_threaded_irq(), and both lpc32xx_usb_vbus_irq() and
> pullup() schedule udc->pullup_job. Neither lpc32xx_udc_remove() nor the
> probe error paths free these IRQs or drain pullup_job before destroying
> DMA pools, disabling the clock, and dropping the ISP1301 I2C client
> reference.
>
> Free the IRQs and flush/cancel pullup_job before tearing down DMA,
> clock, and I2C resources on remove and probe error.
>
> Fixes: c67d4262f617 ("usb: gadget: udc: lpc32xx: rework interrupt handlin=
g")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit c67d4262f617 ("usb: gadget: udc: lpc32xx: rework interrupt handling")
only replaced disable_irq()/enable_irq() with PHY interrupt masks.  The
conversion to devm_request_irq() that removed free_irq() from probe error
paths and remove was commit 408b56ca5c8e ("usb: gadget: udc: lpc32xx:
simplify probe"), and commit 24a28e428351 ("USB: gadget driver for LPC32xx")
originally introduced pullup_job without draining it on teardown.

Also, lpc32xx_usb_lp_irq() -> udc_handle_dev() schedules udc->pullup_job as
well, which the commit message omits.

> diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/ud=
c/lpc32xx_udc.c
> index f692ee46f8281..df97665de3498 100644
> --- a/drivers/usb/gadget/udc/lpc32xx_udc.c
> +++ b/drivers/usb/gadget/udc/lpc32xx_udc.c

[ ... ]

> @@ -3157,6 +3157,15 @@ static int lpc32xx_udc_probe(struct platform_devic=
e *pdev)
>  	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
>  	return 0;
> =20
> +err_free_atx_irq:
> +	devm_free_irq(dev, udc->udp_irq[IRQ_USB_ATX], udc);
> +	cancel_work_sync(&udc->pullup_job);
> +err_free_dma_irq:
> +	devm_free_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
> +err_free_hp_irq:
> +	devm_free_irq(dev, udc->udp_irq[IRQ_USB_HP], udc);
> +err_free_lp_irq:
> +	devm_free_irq(dev, udc->udp_irq[IRQ_USB_LP], udc);

[Severity: Medium]
Can lpc32xx_usb_lp_irq() re-schedule udc->pullup_job after
cancel_work_sync() returns here?

lpc32xx_usb_lp_irq() calls udc_handle_dev(), which schedules
udc->pullup_job on suspend/resume and via stop_activity().  If
usb_add_gadget_udc() binds a waiting gadget driver in device_add() and then
fails in sysfs_create_link(), IRQ_USB_LP is still registered at
err_free_atx_irq:

CPU0                              CPU1
lpc32xx_udc_probe()
  usb_add_gadget_udc() -> err
  devm_free_irq(...IRQ_USB_ATX)
  cancel_work_sync(&udc->pullup_job)
                                  lpc32xx_usb_lp_irq()
                                    udc_handle_dev()
                                      schedule_work(&udc->pullup_job)
  devm_free_irq(...IRQ_USB_LP)
  put_device(isp1301_i2c_client)
  return retval (devres frees udc)
                                  pullup_work()
                                    isp1301_pullup_set()
                                      <-- use-after-free

Draining udc->pullup_job after freeing all four IRQs, as
lpc32xx_udc_remove() does, closes this window.

[Severity: Low]
Can cancel_work_sync(&udc->pullup_job) drop a pending pullup-disable work
item and leave OTG1_DP_PULLUP asserted in hardware?

If usb_add_gadget_udc() binds a gadget driver (asserting the pull-up) and
then fails at sysfs_create_link(), gadget unbind queues udc->pullup_job to
clear OTG1_DP_PULLUP over I2C.  Cancelling that work leaves the D+ pull-up
enabled, causing a connected host to see an unresponsive device until reset
or reprobe.

Calling pullup(udc, 0) and flush_work(&udc->pullup_job) after freeing all
four IRQs, matching lpc32xx_udc_remove(), ensures the pull-up is cleared.

[ ... ]

> @@ -3183,9 +3192,15 @@ static void lpc32xx_udc_remove(struct platform_dev=
ice *pdev)
>  		return;
>  	}
> =20
> +	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_ATX], udc);
> +	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
> +	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_HP], udc);
> +	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_LP], udc);

[Severity: Low]
Should these four IRQs use plain request_irq()/request_threaded_irq() and
free_irq() instead of devm_request_irq()?

Because every probe error path and lpc32xx_udc_remove() now frees all four
IRQs manually with devm_free_irq(), devres automatic release is never used
for them and only adds devres tracking allocations and list lookups on
teardown.  Switching to plain request_irq()/free_irq() (or converting the
manual DMA, clock, and I2C teardown to devm actions) avoids that overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225143216.1217=
393-1-congnt264@gmail.com?part=3D1
