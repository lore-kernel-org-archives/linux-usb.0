Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248938;
	b=c8l0cK1pH5oMmLy5SS88wrECAe/WsmtDk0XXT0ngMH1wVct6CHHgA6BhO1RRuCvFEJnq
	 sz/HUkmwhzdCvP+Ch+miWqQ6MBHBxUZ7XKEO/Lfhul255/rJtfjr3DgCBt5nrSrTgxXK3
	 rbPJhobMkBEdFYUZ4WsVv9z9BSc+lb6WEa+g/LAngEq1eO1stDahLMa+EEoYgIQJlPxoY
	 KRSIqQIcRXMY33j/EmnMNaKS/Q6e6jrLdUGaQdPLogfDWnkrScmrsz/378IyMgPefVzRJ
	 SJd65NpNWA1zQNhyahaloowjwXHWgYmB2Vck2nIZLtMkHc+yt6Q7OiWAK0sNgSzOaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5MkyeX3tDG0Uw6wit/LF9JbGWM8XluuJbyBzWW7RWkw=;
	b=f9HGtsd0kLBF9FE604n4mSny3Qg+cTaddz0r5c/ipMBGU0dktqrzcYpO5VSbsdpSD9WD
	 9+2ftcmTrHLWizicwZDZnbdFwz2XJYAr6CZyK68aSLxOYdUldeN+Dr8ihAU+YMWI8MhhM
	 2rawLEdiVsbzxoTO895a0pvXA/Ucn0FjpSgWvwFKmhReM5BV3tWD0ZqpyuXSg6gyzrfir
	 M4D0wglJlz8Yz64IOl44h+qb9o+1P6WQJ2zN7xmtrhlsKfJne86PSTKO0Q/1JBawfgkgd
	 g8pOhHzueshPduq034J3/JH0tyT8G49TrOfEb9u3F/wQC+UynCLlBAmZSiQQQGXEYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GszaBZMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A840606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GszaBZMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53811F00936;
	Mon, 14 Dec 2026 11:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248937;
	bh=5MkyeX3tDG0Uw6wit/LF9JbGWM8XluuJbyBzWW7RWkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GszaBZMmk/r1jEdnwB/gQRB8yuBhH2rcDcIqPij2mW9ixorShRFrN+o3QO7aPYL19
	 dqMZ2JAC91FpGWXqkig4qZJIigfP111wRj7pxuQ3wrj6GZbxJCU9J6kS9olN+H5gi0
	 KYRp3xuWu78gHK6SW0+htjopNeUigtl6PjYePuCsnnNbwUCGU9WUJM/iLm/Ir8oH0A
	 y8PUvOvEcHnK14/zSml0ePTEA4op5qq0RsmUR7Mx0UFDxa7nKflZt+63JBBG+ThWt4
	 R5J4EC/miIjPIxtc57dQI6YYzRqZJ3xizA3F3SqVvKR1qHRxVB34x2Lec8USm5jDUv
	 cKOQ2lgz4A0vQ==
Message-ID: <sashiko-outbox-268481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usbip: vhci: validate ISO responses before updating
 URB frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <e333df0b57457e02c7f10eeebba789d8f6556117.1797247263.git.contact@marulee.dev>
References: <20261213195808.1844-1-contact@marulee.dev>
 <e333df0b57457e02c7f10eeebba789d8f6556117.1797247263.git.contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 11:48:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usbip: vhci: peer-mutated number_of_packets breaks ISO checks
  and cleanup
- [Medium] usbip: vhci: valid short ISO IN SG reply tears down TCP
  session
- [Low] usbip: dead unsigned check and type mismatches in
  usbip_recv_iso()
- [Low] usbip: vhci: malformed ISO error path leaves urb->error_count
  unsanitized
--

commit 30661f41d204d68e7ebb7acff3cee55839efcae2
Author: Yongjin Lee <contact@marulee.dev>

usbip: vhci: validate ISO responses before updating URB frames

This commit validates returned USB/IP ISO packet descriptors against the
submitted URB frame layout before copying them into the URB on VHCI,
sanitizes per-frame status and actual_length on receive errors, and
rejects ISO IN scatter-gather replies that would require buffer
relocation.

Link: https://lore.kernel.org/stable/20260329131810.522006-1-sebasjosue84@g=
mail.com/
Link: https://lore.kernel.org/linux-usb/179705376184.2692759.18314132770948=
104007@proton.me/
Link: https://lore-kernel.gnuweeb.org/linux-usb/sashiko-outbox-267210@kerne=
l.org/

> diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_c=
ommon.c
> index 100f8920624bb..a3b52a9faa58e 100644
> --- a/drivers/usb/usbip/usbip_common.c
> +++ b/drivers/usb/usbip/usbip_common.c
> @@ -714,6 +714,48 @@ int usbip_recv_iso(struct usbip_device *ud, struct u=
rb *urb)
>  		return -EPIPE;
>  	}
> =20
> +	if (ud->side =3D=3D USBIP_VHCI) {
> +		struct usbip_iso_packet_descriptor *wire =3D buff;
> +		unsigned int buffer_length;
> +		u32 validated_total =3D 0;
> +
> +		if (urb->transfer_buffer_length < 0) {
> +			dev_err(&urb->dev->dev,
> +				"recv iso: negative transfer buffer length\n");
> +			goto vhci_error;
> +		}
> +		buffer_length =3D urb->transfer_buffer_length;
> +
> +		/* Check every wire descriptor before changing any URB frame. */
> +		for (i =3D 0; i < np; i++) {
> +			struct usb_iso_packet_descriptor *frame =3D
> +				&urb->iso_frame_desc[i];
> +			u32 offset =3D be32_to_cpu(wire[i].offset);
> +			u32 length =3D be32_to_cpu(wire[i].length);
> +			u32 actual =3D be32_to_cpu(wire[i].actual_length);

[ ... ]

> +		if (validated_total !=3D (u32)urb->actual_length) {
> +			dev_err(&urb->dev->dev,
> +				"recv iso: total length %u !=3D actual length %d\n",
> +				validated_total, urb->actual_length);
> +			goto vhci_error;
> +		}
> +	}

[Severity: Low]
Can urb->transfer_buffer_length ever be negative here?  In struct urb it
is an unsigned u32, so the < 0 check is dead code and triggers a
-Wtype-limits warning on W=3D1 builds.

Also, struct usbip_iso_packet_descriptor declares offset, length, and
actual_length as __u32 rather than __be32, so passing them directly to
be32_to_cpu() introduces three sparse warnings on C=3D1 builds.  Finally,
urb->actual_length is a u32 and should be formatted with %u rather than
%d in the total length mismatch log.

[ ... ]

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..d5680a04f6c5f 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c

[ ... ]

> @@ -80,17 +81,54 @@ static void vhci_recv_ret_submit(struct vhci_device *=
vdev,
> +	if (usb_pipeisoc(urb->pipe) && usb_pipein(urb->pipe) &&
> +	    urb->num_sgs) {
> +		unsigned int packed_offset =3D 0;
> +		unsigned int buffer_length =3D urb->transfer_buffer_length;
> +
> +		/* SG receives compact wire data; only accept frames in place. */
> +		for (i =3D 0; i < urb->number_of_packets; i++) {
> +			struct usb_iso_packet_descriptor *frame =3D
> +				&urb->iso_frame_desc[i];
> +
> +			if (packed_offset > buffer_length ||
> +			    frame->actual_length > buffer_length - packed_offset ||
> +			    (frame->actual_length &&
> +			     frame->offset !=3D packed_offset)) {
> +				dev_err(&urb->dev->dev,
> +					"recv iso: SG frame %d requires unsupported padding\n",
> +					i);
> +				urb->status =3D -EPROTO;
> +				urb->actual_length =3D 0;
> +				usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
> +				goto malformed;
> +			}
> +			packed_offset +=3D frame->actual_length;
> +		}
>  		goto error;
>  	}

[Severity: Medium]
Should this SG padding check raise VDEV_EVENT_ERROR_TCP?

By this point both usbip_recv_xbuff() and usbip_recv_iso() have
succeeded, so the RET_SUBMIT PDU has been completely drained and the TCP
stream is still synchronized.  A conforming remote device returning a
short earlier frame followed by data in a later frame hits the local
limitation that usbip_pad_iso() cannot relocate SG buffers, and
VDEV_EVENT_ERROR_TCP triggers vhci_shutdown_connection() and disconnects
the entire virtual device via rh_port_disconnect().

Failing only the affected URB via goto malformed without adding
VDEV_EVENT_ERROR_TCP (or rejecting multi-frame ISO SG URBs in
vhci_urb_enqueue()) would avoid tearing down a healthy session.

[ ... ]

> +malformed:
> +	if (usb_pipeisoc(urb->pipe)) {
> +		for (i =3D 0; i < urb->number_of_packets; i++) {
> +			urb->iso_frame_desc[i].status =3D -EPROTO;
> +			urb->iso_frame_desc[i].actual_length =3D 0;
> +		}
> +	}

[Severity: High]
Can a remote server shrink or zero urb->number_of_packets before ISO
validation and this malformed cleanup loop run?

Earlier in vhci_recv_ret_submit(), usbip_pack_pdu() calls
usbip_pack_ret_submit(), which overwrites urb->number_of_packets with
rpdu->number_of_packets (clamping to 0 if negative or larger than the
submitted count).

With a smaller count, usbip_recv_iso() only validates leading frames and
this loop skips the rest.  With an out-of-range count, it becomes 0,
usbip_recv_iso() returns -EPROTO without VDEV_EVENT_ERROR_TCP, and this
loop runs zero times, leaving frames unsanitized and the stream open.

Consumers like sound/usb/usx2y/usb_stream.c assume
urb->number_of_packets is unchanged and can read out of bounds in
usb_stream_prepare_playback() or divide by zero in stream_start().

Validating rpdu->number_of_packets against the submitted count before
mutating the URB and raising VDEV_EVENT_ERROR_TCP on mismatch would
preserve the submitted count for cleanup and completion.

[Severity: Low]
Does the malformed error path leave urb->error_count unsanitized?

usbip_pack_ret_submit() copies rpdu->error_count from the wire header
into urb->error_count.  This block forces every ISO frame to -EPROTO,
yet urb->error_count keeps the peer-supplied value and is copied to
userspace by processcompl() in drivers/usb/core/devio.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e333df0b57457e02c7f=
10eeebba789d8f6556117.1797247263.git.contact@marulee.dev?part=3D1
