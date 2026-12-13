Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192685;
	b=SPWaO3ZIUDEjq/xmzow6RXgDpnlHMISFd3i9x+OmNGEg+tqf2XoNGi4xhTAEdDGb7cZ8
	 g+8xEUIZVixvPtyJsBnhlviSY19C8FSAP2TJEUCj0Yv8eSK0GK/nJ32dvIU0y3HjMKp48
	 upmcufv5XLNN8Z08b5SZXvE/Vc1KFw5eQYO4olOMytgewXgL+G8OmCXBOA4KSDoq1sJ+B
	 MYu7vIvI/tHe4ApklcRzA9Tdb7lNlXAbhJV5Zh2aZaTNwbM3fHNVub5zLKpw/LJSDtM/e
	 r5SbIy5TNE97JrQfniUH+xEuwt6U3ukKgaTfFsGcSV6nGAbQIb+6CyZFUVHx/MRNC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jZS1S6LoToV3oB2kIBWZlIdYT2m4hHl+yQ2Fe1iJnwU=;
	b=SMnJ1fsjNvD8McwidV+JM2tlZUxyP77s7SdZ64+Exk1eQ+hp28TWIoXFwPkilwq4e0/w
	 WcSG+zK0KrCMVmPrt7V/yHFkauZwQ897ZNLN/x2ohlCPIU8HsQLlfbKKi03lj+lBhub/I
	 okxiH2HIttzZaCP01A0+s/A8uLST9DMSZ0p+5K6TKA5Gcjhc+5wvivJx4dF+XVJ1aJ/e9
	 f8UZRcFMwHyWsZ7oNmU/xzpLwQbI8bUFoCULHFdAsjlyHK3ivYrtnhFPvnh8ynCF3tjps
	 4N9/+0bBgpvj41UgqrIpFFnc5VT9yWD9p82zcC2uIeden0iUtdyuO62OX8CIEe/YeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvTdE0kW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA8D606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 20:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvTdE0kW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E0C1F00936;
	Sun, 13 Dec 2026 20:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192685;
	bh=jZS1S6LoToV3oB2kIBWZlIdYT2m4hHl+yQ2Fe1iJnwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HvTdE0kWTIKGpBMvrKX+UXevN4j6WE5TA3Q8QDYNM17ivkR3eNm7kxt73VZlVx4I1
	 gljILaUel6qMC6F4D3hBxp1Yeiv1tRmFGErIPrwXQjF+3uxYHzhPUb7hyzrZHBMP3L
	 Ea9tsTDvBmcQrWDuDIDxEjp0hGe+E5y3ElaOEZrXDNYHps+AVYVKjs3fsHrUIBEhKd
	 +GRGK4mtUMKKTHp/3mj7Jeo6Qj3HNy5FPnsbuj2FZ/n37FU70wMZ/BLYt+ir772sCg
	 Je9mgeFL0jGRWdyMe2M5a8VEQiAQs/0IZoSGkFRU0MVA2Dh76DB63UzRrzhqWCNTn+
	 nX2pSNi41cfVA==
Message-ID: <sashiko-outbox-267210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usbip: vhci: reject out-of-range ISO IN response frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213195808.1844-1-contact@marulee.dev>
References: <20261213195808.1844-1-contact@marulee.dev>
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
Date: Sun, 13 Dec 2026 20:11:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: vhci_recv_ret_submit() gives back unsanitized wire
  iso_frame_desc[]
- [High] usbip: vhci_recv_ret_submit() leaves frame length and ISO OUT
  unvalidated
--

commit fddfc39bd570a416c41176e0dca4573d654a4c65
Author: Yongjin Lee <contact@marulee.dev>

usbip: vhci: reject out-of-range ISO IN response frames

This commit validates returned ISO IN frame offsets and lengths against
urb->transfer_buffer_length in vhci_recv_ret_submit() before padding or
giving the URB back, rejecting out-of-range frames with -EPROTO.

Link: https://lore.kernel.org/stable/20260329131810.522006-1-sebasjosue84@g=
mail.com/
Link: https://lore.kernel.org/linux-usb/179705376184.2692759.18314132770948=
104007@proton.me/

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..58730cbc17267 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c
[ ... ]
> @@ -86,9 +87,31 @@ static void vhci_recv_ret_submit(struct vhci_device *v=
dev,
>  	/* recv iso_packet_descriptor */
>  	if (usbip_recv_iso(ud, urb) < 0) {
>  		urb->status =3D -EPROTO;
> +		urb->actual_length =3D 0;
>  		goto error;
>  	}
> =20
> +	if (usb_pipeisoc(urb->pipe) && usb_pipein(urb->pipe)) {
> +		for (i =3D 0; i < urb->number_of_packets; i++) {
> +			struct usb_iso_packet_descriptor *frame =3D
> +				&urb->iso_frame_desc[i];
> +
> +			if (frame->offset >
> +			    (unsigned int)urb->transfer_buffer_length ||
> +			    frame->actual_length >
> +			    (unsigned int)urb->transfer_buffer_length -
> +				frame->offset) {

[Severity: High]
Does this range check still allow out-of-bounds reads and descriptor
corruption because usbip_pack_iso() overwrites caller-owned offset and
length fields from the peer response?

A peer returning actual_length =3D 0 and offset =3D transfer_buffer_length
passes this check, yet consumers such as sd_isoc_irq() in
drivers/media/usb/gspca/benq.c read from transfer_buffer + offset without
checking actual_length.

Because frame->length is not validated, a peer returning length =3D 0 trigg=
ers
a divide-by-zero in transfer_check() (drivers/media/usb/gspca/sn9c20x.c),
and drivers such as prepare_inurb() (sound/usb/usx2y/usb_stream.c) reuse the
wire-supplied length when resubmitting the URB.

Skipping ISO OUT also leaves wire-overwritten iso_frame_desc[].length
unvalidated for completion handlers like audio_out_callback() in
sound/usb/line6/playback.c.

Should the receive path preserve the caller-submitted offset and length (or
reject responses that change them) for both ISO IN and ISO OUT?

> +				dev_err(&urb->dev->dev,
> +					"recv iso: frame %d outside transfer buffer\n",
> +					i);
> +				urb->status =3D -EPROTO;
> +				urb->actual_length =3D 0;
> +				usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
> +				goto error;
> +			}
> +		}
> +	}

[Severity: High]
Can this error path still pass the rejected wire iso_frame_desc[] entries to
URB completion handlers?

usbip_recv_iso() unpacks the wire descriptors into urb->iso_frame_desc[] in
place before validation completes.  On either a usbip_recv_iso() error or a
range-check failure, jumping to error: leaves those out-of-range offsets,
actual_length values, and status =3D=3D 0 intact when giving the URB back.

ISO completion handlers still inspect per-frame descriptors on -EPROTO.
For example, snd_complete_urb() in sound/usb/endpoint.c does not abort on
-EPROTO and calls retire_inbound_urb() -> retire_capture_urb(), reading out
of bounds from urb->transfer_buffer + urb->iso_frame_desc[i].offset.

In addition, compute_isochronous_actual_length() in drivers/usb/core/devio.c
recomputes urb->actual_length by summing iso_frame_desc[].actual_length,
undoing the urb->actual_length =3D 0 assignment here.

Should the wire descriptors be validated before mutating
urb->iso_frame_desc[], or sanitized (status =3D -EPROTO, actual_length =3D =
0,
safe offset) on the error path?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213195808.1844=
-1-contact@marulee.dev?part=3D1
