Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029257;
	b=dA33BHlmIqJBbgB3omYtyn2nKGUeLL9Smf0HR2gf1a+5v4qMYn+NUN0CTngfh9b8U4Fr
	 Spwhd7tz7ZNBV5oHw+Rmxtpdkh6gPqeKuieftdK8HQWJ9qmGdv7P04wTxhg70r3w/PRE4
	 JCjTL0vHa26i41XArN/D0PsB0CqUjIg4BWia7/6Urj2KG66x7OY+6hg4t1UqvQTO6figf
	 8LKGAwP6RCCLjCN6AX8r5Jd/zE24gD64VG3D8qzlqZcdpMgj8uaqJ/6tvAybGdPNnD9XK
	 sQMA6tzaFVddwOrtJ+NbUdVJEQYlxcw/nVwziTCnI4y+e7I/V8XOr23haeGlF7qGAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mSAo76YgSWokMu5R1swodrnc2PA3wK3pw/6zMVBs+Lo=;
	b=SIg0cgj2cViT56M67G/bzP8Zt24G+DmDy/JMRhgERFJpTC1QYVvMT/1fbuPAPw29HuIQ
	 UPPbPEMKmcxxAb96yXusYjKoROKv8ljpmnu98DkU74m7w1po9L6WxYN2CfXd+V5pG20Mt
	 6iypt1s3OV7U+LXZILXYCzgGQYKDO98Aix0DRNCzdkcqL55QnhElytB3y7rSQsE9szJPT
	 3kH09+t92uOVUAjMjcV86Henq4BtNtIC3VO/PxMMgv7VrDAwIFoK0JKC8ffIyR2NqVurZ
	 xwSkk6iAgRxPBUefZ4Xu52nhVnfpZ4DIrqA3GrpD67TIYHuWCoJDsTjVvPxXX/qMM3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SL3FQ/gk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9D2606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SL3FQ/gk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04EA21F000D9;
	Wed, 23 Dec 2026 12:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029257;
	bh=mSAo76YgSWokMu5R1swodrnc2PA3wK3pw/6zMVBs+Lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SL3FQ/gkMUhGbkQ4FGfEmMalahumksUghPamiwCIvJEFKWDSlsHbheWLhnfJMslqc
	 R5Sv0xiRWPDR7fumvm75ivhzpHTgryjvGpn2TC0NJz3U1jh4QG03mNVIMq8qcGawSH
	 jmgGvrLf4/wp4sA/1gMLqR4uyCmD9fj8dQ4zA69KTAgIgrxu8+HOiyvnuj7KC2MNOf
	 JByOgfKxZT+z1rt4RkJBVZTQnreFLkiG9imIfUgM4GxEe9j/BhPF59gc2CakHX7l6n
	 UwaMBqF7vz+goFT+eY/Dt+Z6BzM3swzHk20jDpMARG1D4t64BuOZv9ybjkGAfTlRcB
	 /bCx/nbIYDdVQ==
Message-ID: <sashiko-outbox-286105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: cdns3: fix the wrong mult value for HS isoc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179802833309.3379348.2153664168952474357@gmail.com>
References: <179802833309.3379348.2153664168952474357@gmail.com>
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
Date: Wed, 23 Dec 2026 12:34:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: cdns3: cdns3_ep_config() programs HS/SS mult and
  maxburst at lower speeds
--

commit 2c4434e18d303c0f842f477ac837c156f1aa309e
Author: Alex Guo <alexguo1023@gmail.com>

usb: cdns3: fix the wrong mult value for HS isoc

This commit populates priv_ep->mult from usb_endpoint_maxp_mult() (clamped
to EP_CFG_MULT_MAX) for isochronous endpoints in cdns3_gadget_match_ep(),
instead of extracting it from the already-masked usb_endpoint_maxp() value.

> diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-g=
adget.c
> index 04f9c3c1f1257..1e4cfffd71e94 100644
> --- a/drivers/usb/cdns3/cdns3-gadget.c
> +++ b/drivers/usb/cdns3/cdns3-gadget.c
> @@ -2291,7 +2291,10 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *g=
adget,
>  	priv_ep->flags |=3D EP_CLAIMED;
>  	priv_ep->interval =3D desc->bInterval ? BIT(desc->bInterval - 1) : 0;
>  	priv_ep->wMaxPacketSize =3D  usb_endpoint_maxp(desc);
> -	priv_ep->mult =3D USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
> +	priv_ep->mult =3D 0;
> +	if (priv_ep->type =3D=3D USB_ENDPOINT_XFER_ISOC)
> +		priv_ep->mult =3D min(usb_endpoint_maxp_mult(desc) - 1,
> +				    EP_CFG_MULT_MAX);
>  	priv_ep->wMaxPacketSize &=3D USB_ENDPOINT_MAXP_MASK;
>  	if (priv_ep->type =3D=3D USB_ENDPOINT_XFER_ISOC && comp_desc) {
>  		priv_ep->mult =3D  USB_SS_MULT(comp_desc->bmAttributes) - 1;

[Severity: Medium]
Can setting priv_ep->mult from the high-speed autoconfig descriptor cause
cdns3_ep_config() to program a non-zero EP_CFG_MULT and over-reserve
on-chip FIFO memory when the gadget later connects at USB_SPEED_FULL?

Functions such as f_uvc call usb_ep_autoconfig() with their high-speed
descriptor at bind time on dual-speed HS-limited controllers, before bus
speed is negotiated.  If the gadget then enumerates on a Full-Speed host,
cdns3_ep_config() only overrides max_packet_size:

drivers/usb/cdns3/cdns3-gadget.c:cdns3_ep_config() {
	...
	default:
		ep_cfg =3D EP_CFG_EPTYPE(USB_ENDPOINT_XFER_ISOC);
		buffering =3D (priv_ep->bMaxBurst + 1) * (priv_ep->mult + 1) - 1;
	}

	switch (priv_dev->gadget.speed) {
	case USB_SPEED_FULL:
		max_packet_size =3D is_iso_ep ? 1023 : 64;
		break;
	...
	ep_cfg |=3D EP_CFG_MAXPKTSIZE(max_packet_size) |
		  EP_CFG_MULT(priv_ep->mult) |			/* must match EP setting */
		  EP_CFG_BUFFERING(buffering) |
		  EP_CFG_MAXBURST(maxburst);
}

As a result, cdns3_ep_onchip_buffer_reserve() reserves up to 3 KB instead
of 1 KB (which can fail with -EPERM on tight FIFO budgets) and regs->ep_cfg
receives a non-zero EP_CFG_MULT even though Full Speed has no high-bandwidth
mult.

For SuperSpeed-matched isochronous endpoints, cdns3_ep_config() similarly
leaves maxburst non-zero at USB_SPEED_HIGH and USB_SPEED_FULL since commit
92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero").

Clearing a local mult at USB_SPEED_FULL and maxburst below USB_SPEED_SUPER
before computing buffering and programming ep_cfg would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179802833309.337934=
8.2153664168952474357@gmail.com?part=3D1
