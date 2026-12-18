Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585065;
	b=HfGR1ZW1MX29WrwM549fofP5D/RQpawPf7Dz0lZzvqQKu426kPI0RKJMRTh3o0OcWXKS
	 zeWqEgUiF6OBIAyA5fQLIwqwZoW7aN7xvQffP+5eYOjYX/GafdnOy+XtA0TlSQuKhIkW4
	 ejgXyZV3A9p2hpOyr2t2TY8lPG/2fd9kuObREQJd80GWIQ4gY6l8VFWGS4Dfq1zVoxko1
	 z5yT0uj6yXOBkmy1neUZsJgkGj/WnLKdzcEXyiAgpvnH06seDyDNfR8kKHv7Ukow7gXKB
	 amw3odykZj8kno2bNlXh5ZsKNabbAuknKJMp+iT91Iex/n+fOoGfVjkZFvgCw+WKRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q1omKcMllGLmBmEkmUf3mvjK+WinLxAVqMPJgj2YItA=;
	b=ohdsGvIa7xWXNsXJe8TllfQnm2PrV48Tz3H2MnO56Wmn+pgAlEOrcbMT+llilXNKkwOq
	 vZYTOkIoNoXEaFFundYZiUXNmJKtGetT2Vt5WnJsvYTqohNg08/Ld9EVaP+DxL6t7VOlI
	 ymnTzVbDIErauaorOzO94jRCz2au8j/lzBprZ3g3HkJyA+uH3vUSjcv7spb3Ce0EBFnvH
	 p/xAULDF0E1wp+/T/jVGaM79GlaYSU+in5oxornxhA+X6uwY5EzVgl7SEOTYqI2ngpThf
	 Rm2Iztq2+MbbFIOcSpLdaphmCPO5h6pX9Iyy6Q4mrqLQAaOJH8TpzVVlkdJpthYAV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Embenz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE936606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Embenz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5A81F000DC;
	Fri, 18 Dec 2026 09:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585065;
	bh=Q1omKcMllGLmBmEkmUf3mvjK+WinLxAVqMPJgj2YItA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9EmbenzqZu5jjc+FEDQVUPmga35uIqngBj/+g365TvO1wl8nmlr9lp9D1CvxowXr
	 GBkbxI/ozlrvLUKCQqgMSC2/fJ7XbVaYqkvdLRqTI1S7bgwzN5QjDmaNG0agNWWplX
	 VHH5ziQG16jOTDKOiP/HOhzglPlqkwpfaS/2BuBIbeIuGnshpLZHaPzDm53NtXNyYm
	 /VU3aHAXsglsYtTG1kC6iBbeJfBPgLBGe8PxDs532PGMopEfKPCWpJPOz9+L1sZ0d2
	 fTn2hUfQZMemmD/SiKff/h8kWogD7LIRXwVXfSGvRQBbxy3NhmlQATq3X8tjTR/gt8
	 INUKBK4luQjsw==
Message-ID: <sashiko-outbox-277116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: guard usbnet_start_xmit() against
 close/unplug
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218085735.3906298-1-william@wkennington.com>
References: <20261218085735.3906298-1-william@wkennington.com>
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
Date: Fri, 18 Dec 2026 09:11:03 +0000

> usbnet_start_xmit() currently calls usb_autopm_get_interface_async()
> before checking netif_queue_stopped(net) and does not check
> EVENT_DEV_OPEN or usbnet_going_away(dev). A direct caller such as
> cdc_ncm_txpath_bh() racing with usbnet_stop() (between
> clear_bit(EVENT_DEV_OPEN) and netif_stop_queue()) or usbnet_disconnect()
> (between usbnet_mark_going_away() and unregister_netdev()) can therefore
> submit a TX URB while the device is closing or unplugging.
>=20
> Check netif_queue_stopped(net), !test_bit(EVENT_DEV_OPEN, &dev->flags),
> and usbnet_going_away(dev) under dev->txq.lock before calling
> usb_autopm_get_interface_async(), matching the EVENT_DEV_OPEN and unplug
> checks in rx_submit() and avoiding a redundant runtime PM get/put pair
> when the TX queue is already stopped.
>=20
> Fixes: ad70411a978d ("usbnet: fix kernel crash after disconnect")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085735.3906=
298-1-william@wkennington.com?part=3D1
