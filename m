Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645479;
	b=D+sKKCcetTASIzZRWJ5sdXDgkODG7zVZT7P05VPMY9tXkznyrkMiWyQHBPYJ11SwTdl3
	 pXsB8ZWtk/t2Qnr0neHK6gF7SAbTZTmbjEeJrdjzkKraQEhT/XXNoOLnHV5ztlTr+Ochh
	 0Rjo7vLb5ncWXlTyteX086BTfSWRHiETgIaoizYw+LMDXWUsx6Rfy2uKdO68/EAmvOqrl
	 wpbR+M6hSF+DuZ6mZSxYr+hzxWf3NRkwwTih9kqXnkxD6NK6fyIMVTEdBm1tW/I38kC2T
	 vXHidfht9TERZ13qUJSdotn+6aC0gq6w4eCGh35NHkplH4TFF/gVwn1PynPq2fGVBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W2mp7g4Fax6DpgydnYE6WrK8X9OUksKhDKWUHK75JiI=;
	b=ik7FQesmITCohvSSdCUIIEbty50K8gQBMGUtGp4/oU17+h0gGCaJJ3ozA7t5GWauUf/Q
	 xBUZBG65PKDZAd5MNEZaZ9ENz+7dd34NWeSeqwfEIHT93I2HOgnPbVSxYATOdvOxslpGR
	 OAR8a8HebJrXfmgQAEnkao+zB+ASyX4V5SOgrSqCT8r5CMphxksdqE7pujNI7/THIALYc
	 6S5l0RggAMZny34p9wvoR86jLAAD6WWKW0syPLm4vrOS9+K1zk2FMm2eYaG+qVkccpTcR
	 4Qfxy3aC0g0kF2fGfH7viwO5wRekOjNAlq6aEJf4Wi4CDL+gM6mYYND0HmZiR5KCi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE+duyCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E0C606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 01:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE+duyCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F71A1F000D9;
	Sat, 19 Dec 2026 01:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645479;
	bh=W2mp7g4Fax6DpgydnYE6WrK8X9OUksKhDKWUHK75JiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kE+duyCjedQZzYkcDxpVFqsR4CkQXP9CI1B8adcgCbIog+a/YZV7uE0sgdmZFIJS3
	 GcyobX0AchQS6m/5VJ7bS7VQFntjzqWs+WhVreFDH0Z0sGPghRImwGpv/kIZ6rv7Bg
	 whh4Q213OBUEteypg6Q+WEPxuSlbaxc8JZY+ehkHde1pnIXWGWxPwvIEPZCBcercy1
	 TnUJbLU5m1mHrbn5ZhyuvyS1ckTDiYyRfvYPZ9bfXZsTa2gnUjHwzq/j1KixdXe8ix
	 CHDvIwbOXiTXBSzZX9nszt4ZPE6VRuYjgwXQ2f/Pv6CToAunXkb/vWSYLO+u05rRwL
	 11Z+LNWcN8WVA==
Message-ID: <sashiko-outbox-278902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218015742.2804569-1-shunsheng1218@gmail.com>
References: <20261218015742.2804569-1-shunsheng1218@gmail.com>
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
Date: Sat, 19 Dec 2026 01:57:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: usb: usbnet: usbnet_disconnect() can hang under
  rtnl_lock() on dev->done
- [Medium] net: usb: usbnet: single-pass cancel in usbnet_disconnect()
  can UAF bh_work
--

commit c01b37f3d98eab953f4c1d89dfcceff8c70617a1
Author: Yaohan Li <shunsheng1218@gmail.com>

net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races

This patch preserves EVENT_UNPLUG across usbnet_stop(), gates open,
transmit, and URB error-handling paths on usbnet_going_away(), and expands
usbnet_disconnect() to terminate URBs on down interfaces and cancel
interrupt URBs and deferred work before ->unbind().

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 5f39e54cca87a..6036e7973fd8c 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -1696,8 +1717,18 @@ void usbnet_disconnect(struct usb_interface *intf)
>  		   dev->driver_info->description);
> =20
>  	net =3D dev->net;
> -	unregister_netdev(net);
> =20
> +	rtnl_lock();
> +	netif_device_detach(net);
> +	if (!netif_running(net))
> +		usbnet_terminate_urbs(dev);
> +	unregister_netdevice(net);
> +	rtnl_unlock();

[Severity: High]
Can usbnet_terminate_urbs() hang forever under rtnl_lock() waiting for
dev->done to drain?

On a FLAG_AVOID_UNLINK_URBS driver such as aqc111, a normal ifdown in
usbnet_stop() skips usbnet_terminate_urbs() while bulk URBs remain active,
and then calls cancel_work_sync(&dev->bh_work).  If an active URB completes
before cancel_work_sync(&dev->bh_work), defer_bh() queues the skb onto
dev->done and schedules dev->bh_work, which cancel_work_sync() then cancels
without draining dev->done.

Because defer_bh() only queues dev->bh_work on the 0-to-1 transition of
dev->done.qlen, any later URB completions append to the non-empty dev->done
without restarting bh_work.  When the down device is later unplugged or
unbound, usbnet_terminate_urbs() -> wait_skb_queue_empty(&dev->done) loops
forever in TASK_UNINTERRUPTIBLE while holding rtnl_lock(), wedging the
networking control plane and USB hotplug.

Scheduling dev->bh_work in usbnet_terminate_urbs() when dev->done is
non-empty would avoid this.

> +
> +	usb_kill_urb(dev->interrupt);
> +
> +	timer_delete_sync(&dev->delay);
> +	cancel_work_sync(&dev->bh_work);
>  	cancel_work_sync(&dev->kevent);
> =20
>  	while ((urb =3D usb_get_from_anchor(&dev->deferred))) {
> @@ -1706,10 +1737,13 @@ void usbnet_disconnect(struct usb_interface *intf)
>  		usb_free_urb(urb);
>  	}
> =20
> +	usbnet_purge_paused_rxq(dev);
> +
>  	if (dev->driver_info->unbind)
>  		dev->driver_info->unbind(dev, intf);
> =20
> -	usb_kill_urb(dev->interrupt);
> +	cancel_work_sync(&dev->kevent);
> +
>  	usb_free_urb(dev->interrupt);
>  	kfree(dev->padding_pkt);

[Severity: Medium]
Does cancelling dev->bh_work only before cancel_work_sync(&dev->kevent)
leave a use-after-free window for dev->bh_work after free_netdev()?

When a FLAG_AVOID_UNLINK_URBS interface is already down on disconnect,
unregister_netdevice() does not run usbnet_stop(), and a lingering RX URB
completing with -EPIPE can still schedule dev->kevent via
rx_complete() -> usbnet_defer_kevent(dev, EVENT_RX_HALT):

CPU0                              CPU1
                                  usbnet_deferred_kevent()
                                    if (!usbnet_going_away(dev)) // true
usbnet_disconnect()
  usbnet_mark_going_away(dev)
  ...
  cancel_work_sync(&dev->bh_work)
  cancel_work_sync(&dev->kevent)
                                    queue_work(..., &dev->bh_work)
  ...
  free_netdev(net)
                                  usbnet_bh_work()  <-- use-after-free

Neither the first cancel_work_sync(&dev->kevent) nor the one after
->unbind() is followed by cancel_work_sync(&dev->bh_work), so
usbnet_bh_work() can run on the freed struct usbnet.  Cancelling
dev->bh_work again after cancel_work_sync(&dev->kevent), matching
usbnet_stop(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015742.2804=
569-1-shunsheng1218@gmail.com?part=3D1
