Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587379;
	b=p36dpXvdprxO3iWF7lscEBlwYl2XMow1+NEa1N9kuHd+7MzneyVFn/FDz3/UUpUtklBu
	 nbzb8m/NZpteEdLebEsUvUSo9RtLAE20UwZxRKbi/qR7bT0VIFX/nb35LILjuIvjd9I0v
	 ewZqu8DxIfrp0hWT5m0rYQev16kHzr172tJZUvTnzw1bjsbX48accNSslxCgQJNgcXbfX
	 cprq5enNcAZ2veneAa/4e/1vWYtK6eAWbvlu10TfF3oILNikiZKWYMlAW1puCXuqOliai
	 XXJy/OfbeqSLO8Zk9IBLLRwOoECb9bqllKJdyryEW5vmJICYwxAh9lWWnmOwUBogIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NY374fqalU5CI3HAqq/4il7zL+R6GggHqz7PIEbQ5YI=;
	b=Ed4HwrElkoANT+Db5Bl+0ots8MpRHvzP3e4k9HNafZj92sZFKrbUQJa17qQnPdQ8w76R
	 4jdIa3IjteGPzPU0XWdZ7sQ4ml3AWOn6AaAkOOhONMzIvxZyQHtIshoWKNHaPhb45u/OY
	 2NtV8YckUmCS6sflpyL69YbAUfZL+PPSHICQdjS+Nt0o1JU2Z2Z1MFNPmf7qtQ4mxVJTO
	 aIAc99dpK/bJklO2Ql43CriUOKLdwbfRtSprdTeKm8ok9pM9Ssusw7Qr09i10a3Uwvy+/
	 3wiPYFD0qlGDzvNFKXCHrjDDQO7dSLwabBtpqr57dmmtOQqtrw4JchcyeEjDERvGOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfOO4Qpn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D01606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfOO4Qpn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB1A1F000D9;
	Fri, 18 Dec 2026 09:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587379;
	bh=NY374fqalU5CI3HAqq/4il7zL+R6GggHqz7PIEbQ5YI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AfOO4Qpngerg5iVZmt3r1rX7yjECBnCiE5wgPOsb1M0Nqont8jsdIHzVyCyjOn0xp
	 7wPU37GAHawi1dVzpCGR2KaRPlE5T3tZ7O7rkknKMA9zdpVXPuc/jmvFfB3mj1mONC
	 uHywCXPmDMX+OLaNX0M7JMKFNooL4yTLzIDV8Urm9P/hYxtzUAKuXN6xm9v0aLklql
	 5VH1wfc5sUTvEObjDsVVupcBtF+6IrAmXTVue9evYiwFlT0g7dmHxxZqZqIljNgpeA
	 OXUMyAuWlvz66G8DI544NbMGYLaw6D2peSbZ63Z1No/2aM0235qa+1W2YhTLU4tpHY
	 j5IERuQ6ooz5Q==
Message-ID: <sashiko-outbox-277230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 3/3] wifi: mt76: mt792x: reset the USB device when
 an MCU command gets -EPROTO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-1d164c1d-v1-3-3e4a4e9c9e3a@proton.me>
References: <20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me>
 <20261218-b4-disp-1d164c1d-v1-3-3e4a4e9c9e3a@proton.me>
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
Date: Fri, 18 Dec 2026 09:49:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] wifi: mt76: mt792x: race on bus_hung and usb_reset_pending
  double-resets USB
- [Low] wifi: mt76: mt792xu_reset_on_bus_error() open-codes
  mt792xu_bus_error()
--

commit fc4cc961e8c724da3d95b4bf64b613d795d6a53d
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: reset the USB device when an MCU command gets -EPROTO

This commit marks the USB bus hung and queues a USB device reset when a
bulk MCU command transfer fails with -EPROTO in mt7921u and mt7925u, and
exports mt792xu_bus_error() for that purpose.

> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7921/usb.c
> index eb1038925ee5e..d507b86ac0484 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
> @@ -59,6 +59,14 @@ mt7921u_mcu_send_message(struct mt76_dev *mdev, struct=
 sk_buff *skb,
>  			     1000, ep);
>  	dev_kfree_skb(skb);
> =20
> +	/* No command times out on this error, so no chip reset starts, and
> +	 * a chip reset would send its commands over this endpoint too. Ask for
> +	 * a USB reset, but not again from a command that was in flight when
> +	 * the bus was marked hung.
> +	 */
> +	if (ret =3D=3D -EPROTO && !atomic_read(&dev->mt76.bus_hung))
> +		mt792xu_bus_error(dev, ret);
> +
>  	return ret;
>  }

[Severity: Medium]
Can this race with a concurrent vendor request in __mt76u_vendor_request()
and trigger a second USB device reset?  mt7925u_mcu_send_message() has the
same check.

Bulk MCU commands run under dev->mcu.mutex while vendor requests run under
dev->mt76.usb.usb_ctrl_mtx, so both can fail concurrently.  Once
mt792xu_reset_work() clears dev->usb_reset_pending back to 0, an in-flight
vendor request (or a preempted MCU command that already passed the
bus_hung check) can queue dev->usb_reset_work a second time:

CPU0                  CPU1                    kworker
mt7921u_mcu_send_message()
  mt76u_bulk_msg()    __mt76u_vendor_request()
  -> -EPROTO            usb_control_msg() ...
  !atomic_read(bus_hung)
  mt792xu_bus_error()
    queue_delayed_work()
                                              mt792xu_reset_work()
                                                usb_queue_reset_device()
                                                usb_reset_pending =3D 0
                                              __usb_queue_reset_device()
                                                usb_reset_device()
                        -> -EPROTO
                        ctrl_timeout()
                          mt792xu_bus_error()
                            queue_delayed_work()  <-- queues 2nd reset

While __usb_queue_reset_device() is running, usb_intf->reset_ws is no
longer pending, so a second usb_queue_reset_device() re-schedules it.
Because reset_ws is not cancelled on unbind, that second reset runs right
after the first reset re-probes a healthy driver instance, disrupting
Wi-Fi and any combo Bluetooth function without waiting for
mt792xu_reset_wait.

Leaving dev->usb_reset_pending set after usb_queue_reset_device() (or
claiming the bus_hung transition with atomic_xchg() in
mt792xu_bus_error()) would prevent the duplicate reset.

[ ... ]

> diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt792x_usb.c
> index 7997cd4655eeb..8361448e48f29 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> @@ -272,13 +272,17 @@ static void mt792xu_set_bus_hung(struct mt792x_dev =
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
Should mt792xu_reset_on_bus_error() in the same file also call
mt792xu_bus_error() instead of open-coding mt792xu_set_bus_hung() followed
by mt792xu_queue_usb_reset()?  Routing all USB bus-error escalation
through one helper avoids the two paths diverging if mt792xu_bus_error()
changes later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-1d=
164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=3D3
