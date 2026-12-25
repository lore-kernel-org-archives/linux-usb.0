Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188676;
	b=jKEGV8cTiQ/tKU2qCqDqVlIhxCBo/dYJLcTbes6D4v38vWppxvF1ayavUya/RkkA0vJd
	 zwfAOLO0+hR61Go2U0EQIPFD5jfgZptSGcySGx41PKJyeNTxad1OZ+uCZMdeI6hxkB534
	 Jvc5wNlKWafg6pGSi2Tz6nfqEmXFhpSbyhrithD3rwlvdpVMOnYcppfms68VxfQpw9CG9
	 nvY5L+KpYY+XkNZe+vLurE9Nn/CpkIHaYYa62t8n+1IS6ItEiNtzfEaUk4H7sIKXxT2oz
	 tG1zI5BIT8Qy3g2MvQHYhxgwCE5xwZQnx40gneyjSqdJiat4nVAxn39qPiLT0HHMiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188676;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r4gP3lbjcq4zMrrNc6H+xiM3k0eYgDwdWHkl6d2EIsk=;
	b=Z9crVs/gKcroE0tLLTpI0mNPJ3eYLwkFmz1lHvYS/njYozJoUXLWxcM1o4u+U1RaloKO
	 /Rx160cYs5ee5p5IOZpgSDkhnaTHwIWiOmV1dhRWkMQSWZ/S6w6d6/cS+SWNhU01oBiQS
	 pLVdQTnqqEbJFj3STDEpbLZ/6usw62CsIEuRyhV/xuK0947owPEa30tbDC/T3FCzQkKbF
	 HXVUzqszlD0hb0tWRYZMjrURfQFqFwjVAXct4KfR0qLeTNidNzfzwjU1j8FKSc6jzGogl
	 CCLDFPUO6uh9+hPitb57dthRVRbyrAxkZM4wNg3tyuLwOilZVkWKjGpGxcWkrOXxETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEjNJQnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B93606A33E;
	Fri, 25 Dec 2026 08:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEjNJQnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7301F000DC;
	Fri, 25 Dec 2026 08:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188675;
	bh=r4gP3lbjcq4zMrrNc6H+xiM3k0eYgDwdWHkl6d2EIsk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BEjNJQnSubfWOl2tBHTfYXbN0NpkMXBIgGrg/aJcYr00A1ZLph3WicjtFsbnkD9aE
	 iNLDY9gAJF9BdUpsAvTeBRpBBXCnJDyLyzwtZLHKykEWg4crDT8x7QM17qoYkXLrtH
	 rRBx2rW2xk2SLz3xYJz7zjlusYsQZOzosNQ+28MzdGQUhsAAvTEOQ6qns+e8LRjHgE
	 6xdYRT26dmDM/J09iLREbu0Qacw9mouow/7NZ4xUktOYkMaY78Kr3Ir1B+mB+y213D
	 1DOu+mjubGJbSnZr1he4W20v5BEoanO8N4ImT9JcUMPm5LAGBeMTSuT1D4ioc3ELha
	 4oKxSN3ghojQQ==
Subject: Re: [PATCH net v3 3/3] net: usb: usbnet: terminate URBs and drain
 work before unbind on disconnect
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 gregkh@linuxfoundation.org, simon.schippers@tu-dortmund.de,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 08:51:14 +0000
Message-ID: <179818867462.179043.1742656349045314313@kernel.org>
In-Reply-To: <20261222084816.1993819-4-shunsheng1218@gmail.com>
References: <20261222084816.1993819-4-shunsheng1218@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes a race that the current code cannot
  hit.
- [Low] The commit message gives the wrong mechanism for the new rtnl
  block in usbnet_disconnect() (lines 1728-1733).
- [Low] One stable-tagged commit bundles three separate teardown changes,
  each with its own root cause: - the dev->done kick in…

--

net: usb: usbnet: terminate URBs and drain work before unbind on disconnect

This patch reworks usbnet teardown on disconnect. usbnet_terminate_urbs()
now kicks bh_work when dev->done is non-empty, and usbnet_stop() terminates
URBs for FLAG_AVOID_UNLINK_URBS drivers when the device is going away.
usbnet_disconnect() now detaches and unregisters under RTNL, kills the
interrupt URB before ->unbind(), and cancels the timer and work items both
before and after ->unbind().

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 8b862e991301b..406d873288ad7 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -838,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
>  	/* maybe wait for deletions to finish. */
>  	wait_skb_queue_empty(&dev->rxq);
>  	wait_skb_queue_empty(&dev->txq);
> +	if (!skb_queue_empty_lockless(&dev->done))
> +		queue_work(system_bh_wq, &dev->bh_work);
>  	wait_skb_queue_empty(&dev->done);

[Severity: Low]
This isn't a bug, but one stable-tagged commit bundles three separate
teardown changes, each with its own root cause:

- the dev->done kick here, plus terminating FLAG_AVOID_UNLINK_URBS URBs
  on disconnect in usbnet_stop() and usbnet_disconnect()
- moving usb_kill_urb(dev->interrupt) ahead of ->unbind()
- the extra timer_delete_sync()/cancel_work_sync() passes, including the
  ones after ->unbind()

The commit has a single tag:

  Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")

That commit added the EVENT_UNPLUG / usbnet_going_away() machinery and the
usbnet_mark_going_away() call in usbnet_disconnect(). It is a fair origin
for the incomplete work cancellation described in gap 3.

The other parts look older. usb_kill_urb(dev->interrupt) after ->unbind()
comes from 68972efa6570 (2011). The FLAG_AVOID_UNLINK_URBS skip in
usbnet_stop() also predates 04e906839a05.

The dev->done kick also changes behaviour for the other caller of this
helper, usbnet_suspend():

usbnet_suspend() {
	...
		netif_device_detach(dev->net);
		usbnet_terminate_urbs(dev);
		__usbnet_status_stop_force(dev);
	...
}

The commit message doesn't mention that.

Would it make sense to split these into separate patches? Each could then
be bisected and backported on its own, with a Fixes: tag that points at
its actual origin. Alternatively, the message could say that 04e906839a05
is only the backport floor because the new code uses usbnet_going_away().

[ ... ]

> @@ -1720,9 +1724,20 @@ void usbnet_disconnect(struct usb_interface *intf)
>  		   dev->driver_info->description);
>  
>  	net = dev->net;
> -	unregister_netdev(net);
>  
> +	rtnl_lock();
> +	netif_device_detach(net);
> +	if (!netif_running(net))
> +		usbnet_terminate_urbs(dev);
> +	unregister_netdevice(net);
> +	rtnl_unlock();

[Severity: Low]
The commit message says netif_device_detach() is called here:

  "(clearing __LINK_STATE_PRESENT so concurrent opens fail with -ENODEV
  and RX refill stops)"

Is that what the detach actually achieves? RTNL is held from
netif_device_detach() through unregister_netdevice(), so no open can run
in that window. After unregister, the device can't be opened at all.

usbnet_open() also already fails once usbnet_disconnect() has set
EVENT_UNPLUG:

usbnet_open() {
	...
	if (usbnet_going_away(dev))
		return -ENODEV;
	...
}

rx_submit() and the refill branch in usbnet_bh() already check
!usbnet_going_away(dev) too.

Gap 1 in the message also says the aqc111 RX/TX URBs left active while
down "must be terminated" on disconnect. aqc111 binds a single interface
(aqc111_bind() -> usbnet_get_endpoints(dev, intf)) and doesn't set
soft_unbind. So its bulk endpoints are already flushed before
usbnet_disconnect() runs:

usb_unbind_interface() {
	...
	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
		usb_disable_interface(udev, intf, false);

	driver->disconnect(intf);
	...
}

The state that seems to need handling here is different:

- completions that are still pending
- skbs stranded on dev->done after usbnet_stop() cancelled bh_work
  (defer_bh() only queues it on the 0 to 1 qlen transition)
- the dev->delay timer
- bh_work, which the old disconnect path never cancelled before
  free_netdev()

The drain and cancel steps in this patch do handle those.

Could the commit message describe that mechanism instead of blocking
concurrent opens and killing in-flight URBs?

> +
> +	usb_kill_urb(dev->interrupt);

[Severity: Low]
Gap 2 in the commit message says:

  "In two-interface CDC drivers where the status endpoint lives on the
  control interface, unbinding the data interface first only disables
  the data interface's endpoints in usb_unbind_interface(), so
  dev->interrupt can still deliver ->status() callbacks concurrently
  with ->unbind()."

Can this overlap happen with the pre-patch code? Only usbnet_status_start()
and __usbnet_status_start_force() submit dev->interrupt, and only when
interrupt_count > 0. The only callers of usbnet_status_start() are
usbnet_open() and sierra_net_probe().

If the netdev is down, CDC drivers have interrupt_count == 0, so no status
URB is in flight.

If the netdev is up, the old unregister_netdev() -> dev_close() ->
usbnet_stop() -> usbnet_status_stop() path already killed the URB
synchronously before ->unbind():

usbnet_status_stop() {
	...
		if (dev->interrupt_count && --dev->interrupt_count == 0)
			usb_kill_urb(dev->interrupt);
	...
}

sierra_net is the only driver that keeps interrupt_count > 0 after stop.
It binds a single interface and doesn't set soft_unbind, so
usb_unbind_interface() disables its interrupt endpoint before
driver->disconnect().

In addition, intr_complete() returns at entry once usbnet_disconnect() has
called usbnet_mark_going_away():

intr_complete() {
	...
	if (usbnet_going_away(dev))
		return;
	...
}

So the reordering looks like harmless hardening rather than a fix for a
live race. Since the patch is tagged for stable, could the message say
that?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222084816.1993819-1-shunsheng1218%40gmail.com
