Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638716;
	b=TRd+FrwN31lXm2q0T4ODTiUjZGJRGpcAdCNfjcsTF1I8/2v0potnhaAm1olHzmnS3PIL
	 DGasObxGBNuslIMHTostOWRIHYYG5SOVDF2B3bTWHXdOVXJ9KMzJ1W38kit4uQFMKce/M
	 KMUpL3n0jmTfpZnmxWySw5CavqsvJqgkefachtLKts3znyxUnHSMkICGqezrPRiTuirXU
	 aTy7C1yjhnYwyL/Bj1DJYgnZmWMUEdmcf3Af/ZIP8wY1UwIC8BxHp586Xe2KcEapHy6M5
	 gF9AovM3/CXc0attoUWo0msYMsjnYoXTbNCdThLR+Qdpw5WRBttV76DtJj1ZYuWVRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jc1rsaTwBDgU9+j7rgbFllKwvRNgXbHlgGFNp5ZWZPQ=;
	b=eejESDwuBSpS0wZSDJuAb+MpB0d4p+kugXN3xntGSizF3wXKtt7/zq4rOnO9vH5+WyvD
	 H0fDomgBzw14ghU7UZ65r6Ve7BeB4WihMckEHvsG/7X7lOV3N/nSkoEL77ynkxroJQCYi
	 P89MIwZVQZnhLVB1F2UlQOUspxEB0TQrg1pMeb8E+cwZmrj7CqqRYhgXZ1Zb3yzaoHsgC
	 N/+fMW6u/idoti+MFn0u/cqsSeZT7rhKuZkA1Bqa6pC6SRMEN4kEnyb0ghMTBKzX+YmOv
	 ApMzcyI3Q3WkmV+zA1FCIQrCnxWGbwYxKYXIm2q+71GVVDwq+57Q9E4NI0+4Q/+pIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL2GTPft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18F7606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 10:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL2GTPft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EA51F00A07;
	Mon,  7 Dec 2026 10:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638716;
	bh=jc1rsaTwBDgU9+j7rgbFllKwvRNgXbHlgGFNp5ZWZPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FL2GTPftaADS7wdEbeDJUawVXWcMs/nU/ITtEtmTnL4OwsfELVtMWyU27VETKDhBV
	 CYaSKrDcBSAb0y+wvRHAYdW7uMex8hWwCEm/iwKsei5dbGeMmAQM3PlbxvrsumGJ+2
	 pSeHM1ROksul0Lv1xJ/cWboc34fZzqk9XOWMn4Vq458TJssVBXfsLq9H8g8Us8BYDO
	 88e7j+NMEib8MqYITBtQHF/1ukhcBkM1fRk0aUUDRNM5dGtYd7ed7odz2ECnRCUN1r
	 wraNSlOK+vW7WbobgOMAks3GVomWFm/LebNapABSem6qJdKnfFmrlDdoYLAv/49Uvc
	 ToXrehSOn686Q==
Message-ID: <sashiko-outbox-253780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saranya R" <saranya.r@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
References: <20260907101236.1543438-1-saranya.r@oss.qualcomm.com>
 <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:18:36 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: dwc3: dropping suspend when speed is unknown breaks
  BC1.2 on idle ports
- [Medium] usb: dwc3: stale gadget->speed after soft disconnect or reset
  bypasses guard
- [Medium] usb: dwc3: missing suspended/speed check in
  dwc3_gadget_wakeup_interrupt()
- [Low] usb: dwc3: missing Fixes trailer for commit 4decf4060ecf in
  bug-fix commit
- [Low] usb: dwc3: dwc3_gadget_linksts_change_interrupt() lacks speed
  check on U3
--

commit 2c0c5a3486b85832db3c6d89bae3ffa9be7c27f2
Author: Saranya R <saranya.r@oss.qualcomm.com>

> usb: dwc3: gadget: Fix spurious suspend event during HS link training
>
> During HS link training, a spurious DWC3_DEVICE_EVENT_SUSPEND carrying
> link state U3 is fired before CONNECT_DONE completes enumeration. At
> this point gadget->speed is USB_SPEED_UNKNOWN since CONNECT_DONE has
> not yet run. Calling dwc3_gadget_suspend_interrupt() here triggers an
> unwanted composite_suspend, causing the charger framework to drop
> current to 2mA and then ramp back to 500mA on every USB connection.
>
> Fix this by skipping suspend event processing when gadget->speed is
> USB_SPEED_UNKNOWN. This precisely targets the pre-enumeration window
> without affecting genuine suspend events: a real suspend at ADDRESS
> state (required for BC1.2 compliance) only arrives after CONNECT_DONE
> sets gadget->speed to the negotiated speed, so gadget->speed is no
> longer UNKNOWN at that point.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Saranya R <saranya.r@oss.qualcomm.com>

[Severity: Low]
This looks like a regression fix for commit 4decf4060ecf ("usb: dwc3:
gadget: Change condition for processing suspend event"), which removed the
state guard on DWC3_DEVICE_EVENT_SUSPEND.  Should this include:

  Fixes: 4decf4060ecf ("usb: dwc3: gadget: Change condition for processing =
suspend event")

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a88..db65e96470ba0 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -4627,8 +4627,18 @@ static void dwc3_gadget_interrupt(struct dwc3 *dwc,
>  		break;
>  	case DWC3_DEVICE_EVENT_SUSPEND:
>  		/* It changed to be suspend event for version 2.30a and above */
> -		if (!DWC3_VER_IS_PRIOR(DWC3, 230A))
> -			dwc3_gadget_suspend_interrupt(dwc, event->event_info);
> +		if (!DWC3_VER_IS_PRIOR(DWC3, 230A)) {
> +			/*
> +			 * A spurious U3 suspend event is fired during HS link
> +			 * training before CONNECT_DONE sets the gadget speed.
> +			 * Ignore it at that point to avoid triggering an unwanted
> +			 * composite_suspend. A genuine suspend at ADDRESS state
> +			 * (required for BC1.2 compliance) only arrives after
> +			 * CONNECT_DONE, so gadget->speed is no longer UNKNOWN then.
> +			 */
> +			if (dwc->gadget->speed !=3D USB_SPEED_UNKNOWN)
> +				dwc3_gadget_suspend_interrupt(dwc, event->event_info);
> +		}
>  		break;

[Severity: Medium]
Does skipping dwc3_gadget_suspend_interrupt() while gadget->speed is
USB_SPEED_UNKNOWN drop genuine suspend events on already-suspended ports?

When a device attaches to an already-suspended host port that supplies VBUS
without issuing a bus reset, dwc3_gadget_conndone_interrupt() never runs
and gadget->speed stays USB_SPEED_UNKNOWN.

Ignoring that U3 suspend event stops composite_suspend() from calling
usb_gadget_vbus_draw(gadget, 2), leaving the device above the BC1.2 2.5 mA
suspend limit and regressing commit 4decf4060ecf ("usb: dwc3: gadget:
Change condition for processing suspend event").

[Severity: Medium]
Can a stale gadget->speed bypass this check on subsequent connections?

Aside from dwc3_gadget_init(), gadget->speed is only reset to
USB_SPEED_UNKNOWN in dwc3_gadget_disconnect_interrupt().  Neither
dwc3_gadget_soft_disconnect() (used on pullup(0), PM suspend, and error
recovery) nor dwc3_gadget_reset_interrupt() clears it.

After any prior connection sets gadget->speed, reconnecting after a soft
disconnect or host bus reset enters HS link training with the old speed,
so the spurious suspend event still calls composite_suspend().

[Severity: Medium]
Will dwc3_gadget_wakeup_interrupt() still invoke gadget_driver->resume()
unpaired when the preceding suspend event was skipped here?

dwc3_gadget_enable_irq() enables DWC3_DEVTEN_WKUPEVTEN at gadget start, and
dwc3_gadget_wakeup_interrupt() calls dwc->gadget_driver->resume() without
checking dwc->suspended or gadget->speed.

If the link exits a suppressed pre-CONNECT_DONE U3 state via wakeup,
composite_resume() with cdev->config =3D=3D NULL calls usb_gadget_vbus_draw=
()
with min(CONFIG_USB_GADGET_VBUS_DRAW, 100U) (2 mA by default), recreating
the charging current drop.  Gating resume on dwc->suspended avoids this.

[Severity: Low]
Should dwc3_gadget_linksts_change_interrupt() or dwc3_suspend_gadget() also
guard against USB_SPEED_UNKNOWN for older DWC3 revisions?

On DWC3 prior to 2.50a (including 2.30a through 2.40a, which also enter
this branch), dwc3_gadget_enable_irq() leaves DWC3_DEVTEN_ULSTCNGEN enabled
and dwc3_gadget_linksts_change_interrupt() calls dwc3_suspend_gadget()
unconditionally on DWC3_LINK_STATE_U3.

Placing the guard in dwc3_suspend_gadget() (matching dwc3_reset_gadget())
would cover both suspend paths consistently across all revisions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207095840.3960=
284-1-saranya.r@oss.qualcomm.com?part=3D1
