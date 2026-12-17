Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517668;
	b=EOa9bMZ03cjNMTjwc+ZdWYwF9aRmoi/JArKXgpUm65cs0uF5FFjPKI1Us5yCT1j7LcVE
	 dd587rLxbW02D/SMJSVWtLeW93A5Frxzk/F6RqsTb3jAh9u2PoPAIQlPiGaw6M7EIvy8X
	 ocGSr4q27SNYB14HeX9u5vOBxrRTSPsAcUk5fNImI3zibE3YWROhklF+7wNfZ9+JJ00Kv
	 3s/zaoFS/o+GzjUwB3aBFYeDmGXIzyXsmwxm64Z0DjM1uRLbn12vMLs9Cto0uEU1NfVNl
	 5gjaPLhY11bskn/IkUiYV1GXnyYIzq5hxboyHIki6cvFBWWg9fj3COY1KGEysZVBWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517668;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xGdaOlo54pq5hJyBolZvoLbllxMYEYo6RAmUJfHC+N8=;
	b=qlodtJ5BykFC7aBKqJ1X57dMWETmkZNfdVdIS8YLfqJ/SKHmmP0XV5+JT6f7bv2cq5SR
	 U5FpnevOjXgI+7Wr9oDE91MDNh8J7uF8cfaUHBEHSd2brtqDfLs2sBii9nDgYpsHOmLfO
	 8x2n9zXVxQTcgft5pD5j36fgOQmSAdCBjuzgy5F5K5oSjilxM9QFjjJTK2GX1z4D79C22
	 ANtr4XLP/umFb1wERQ9KCBjBmioqeBETOz+uJ2cJWujXdFCE6eZpba/k/cHWJGKTpZeiL
	 uedBU1fiP8gDhXxi4pfLoJnjgzhVaOa745vfV8cqQetUGVbcIt0GkTKekW5vaFakxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgy5FW9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB085606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgy5FW9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8541F0156B;
	Thu, 17 Dec 2026 14:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517668;
	bh=xGdaOlo54pq5hJyBolZvoLbllxMYEYo6RAmUJfHC+N8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dgy5FW9r0AcIrebd3P57RLWP+rlPGQIFOYVCRv36YoKjFpgXjs8bqCHTZlXbJCiNN
	 HQwYtGIZEDaLJ7FURsHliZdyg2SGLjAFt9g8bXIKgjq24RF/2VZO7tFQEJSb9NRtEG
	 B3tE7TPW5YpadRpl2uOxK0FAxst8TegAsn8S90khfZT2jnDnCN5q5Wqf8nzlfOCNwN
	 qhAnyj4RcZlQ7NKKY/hbr3w6dmoEQIkACUO3NQhKfMjekdMi50r+5s6KdY5jgKjlpU
	 WqMQc6CT6OzexEeATeiqv7LvwDdXaNNOwSTm49rXhO1hB/mCiqFe7WPRKs7YPIVJEJ
	 DiycN7Trfg7Kg==
Message-ID: <sashiko-outbox-275486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: universal-pidff: reject non-USB HID devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217141919.3926208-1-xyangxi5@gmail.com>
References: <20261217141919.3926208-1-xyangxi5@gmail.com>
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
Date: Thu, 17 Dec 2026 14:27:47 +0000

> A /dev/uhid device advertising BUS_USB can match universal_pidff_devices[]
> and bind hid-pidff without being backed by usbhid.
>=20
> hid-pidff relies on usbhid's non-sleeping ll_driver->request callback when
> pidff_playback() is called under spin_lock_irq(&dev->event_lock). With
> uhid, ll_driver->request is NULL and hid_hw_request() falls back to
> __hid_request() -> uhid_hid_raw_request(), which sleeps in atomic context:
>=20
>   BUG: scheduling while atomic: repro_uhid_pidf/93/0x00000002
>   Call Trace:
>    __schedule_bug+0x58/0x70
>    schedule_timeout+0x7a/0x110
>    __uhid_report_queue_and_wait+0x152/0x1c0
>    uhid_hid_raw_request+0xcd/0x280
>    __hid_request+0xbd/0x140
>    pidff_playback+0x71/0xb0 [usbhid]
>    erase_effect+0x77/0xf0
>    input_ff_erase+0x41/0x60
>=20
> Reject non-USB devices with -EINVAL in universal_pidff_probe() and
> hid_pidff_init_with_quirks().
>=20
> Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported d=
evice ids")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217141919.3926=
208-1-xyangxi5@gmail.com?part=3D1
