Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909758;
	b=2FSzRe0ZIAOEJQK+NCEIulobLZCak8OQRrceOwnAiK5VdStVHSOqsriHbiX8T80ET8mZ
	 0kYxVu2OS/B8NDLflA+nq9ekFyftBg+TSaEmIPc0Xoh0uN40vX3dvolFf/5qaomUFoReW
	 wA0jY9qkZyiKJWcoJ7zaTKnqlciLSCQqusNR97VHFx4eTd5jltcWgtTRBqTeGUy+FIVt3
	 OV1cUrbKxPggyGkSud0HZTn9xEFVgdy8eZAngsqbcaVGziXtaqaJjXjSGaa7CSPm728eR
	 xjnusryMEmubZGi3dTkG7Shmf6C/6hxRoxyIuVa2J24nk5NhkGb5dHsK71ceoM1EKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4qum4iHqemWqCBq+LoGanvY5jOV2BjBDVzpVYun5+eE=;
	b=Z1TZI7/OOiqugCvNGwoFcPK+WhlnM/8KC/+fl7rFk+IlunDpa9w9uUa5OBDK/Qgkm++r
	 gCMPaKI8SEBvP8Ba7zRZAXyptok7Ub4NAOQhWGiWU0oCdDPP9yK/3OCoRZrjJIfyHgOkY
	 zSIFkdLroWtdk8TBi/REZdDHGPh++uLXRUSSBywQ0rZG8EhcvFw9kjqQ39ne174F7PZu7
	 3goa4h0Byu/MZ9OshdOCseYsfM44R3eA94agIsmsxI2acRgFcQ4kb9apQm+22I88qz8A0
	 08pTLpiaoHr5j8m5d0PjasdZ21bE+lOTlYgLbBb8c8J4+A0drdpvm/hqqEMYF5XUAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zr5a4WcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99743606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zr5a4WcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B821F000D9;
	Tue, 22 Dec 2026 03:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909758;
	bh=4qum4iHqemWqCBq+LoGanvY5jOV2BjBDVzpVYun5+eE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zr5a4WcG4UWrRxQRFfWRYktU/HGMPpincQ9DAwFtUc8SEn19Yneax0VGZWSHkSGPc
	 rQTwIh83vJ6t3Sy8SFUrX21ItwLyTCxbsXDLrMGtCui32Rbp98A0kcp4z2GhCquaaC
	 gLSFzW5i/C5fatNfTyEOfBxpcVlxxCt+IQVIvEPijyTXwF0jrKCMbEwDZTDoQK48wY
	 0A+QQ6LyvuZg0k0PJRZTbpy6veQIlQDK9A5E+Y6MGRzFO+ng79D5X7AAgxjaxXM3IM
	 KQR9otdmLmGoOn3U5IIbfdMcTQjShQ3dO3YXRcjXTYuzQ/6Nphvy7IzQWTFshUdDUd
	 J0+hsa2SJvdDw==
Message-ID: <sashiko-outbox-283691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and
 close disconnect teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221032225.43089-1-shunsheng1218@gmail.com>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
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
Date: Tue, 22 Dec 2026 03:22:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: usb: usbnet: BQL BUG_ON panic draining TX URBs on down
  disconnect
--

commit 3937f02adfb78a023f35c7f4de76625e6169c421
Author: Yaohan Li <shunsheng1218@gmail.com>

net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races

This commit preserves EVENT_UNPLUG across usbnet_stop(), gates open, TX,
and retry paths during disconnect, terminates URBs and drains dev->done on
down-state disconnect, and cancels dev->interrupt and pending work before
->unbind() and free_netdev().

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 5f39e54cca87a..e6d9a1cbd6b24 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -827,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
>  	/* maybe wait for deletions to finish. */
>  	wait_skb_queue_empty(&dev->rxq);
>  	wait_skb_queue_empty(&dev->txq);
> +	if (!skb_queue_empty_lockless(&dev->done))
> +		queue_work(system_bh_wq, &dev->bh_work);
>  	wait_skb_queue_empty(&dev->done);
>  	netif_dbg(dev, ifdown, dev->net,
>  		  "waited for %d urb completions\n", temp);

[ ... ]

> @@ -1696,9 +1719,20 @@ void usbnet_disconnect(struct usb_interface *intf)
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
Can this trigger a BUG_ON() in dql_completed() when a FLAG_AVOID_UNLINK_URBS
device (such as aqc111) is brought down and later disconnected?

When a FLAG_AVOID_UNLINK_URBS interface is closed without unplugging,
usbnet_stop() skips usbnet_terminate_urbs() and cancels dev->bh_work,
leaving in-flight TX URBs on dev->txq or completed tx_done skbs on dev->done
while unconditionally calling netdev_reset_queue() to zero BQL counters.

On a later disconnect of that down interface, usbnet_terminate_urbs()
unlinks any remaining TX URBs onto dev->done and kicks dev->bh_work.
usbnet_bh() then passes the accumulated tx_done byte count to
netdev_completed_queue() -> dql_completed(), hitting
BUG_ON(count > num_queued - dql->num_completed) and panicking the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221032225.4308=
9-1-shunsheng1218@gmail.com?part=3D1
