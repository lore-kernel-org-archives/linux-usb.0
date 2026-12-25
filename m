Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227729;
	b=kEfyHFrANOCLuTjlFORhiXw1AbEr1xF4NkqVrj2Bdscw1z6+/kWKRcEEJosppHySqRqZ
	 WMjNwsJhsuaVzlf6YMBDDXYp4c0z0iF/2T2+E4nAIURsWxaROpDNtCcnL299dOH2LFCwI
	 DV2DsV1FIk6UJgvybbTN0fxCtU5R3e6fVzlTrW/mS2yetTrARQPho7W6msLomYOBlebb7
	 R8sfxOrG4EGq77e7neoZf7KUAu/LExZVFuVwhFUfT0eKRJUZCx7Tng6X7eCa8PrQvaw5x
	 ONp/HkroDtNjyPPJ1iXuMfPO0bGhg08h9xej34dl4wFQbq1qyX5dkGnd85AEJpOZjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x/R78iQ5YGPOOvN6xCiYnklnrxjGU5+/cC6hHRoVkBE=;
	b=xclVFTrO6xzYk6AkYaPOMR4GJS3enABBXm3DwYlt4Ec+VTItpwjWrKzitMlYcKsT5qFB
	 mdHjbp650jah3V2Xay+QOWu3FAQHQtyafQZ6J9WNj8ZHts/GtSOfnxuXuIC+21uaoq3i/
	 IvmQJaq9JELNirg2R038eBRxxENqC1QOZyVgLVz8qGYz/p6zpPhQAVH/kL+xFwxf3w4V8
	 Qw2aF69YQ2TCT08DE7p+3XVubmQmW5oExG66nf2DPmTNRzGoVNB/41qj4WgXsTrcLDCTL
	 ut2HDDWnAJKYOPOblrZehnyYRUrZzJ8GW21t82wPViWJdH68dd1feaqW1bUfq0kDbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iL5Fqm3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9273606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iL5Fqm3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1575F1F000D9;
	Fri, 25 Dec 2026 19:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798227729;
	bh=x/R78iQ5YGPOOvN6xCiYnklnrxjGU5+/cC6hHRoVkBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iL5Fqm3X+dtU3vnCppnlFEf6S0SpvYPOxWHeIsPfysM8NIqV+/ptQG1XQiBiHGXbv
	 5xHJTKEOSLbJTlcMw9IxOCfs9guOQ96vcbS5RakJGsttduZmAqF669zuux8vU7hiYp
	 TPOZ1tfbHuEWtimysGJVA4wD1ACD0G28PIU2D2dPgLhEOyngf82NTmyJ0DlTxUz4Ac
	 pi5LD4nL343TRBJ0hQVWRRMEDOKG7j6UPz2KorlNS6jwJgosoPM0o6vJubHC+K1nc9
	 JaQNTZheliCjJubq5CCKnTCm/v8EmlpgbadAVqOfrjrlFyGFuTuOBQV9K6oBSTtALi
	 d6+SiHZATrysw==
Message-ID: <sashiko-outbox-288403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_tcm: detach the tpg before freeing it
 on rmdir
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798223150.9685-1-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com>
 <1798223150.9685-1-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 19:42:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_tcm: unconditional usbg_detach()
  double-unregisters g_target
- [Medium] usb: gadget: f_tcm: usbg_drop_tpg() unbinds active
  multi-function gadget
- [Medium] usb: gadget: f_tcm: usbg_drop_tpg() detaches gadget before
  draining commands
--

commit dd9942b484e2cad19b11576e385e40d3b8809a16
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_tcm: detach the tpg before freeing it on rmdir

This commit calls usbg_detach() unconditionally at the start of
usbg_drop_tpg() so that removing a TPG via rmdir unregisters the gadget
before freeing the usbg_tpg.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..7dce34725a65c 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -1756,6 +1757,15 @@ static void usbg_drop_tpg(struct se_portal_group *=
se_tpg)
>  	unsigned i;
>  	struct f_tcm_opts *opts;
> =20
> +	/*
> +	 * A tpg can be dropped while the gadget is still bound: the rmdir path
> +	 * never calls fabric_enable_tpg(), so nothing else detaches first.
> +	 * Detach here rather than testing tpg->gadget_connect, which is written
> +	 * outside any lock.  usbg_detach() is a no-op when nothing is bound and
> +	 * is the same call the enable=3D0 path makes.
> +	 */
> +	usbg_detach(tpg);

[Severity: High]
Does calling usbg_detach() unconditionally double-unregister the legacy
g_target driver?

usbg_detach() is only a no-op in configfs mode.  In legacy g_target
(drivers/usb/gadget/legacy/tcm_usb_gadget.c), opts->tcm_unregister_callback
calls usb_composite_unregister(&usbg_driver) unconditionally.

In an enable=3D1 -> enable=3D0 -> rmdir sequence, enable=3D1 sets
usbg_driver.gadget_driver.unbind and allocates drv->p in bus_add_driver().
enable=3D0 then runs bus_remove_driver(), which frees drv->p and drops the
gadget_bus_type references without clearing drv->p or .unbind.

When rmdir calls usbg_detach() again, usb_gadget_unregister_driver() and
driver_unregister() both pass their guards and re-enter bus_remove_driver(),
causing a use-after-free and double free of drv->p plus a refcount underflow
on gadget_bus_type.

If a prior enable=3D1 failed in bus_add_driver(), drv->p is NULL while .unb=
ind
is set, so rmdir instead hits the WARN() in driver_unregister().

[Severity: Medium]
Can this also unbind an active multi-function configfs gadget when an
inactive TPG is removed?

In configfs mode, tcm_unregister_callback() calls unregister_gadget_item()
on the parent gadget_info, which unbinds the entire composite gadget
whenever a UDC is bound to it.

If a gadget has functions/tcm.0 instantiated (not linked into configs/c.1,
or already disabled via enable=3D0) alongside another active function such =
as
acm.0 bound to a UDC, removing the inactive TPG with rmdir now disconnects
the entire gadget and all unrelated functions from the host.

> +
>  	tcm_usbg_drop_nexus(tpg);
>  	core_tpg_deregister(se_tpg);
>  	destroy_workqueue(tpg->workqueue);

[Severity: Medium]
Will detaching the gadget before tcm_usbg_drop_nexus() and
destroy_workqueue() leave in-flight commands dereferencing torn-down
function state?

CPU0 (rmdir)                  CPU1 (tpg->workqueue)
usbg_drop_tpg()
  usbg_detach()
    tcm_unbind()
      tcm_cleanup_old_alt()
        fu->flags =3D 0;
        /* frees/NULLs reqs */
    guas_unbind()
      usb_put_function()
        kfree(fu)
                              bot_cmd_work()
                                usbg_submit_cmd()
                                  tpg =3D cmd->fu->tpg;  <-- use-after-free
  tcm_usbg_drop_nexus()
  destroy_workqueue()

In legacy g_target, guas_unbind() frees struct f_uas while work items or
completing target commands still hold cmd->fu.

In configfs mode, tcm_cleanup_old_alt() zeroes fu->flags and frees the USB
requests while configfs_composite_unbind() clears cdev->gadget, causing NULL
pointer dereferences in fuas_to_gadget() and on stream->req_* when
completing commands fall through to the uasp_send_*() paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798223150.9685-1-z=
eroxjacks@gmail.com?part=3D1
