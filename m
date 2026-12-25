Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230832;
	b=g+NcPpijvhjANmYMDsJweD4s4l06uogAnFCIAR/InpNhURQnQd0XlwdfXoK+7MLh8sBe
	 vdMcOmyGWnhFR24OaqkQs90AMgDkWv0+YaxvaLFmUd7a2pkl2ThGxxMgMAW9RSocwtk50
	 TYyTQ5MDCfSUB+kW94SECIrPkBC0UPvkWFCIJs+e886kq40mMcBH+rB8sEUGSDLADK0An
	 s7/dFYx/AeOdK/iGUJmk5sEOe0h0yNHrNuk7wqAyUI5B2++0PsWAh9GMxOyiQGSx10Yhe
	 twraK7ryfG6AevxpY1d3f1tdtkk/N7d/IiDc0E9iQt42i7ivgOi6b9r3t/oej477MuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OAg40Sj0kI9zfb0mLeXxyksvFw7WQYcNhQ8++t0MxPQ=;
	b=liDyiBdzhyiiQhrS5OZiDRyLCsyEqr9Xy+gFHTLsh/uDiVm8HevhLFEF+jKCIoZKpQCt
	 Ru30hz0bDdcIVaFyjxoV37SvxagMrtiDFziYncvsKnst+ic1fvbHeCBsckQLGKykcvjsM
	 5RNlEQrYUZ/C3pDP4aoGjbwdCAmBlfICZTvaVur8ycW1ZoypyhKt6jyzxh7drb9afbDHE
	 BLv5xqTjCmKdYA0lR9r72CzxbmzvxeskVzSPSxlVJw527SOJrNfSW/I4d7JdLfbam4fw8
	 +aWSuabDmSzaU2MQyt4D5HE6xS0PBUJwwPHhLeND9hi4/tyJjTsvUHrItDYpEL9ILeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRXZaONd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476DA606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRXZaONd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77301F000D9;
	Fri, 25 Dec 2026 20:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798230832;
	bh=OAg40Sj0kI9zfb0mLeXxyksvFw7WQYcNhQ8++t0MxPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRXZaONdBztzx8cwpqorA9xAE9oeAe50uiO8+ANLymOqL2RE9gMO88tlxbaVZubXT
	 np/1DRjNW8pRuNX+gjhaTLUXngWSZwnLF38RNbfd32LlhIvRK6HZCdOtzg7jJP4eBG
	 j33140430l7Gpoky/qp4UNECPwumiqmQj3rGDKTS+xDH/baGB2FQJh++M01fJGeZEb
	 MiFcEo3QNM4nAHZO7g3B2XYCshizeFbow0APuR/+fQOFVgf2/lz8mmLlgG9rseBkxd
	 +qJgdkGqQi9+Wjp+Z8EQ8UxUZS/ppCNguTgy6vOE+mgJobHqkIqNpLxgoDGIzphtqP
	 KjrmGfQsDEbWA==
Message-ID: <sashiko-outbox-288440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_tcm: detach the tpg before freeing it
 on rmdir
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798228673.3800-2-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com>
 <1798223150.9685-1-zeroxjacks@gmail.com>
 <1798228673.3800-2-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:33:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_tcm: unconditional usbg_detach()
  double-unregisters g_target
- [Medium] usb: gadget: f_tcm: usbg_drop_tpg() unbinds active
  multi-function gadget
- [Medium] usb: gadget: f_tcm: usbg_drop_tpg() detaches gadget before
  draining commands
--

commit c0c57de862e9c78e755ce20a7a5e7a78963a13c2
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_tcm: detach the tpg before freeing it on rmdir

This commit calls usbg_detach() at the start of usbg_drop_tpg() so that
dropping a TPG via configfs rmdir detaches the gadget before freeing the
usbg_tpg structure.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..9218311b35ded 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -1756,6 +1757,16 @@ static void usbg_drop_tpg(struct se_portal_group *=
se_tpg)
>  	unsigned i;
>  	struct f_tcm_opts *opts;
> =20
> +	/*
> +	 * A tpg can be dropped while the gadget is still bound: the rmdir path
> +	 * never calls fabric_enable_tpg(), so nothing else detaches first.
> +	 * Detach here rather than testing tpg->gadget_connect, which is written
> +	 * outside any lock.  Like enable=3D0, this unbinds the whole composite
> +	 * gadget, not just this function; it is a no-op when nothing is bound,
> +	 * because unregister_gadget() returns -ENODEV once udc_name is cleared.
> +	 */
> +	usbg_detach(tpg);

[Severity: High]
Can calling usbg_detach() unconditionally double-unregister the legacy
g_target driver and cause a use-after-free of drv->p?

In drivers/usb/gadget/legacy/tcm_usb_gadget.c, g_target overrides
opts->tcm_unregister_callback with its own usbg_detach(), which calls
usb_composite_unregister(&usbg_driver) instead of configfs
unregister_gadget().

On a normal enable=3D1, enable=3D0, rmdir sequence, enable=3D0 runs
usb_composite_unregister() -> usb_gadget_unregister_driver() ->
driver_unregister() -> bus_remove_driver().  That frees drv->p via
kobject_put(&drv->p->kobj) without clearing drv->p or
usbg_driver.gadget_driver.unbind.

The subsequent rmdir then calls usbg_detach() a second time, passes the
!driver->unbind and !drv->p guards, and re-enters bus_remove_driver().
That dereferences and double-frees drv->p and drops two extra references
on gadget_bus_type via subsys_put().

[Severity: Medium]
Will this also unbind an active multi-function configfs gadget when
dropping a TPG that was never enabled or was already disabled?

When functions/tcm.0 exists on a composite gadget that is bound to a UDC
for another active function (such as acm or printer),
gi->composite.gadget_driver.udc_name is non-NULL even if this TPG is
disabled.

Calling usbg_detach() unconditionally in usbg_drop_tpg() runs
tcm_unregister_callback() -> unregister_gadget_item() ->
unregister_gadget(), which sees the non-NULL udc_name and tears down the
entire active composite gadget and its unrelated functions.

> =20
>  	tcm_usbg_drop_nexus(tpg);
>  	core_tpg_deregister(se_tpg);
>  	destroy_workqueue(tpg->workqueue);

[Severity: Medium]
Does detaching the gadget before tcm_usbg_drop_nexus() and
destroy_workqueue() race with in-flight SCSI commands on tpg->workqueue
or inside target core?

CPU0                                CPU1
usbg_drop_tpg()
  usbg_detach(tpg)
    tcm_unbind()
      tcm_cleanup_old_alt(fu)
        /* frees/NULLs reqs */
        fu->flags =3D 0
                                    usbg_send_status_response()
                                      uasp_send_status_response()
                                        uasp_prepare_status()
                                          stream->req_status  <-- NULL deref
  tcm_usbg_drop_nexus(tpg)
  destroy_workqueue(tpg->workqueue)

In configfs mode, configfs_composite_unbind() also sets cdev->gadget to
NULL, so concurrent work items calling fuas_to_gadget(cmd->fu) hit a NULL
pointer dereference.  In legacy g_target, guas_unbind() frees struct f_uas
via usb_put_function(), turning cmd->fu accesses into a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798228673.3800-2-z=
eroxjacks@gmail.com?part=3D1
