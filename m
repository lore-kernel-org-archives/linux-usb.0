Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628882;
	b=C/RU401I3mryokMCENf5MMh4GufsIpHLsKHUEVIGLYB7q3JpZzf64vNjmd79qwtNe6II
	 8AwhJ3xwbDd0csKNRzcKzIh4ZY44y5I4b8m2pcbmSsxZoPWNZEwAQEOZx+Bw5mv2TPcvr
	 uLjOhxf1RHKL06PBBqjBDCTBiWrJPiHf+i+MHyAigIdT8t3E/7IrwlHpf8/KGSJU65cax
	 5eOTTE0+bm+pvSo0CechEfNSh9F7QIx5gfx04q9MchQzuTn+7/HrpSurUzXqdBdIM61NU
	 H6Byi0Owu1z1dI+M0Ek44d9bGU7fVuqKOJ23qfoIh42xkLhtN4kNRM+AixDOnmxTHWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GVGOWQLG0zSPjQzjmRwMM9xwdUmaaq5zpx3JOdZyd5A=;
	b=kfWPpEYib2XqgC3tyop0H++OXluXa8OdcN/3e/C2gU2Bf9cNCAKj6AAiKmEWBbdpGbUr
	 Ur9CnziQefKr/u2bFdNZRuuBglZOshnz+sfCuC/W+kJAJybCbvS7SYnYwo+uBuHT9k1KI
	 hCgGI21XhuIvjHr4kJtf/wE7STglZNcvgZdu0oAVzgwTgpzaEGWZ5kZRohIqddnpDj8EV
	 x/tdBj3VefDejHY1g0Jp4tb55rGvAiTkudYBxBVyO0qtUv/nbXWYHI3IuppisDSmonTvc
	 W3FaB6B+QIJ14UEiZyuTLskzk0CC/wBxswB2G80u5X6Efb7/Xst0PCE7IUGJqq504mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y56KLho2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6388C606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 21:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y56KLho2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF02F1F000D9;
	Fri, 18 Dec 2026 21:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628882;
	bh=GVGOWQLG0zSPjQzjmRwMM9xwdUmaaq5zpx3JOdZyd5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y56KLho2UItjpOQ4jspSePaj6clHJFD0BqVlxKtzTVXcyPtY82AesVQj7HoJMPQwN
	 RcWswCH5rxAWt15B47vhehNJvwLs9skhIpStrjqeZMT1Hmo+cQ/s3lmLf9tr9L80yV
	 TBeco2CvoJssLPTD0BE7DiBi4VXEqDrOyP4bzOd3H9xrrtVN6/Nf0pZJj4JoJUIrMV
	 GyV5DW3jqyHHIaDd7yyEAvjWysD9Q2Lq4YIvEwhDACa8KSxjPHPpWhD5MFN75gxOpA
	 jumvFrEc0PIOf0pACTV0Esq6+sKWBxW/Qq7icy5efHfJoswvPM+tJBPx9FCx29iixb
	 Bkt1kVwLF6EHA==
Message-ID: <sashiko-outbox-278683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 v2 1/3] wifi: mt76: mt792x: limit the USB device
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-a80ea67b-v2-1-1153167fdeba@proton.me>
References: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
 <20261218-b4-disp-a80ea67b-v2-1-1153167fdeba@proton.me>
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
Date: Fri, 18 Dec 2026 21:21:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] wifi: mt76: USB suspend/resume mishandle long-lived bus_hung
  state
- [Low] wifi: mt76: mt792xu_reset_work() lacks unbind guards on give-up
  path
--

commit 98d8bfedd7c3143fc57a330dfe8494f2a3e42df5
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: limit the USB device resets

This commit tracks USB device reset requests across unbinds per USB device
name, spaces out up to three resets with backoff delays, and stops resetting
on further errors by shutting down all wireless interfaces.

> diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt792x_usb.c
> index 024d0989caa85..9a3ef25c26b6e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c

[ ... ]

> @@ -25,32 +162,95 @@ static int mt792xu_read32(struct mt76_dev *dev, u32 =
addr, void *buf)
>  static void mt792xu_reset_work(struct work_struct *work)
>  {
>  	struct mt792x_dev *dev =3D
> -		container_of(work, struct mt792x_dev, usb_reset_work);
> +		container_of(work, struct mt792x_dev, usb_reset_work.work);
>  	struct usb_interface *usb_intf =3D to_usb_interface(dev->mt76.dev);
> =20
>  	/* usb_reset_pending stays set: the device is reset at most once for
>  	 * each binding. The USB core does not cancel the interface's reset
>  	 * when the driver is unbound, so a second request could reset the
> -	 * device that is probed next. The next probe starts with the flag
> -	 * clear.
> +	 * device that is probed next. Once the driver has given up, it
> +	 * prints that and closes the interfaces instead, but only for a
> +	 * device that is still attached; closing them also ends a scan in
> +	 * flight.
>  	 */
> -	if (usb_intf && usb_get_intfdata(usb_intf) =3D=3D dev)
> +	if (dev->usb_reset_stop) {
> +		if (interface_to_usbdev(usb_intf)->state =3D=3D
> +		    USB_STATE_NOTATTACHED)
> +			return;
> +
> +		dev_err(dev->mt76.dev,
> +			"USB transport access failed (%d) after %u device resets, giving up; =
replug the device to try again\n",
> +			dev->usb_reset_err,
> +			(unsigned int)ARRAY_SIZE(mt792xu_reset_wait));
> +		rtnl_lock();
> +		cfg80211_shutdown_all_interfaces(mt76_hw(dev)->wiphy);
> +		rtnl_unlock();
> +		return;
> +	}

[Severity: Medium]
Does leaving the USB interface bound with bus_hung set cause later system
suspend/resume cycles to stall and fail?

After giving up here (or during the 60 s wait before the third reset),
closing the wireless interfaces does not stop the RX URBs, and the USB
suspend/resume callbacks do not check bus_hung.

On mt7925u, mt7925u_suspend() ignores the -EIO returned by
mt76_connac_mcu_set_hif_suspend() when bus_hung is set, blocks for 3 seconds
in wait_event_timeout(), skips mt76u_stop_rx() and mt76u_stop_tx(), and
schedules mt792x_reset().  mt7925u_resume() then resubmits RX URBs and stal=
ls
for another 3 seconds waiting for dev->hif_resumed.

mt7921u_suspend() and mt7921u_resume() hit a similar path: suspend skips
stopping the queues on -EIO, resume resubmits RX URBs on the hung device,
and both schedule mt792x_reset() and log errors on every sleep/wake cycle.

> +
> +	if (usb_intf && usb_get_intfdata(usb_intf) =3D=3D dev &&
> +	    usb_intf->condition !=3D USB_INTERFACE_UNBINDING &&
> +	    usb_intf->condition !=3D USB_INTERFACE_UNBOUND &&
> +	    interface_to_usbdev(usb_intf)->state !=3D USB_STATE_NOTATTACHED) {

[Severity: Low]
Should the dev->usb_reset_stop branch above also check usb_intf->condition
and usb_get_intfdata(usb_intf) =3D=3D dev?

During a sysfs unbind or module unload, usb_unbind_interface() sets
intf->condition to USB_INTERFACE_UNBINDING and can sleep in
usb_autoresume_device() and usb_unlocked_disable_lpm() before
driver->disconnect() calls mt792xu_reset_work_cleanup().

Because the device state stays USB_STATE_CONFIGURED, a give-up work firing =
in
that window logs a misleading replug error and calls
cfg80211_shutdown_all_interfaces() on an interface already being unbound.
Lifting the shared check above dev->usb_reset_stop would guard both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-a8=
0ea67b-v2-0-1153167fdeba@proton.me?part=3D1
