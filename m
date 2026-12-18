Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567160;
	b=F6Ds3ecFD8pZyA9f1LzjgQrZyCrnGFnM15dpAJFa7eEhmp37WPEx2vaiAlDIcq+YLuVm
	 dLTgeWXAxN/srX07EV1S7plFBI6F9KftOkXjIzwnbBvZ+5DDdG9pTTExYojvW05E2gnwa
	 fkQOULwMGVONNxFqQa7tGzTrf7anIREOmnezorYCYSMNxNk0XKtD0OPOALK0lkppkPSYQ
	 lCCMLmai1ihWpwcnvk9uRyyLPoR/pcd1gi8LNAuB61WIhKflqAErezzMbtIq5dOpVYue9
	 siSQ365iaZGXy0+H1GuR23TZIgQF4041e72lY+67tpJhjJufi1EmpD7fkKA0TJQ5GCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pf5P4fnl2FYiTPEYKdBbANz8Bbb7SsrH6tzb+zFUM08=;
	b=fGlSeCNqTmUTZ6U8YUtPOYqABuZ/zQn/iiLGYUEtoW/mWCbtMjBqw+2W4E/NjF2n0N8Y
	 Q68rDeOywTr6s7MKwxyKRHy4ME0xpINpF+euhlX1u6vuarnRcW+jjWsw+9IrnazAbTDpZ
	 v6HI0S7bO5NXorUzfhdIy6vnT1vDBVd4QY85G4rznaiqb3UgoMlbDlAdPzMdg6viFDQs+
	 UTMen8OueOBJtSfu9vffvxEC3odypzEki0TLno1DQKQ2Zcr0LS/pBWhVIbxBeyqb49tar
	 R0hFqX69ppb9Pr+lBU8r81x2hzqAYg2qR1KK6B0bWPjQj7xP8muLrQvKDt1Vb3oj+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoDgoHT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92132606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoDgoHT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0822B1F000D9;
	Fri, 18 Dec 2026 04:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797567160;
	bh=Pf5P4fnl2FYiTPEYKdBbANz8Bbb7SsrH6tzb+zFUM08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BoDgoHT+zKLFPla9Tu1uyEs+vXLFIRsZBgQ3vkRG7JgizqvYPa7WXdq3rQtexsnpn
	 wAz4jea+6pnZ9k2Ysat+ZxWlkaCot0CcIgCdpAfEMRrAYXqHzKbO16iFCO7ljCtqCV
	 Nza/AHHJMQD+IXUcXP4eW/Qhb2QGonsLcM+CyUVNVTiFwqZ8eTti1zpxSiRUOFJMgV
	 +ytpEJ6XwohdTuT2ewkj55jh/WQLFQ/j3UaGl43P9U0dHx0xTuPunYcrFvLn4hR/c+
	 Tk3qDwZZWrAC3lj6bX2akoKXhv7VwLkq7qpnLONPyXw/KP943jkdV4uhvfEoXf8lns
	 7WI500ESH2+AQ==
Message-ID: <sashiko-outbox-276683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218035837.1345-1-xyangxi5@gmail.com>
References: <20261218035837.1345-1-xyangxi5@gmail.com>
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
Date: Fri, 18 Dec 2026 04:12:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: cdns3: IRQ storm or masking while cdns_resume() runs with
  in_lpm true
- [High] usb: cdns3: use-after-free of host_dev in cdns_wakeup_irq() on
  resume
--

commit 1f29a106394473c6fcf017b1ef54df9612f7ff05
Author: Yangxi Xiang <xyangxi5@gmail.com>

usb: cdns3: call cdns_resume() outside cdns->lock

This patch moves cdns_resume() ahead of spin_lock_irqsave(&cdns->lock, flag=
s)
in cdns3_controller_resume() so that only the cdns->in_lpm update runs under
cdns->lock.

> diff --git a/drivers/usb/cdns3/cdns3-plat.c b/drivers/usb/cdns3/cdns3-pla=
t.c
> index af67e8bc160c8..c33ec853a5a03 100644
> --- a/drivers/usb/cdns3/cdns3-plat.c
> +++ b/drivers/usb/cdns3/cdns3-plat.c
> @@ -292,8 +292,8 @@ static int cdns3_controller_resume(struct device *dev=
, pm_message_t msg)
> =20
>  	cdns3_set_platform_suspend(cdns->dev, false, false);
> =20
> -	spin_lock_irqsave(&cdns->lock, flags);
>  	cdns_resume(cdns);
> +	spin_lock_irqsave(&cdns->lock, flags);
>  	cdns->in_lpm =3D false;
>  	spin_unlock_irqrestore(&cdns->lock, flags);
>  	cdns_set_active(cdns, !PMSG_IS_AUTO(msg));

[Severity: High]
Can running cdns_resume() while cdns->in_lpm is still true trigger an
unhandled IRQ storm or mask the USB IRQ?

Inside cdns_resume(), cdns3_gadget_resume() -> cdns3_gadget_config() unmasks
peripheral interrupts (ep_ien and usb_ien), and on power loss
cdns_hw_role_switch() can start a new role.  Because local IRQs are now
enabled while cdns->in_lpm remains true, any interrupt raised before
cdns_resume() returns hits handlers that still treat the controller as
suspended.

On platforms with separate level-triggered IRQs and no wakeup IRQ (such as
TI K3), cdns3_device_irq_handler() and cdns_drd_irq() return IRQ_NONE witho=
ut
clearing the interrupt status when cdns->in_lpm is true, causing an interru=
pt
storm until the IRQ core disables the line.  On platforms sharing an IRQ wi=
th
cdns_wakeup_irq() (such as i.MX8), cdns_wakeup_irq() sees cdns->in_lpm set,
flags wakeup_pending, and masks the shared line via disable_irq_nosync()
while resume is still running.

Should cdns->in_lpm be cleared under cdns->lock before calling cdns_resume(=
)?

[Severity: High]
Can cdns_wakeup_irq() use cdns->host_dev after it is freed during a role
switch in cdns_resume()?

When power was lost during suspend without cdns->role_sw and the controller
switches away from USB_ROLE_HOST, cdns_host_exit() unregisters and frees
cdns->host_dev before clearing the pointer, while cdns->role is still
USB_ROLE_HOST and cdns->in_lpm is still true:

CPU0                             CPU1 (<hardirq>)
cdns3_controller_resume()
  cdns_resume()
    cdns_hw_role_switch()
      cdns_role_stop()
        cdns_host_exit()
          platform_device_unregister(cdns->host_dev)
                                 cdns_wakeup_irq()
                                   if (cdns->in_lpm)
                                     pm_request_resume(&cdns->host_dev->dev)
                                       <-- use-after-free
          cdns->host_dev =3D NULL

Because cdns->wakeup_irq is neither disabled nor synchronized before
cdns_host_exit(), cdns_wakeup_irq() can run concurrently on a shared IRQ li=
ne
(or on the resuming CPU now that local IRQs are enabled) and call
pm_request_resume() on the freed platform_device in hardirq context.

Similarly, if __cdns_host_init() fails after setting cdns->host_dev =3D xhc=
i,
its err1 path drops the platform_device without clearing cdns->host_dev,
leaving a dangling pointer that cdns_wakeup_irq() can dereference the same
way.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035837.1345=
-1-xyangxi5@gmail.com?part=3D1
