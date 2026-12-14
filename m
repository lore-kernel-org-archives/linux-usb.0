Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258654;
	b=PQtY1m8Nr3Nj9qWQdUQe+TneKHikEdnDVC4ezhBuU8r/T6nTmth6PCGkwdbf5D+USWbX
	 tcXQbMAiJ1Kt1TjjKxqgOFD3EcWo9WwPeYLr93exRvqFSPdMJrkJQVCodjO/vAR+ee18t
	 WxQEVMuR+xTv0gRW/q+EIlUsYRXjWQ/lohnXFJx+ED+E/TMJ1Hb2EBLeTlQYVJlQ8kJMP
	 zxkP0jSGWNgjD7diFUJ2lZKThkcU4Zsx1ZKcvqP74PaUuuZxNTUGqEbpimmlSqu1Txjet
	 2r/Ulw5hlies7k7fvkjjj58wGTykDREUzXTeUaYMnewG8Lj2XkAznc5VSoVLxZ9liog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pI0t9cclrZg/5aIRGXnlY4mDB2V+7J9os1EAm5W2VNY=;
	b=P5CDvGeDdtqrnELSxNsw3ngmevsMDAQ6sRJuIHAbAsmYV0MNE5WKAK3F9nI5ZFFZdkBV
	 3Q8Mer6yxkJiOYQtludHKpqM0wnWS5TVH/jz0JNFtDWiGFxxslIITJGJXfl0pV3wqbI40
	 w5HokMMqEflPYl+GYSBAtu0L4MUea4AG2TtE7ymVB5GjFbXAugeUe2BgRBItc6l6pjFgo
	 Qe5M4i4BJwDmPkz7Q0iAjUDkRxUVYXtc2RDw02XJY6s4gkzunZ7h5uixeqPov7ge0QVlI
	 o5CUjKUII4MJ67E0vImWwoUtaH+GYB5rdfra9y+U4ksrwPPWv0AyyNd34HoWWQm7eHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq3lSsTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B504606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq3lSsTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9DA71F00936;
	Mon, 14 Dec 2026 14:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258654;
	bh=pI0t9cclrZg/5aIRGXnlY4mDB2V+7J9os1EAm5W2VNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fq3lSsTkndiaVhowqW2hJ3Bz19kCXzpjYprkmUodouX9LuBfCyRyTIaaso4JcpApR
	 oTK5VrcRb5NiYDX6upGF46G9snOIh+xtd5jQsZGaVhYjTyngq9L095eMTOHESaeHKy
	 b85n6GpCDkHfJ0SA+RzKCiuxj4IxEwDNs8qcA/bJ6Vy4OuZG1jNAK64677q8hmk8gN
	 lvDq1U6l2lVJpbl07WZ0Y1YoAy+6dCjI883jjNpVglUbhcVmq29BCgKvjowCjB1C6h
	 C0wINMb11+gplG31nJFf/eamOLSYLWZZPlCLvjklf9tmUZsE5blnOxW7ue55dXK29N
	 rbjW5kzXvp3Ug==
Message-ID: <sashiko-outbox-268695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y 1/3] usb: usbip: fix integer overflow in
 usbip_recv_iso()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214141212.1233-2-contact@marulee.dev>
References: <20261214141212.1233-1-contact@marulee.dev>
 <20261214141212.1233-2-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:30:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: usbip: NULL pointer dereference of urb->dev in
  usbip_recv_iso()
- [High] usb: usbip: missing usbip_event_add() on -EPROTO in
  usbip_recv_iso()
- [Medium] usb: usbip: np =3D=3D 0 rejection conflicts with 8d155e2d1c410 in
  6.12.y
--

commit e5cb576130877610620898cc78d5556a6f9b32f0
Author: Kelvin Mbogo <addcontent08@gmail.com>

usb: usbip: fix integer overflow in usbip_recv_iso()

This commit rejects urb->number_of_packets values outside
[1, USBIP_MAX_ISO_PACKETS] in usbip_recv_iso(), zeroes
urb->number_of_packets on error, and switches the descriptor buffer
allocation from kzalloc() to kcalloc().

Link: https://patch.msgid.link/20260325103640.8090-1-addcontent08@gmail.com

> diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_c=
ommon.c
> index ba9e7c616e129..9e878b029d66e 100644
> --- a/drivers/usb/usbip/usbip_common.c
> +++ b/drivers/usb/usbip/usbip_common.c

[ ... ]

> @@ -682,11 +682,21 @@ int usbip_recv_iso(struct usbip_device *ud, struct =
urb *urb)
>  	if (!usb_pipeisoc(urb->pipe))
>  		return 0;
> =20
> -	/* my Bluetooth dongle gets ISO URBs which are np =3D 0 */
> -	if (np =3D=3D 0)
> -		return 0;
> +	if (np <=3D 0 || np > USBIP_MAX_ISO_PACKETS) {
> +		dev_err(&urb->dev->dev,
> +			"recv iso: invalid number_of_packets %d\n", np);

[Severity: High]
Can dev_err(&urb->dev->dev, ...) cause a NULL pointer dereference when
called from vudc?

In drivers/usb/usbip/vudc_rx.c, alloc_urb_from_cmd() never initializes
urb->dev, and v_recv_cmd_submit() allows an isochronous request with
number_of_packets =3D=3D 0 to reach usbip_recv_iso().

Because struct device dev sits at a non-zero offset in struct usb_device,
&urb->dev->dev evaluates to a non-NULL invalid address and faults inside
dev_err(), crashing the vudc_rx thread.

> +		/*
> +		 * usbip_pack_ret_submit() already set urb->number_of_packets
> +		 * from the wire.  Zero it so processcompl() does not iterate
> +		 * OOB descriptors on the way out.
> +		 */
> +		urb->number_of_packets =3D 0;

[Severity: Medium]
Does rejecting np =3D=3D 0 here conflict with commit 8d155e2d1c41 ("usbip:
validate number_of_packets in usbip_pack_ret_submit()") already in this
tree?

usbip_pack_ret_submit() already validates rpdu->number_of_packets against
the allocated urb->number_of_packets and clamps violations to 0 on the
assumption that usbip_recv_iso() returns 0 early when np =3D=3D 0.  Turning
np =3D=3D 0 into -EPROTO contradicts that contract and comment.

This also overwrites urb->status with -EPROTO in vhci_recv_ret_submit()
for legitimate zero-packet isochronous responses, and rejects valid
isochronous URBs with more than USBIP_MAX_ISO_PACKETS packets on vhci and
vudc.

> +		return -EPROTO;
> +	}

[Severity: High]
Should this error path call usbip_event_add() before returning -EPROTO?

Every other protocol error in usbip_recv_iso() queues
SDEV_EVENT_ERROR_TCP or VDEV_EVENT_ERROR_TCP so the connection is torn
down.

In stub_recv_cmd_submit(), get_pipe() accepts number_of_packets =3D=3D 0 and
allocates stub_priv and its buffers on sdev->priv_init.  Without an error
event, stub_recv_cmd_submit() returns without cleanup and a remote peer
can leak kernel memory repeatedly.

In vhci_recv_ret_submit(), omitting VDEV_EVENT_ERROR_TCP leaves
vhci_rx_loop() parsing unread descriptor bytes as the next header and
desynchronizes the TCP stream.  In vudc_rx, v_rx_loop() exits without
scheduling vudc_shutdown(), leaving the connection wedged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141212.1233=
-1-contact@marulee.dev?part=3D1
