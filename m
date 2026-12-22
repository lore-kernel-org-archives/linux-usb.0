Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910456;
	b=fFv47ay0fSa9GUk7WShJBQf3WPSPkgqSYgpvWYMiSH1vxPohpXyEbGrc5+Bo14bj6qUq
	 6TxyOk3aaVA5MCi2o9disohv13Unmmks675mOPTXehS1PO3IuoiTXB10jDEUlbV2pe/j/
	 QMd4F8oyi4w7tng46Ea1SbJchxa0B+xefCTI9R99MnF19bekvkQ2sEHooOQXQEvAcnG65
	 DVRJciLAH01Ehd9BKThwVNztu5tTy3LW3Sr3tDTzMlNznrrzzgp7yg5/ayyVtpZAIMrYb
	 c64TDpDYC5Ys0aUWAMakQFU2p5/zkIAYIjHQGaUsHNlhTbzIZ+G1jT/YEo4UpO9ef4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lmTzoPowKEln3K1DGNDSOT6TvgV3UJmEI1sAL4/oXa0=;
	b=rVU18N/O9lylMTwPICqEzf1FA9lEdOosK3hax5FWV8o+aVdMCCK1D1uzllH2y3nDbV6p
	 fXUI3Q4uLyqJ9BE3Ae3xx4ju7jX0B46hoaK+yHtF6jXHeLedjR9Xe58kVLYIV5Box5Jto
	 FnOsd6hK3lxYoKuSClGHwBZFOXvyDOPisb7IYYTcgebBH7hZ1am0+4eBfALHsNQ6fZ/qh
	 g17SGYryzCzTFw03bsNWwQgYcoAK2/ckih6C8/fGK6LwjT/InksDQdbzCfaWJzi0jmSTW
	 CK+Pw4OpzrSCivEbaNmqultLlp9433uWBqkZ41GnI/ryVtgzbi1mowbS6eZjBG2v6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSpHgVBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9E1606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSpHgVBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6A61F000D9;
	Tue, 22 Dec 2026 03:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910455;
	bh=lmTzoPowKEln3K1DGNDSOT6TvgV3UJmEI1sAL4/oXa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BSpHgVBrAp7hNEI4Qk3blm4XCgYtrzbXdPkh2knlpBXwwdNAxu3vWyI06fTjul6A8
	 3X7dzqaNuNLUguMKXToxYdmwaoLmVOaC+lQmLwmlGmxkJgxOzOYMGdTHdZpMGZRfFb
	 SkeihHGdNHsWdsMFdPqKUKl2O/ix35f/eaaCDPr88IQH/QXlEv9Blw5edoDJfoJUXb
	 LMicDXfHzUX7RwRceBSp8hbJDrT8OcGdJJsqOXEsfZxWG1FlKaHeRt0ILvSc0DOq9v
	 4VgK4PtNyK42Iasp1RlzRSCy/a47imlz/9i+Utq77/zoujc9olJ7d751Oi/lb3gQIu
	 9/aaBEt9r4LGg==
Message-ID: <sashiko-outbox-283702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usbnet: don't reattach a netdev that is not
 open on suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eren Chou" <manbing3@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222032303.1466957-1-manbing3@gmail.com>
References: <20261222032303.1466957-1-manbing3@gmail.com>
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
Date: Tue, 22 Dec 2026 03:34:15 +0000

> syzbot reports a WARNING in dev_shutdown() because the TX watchdog
> timer is still pending when a usbnet netdev (net1080 in the report) is
> unregistered after the USB device is disconnected.
>=20
> usbnet_suspend() detaches the netdev, stops the URBs and then reattaches
> it so that runtime PM can later wake the device on transmit.
> netif_device_attach() arms the TX watchdog whenever netif_running() is
> true.
>=20
> netif_running() already becomes true in __dev_open() before ndo_open()
> is called. If a runtime suspend runs in that window, for example right
> after usbnet_open() fails and drops its autopm reference,
> netif_device_attach() arms the watchdog for a netdev that was never
> activated. __dev_open() then clears __LINK_STATE_START without calling
> dev_deactivate(), and because IFF_UP was never set, unregister skips the
> [ ... ]
>=20
> Fixes: a11a6544c0bf ("support for USB autosuspend in the asix driver")
> Reported-by: syzbot+c9ecf60a8adb7629821e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dc9ecf60a8adb7629821e
> Signed-off-by: Eren Chou <manbing3@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222032303.1466=
957-1-manbing3@gmail.com?part=3D1
