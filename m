Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628527;
	b=gF41mqhpoPhmVjKtEeR9zDTs2rzz2F9VvrV8yMwn02dVqy9UkHBs7anzYpOGn14SaMRl
	 0Z4ZRAQ6L+D6SraTH33GZYQAHgo+K4WaehIYR6aAVG2Cp7KnZS75BLBISccUAmmWoKUnf
	 LpxqiJ8NGQ/aCHXasZsgkZBvJ21uttMh2fs6WNHlFRjOYFMHMHm7gdJ2Vvp3JIZeyr3ya
	 CsNyCZaahUbg7FzQEQZt2Vv66vXluh7oLUiug46GzMOD++ev+Ypw92hS6NrKuaVkzAIr3
	 xAEIeSYm+CELuX8S71oeDAJrSF0OrpZRKN7Qk68bjCAAEJw8v1WJvG0D9z05NhSgd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qnJ68InUWpYocMmOr1vrkyse4Rvv4++C9f9xZahhiOE=;
	b=fg6f4Dh2gUUZy9hkUOm2/tVRavmGZbLYX+Ekcb2mDDr2ysIa0k+yFJ1kFai51sd61PVA
	 qHse546dBaQ816gQHo/S44hi8pbGMFyRebdGRDxUTYk2iCthCJL2LoDxqmADMF6LZSayh
	 AEl2sWU/plU7d1HqlUJ6PIibXuNAbAyIzT38ItGZV/xfitoDalBUlYo2jSVBEOYmXJkYR
	 KosSFthKhltfFyv853ymC695J4t6y0pLJrbPBGQ3h+N5Cfo0MfbddpiHvyzSpsjKAuSkO
	 eAZ0J0A7Yb2jlzsPXOnls91WZq2PN3DPnIZx8TPa0cvh7d4bx430w5yJpGhXZoQLujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EzI3+xZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1447606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 21:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzI3+xZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7441A1F000DB;
	Fri, 18 Dec 2026 21:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628526;
	bh=qnJ68InUWpYocMmOr1vrkyse4Rvv4++C9f9xZahhiOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EzI3+xZ/d5acxXeEwPW6Snnwh5PAfhbQjsINOUR3EwQEeGVlfDXN+jN+NCBVtAgpi
	 pgzZ7NNhPwazcibbkFqbpcMXLH/mVfhfNxl2RewTbRUt+tQfUAfE5Z+FCH2g4mjyf/
	 sg4+eWupl1EBgsomlddzQqpj/YYIVF0UjWJ6wsexWmuY0fI2SLGV95WssPGs2IjzYT
	 7HkFw9IIYYWLA/dWo1N9JhiMk5rdk8IhCViJpiSuYor9SlMxw/+EXsza9VWmBeRkKz
	 lsM0lgZ+d++CgXN864TMa+4kHpa6EaJqkST9FsiWMFISh3aCFFIMRCheN9oDkf4V3w
	 XV+3djAip4hSw==
Message-ID: <sashiko-outbox-278679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 v2 3/3] wifi: mt76: mt792x: reset on MCU command
 -EPROTO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-a80ea67b-v2-3-1153167fdeba@proton.me>
References: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
 <20261218-b4-disp-a80ea67b-v2-3-1153167fdeba@proton.me>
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
Date: Fri, 18 Dec 2026 21:15:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] wifi: mt76: mt7925_init_hardware() returns 0 on MCU -EPROTO
  bus hang
- [Low] wifi: mt76: mt792xu_reset_work() races with USB_DEVICE_REMOVE
  notifier
--

commit 193dd0bb3c433e580938f7e0ab967b9b8b6987d0
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: reset on MCU command -EPROTO

This commit treats -EPROTO from the bulk transfer of an MCU command in
mt7921u and mt7925u as a hung USB bus, introducing mt792xu_bus_error() to
mark the bus hung and queue a USB device reset.

[ ... ]

> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7925/usb.c
> index 8c17f2f6331c3..86ff336c8523e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
> @@ -50,6 +50,14 @@ mt7925u_mcu_send_message(struct mt76_dev *mdev, struct=
 sk_buff *skb,
>  			     1000, ep);
>  	dev_kfree_skb(skb);
> =20
> +	/* No command times out on this error, so no chip reset starts, and
> +	 * a chip reset would send its commands over this endpoint too. Ask for
> +	 * a USB reset. Once the bus is marked hung, the reset is already asked
> +	 * for.
> +	 */
> +	if (ret =3D=3D -EPROTO && !atomic_read(&dev->mt76.bus_hung))
> +		mt792xu_bus_error(dev, ret);
> +
>  	return ret;
>  }

[Severity: Medium]
Can setting dev->mt76.bus_hung here cause mt7925_init_hardware() to return
0 on an -EPROTO during firmware download?

When mt7925u_mcu_send_message() marks the bus hung on -EPROTO during probe,
mt7925_init_hardware() breaks out of its retry loop early with
i < MT792x_MCU_INIT_RETRY_COUNT and skips the failure check:

drivers/net/wireless/mediatek/mt76/mt7925/init.c:mt7925_init_hardware() {
	...
		if (atomic_read(&dev->mt76.bus_hung))
			break;

		mt792x_init_reset(dev);
	}

	if (i =3D=3D MT792x_MCU_INIT_RETRY_COUNT) {
		dev_err(dev->mt76.dev, "hardware init failed\n");
		return ret;
	}

	return 0;
}

mt7925_init_work() then registers an uninitialized wiphy, debugfs, and
hwmon device before failing in mt7925_mcu_set_thermal_protect() without
unregistering it.  Once the reset limit is reached, that half-initialized
wiphy stays registered until physical replug.

Although commit 7e87dc3b2157 ("wifi: mt76: mt7925: stop init retries on
hung bus") introduced this early break, this patch newly exposes the
mt7925u firmware-download -EPROTO path to it.  Checking if (ret) instead of
i =3D=3D MT792x_MCU_INIT_RETRY_COUNT in mt7925_init_hardware() as a
prerequisite would avoid this regression.

[ ... ]

> diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt792x_usb.c
> index d354876a19ec7..3aba0cc0cf8ed 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> @@ -298,13 +298,17 @@ static void mt792xu_set_bus_hung(struct mt792x_dev =
*dev)
>  	WRITE_ONCE(dev->mt76.bus, &mt792xu_bus_hung_ops);
>  }
> =20
> -static void mt792xu_ctrl_timeout(struct mt76_dev *mdev, int err)
> +void mt792xu_bus_error(struct mt792x_dev *dev, int err)
>  {
> -	struct mt792x_dev *dev =3D container_of(mdev, struct mt792x_dev, mt76);
> -
>  	mt792xu_set_bus_hung(dev);
>  	mt792xu_queue_usb_reset(dev, err);
>  }
> +EXPORT_SYMBOL_GPL(mt792xu_bus_error);

[Severity: Low]
Does mt792xu_reset_work() race with the USB_DEVICE_REMOVE notifier in
mt792xu_usb_notify() and leave dev->usb_reset_rec->issued stuck as true?

During a non-physical unbind of the USB generic device driver,
usb_generic_driver_disconnect() notifies USB_DEVICE_REMOVE before calling
usb_set_configuration(udev, -1) to unbind the interface driver, while
udev->state stays USB_STATE_CONFIGURED:

CPU0                                 CPU1
usb_generic_driver_disconnect()
  usb_notify_remove_device()
    mt792xu_usb_notify()
      rec->count =3D 0
                                     mt792xu_reset_work()
                                       rec->issued =3D true  <-- stale flag
                                       usb_queue_reset_device(usb_intf)
  usb_set_configuration(udev, -1)
    ...
      mt792xu_reset_work_cleanup()
        /* state !=3D NOTATTACHED;
         * rec->issued stays true */

Because the device is still attached, all four guards in
mt792xu_reset_work() pass, and mt792xu_reset_work_cleanup() (introduced in
commit "wifi: mt76: mt792x: limit the USB device resets") only clears
rec->issued when udev->state =3D=3D USB_STATE_NOTATTACHED.

The queued reset is dropped on unbind, and mt792xu_usb_notify() skips
clearing rec->count while rec->issued is set.  The next probe under the
same USB device name within 600 s then starts with rec->count at 1 instead
of 0, consuming one of the three allowed USB reset retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-a8=
0ea67b-v2-0-1153167fdeba@proton.me?part=3D3
