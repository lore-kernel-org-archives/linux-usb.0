Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679461;
	b=MGltBWU7GQmUHnLN21YePlQ+cprN2dJqcyCIuHtI5FlHt58ZlsI0pOmGDK2Vdyntsd7o
	 oCg6+KzF/r1LXraXqjyxEqP6mUDeVTk+CA+lIcfXdrMaaZUAoRH/CTsnSFxy5lW1NfJNM
	 bCQGdmnNO+DpxETTLAAgd8ENmIjjbQ53ZpayVPHBUzyPEtihLz6uQGP0stUJxgEZtrj7X
	 gpfnghMxoHjX2tjR+Ex5KNM7ZF2BfzYZM6UYy4Os6rDn0g22qMPBMHjbYdCtw+Hz+GoTq
	 gWCuf2X21XAX8BGIPSbpE8lr0LqwnoaF8zwGNwx4MLyVVYp9HPCdXWiCXiP6nM62uHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KDVCK/6AFGwsox8csOmgye3s+Bj/GPyX9kwL9xYFnjk=;
	b=qXE6Ob/OX4oPfpLUs8Ib8rjxcC0x6Z8Nr4vYPDebny7w3SDdIDVVN4DoJmTMU6k9tZJ8
	 VMseHl89J+mt7NNLvjGy1d68OpasPoBET6g+bA7OOAOpW8Ps1c0JURIh/rD85XAx1fI5p
	 o5pLpP6cZGxmUZgjY4MPRLtI1NfeSM/ItPcQDAkut0q0ElGmpP4vf8ruXhHrqnH4flKbm
	 Xz9RjtSIOOFkKVf4h8zw9rFbIXyHLcuw4TwsMSBoB+nYTYXc92rOmsiSimYtzCKvygAmo
	 N9T0M4LNbHHHhTW7mQCKBWSKNSbB3Fryeha68K7KssKHBombPp71Zb3vn7LpFJpaWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScgdA2Sz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86244606A31C
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScgdA2Sz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BE3E1F00936;
	Mon,  7 Dec 2026 21:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679461;
	bh=KDVCK/6AFGwsox8csOmgye3s+Bj/GPyX9kwL9xYFnjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ScgdA2Sz22W44MC2IHbvTu5M8WtTPUmvQa/KyvCYOv07UT/A1ykO9sVwHw9NP+oXV
	 4yZInfHCuKFKJLq9yVBpCDc7Xi+QpxoOWJUV5ZdU+6aRDP3yE7RtGTv2ivPBuEPvtZ
	 uqbSnPM4T5DnVFIOruO4TYE3k2n1DcKG1Cs4LHHQEEXiMAYckfZODvhHxHfz7EqIP+
	 8kI/MlayaBK0ujx3HAqysZynkzmvLiUujElkbDWoQ1v3guclWG0PXUwP1X98oLhwi4
	 WsffpAtFQiWt7T5QbWBzDv/A4hsaWcQkiaLKGicPznyz3BsRmZ3dqKmhMCF1VLJeei
	 fOBONfWyefEcQ==
Message-ID: <sashiko-outbox-255184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: dwc2: gadget: NAK OUT endpoints that have no
 request queued
Reply-To: sashiko-reviews@lists.linux.dev
To: "Malcolm Macdonald" <malcmacd@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-1-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
 <20261208-dwc2-gadget-fixes-v1-1-1568b806b095@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:37:40 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: OUT endpoints left un-NAKed during giveback in
  DDMA mode
- [Low] usb: dwc2: redundant DXEPCTL_SNAK in dwc2_hsotg_ep_enable()
- [Low] usb: dwc2: missing Fixes tag for commit 837e9f00bf99
--

commit 6508e8cf7bf3f6fe9831bb0e80d2149da8a876eb
Author: Malcolm Macdonald <malcmacd@gmail.com>

> usb: dwc2: gadget: NAK OUT endpoints that have no request queued
>
> dwc2_hsotg_ep_enable() sets SNAK only for isochronous OUT endpoints,
> and in descriptor DMA mode nothing sets it again when the last queued
> request of an OUT endpoint completes. Such an endpoint accepts the
> host's next packet although no buffer is programmed for it. The packet
> stays in the RxFIFO that all OUT endpoints share, and in DMA mode
> nothing pops it: RXFLVL stays set and every OUT endpoint, EP0 included,
> stops until the core is reset. A USB reset from the host does not
> clear it.
>
> This happens whenever a function enables an OUT endpoint and queues
> nothing for a while. u_serial queues no OUT request until its tty is
> opened, and when the tty is closed it leaves the requests it had queued
> and queues no more. With the gadget's tty closed, one byte written to
> the host's ttyACM stopped the network of an ECM+ACM gadget (g_cdc), and
> so did the 17th packet after the tty had been opened and closed once.
> ModemManager writes such bytes by itself, as the port declares AT
> commands.
>
> Set SNAK on every OUT endpoint when it is enabled, and again when its
> queue runs empty. dwc2_hsotg_start_req() already clears NAK when it
> starts a request.
>
> On a core without DCFG.EnDevOutNak (before 2.93a) in descriptor DMA
> mode this still leaves a window: a packet that follows the last request
> back to back can arrive before the driver's NAK. Buffer DMA sets NAK in
> hardware after each OUT transfer.
>
> Tested on an Apple A5 (iPad mini, DWC2 2.72a, out of tree) with g_cdc,
> in buffer and descriptor DMA mode: one byte into the never-opened port
> and 30 AT commands into a port opened and closed once are refused and
> the link stays up (both stopped it before); refused bytes arrive once
> the gadget opens the tty; ModemManager's probe, 200 MB of TCP each way
> and repeated reconnects pass.
>
> Also tested on a Raspberry Pi Zero 2 W (bcm2835 params, buffer DMA)
> with the Raspberry Pi OS 6.18.60 kernel and an ECM+ACM configfs gadget:
> one byte into the never-opened port stopped all host-to-device traffic
> 7 out of 7 times without this patch (built-in driver and a rebuild of
> the same source) and 0 out of 5 times with it. ModemManager's probe
> alone stopped it once on the built-in driver.
>
> This change was developed with an AI coding assistant (Anthropic's
> Claude, run through Hermes Agent): it traced the bug, wrote the fix and
> this changelog, and ran the tests described above on the hardware.
>
> Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>

[Severity: Low]
This fixes a bug where enabling a non-isochronous OUT endpoint without
DXEPCTL_SNAK hangs OUT transfers in DMA mode.  Should it carry a Fixes
tag for the commit that removed DXEPCTL_SNAK from dwc2_hsotg_ep_enable():

  Fixes: 837e9f00bf99 ("usb: dwc2: gadget: Final fixes for BDMA ISOC")

and possibly also for the descriptor DMA completion path:

  Fixes: a5c18f113150 ("usb: dwc2: gadget: Enable descriptor DMA mode")

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 7ef704568e090..0744dcf33165c 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -1754,8 +1754,12 @@ static void dwc2_gadget_start_next_request(struct =
dwc2_hsotg_ep *hs_ep)
>  		dwc2_hsotg_start_req(hsotg, hs_ep, hs_req, false);
>  		return;
>  	}
> -	if (!hs_ep->isochronous)
> +	if (!hs_ep->isochronous) {
> +		/* Nothing queued: NAK until something is, see dwc2_hsotg_ep_enable() =
*/
> +		if (!dir_in && hs_ep->index)
> +			dwc2_set_bit(hsotg, DOEPCTL(hs_ep->index), DXEPCTL_SNAK);
>  		return;
> +	}

[Severity: Medium]
Does setting DXEPCTL_SNAK only in dwc2_gadget_start_next_request() still
leave non-isochronous OUT endpoints un-NAKed during request completion in
descriptor DMA mode?

In dwc2_hsotg_complete_request(), the driver unmaps DMA, drops
hsotg->lock, runs usb_gadget_giveback_request(), and only calls
dwc2_gadget_start_next_request() after reacquiring the lock.  The same
unlocked giveback window exists in dwc2_hsotg_process_req_feature().

While that callback runs, DOEPCTL.EPENA is cleared and DOEPCTL.NAKSTS
remains 0, even when another request is already queued.  A host OUT packet
arriving in this window enters the shared RxFIFO with no buffer programmed
and stops all OUT endpoints including EP0 until a core reset.

Setting DXEPCTL_SNAK on OUT completion before unmapping and dropping
hsotg->lock would close this window, since dwc2_hsotg_start_req() clears
NAK when starting the next request.

Also, the commit message implies only cores before 2.93a without
DCFG.EnDevOutNak have a window in descriptor DMA mode, but the driver
never defines or enables DCFG.EnDevOutNak on any core revision.

[ ... ]

> @@ -4295,6 +4299,15 @@ static int dwc2_hsotg_ep_enable(struct usb_ep *ep,
>  			epctrl |=3D DXEPCTL_CNAK;
>  	}
> =20
> +	/*
> +	 * An OUT endpoint must NAK while it has no request, or the core takes
> +	 * the host's packet into the shared RxFIFO with nowhere to put it, and
> +	 * in DMA mode that stops every OUT endpoint. dwc2_hsotg_start_req()
> +	 * clears the NAK when it starts a request.
> +	 */
> +	if (!dir_in)
> +		epctrl |=3D DXEPCTL_SNAK;

[Severity: Low]
Now that DXEPCTL_SNAK is set unconditionally for all !dir_in endpoints
here, can the earlier epctrl |=3D DXEPCTL_SNAK in the USB_ENDPOINT_XFER_ISOC
case of dwc2_hsotg_ep_enable() be removed?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dwc2-gadge=
t-fixes-v1-0-1568b806b095@gmail.com?part=3D1
