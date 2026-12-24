Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123722;
	b=t+OvCV+4HoOGq3tYBdfsXiZ9/9kkFubTDK/JDEFSv56Oc48Wd5QZnp5oljratpE+4IUW
	 rusrPaHu/g0eYy6Y+W8a5pIGk2yU0V1Xsqfg6sWUu3mDaQZPHLLC3ne9PxZT4ojVgquEm
	 YFLyyJ8Y1wblIOCu987+uOX6ehlotqWO1/JlNRPbp8bln0myKuQbKvZTMuCYwG2/1hPWi
	 fkMe0nWgS7U/cRHB//QbkNvNenUnuS/bk3OJhtvB0BfNDse3Zeq1s4lSTdxorwyIQCwhN
	 jH97x4kVGEpbVfr78rseJ2TNcS2Qe1PAHSOSbfoS+69l5yaYQvY378yBFD+3RB04TXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I4oVs9i06h3dXgGIovi4H9pdf6kT3nHpwAEINoNXEyY=;
	b=sLOiwJ9gjk6c5dCGywAZsDVGUqfaE0vyNwgfdQe5V4xt86Rcs5I5+N80Oe5rgpzJQzNX
	 oib8NyPi4T1XQToWF9QUHw+/Plc43sHP1NfKA8aRnd0V70dPWjjHXsla7KrhJikEBhIWZ
	 NMLhYuOSPHGMMjaxtfH9+2GDjor901SJvN0zF5AxDMfE6Q/kxyekydhwhxqbFr2DuJAPW
	 C1uLzFiMzGDxgC3MfqZJdEgVc7xJHmJek6VQoWwdFCpfDVY32sEzSr9h05zG9c1zPFM4u
	 n3weybGvH5Me1qoanW+CYdGc6PyF8w4SyiipRL2nmkMVV6uB4nSLb7Q34iYnGoOiDOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMKdfUOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9488C606A31F;
	Thu, 24 Dec 2026 14:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMKdfUOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FCE1F000D9;
	Thu, 24 Dec 2026 14:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123722;
	bh=I4oVs9i06h3dXgGIovi4H9pdf6kT3nHpwAEINoNXEyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMKdfUOH7NiyaQ4C7fme8BmRBmIPUUk0Y2DethKiJK4zjHesiuDwAaNtiAxldiOVL
	 vPclOp/n3ZxWZnJ2voyUB+s0cSgckHKyIOeeJMvgXQTi4LVsZW76SB5z9mRAES827D
	 3UyUloshz4lvPZTmFS33JXNtmSnvf/I/+2zZOa/qoGrLzVtJUJcKCNoJaCn3oKAHVU
	 ACKnw3wmQa2Fa0h6T7vYcAZqmiuqbrWYFwQsYBX1A9m2KmYbnM83zNE7QGdoRz8o6d
	 nStw7XB9I2glx5raZdIJu4bSSkkAP3fp5NWhutrv0t+Pe/RBgn/PXfe4hw/RJygtqP
	 3cguENxWaS9Jg==
Message-ID: <sashiko-outbox-287444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/6] usb: gadget: udc: crg: Add endpoint 0 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-4-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
 <20261224-axiado-ax3000-usb-device-controller-v9-4-7f45ec1ce2eb@axiado.com>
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
Date: Thu, 24 Dec 2026 14:48:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: gadget: crg: crg_udc_queue_ctrl() sets AZP on Control
  OUT TRBs
- [Low] usb: gadget: crg: valid SET_ISOCH_DELAY stalled and USB2 speed
  unchecked
- [Low] usb: gadget: crg: crg_udc_handle_setup_pkt() omits w_index check
  on SET_CONFIG
--

commit a5dcf4b8a12d844e9305ca9478341f9765561c8b
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add endpoint 0 handling

This commit adds endpoint 0 setup packet, status stage, and control
transfer handling for the Axiado AX3000/AX3005 USB Device Controller.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ep0.c b/drivers/usb/gadge=
t/udc/crg/crg-udc-ep0.c
> new file mode 100644
> index 0000000000000..05c3756d097ff
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-ep0.c
> @@ -0,0 +1,1146 @@

[ ... ]

> +		case USB_REQ_SET_SEL:
> +			if (setup_pkt->bRequestType !=3D
> +			    (USB_DIR_OUT | USB_RECIP_DEVICE |
> +			     USB_TYPE_STANDARD))
> +				goto stall;
> +			crg_udc->setup_status =3D DATA_STAGE_RECV;
> +			setselrequest(crg_udc, w_value, w_index, w_length);
> +			return;
> +		case USB_REQ_SET_ISOCH_DELAY:
> +			if (setup_pkt->bRequestType !=3D
> +				    (USB_DIR_OUT | USB_RECIP_DEVICE |
> +				     USB_TYPE_STANDARD) ||
> +			    w_index || w_length ||
> +			    w_value >
> +				    FIELD_MAX(
> +					    CRG_U3DC_PTMCTRL_ISOCH_DELAY_MASK))
> +				goto stall;
> +
> +			tmp =3D readl(&crg_udc->uccr->ptmctrl);
> +			FIELD_MODIFY(CRG_U3DC_PTMCTRL_ISOCH_DELAY_MASK, &tmp,
> +				     w_value);
> +			writel(tmp, &crg_udc->uccr->ptmctrl);

[Severity: Low]
Should USB_REQ_SET_ISOCH_DELAY clamp w_value to the register field instead
of stalling when w_value exceeds 16383?

CRG_U3DC_PTMCTRL_ISOCH_DELAY_MASK is GENMASK(13, 0), whereas USB 3.x allows
any 16-bit nanosecond delay up to 65535 ns.  Stalling valid values above
16383 ns can fail compliance tests or topologies with large hub delays.

In addition, neither USB_REQ_SET_SEL nor USB_REQ_SET_ISOCH_DELAY checks
crg_udc->gadget.speed >=3D USB_SPEED_SUPER, so both are accepted instead of
stalled at USB 2.0 speeds.

[ ... ]

> +		case USB_REQ_SET_CONFIGURATION:
> +			if (setup_pkt->bRequestType !=3D
> +				    (USB_DIR_OUT | USB_RECIP_DEVICE |
> +				     USB_TYPE_STANDARD) ||
> +			    w_length || w_value > 0xff)
> +				goto stall;

[Severity: Low]
Should this also reject a non-zero w_index for USB_REQ_SET_CONFIGURATION?

USB Chapter 9 requires wIndex to be zero for SET_CONFIGURATION, and
composite_setup() does not validate ctrl->wIndex either, so a request with
a non-zero wIndex is accepted instead of stalling EP0.

[ ... ]

> +	dir =3D crg_udc->setup_status =3D=3D DATA_STAGE_RECV;

[ ... ]

> +			if (udc_req_ptr->usb_req.zero =3D=3D 1 &&
> +			    udc_req_ptr->usb_req.length !=3D 0 &&
> +			    ((udc_req_ptr->usb_req.length %
> +			      udc_ep_ptr->usb_ep.maxpacket) =3D=3D 0))
> +				need_zlp =3D true; /* zero length packet */

[ ... ]

> +				azp =3D ioc && need_zlp;
> +				td_done +=3D transfer_length;
> +				crg_udc_setup_datastage_trb(
> +					p_trb, trb_dma,
> +					i =3D=3D 0 ? (original_pcs ^ 1) :
> +						 udc_ep_ptr->pcs,
> +					transfer_length,
> +					crg_udc_td_size(usb_req->length, td_done,
> +						udc_ep_ptr->usb_ep.maxpacket, ioc),
> +					ioc,
> +					!ioc, azp, dir, setup_tag);

[Severity: Medium]
Can this set TRB_APPEND_ZLP_MASK (azp) on Control OUT Data Stage TRBs?

dir is 1 for DATA_STAGE_RECV (Control OUT), but need_zlp is computed
without checking !dir.  composite_setup() sets req->zero =3D value < w_leng=
th
regardless of transfer direction, so a shorter multiple-of-maxpacket
Control OUT request will pass azp =3D true to crg_udc_setup_datastage_trb().

Per struct usb_request, zero applies only when writing IN data; setting AZP
on OUT TRBs risks stalling or malformed Control OUT transfers if the
controller acts on it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-axiado-ax3=
000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com?part=3D4
