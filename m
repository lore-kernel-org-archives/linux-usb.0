Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258196;
	b=p6YnIRmRFCr5DFgk2yE8mKh/JhsfAcT1B4LmHI2txTMBCDKhKIIaRKKRrTEopETJtFIM
	 hkdBHaIw32kx1W/LO8oZwKlhKsiTIXg13/vOxtFKilrP4ivPEO5lubMxgEKOfmspyWvkP
	 q3Oy1MAqvYUBbAW/HXUSkyErblW/ezICz1rHHokojegyXVouoian89vsSC+l0blhMWjsL
	 +ryqUhIOi2kPi7u/BIZ5f0Vml4s1Rz9ekOcyLm+6k8MDqbN0+MWrazZMeTefIX6BwlHs7
	 VGbJ9NGZKQzBBoNATKeY30bME/LkxjScN4F39oYnb/NEQmRyR+juAEO6NjUKp/Y/IjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jSHYhUHXkcovDhjMqyIlNEqH6J6HCAdFhJ7MI7SkmYY=;
	b=MqFDHrr/uZyjTnE7fKvFCNh77tkRC7Df4g6HKcguE3Ftm1qPGqZOedF4PW/fedPsV13F
	 40wekGwkG0rwhRZdEMmW1KfsDZxgKcH/u1I05g1nera04a6G5BSQTfmlV4pmj161s7DXH
	 lkeogmDtFULM4ugJCYPaqkNeNZfnC47Cti1TQ68T8a5IUeZI7qJbj3Ses16bpK5mfRayZ
	 vj4DACeEH2HwZNUGiI1uopTHJYvYIkgxDP5i+h44A7Rm77nbR+pBUkr3IhMu/c0xmOjdn
	 MLaHDJbCiuHYtwUzYNXp3VtWLF/KAdeHJwdhhkL2Q7aMBVIbLUNYZtwgpehzGi64CvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtgwlHj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D645606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtgwlHj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E041F00936;
	Mon, 14 Dec 2026 14:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258196;
	bh=jSHYhUHXkcovDhjMqyIlNEqH6J6HCAdFhJ7MI7SkmYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtgwlHj0+k79RlWio9bgvw73s29py40PcnseTjXC8jb1y+xZPrJlXAhlc0KTEt5gb
	 Fj6C8xgStmgAeJoRvs2/anRR/vV23F8KGxA1Wilj5xE9kF76KzD7eVEpYvu8dQHxeX
	 giVvT6PF1FPn6OMUL27iHzA9Fpraw+hzKI8wluC2uRgBh6BKe+q5deI3z3gTuzOqTo
	 k/QWF39UtfIS2w4poBX3NSNZnJUyRAbDvHHahoAcb2FTvhitW1bPQaGUpQ+yXV/R+L
	 x7ogaevijK33C92S/twjWvZIOm7E+TlUuGZYK5TUS59OjbNuV5gcYZA+YAEmuXVQLE
	 l4K0XZjfsc2cw==
Message-ID: <sashiko-outbox-268687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y 1/3] usb: usbip: fix integer overflow in
 usbip_recv_iso()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214141038.1276-2-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev>
 <20261214141038.1276-2-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:23:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] usb: usbip: NULL urb->dev dereference in usbip_recv_iso()
  from vudc_rx
- [High] usb: usbip: rejecting np =3D=3D 0 in usbip_recv_iso() breaks
  zero-packet ISO URBs
- [High] usb: usbip: missing usbip_event_add() on -EPROTO in
  usbip_recv_iso()
--

commit c9bbcfd9d4bb677bd4de0f004cdf08de082fde2c
Author: Kelvin Mbogo <addcontent08@gmail.com>

usb: usbip: fix integer overflow in usbip_recv_iso()

This commit bounds urb->number_of_packets to [1, USBIP_MAX_ISO_PACKETS]
in usbip_recv_iso(), zeroes urb->number_of_packets on invalid values, and
switches the descriptor buffer allocation to kcalloc().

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

[Severity: High]
Does rejecting np =3D=3D 0 here break zero-packet ISO URBs and conflict with
commit 906f16a836de ("usbip: validate number_of_packets in
usbip_pack_ret_submit()")?

Commit 906f16a836de is already in this tree and clamps invalid response
packet counts to 0 in usbip_pack_ret_submit() under the assumption that
usbip_recv_iso() and usbip_pad_iso() return early on 0.  Zero-packet ISO
URBs are also still accepted by get_pipe() and v_recv_cmd_submit(), so
returning -EPROTO here turns them into errors across vhci, stub, and vudc
instead of preserving the previous early return.

> +		dev_err(&urb->dev->dev,
> +			"recv iso: invalid number_of_packets %d\n", np);

[Severity: Critical]
Can &urb->dev->dev cause a NULL pointer dereference when usbip_recv_iso()
is called from vudc_rx?

In drivers/usb/usbip/vudc_rx.c, v_recv_cmd_submit() allocates the URB via
alloc_urb_from_cmd() without setting urb->dev, and lets number_of_packets
=3D=3D 0 (or > USBIP_MAX_ISO_PACKETS) reach usbip_recv_iso().

Because dev sits at a non-zero offset in struct usb_device, &urb->dev->dev
evaluates to a non-NULL invalid pointer and faults inside dev_err(),
allowing a remote peer to trigger a kernel Oops.

> +		/*
> +		 * usbip_pack_ret_submit() already set urb->number_of_packets
> +		 * from the wire.  Zero it so processcompl() does not iterate
> +		 * OOB descriptors on the way out.
> +		 */
> +		urb->number_of_packets =3D 0;
> +		return -EPROTO;
> +	}

[Severity: High]
Should this error path call usbip_event_add() before returning -EPROTO,
matching the other error paths in usbip_recv_iso()?

In stub_recv_cmd_submit(), get_pipe() accepts number_of_packets =3D=3D 0 and
allocates stub_priv and its transfer buffer on sdev->priv_init before
calling usbip_recv_iso().  Without SDEV_EVENT_ERROR_TCP, stub_rx_loop()
keeps reading PDUs and leaks those allocations on every packet.

On vhci, omitting VDEV_EVENT_ERROR_TCP leaves vhci_rx_loop() reading from
a desynchronized TCP stream with unread ISO descriptors, and on vudc
v_rx_loop() exits without scheduling teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141038.1276=
-1-contact@marulee.dev?part=3D1
