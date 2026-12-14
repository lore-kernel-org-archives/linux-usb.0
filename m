Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259496;
	b=PytJYqr+cxzYd/7ik5NgCGUNDvm/acyjJV+OSVvO2Gcim7iwrZwylTy7rOA2PTjPRvzo
	 oHAXLOf7c5+7FGC8ki/lgQBPavjindwo35F+PLwNETZy/IfD5mpamFMhIPaP3IJ3y/vR0
	 4Pls/oNIsRdXQSWvwux587FKfsgyFHBSevj/cHfWoGQUmhTI0HlrplSZ4xZFZ+vpmEweO
	 SltJlFru57gTp/nfZhjtIUEQexqlE8NBQHBvQSPlpT1pOvM82Z7SinIIXK9tHLByetbsF
	 wpXqUZG8EBfJCgbeRpQy13kK36ryLEqFvFV16T/03cF+7v0YyGFg7f/ffZ6XAUD2+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nRd0B4767lpEgrlxqa8TlX+NZfVNx0mTr7Domdg+LDQ=;
	b=RZPuu97OGb6hqmlz4ZHQCqSSEQ68a67ZCrVYLY2RVBLNm2W/vMt6oDZzmmJT4wzzA3VI
	 8/f+udb2Ik1R8iWuSVsauTX14oLnabh8KGjPyhsisV73metIA9YizXUnGwKUz1ObHOQgG
	 0brxgc0u4fZCYNfIU6Z3aMeiNZ5FxK7ooxKRAVQJlk+Uqjqk8b01tV70SdEDccbJaBxBM
	 GD3ZOCrhk76+QIWQiGJSKFwblX21X3VKT3wJGLpgKgQrqLxZul98FR+9uZpvud2Xs0Rrk
	 m92yw+jtfWo6c8A47yCgcxSLMXfirDSn5TqBaaJt2bYIpOvSLLHvBXEvR8by5hX5tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6aGjwvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4127606A680
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6aGjwvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CECD1F0156C;
	Mon, 14 Dec 2026 14:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259496;
	bh=nRd0B4767lpEgrlxqa8TlX+NZfVNx0mTr7Domdg+LDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V6aGjwvXYaBjXGTi2KNT/+uXoQbu/xvewG2wFJJ7rKgGIeGfrrmcuWeCyi4RGhnIt
	 Uhp5JyZRdGLlAPNCch+mhKg0Y1shU5kpomHeEMyw0FuzQ8rfQaRlkUYxPFlPD7wtNp
	 1E4Zj6hqN70TQjCKp7ChmccTpB/pfQ/MP2vIUzZJYdQyk2hrsrIi5aOU2h6fQL4GzQ
	 og6CuQpHv+bI5yHFl8n0pVvqyUx6YDYc3/fDnSRQK6AE/HNNRscogLhvCq8WI6isA1
	 Pdebm3dA3I12s8GEksrjOTTn872/KwpIkhlQI6PwrIp02lCbgoWKKfglLKNFPmGxuR
	 DIBcwoHgcY0ng==
Message-ID: <sashiko-outbox-268744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y 1/3] usb: usbip: fix integer overflow in
 usbip_recv_iso()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214143232.521-2-contact@marulee.dev>
References: <20261214143232.521-1-contact@marulee.dev>
 <20261214143232.521-2-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:44:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: usbip: missing usbip_event_add() on -EPROTO in
  usbip_recv_iso()
- [High] usb: usbip: NULL urb->dev dereference in usbip_recv_iso() via
  vudc_rx
--

commit 3dfc53b0a5b3e1532e3b98690cc0ef3e7e9a93eb
Author: Kelvin Mbogo <addcontent08@gmail.com>

usb: usbip: fix integer overflow in usbip_recv_iso()

This commit rejects out-of-range iso packet counts in usbip_recv_iso(),
zeroes urb->number_of_packets before returning -EPROTO, and switches the
temporary descriptor buffer allocation to kcalloc().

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
Can this cause a NULL pointer dereference when called from vudc_rx?

alloc_urb_from_cmd() allocates the URB with usb_alloc_urb() and never sets
urb->dev, so urb->dev is NULL on the vudc path.  v_recv_cmd_submit() allows
number_of_packets =3D=3D 0 to reach usbip_recv_iso(), where &urb->dev->dev
evaluates to a non-NULL offset and crashes inside dev_err().

> +		/*
> +		 * usbip_pack_ret_submit() already set urb->number_of_packets
> +		 * from the wire.  Zero it so processcompl() does not iterate
> +		 * OOB descriptors on the way out.
> +		 */
> +		urb->number_of_packets =3D 0;
> +		return -EPROTO;
> +	}

[Severity: High]
Should this error path call usbip_event_add() with SDEV_EVENT_ERROR_TCP or
VDEV_EVENT_ERROR_TCP before returning -EPROTO, like the other error paths
in usbip_recv_iso()?

In stub_rx, get_pipe() permits number_of_packets =3D=3D 0 for ISO endpoints,
and stub_recv_cmd_submit() relies on usbip_event_add() to free priv and
its URB allocations on sdev->priv_init.  Without that event, each such
CMD_SUBMIT leaks those allocations while stub_rx_loop() keeps running.

On the client side, commit ce744264b06b ("usbip: validate number_of_packets
in usbip_pack_ret_submit()") clamps out-of-range wire counts to 0 before
usbip_recv_iso() runs, so skipping VDEV_EVENT_ERROR_TCP leaves unread ISO
descriptors in ud->tcp_socket and desynchronizes vhci_rx_loop().

In vudc_rx, v_rx_loop() exits on the -EPROTO return without scheduling
vudc_shutdown(), leaving tcp_tx, tcp_socket, and SDEV_ST_USED orphaned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143232.521-=
1-contact@marulee.dev?part=3D1
