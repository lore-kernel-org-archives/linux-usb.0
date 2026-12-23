Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014821;
	b=P/iocR3HmVXhiwl/zjSJd2zFuiB9qqyMMDaF/V1AoQKuBwMSIIg70m9CXk2pZsaAnuco
	 woX+9OOs8QO3pjuokQmxBtvzE42VtlfPDJ/SrkiTGpoDpJk4X7Q+Fp492/ONk73xI8tla
	 oWvLnOgg3tmg+uUFAwK7KEvGIGHjwtV1sw71vXtDdbifdVp6LCn0YcvAETSezf3b7yGay
	 iMJB8VeyiuzFS5NulKiMBGXiRVPJilUL1p5HqrY1N0uxNRBs7k+bT5pLiCtBAURLT2SqH
	 amJLXjGG3o2g/k66kvlTykKAsz9uRCZsdd3RNZTkbAxu+9BoXnh7XKQyyEdlfOXMUEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oVKn0qg5Etz282XRraDteh2QdFQWf4JNBokoNdhYO+0=;
	b=FoWwSIF2dPKicxW0Vkro03QdutTsQJ91hRGMtAzZg3pzWlVW9Ltz0jdhACcpD6nxaj4b
	 O+CTzOSNishZ99vi9QjhYsftSKivkIXarhSYYwqZeatdzEmjvXGfNndp6jSS69DDn0yyt
	 iLa/6pwczr8smgG+p6qvh8TkbYKRAkdaR2cFzLREL8BGmo3E3mJ4u4w3mHUa3YYr/959h
	 OcSYAOYajfPJrQreqIcBgmaG4T6n8XSlt45QFO8Vth6mHLw6BR1KPY3R6aB9HfQSST9TN
	 IU7BYmYNF6yg8MW1C4+dLxG+ZQqG0xDU94NutgruCtyT2PfGVz1xY4cBBTHpEzI1tSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLWqc36U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C143E606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLWqc36U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA191F000D9;
	Wed, 23 Dec 2026 08:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014821;
	bh=oVKn0qg5Etz282XRraDteh2QdFQWf4JNBokoNdhYO+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DLWqc36Utvfzam+yFOcxgYTj5iMBXWob1AAK+CWMtDB8oFhdRGxs/hjTlpXSXEuCq
	 sDYVwExEC5gLfLFWHrIQHF2w4mhwmDL3HRSjBdRwOlkv957ARMRw2FRwgJ1zJFmfG1
	 /wMPQadWPWlKTZJBg34y47UKwg9ko5vmoRvzsGmym1JLmEVwOVh5UCBb/MfNJ6hd1R
	 4ZF67J6NMYxnAlRRe+DWm516yQ6mOHjRKq++2ZZJ+xheaQ7oZn7ThKWN1NGJkgWX3i
	 IK4BjFWApO4LrodLoi7vFBaoEaTt9iVEwH0yKNbPsqlTc9bVYBopvwUG3OMQgu3oTw
	 P+gWWpN1yocxg==
Message-ID: <sashiko-outbox-285809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns3: fix the wrong mult value for HS isoc or
 intr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179801393049.3166790.11491250095247763023@gmail.com>
References: <179801393049.3166790.11491250095247763023@gmail.com>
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
Date: Wed, 23 Dec 2026 08:33:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: cdns3: broken HS interrupt mult config in
  cdns3_ep_config()
- [Medium] usb: cdns3: unclamped and unvalidated mult extracted from
  wMaxPacketSize
--

commit 44ade4e8536c6a75df2f7bb048c2b7ca75123f49
Author: Alex Guo <alexguo1023@gmail.com>

usb: cdns3: fix the wrong mult value for HS isoc or intr

This commit changes cdns3_gadget_match_ep() to compute priv_ep->mult
with usb_endpoint_maxp_mult(desc) - 1 instead of calling
USB_EP_MAXP_MULT() on the already-masked priv_ep->wMaxPacketSize.

> diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-g=
adget.c
> index 04f9c3c1f1257..ec34ea189d7e4 100644
> --- a/drivers/usb/cdns3/cdns3-gadget.c
> +++ b/drivers/usb/cdns3/cdns3-gadget.c
> @@ -2291,7 +2291,7 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *ga=
dget,
>  	priv_ep->flags |=3D EP_CLAIMED;
>  	priv_ep->interval =3D desc->bInterval ? BIT(desc->bInterval - 1) : 0;
>  	priv_ep->wMaxPacketSize =3D  usb_endpoint_maxp(desc);
> -	priv_ep->mult =3D USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
> +	priv_ep->mult =3D usb_endpoint_maxp_mult(desc) - 1;
>  	priv_ep->wMaxPacketSize &=3D USB_ENDPOINT_MAXP_MASK;
>  	if (priv_ep->type =3D=3D USB_ENDPOINT_XFER_ISOC && comp_desc) {
>  		priv_ep->mult =3D  USB_SS_MULT(comp_desc->bmAttributes) - 1;

[Severity: Medium]
Does setting priv_ep->mult for USB_ENDPOINT_XFER_INT misconfigure
high-bandwidth high-speed interrupt endpoints in cdns3_ep_config()?

In cdns3_ep_config(), USB_SPEED_HIGH hardcodes max_packet_size to 512
when is_iso_ep is false, while writing EP_CFG_MULT(priv_ep->mult)
unconditionally.  High-bandwidth HS interrupt endpoints require packet
sizes of 513..1024 bytes, so programming EP_CFG_MAXPKTSIZE(512) with a
non-zero mult can truncate packets or fail transfers.

Both cdns3_ep_config() and cdns3_gadget_check_config() also only scale
on-chip FIFO buffering by priv_ep->mult + 1 for USB_ENDPOINT_XFER_ISOC,
leaving interrupt endpoints at priv_dev->ep_buf_size - 1, which can be
smaller than mult + 1 on tight SRAM platforms.

Either update cdns3_ep_config() and cdns3_gadget_check_config() to
handle HS interrupt mult, or restrict priv_ep->mult to
USB_ENDPOINT_XFER_ISOC and adjust the commit subject.

[Severity: Medium]
Can usb_endpoint_maxp_mult(desc) - 1 pass an out-of-range mult value of
3 or a non-zero mult for bulk endpoints into cdns3_ep_config()?

FunctionFS passes user-supplied endpoint descriptors to
cdns3_gadget_match_ep() via usb_ep_autoconfig() without validating
wMaxPacketSize bits 12:11.

Unlike buffering and maxburst, cdns3_ep_config() does not clamp
priv_ep->mult to EP_CFG_MULT_MAX (2).  A reserved value of 3 programs an
illegal EP_CFG_MULT(3) into ep_cfg and over-counts ISOC FIFO buffering,
and bits set on a bulk descriptor program a non-zero EP_CFG_MULT on it.

Consider restricting priv_ep->mult extraction to periodic endpoints and
clamping or rejecting values above EP_CFG_MULT_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801393049.316679=
0.11491250095247763023@gmail.com?part=3D1
