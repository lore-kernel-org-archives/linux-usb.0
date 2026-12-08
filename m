Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753708;
	b=1FB8prbe02g4Z+bbHc6IL/knxeIhrr5i2bLUiCzMmTE/7PmC/quQt2Mvpazzyp88c3no
	 HXOZBGzBvQhBpdpirD43nplnZJPmyAZ76fjjy09ywRk891hCOJR8AqDbvrWOIX/nSBx7N
	 Mxeq38FQUCj8iqSW1Xge0bRQCokBOh3TO6mRlbgcIAYiOEHfcCElHkJ9Io970seYDsM1P
	 pA6gOpp5+6p0irm+5XJ8o4bBaiC0ndWygXcYijoemlWEXzB1lNWIv0S4XnWpeQ1bPkqf+
	 TPYOLRWYnxY0jlnQ8wIZuat3mqvJjUsZ0Xg5zXt1cTvMa/rM/fK6y8vUfnMZjdeKByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRW4kLcfYUAKvBJUrGI2WxjatGb0MfloWx/AV2POHg0=;
	b=cjcjUWay02b6oj+Y1aJocIZBizNWL1MFsau4QwJNjc39/Eo+/vPGFeYH7cbscRMVCbqo
	 ay9gj6Qhs+5/CNKzkcVm0028+igOvE7lr818tEvS7Jj0sVWi49SSJqMIVWYsT5vIF/3rR
	 WCYavntm/Bwc+BIBs9ppW1YV7+6YRH9ZytMPszI8ntO03i18HQxWuaHQ/nnY5w6WbsWdm
	 XQiKTele7gx6D65HWTmVqFUbyTvKEfTJIUY76ZhbPoUqUEBHg6pL4bRikKGk0MxpdTYgd
	 0ZlJMm3Ryxtmt9fX3OTL87gdgo57Jk6XSu5YNFopRFRoAm3ck1cXZA+xrY3wYnAxmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVSsEhp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53B4606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 18:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVSsEhp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0881F0092B;
	Tue,  8 Dec 2026 18:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753708;
	bh=iRW4kLcfYUAKvBJUrGI2WxjatGb0MfloWx/AV2POHg0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VVSsEhp01SZecEJdCRi5SN3aXUsaZsCgePI3l9qp1R9VsgCVjQJgZnW5sxv3WXh2/
	 zGB5xisu135kw6p/2wJA3UiGLMU/1a8D48hitJ1iIF1hHd2oSabaNaRKCBjSWfUnUj
	 U5bIsAaV+982av5lcf76QkMmwQhN5hQ7ECk4512s/E9K1HI+sIhujQlzgbdou200R0
	 CbN30fWs6z5ha9BKDc+LI1Juw9EZeeYCWCGset8LtJiF5cm0KnHe0Z14YHMiskruIa
	 0A4Uq+JqN7o0bxNvqBy74tq1BbE7s8uE3oTkQPkkurUqNrcZ0o7UO7GRZXCZjXp8MP
	 y/kshEwFBci1w==
Message-ID: <sashiko-outbox-257237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usbip: check actual_length in RET_SUBMIT against the
 buffer length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261208175417.488200-1-piyus@iiitd.ac.in>
References: <20261208175417.488200-1-piyus@iiitd.ac.in>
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
Date: Tue, 08 Dec 2026 18:15:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: vhci_recv_ret_submit() iso error leaves tainted
  iso_frame_desc[]
- [Low] usbip: commit message overstates connection shutdown on iso
  errors
--

commit 85c2417e88cbcdaa02cf5662620b57f3e942dd80
Author: Piyus Kedia <piyus@iiitd.ac.in>

usbip: check actual_length in RET_SUBMIT against the buffer length

This commit checks urb->actual_length against urb->transfer_buffer_length
for both IN and OUT URBs on the client side in usbip_recv_xbuff(), and
clears urb->actual_length on the usbip_recv_iso() error path in
vhci_recv_ret_submit().

> Check actual_length against transfer_buffer_length for every URB the
> server answers, before the direction test, and clear it on the iso error
> path as well: the URB completes with -EPROTO and no data, and the
> connection is shut down.

[Severity: Low]
Is the commit message accurate in saying the connection is shut down on
the iso error path?

vhci_recv_ret_submit() does not call usbip_event_add(), and
usbip_recv_iso() omits usbip_event_add() on its -EPROTO returns (invalid
number_of_packets and oversized frame actual_length) as well as on
kzalloc_objs() failure.  On those paths the URB completes with -EPROTO,
but the connection stays open.

[ ... ]

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..b7d5ac5b04024 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c
> @@ -86,6 +86,7 @@ static void vhci_recv_ret_submit(struct vhci_device *vd=
ev,
>  	/* recv iso_packet_descriptor */
>  	if (usbip_recv_iso(ud, urb) < 0) {
>  		urb->status =3D -EPROTO;
> +		urb->actual_length =3D 0;
>  		goto error;
>  	}

[Severity: High]
Does clearing only urb->actual_length here leave tainted
urb->iso_frame_desc[] entries on giveback?

In usbip_recv_iso(), usbip_pack_iso() overwrites urb->iso_frame_desc[i]
with the server's offset, length, status, and actual_length before
validating per-frame actual_length or total_length.  When either check
fails, urb->number_of_packets stays positive and those descriptors keep
the untrusted values while usbip_pad_iso() is skipped.

In snd-usb-audio, snd_complete_urb() does not return early on -EPROTO, so
retire_capture_urb() indexes urb->transfer_buffer by the untrusted
iso_frame_desc[i].offset and copies actual_length bytes, causing an
out-of-bounds read.  In usbfs, processcompl() calls
compute_isochronous_actual_length(), which recomputes urb->actual_length
from urb->iso_frame_desc[].actual_length and bypasses the zeroing here.

Validating the wire descriptors before unpacking into
urb->iso_frame_desc[] (or clearing the frame descriptors and
urb->number_of_packets on error) would ensure the URB completes with no
tainted data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175417.4882=
00-1-piyus@iiitd.ac.in?part=3D1
