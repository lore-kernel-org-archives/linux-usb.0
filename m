Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808108;
	b=XPbrbn99c0n+XWiENLkZ1v7YNKbOCFqIC+jk5saGFHaroC9YtVuzlW5NkogBBmBlJHMZ
	 CmhdTK1TjW42lBnmGr+hgTvYekeqBgLxJQLY4hDqGf4oBwB2ry2SFn73IEcXGwKRde5wx
	 Hr0dRFiI2HZTgIdPBj005TbjTkHT3j8ehTxsgIrhWNvZAFiOQwJITDRmf2VJmYl6N/FCc
	 nXVG85Lx1cByWxH7YWlTcjZ98DKLkaF68xAWvCAJeE82UMt1CZQcwIvvBO2bSSJXjCBIj
	 32/vIhHCssK9NzTv1Pi/mTuVeG14tk2zHRMj+kpid1oBnoCyNATCNGr8SQUBtGk9mIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ol+FkheqwEulMl7/55xRtujZQ3/eY5NluhdgfkKqFSU=;
	b=rsMt5CYT2uMGoA4b4w7XINUm3R+s666Y1/8veVwxwB8Yc21++dh0NeGjCA9uen5xewy+
	 23z0PIwHx5kBnzdw//GypL5ews8D5thK0N1tGOv/41EoQ0KvXQoUdpvs9RuplBdVonBOF
	 eXbzQtaZQSYhXIlWaJWt/gwBtqCMGyOo5kqqLsW2OWgVzl91GC8icEbWpb6BWcqhq/JQr
	 ggQUF2ABPfmy6mimx86lqPaAs8ixZ8JP3EWh4GShTmoB+lc8pPTQuWcQSQPtj6GYwFch+
	 Wq4+FELpGSDkoXq8ZGDtb9xuy4ATRQCEBLRcUgNzWckl8iCES7MjR9nfuzsYvgfKI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onbfXhsN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF728606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onbfXhsN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1A71F00A07;
	Wed,  9 Dec 2026 09:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808108;
	bh=Ol+FkheqwEulMl7/55xRtujZQ3/eY5NluhdgfkKqFSU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=onbfXhsN83UaC1UMZnvlOQYST66RHH/U8IoAjoTHCr6k6ytxkSbCuKhxC5aYKqH+D
	 8BlLql8G2tT1W+rnLQJ+wAWreLuhfoVTdps1lg9Mq2/yOFj+dWXLn2+hyI/BFHMDMs
	 OZYcLz0EVp+4xe3hsRHtp2craemkO7RtEAn0BaW1H9z2sLordqt31zUOxKc8LPxXw8
	 5jWs71c+hkbV4auiPFfExPdI4pdqyMi9sMtkIPIw+c19g0ja9Nj2xq30SI4ub09vLR
	 qbbZjPd/bWgk4fgsm9/d+esJmPoR+qcTgkZHY8JOWNTxU/P0aGSLukWNWohkipng6m
	 2nFJXup1AtkVA==
Message-ID: <sashiko-outbox-258383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: fsl_udc: release the IRQ before dropping
 the gadget reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org
In-Reply-To: <2A01D6B8-CC32-440D-92D9-478B73705373@stu.pku.edu.cn>
References: <2A01D6B8-CC32-440D-92D9-478B73705373@stu.pku.edu.cn>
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
Date: Wed, 09 Dec 2026 09:21:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: fsl_udc: fsl_udc_remove() sets stopped unlocked without
  stopping HW
- [Low] usb: gadget: fsl_udc: Fixes tag misattributes UAF to
  3301c215a2bb
--

commit 3396f837fdb1f42c65d103758dbc964896f71d69
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> usb: gadget: fsl_udc: release the IRQ before dropping the gadget reference
>
> fsl_udc_remove() calls usb_del_gadget_udc() as its first action.  Since
> commit 3301c215a2bb ("USB: UDC: Expand device model API interface") that
> helper calls usb_del_gadget() followed by usb_put_gadget(), and the latter
> drops the last reference on gadget->dev, so the gadget release callback
> fsl_udc_release() runs immediately and frees udc_controller.  remove() th=
en
> keeps using that memory: it frees status_req and eps, destroys the DMA
> pool, passes udc_controller to free_irq() and unregisters the memory
> region.  The request_irq() handler is still installed at that point and
> reads udc->stopped, so an interrupt can reach the freed object as well.
>
> KASAN reports a slab-use-after-free read in fsl_udc_remove() when the
> driver is unbound.  An excerpt is included below the --- line.  It was
> reproduced by unbinding the driver in a QEMU VM running 7.4-rc6 with
> CONFIG_KASAN=3Dy; the object is freed by fsl_udc_remove() itself, through
> kobject_put() -> device_release().
>
> Split the teardown: call usb_del_gadget() to unpublish the gadget, stop
> the interrupt and release it with free_irq(), release the remaining
> resources, and only then drop the gadget reference with usb_put_gadget()
> and wait for fsl_udc_release() to run.  This keeps udc_controller alive
> for the whole of remove() and makes the IRQ go away before the object it
> uses is freed.
>
> Fixes: 3301c215a2bb ("USB: UDC: Expand device model API interface")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
Does the Fixes tag point to the right commit?

Commit 3301c215a2bb ("USB: UDC: Expand device model API interface") only
factored the existing device_unregister(&gadget->dev) call in
usb_del_gadget_udc() into usb_del_gadget() and usb_put_gadget() without
changing when fsl_udc_release() runs.

The use-after-free was introduced by commit eab35c4e6d95 ("usb: gadget:
fsl_udc_core: let udc-core manage gadget->dev"), which delegated
gadget->dev registration to udc-core and removed the late
device_unregister() from the end of fsl_udc_remove().  The trailer should
be:

  Fixes: eab35c4e6d95 ("usb: gadget: fsl_udc_core: let udc-core manage gadg=
et->dev")

and the commit message should not blame 3301c215a2bb for introducing the
premature release.

> diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/u=
dc/fsl_udc_core.c
> index 878d70b55530c..af84ad5e10c10 100644
> --- a/drivers/usb/gadget/udc/fsl_udc_core.c
> +++ b/drivers/usb/gadget/udc/fsl_udc_core.c
> @@ -2537,7 +2537,10 @@ static void fsl_udc_remove(struct platform_device =
*pdev)
>  	DECLARE_COMPLETION_ONSTACK(done);
> =20
>  	udc_controller->done =3D &done;
> -	usb_del_gadget_udc(&udc_controller->gadget);
> +	usb_del_gadget(&udc_controller->gadget);
> +
> +	udc_controller->stopped =3D 1;
> +	free_irq(udc_controller->irq, udc_controller);

[Severity: Medium]
Does setting udc_controller->stopped =3D 1 without holding
udc_controller->lock or calling dr_controller_stop() safely quiesce the
controller and IRQ handler?

Because fsl_udc_probe() never sets gadget.irq, gadget_unbind_driver()
skips synchronize_irq().  An in-flight fsl_udc_irq() -> reset_irq() on
another CPU can race on the shared bitfield word via udc->remote_wakeup
and re-enable the controller after fsl_udc_remove() sets stopped:

CPU0                              CPU1
fsl_udc_remove()                  fsl_udc_irq()
  usb_del_gadget()                  if (udc->stopped) // 0
    fsl_udc_stop()                  spin_lock_irqsave(&udc->lock)
      dr_controller_stop()          reset_irq()
      udc->driver =3D NULL              reset_queues()
                                        spin_unlock(&udc->lock)
  udc_controller->stopped =3D 1
                                        spin_lock(&udc->lock)
                                      dr_controller_run()
                                        udc->stopped =3D 0
  free_irq()
    fsl_udc_irq()  // DEBUG_SHIRQ
      udc->driver->...  <-- NULL pointer dereference

With stopped clobbered back to 0, the synchronous handler call under
CONFIG_DEBUG_SHIRQ proceeds past the stopped check and can dereference
the already-cleared udc->driver.

Separately, setting only stopped leaves dr_regs->usbintr and
USB_CMD_RUN_STOP enabled when no gadget driver is bound after a system
suspend/resume cycle, since fsl_udc_resume() calls dr_controller_run()
without checking udc_controller->driver.

fsl_udc_irq() then returns IRQ_NONE without acknowledging dr_regs->usbsts,
leaving the shared IRQ asserted, while USB_CMD_RUN_STOP stays active
against ep_qh_dma when fsl_udc_release() frees ep_qh via
dma_free_coherent(), risking DMA use-after-free.

Holding udc_controller->lock around dr_controller_stop() and setting
stopped =3D 1, and ensuring the hardware stays stopped after free_irq()
(or preventing reset_irq() from calling dr_controller_run() once
stopped), would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2A01D6B8-CC32-440D-=
92D9-478B73705373@stu.pku.edu.cn?part=3D1
