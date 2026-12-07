Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636895;
	b=y91IQBnEnaqdvDF4vBEyNp35TSVCaK7irTD1HWYRHK39klgBC2YsCECkDTcdJ2LwNfH+
	 atTiodNfRB9CfTEROvQxjabx2R/CEIWBKn4LH4yiAj2iH49OJL0NHobwr15s0dcKIwbpE
	 aMRUmxqh8y2BDr9LzThoTrepGEhTdFzLUujZBJnK/9jdBGdwkisjOeZg0lTh7q9zNX94D
	 2tC48nf/D+4rNZ9x1iSzyX8gWeC2FHh6lB8zK1SaiYlz2AXsj1/DsoHKeV1Pxd4flTDW3
	 Y1d/gjAT2gd1d0JBDPe5jqodMpsiSl6iPulFF9DN5iwzAWtrrO9ONS4Tci8qEbD1IUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3GKwo/NyvZHn8QweIBVym/uZvMmMv0SfElAvDTx1WKA=;
	b=BGyrBqxrJieLV4XRH5twltGAVLXCunMxsDbSAwOZoh+IbhP1v9vNlhjhMHh/IBt7HYJ6
	 pYGjARqiA+M0KVh3faFaWBRv7za2uubsIbDUJDSqoz0D7UM5MRN68Dil8tMhupDu2oOMn
	 aNCGnoqWF5Mq3M1ngtt+v0IZvX5vO1u0bxojdNew3o/PaMkPVxO4C2DMrGaoY0IKvbeoN
	 Y+m3Xv6qeoX64MX51M87d8AApW/JGvaMGR5turU01vd3Sy+XtUVM6jNkQl3+wMZTyL2kh
	 GxQKHQWT3xjxNcw4SOSAaoPIBjiIrWCwROammWcOEecvC/BkoIwBqzGuOFFOi9JALkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0aGT1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB2F606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 09:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0aGT1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C92C1F00936;
	Mon,  7 Dec 2026 09:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636895;
	bh=3GKwo/NyvZHn8QweIBVym/uZvMmMv0SfElAvDTx1WKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JS0aGT1G+f0k5FvqOcscyWLz5uu7Nb0V638UTiXoWQOOqp7f/+3zzMDh4Aohw+W4O
	 o/+1WUPKxG3blU8RJeW0oRP7akKEjBFB8Eul56zsway2slxQUiWF1BC4Zml7/cbn7d
	 U89MW156LEEZ0JzKKBof4/nMOc0vPRXfUQyLZX52PZD0PDU2z1UQHCXQvU6koKtRLo
	 R2CJf9/BDbgo1xEedgp9Kf4cyqTyEzNCUxf7UpStvvJmfAlPajdHJ3r0eQqbHRs8yp
	 j0ETLaJN8k3jTrhWivqguZ49vowVk+SlVnBWyyGb1DwiUjHfuFg8E8Y1TanPzL/eQV
	 totoE/CHqfyLg==
Message-ID: <sashiko-outbox-253732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saranya R" <saranya.r@qti.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207092958.3948138-1-saranya.r@qti.qualcomm.com>
References: <20260907101236.1543438-1-saranya.r@oss.qualcomm.com>
 <20261207092958.3948138-1-saranya.r@qti.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:48:12 +0000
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
- [Medium] usb: dwc3: speed guard drops genuine pre-CONNECT_DONE suspend
  events
- [Medium] usb: dwc3: stale gadget speed bypasses suspend guard on
  reconnect/reset
- [Medium] usb: dwc3: dwc3_gadget_wakeup_interrupt() allows unpaired
  resume callbacks
- [Low] usb: dwc3: dwc3_gadget_linksts_change_interrupt() skips speed
  guard on <2.50a
- [Low] usb: dwc3: missing Fixes trailer for commit 4decf4060ecf
--

commit 3f112d8be31a8e65d8db2310bfa2cb6a70eb2787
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
Since this addresses the pre-CONNECT_DONE suspend behavior introduced when
commit 4decf4060ecf ("usb: dwc3: gadget: Change condition for processing
suspend event") removed the state check on DWC3_DEVICE_EVENT_SUSPEND,
should this include:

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
Can this speed check drop genuine suspend events when a device is plugged
into an already-suspended host or hub port?

In that case the host never issues a bus reset or HS chirp, so
dwc3_gadget_conndone_interrupt() does not run and dwc->gadget->speed stays
USB_SPEED_UNKNOWN.  After 3 ms of bus idle, DWC3 legitimately enters U3
and raises DWC3_DEVICE_EVENT_SUSPEND.

Skipping dwc3_gadget_suspend_interrupt() prevents composite_suspend() from
calling usb_gadget_vbus_draw(gadget, 2), violating the BC1.2 2.5 mA
suspend limit that commit 4decf4060ecf ("usb: dwc3: gadget: Change
condition for processing suspend event") addressed.

[Severity: Medium]
Will dwc->gadget->speed still hold a stale speed from a previous session
during subsequent HS link training?

Outside dwc3_gadget_init(), only dwc3_gadget_disconnect_interrupt() resets
dwc->gadget->speed to USB_SPEED_UNKNOWN.  Both dwc3_gadget_reset_interrupt()
and dwc3_gadget_soft_disconnect() leave the prior negotiated speed in place
until the next CONNECT_DONE, so spurious U3 events there bypass this guard.

[Severity: Medium]
Does skipping dwc3_gadget_suspend_interrupt() here leave
dwc3_gadget_wakeup_interrupt() able to deliver an unpaired resume?

When DWC3 exits that pre-CONNECT_DONE U3 state and fires
DWC3_DEVICE_EVENT_WAKEUP, dwc3_gadget_wakeup_interrupt() calls
dwc->gadget_driver->resume() without checking dwc->suspended or
dwc->gadget->speed.

This invokes composite_resume() and changes VBUS draw without any preceding
composite_suspend().

[Severity: Low]
Should dwc3_gadget_linksts_change_interrupt() have a matching check for
DWC3 revisions prior to 2.50a?

In dwc3_gadget_enable_irq(), revisions prior to 2.50a (including 2.30a
through 2.49a) enable DWC3_DEVTEN_ULSTCNGEN, and
dwc3_gadget_linksts_change_interrupt() still calls dwc3_suspend_gadget()
unconditionally on DWC3_LINK_STATE_U2 and DWC3_LINK_STATE_U3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207092958.3948=
138-1-saranya.r@qti.qualcomm.com?part=3D1
