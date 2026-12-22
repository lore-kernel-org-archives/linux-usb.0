Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905359;
	b=Tafrf6a8g44+o4B1Vzbs8A8+h8lHzbXUCRthQZ8vMBp+WyxcRpMZfJ2Jx5Z4GslrCl0W
	 tl+bjp7Q3EFY2EQLth9p8jwa7XWa3+4HO6kwL1oz19AIG9y0SMng4gCIkjiv4EOR5FDmP
	 cK8IkKCbIkwJvxrjweCkqAcXWvss7U3PUzdMsTATspxowj4Bhmtc+qz7FE0u3xUninyt9
	 A0KLWelk+ORJFqbEJ4cpHloLKJ5H7KJ/nVBwjFj3qXo2y8+zzxX9nBIBn+c/6/zyRdvr9
	 Xccb3s+pFYpzRebbTkftjVsR7UNcpqMyo8g+H6LwIniEUjrrP/Dcoj/t3OdIOsQRq9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905359;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KOVC4x/2+HHWFDJ7frwGorlnZAlXDuOLRGI3h5jQVhw=;
	b=Exo5K6lL8yA9Lhep3rCQghk3h2D7w5oF2B8CoOiiJKwiXj3xKP8mwhHXQojgrFCtmUfo
	 jIOQQztwTuV1URlD+8vgkwRDGmWzBV2WvpCuqS+qiO7ei3X1x6nOqeRxnCKfRLcKJssyD
	 MwcbF1wGhIwSo1OXlq6NkKE23zS5hCD0yJAGmTaBiSAWZWc0Il9CXu96KsCglh8+5chje
	 jLnbgPGQVm6ObT6WFbY1iYh2bIqXRMFaXh/PfC5cQ2JJn1HuRJKUx8f5EKMmK1NECiOCN
	 WsdmI5JnSUPJigXOdJ4c3/OAkEUyoWf+7RfIOu0TwystmolBXLjJR7+9wVquRbDldxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H62LTQTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BAA606A31A;
	Tue, 22 Dec 2026 02:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H62LTQTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124511F000D9;
	Tue, 22 Dec 2026 02:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905358;
	bh=KOVC4x/2+HHWFDJ7frwGorlnZAlXDuOLRGI3h5jQVhw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H62LTQThQQt4di9xXAIUFaViQLxWLEuSwNpkYTBQHCj3MlkEbRyhDAvtjprfpJuro
	 OxdUpHgnjVLrS/cCfIb2nBvXJNAHDc1zjvgTw/87T96X7UKAuWRiWZmIa+mKOe0Zse
	 ug909bVtVwo29RNmfs49TKMi7rrEC8xz9Bcap/bZkvxvIKQv7CDbfVuyKJv/4wICvF
	 OqYVH61b69ucESBI/GUU9e20sV2Hz8Y1eikVsVv3DO2RpfKO1/z8lsddjt/wglsq7N
	 EJ6Lhz6/t6ghhj8uV9qGADmUG8ndIitIN/5JNuoE5POO0S2L2oiYaIacQUeAKl5lUS
	 HwNmzOdVm010Q==
Subject: Re: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 02:09:17 +0000
Message-ID: <179790535758.3133.534762785934964579@kernel.org>
In-Reply-To: <20261218015742.2804569-1-shunsheng1218@gmail.com>
References: <20261218015742.2804569-1-shunsheng1218@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] New teardown hang with RTNL held.
- [High] usbnet_disconnect() cancels deferred work in a single pass:
  timer_delete_sync(&dev->delay), cancel_work_sync(&dev->bh_work),…
- [Low] The patch changes FLAG_AVOID_UNLINK_URBS semantics but leaves its
  documentation stale.
- [Low] The commit message does not mention several behaviour changes in
  usbnet_disconnect().
- [Low] The commit message names 'drivers using soft_unbind' as a case
  where ->status() can race with ->unbind(), justifying the move of…
- [Low] The new bh_work/timer gating is partial, and the message
  overstates it.
- [Low] One Cc: stable commit bundles at least eight independent
  behaviour changes across different paths.

--

net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races

This patch preserves EVENT_UNPLUG across usbnet_stop(). It adds
going-away checks to the open, xmit, interrupt completion and
error-throttle paths, and terminates URBs for FLAG_AVOID_UNLINK_URBS
drivers on unplug. It also reorders usbnet_disconnect() to unregister
under rtnl_lock() and to kill the interrupt URB and drain the delay
timer, bh_work and kevent before calling ->unbind().

> Preserve EVENT_UNPLUG atomically via set_mask_bits() in usbnet_stop(),
> reject new opens and drop TX submissions under dev->txq.lock once
> going away, bail out of intr_complete() before ->status() and before
> resubmitting when going away, and gate error retries/throttling on
> EVENT_DEV_OPEN and !usbnet_going_away(). On disconnect, terminate URBs in
> usbnet_stop() when unplugging (or under rtnl_lock() before
> unregister_netdevice() if already down), and kill dev->interrupt and
> drain delay, bh_work, and kevent before invoking ->unbind().

[Severity: Low]
This isn't a bug, but could this be split into a series? One stable
commit carries several independent changes:

  - preserving EVENT_UNPLUG in usbnet_stop()
  - rejecting opens in usbnet_open()
  - dropping TX under txq.lock
  - two early returns in intr_complete()
  - EVENT_DEV_OPEN gating of the throttle and bh retries
  - the FLAG_AVOID_UNLINK_URBS behavior change
  - the usbnet_disconnect() reordering
  - an extra kevent cancel after ->unbind()

One of these may regress, for example usbnet_terminate_urbs() under
rtnl_lock() (see below). Reverting it would also drop the clearly
correct EVENT_UNPLUG fix, and bisection gets harder.

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 5f39e54cca87a..6036e7973fd8c 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -553,7 +561,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
>  		default:
>  			netif_dbg(dev, rx_err, dev->net,
>  				  "rx submit, %d\n", retval);
> -			queue_work(system_bh_wq, &dev->bh_work);
> +			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> +			    !usbnet_going_away(dev))
> +				queue_work(system_bh_wq, &dev->bh_work);

[Severity: Low]
The commit message says that "rx_submit(), rx_complete(), and
tx_complete() can schedule bh_work or arm dev->delay while the interface
is closing or unplugging". How much does this new check cover? The
enclosing condition in rx_submit() already requires both bits under
rxq.lock:

	if (netif_running(dev->net) &&
	    netif_device_present(dev->net) &&
	    test_bit(EVENT_DEV_OPEN, &dev->flags) &&
	    ...
	    !usbnet_going_away(dev)) {
		switch (retval = usb_submit_urb(urb, GFP_ATOMIC)) {

That leaves only the small window around usb_submit_urb().

Also, rx_complete() and tx_complete() still reach defer_bh(), which
queues bh_work with no check:

	__skb_queue_tail(&dev->done, skb);
	if (dev->done.qlen == 1)
		queue_work(system_bh_wq, &dev->bh_work);

usbnet_resume_rx() and usbnet_tx_timeout() also queue bh_work without a
going-away or EVENT_DEV_OPEN check.

Teardown correctness seems to depend on the cancel ordering in
usbnet_stop() and usbnet_disconnect(), not on this gating. Could the
commit message say that, so readers don't assume bh_work can no longer
be queued once teardown starts?

>  			break;
>  		case 0:
>  			__usbnet_queue_skb(&dev->rxq, skb, rx_start);

[ ... ]

> @@ -862,7 +874,7 @@ int usbnet_stop(struct net_device *net)
>  				   info->description);
>  	}
>  
> -	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
> +	if (!(info->flags & FLAG_AVOID_UNLINK_URBS) || usbnet_going_away(dev))
>  		usbnet_terminate_urbs(dev);

[Severity: Low]
With this change, usbnet_stop() unlinks URBs for FLAG_AVOID_UNLINK_URBS
drivers whenever EVENT_UNPLUG is set. usbnet_disconnect() also unlinks
and waits for their URBs when the interface is down. EVENT_UNPLUG is set
at the start of every usbnet_disconnect(), including rmmod and sysfs
unbind, where the hardware is still present.

The definition in include/linux/usb/usbnet.h still says:

#define FLAG_AVOID_UNLINK_URBS 0x0100	/* don't unlink urbs at usbnet_stop() */

Should that comment be updated? aqc111, the only in-tree user, now runs
under a different contract.

[ ... ]

> @@ -1696,8 +1717,18 @@ void usbnet_disconnect(struct usb_interface *intf)
>  		   dev->driver_info->description);
>  
>  	net = dev->net;
> -	unregister_netdev(net);
>  
> +	rtnl_lock();
> +	netif_device_detach(net);
> +	if (!netif_running(net))
> +		usbnet_terminate_urbs(dev);

[Severity: High]
Can this wait forever while holding RTNL?

usbnet_terminate_urbs() ends in wait_skb_queue_empty(&dev->done). That
loops in TASK_UNINTERRUPTIBLE, with no overall timeout, until dev->done
is empty. Only usbnet_bh() drains dev->done, and defer_bh() queues
bh_work only on the 0->1 transition:

	if (dev->done.qlen == 1)
		queue_work(system_bh_wq, &dev->bh_work);

For aqc111 (FLAG_AVOID_UNLINK_URBS), a normal ifdown skips
usbnet_terminate_urbs() in usbnet_stop() and leaves RX URBs in flight.
__dev_close_many() has already cleared __LINK_STATE_START, so those URBs
complete without being resubmitted. Consider:

ifdown -> usbnet_stop()
  RX URB completes -> defer_bh()
    done.qlen 0->1, queue_work(bh_work)
  cancel_work_sync(&dev->bh_work)   <- cancels it before it runs

dev->done now holds an entry and no bh_work is pending. Later
completions see qlen >= 1 and never queue bh_work again. The patch also
gates mod_timer(&dev->delay) in rx_complete() and tx_complete() on
EVENT_DEV_OPEN, so the timer is gone as a drain path too.

Then, on unplug or unbind while the interface is still down:

usbnet_disconnect()
  rtnl_lock()
  !netif_running(net)
    usbnet_terminate_urbs()
      wait_skb_queue_empty(&dev->done)   <- never empties

With the interface down, nothing else seems to queue bh_work:
usbnet_unlink_rx_urbs() and the usbnet_bh() self-requeue both need
netif_running(), and usbnet_resume() needs EVENT_DEV_OPEN.

Before this patch, those stale dev->done entries were just leaked at
free_netdev(). Does this turn that leak into a hung hub_wq or unbind
task holding rtnl_lock? The commit message explicitly covers
FLAG_AVOID_UNLINK_URBS drivers that "may already be down when
unplugged", so this case seems to be within the fix's scope.

> +	unregister_netdevice(net);
> +	rtnl_unlock();
> +
> +	usb_kill_urb(dev->interrupt);

[Severity: Low]
The commit message justifies moving usb_kill_urb(dev->interrupt) ahead
of ->unbind() partly with "drivers using soft_unbind". I couldn't find
any usbnet minidriver that sets soft_unbind; a grep of drivers/net/usb
finds no matches. For in-tree usbnet drivers, usb_unbind_interface()
calls usb_disable_interface() and flushes the endpoints before
->disconnect().

The note below the --- line says sierra_net does not set
soft_unbind=1 and that this case was only tested synthetically. That
note won't be part of the committed message, though.

Since this is going to stable, could the soft_unbind case be dropped or
marked as hypothetical? The two-interface CDC case may justify the
reordering on its own.

> +
> +	timer_delete_sync(&dev->delay);
> +	cancel_work_sync(&dev->bh_work);
>  	cancel_work_sync(&dev->kevent);

[Severity: High]
Is a second bh_work cancel needed after the kevent drain?

usbnet_deferred_kevent() queues bh_work after an unlocked check, in both
the EVENT_RX_HALT and EVENT_RX_MEMORY branches:

		} else {
			clear_bit(EVENT_RX_HALT, &dev->flags);
			if (!usbnet_going_away(dev))
				queue_work(system_bh_wq, &dev->bh_work);
		}

Suppose kevent passes the usbnet_going_away() check before
usbnet_mark_going_away() and is preempted before queue_work():

kevent worker                     usbnet_disconnect()
usbnet_going_away() == false
                                  usbnet_mark_going_away()
                                  unregister_netdevice()
                                  cancel_work_sync(&dev->bh_work)
                                  cancel_work_sync(&dev->kevent) waits
queue_work(bh_work)
                                  ->unbind()
                                  cancel_work_sync(&dev->kevent)
                                  free_netdev(net)
usbnet_bh_work() runs on freed dev

For a running interface, usbnet_stop() makes a second pass for exactly
this cycle ("We have cyclic dependencies"). If the interface is already
down, usbnet_stop() ran earlier without EVENT_UNPLUG, and this sequence
makes only one pass.

On aqc111, in-flight RX URBs on a down interface can complete with
-EPIPE and call usbnet_defer_kevent(EVENT_RX_HALT). usb_clear_halt()
succeeds on a logical unbind, and -ESHUTDOWN is also treated as success,
so kevent can reach this branch.

Would adding timer_delete_sync(&dev->delay) and
cancel_work_sync(&dev->bh_work) after the last kevent cancel close this?

>  
>  	while ((urb = usb_get_from_anchor(&dev->deferred))) {
> @@ -1706,10 +1737,13 @@ void usbnet_disconnect(struct usb_interface *intf)
>  		usb_free_urb(urb);
>  	}
>  
> +	usbnet_purge_paused_rxq(dev);
> +
>  	if (dev->driver_info->unbind)
>  		dev->driver_info->unbind(dev, intf);
>  
> -	usb_kill_urb(dev->interrupt);
> +	cancel_work_sync(&dev->kevent);
> +

[Severity: Low]
This isn't a bug, but the commit message doesn't describe three of the
usbnet_disconnect() changes.

The first is netif_device_detach(net) before unregister_netdevice().
It clears __LINK_STATE_PRESENT, which has these effects:

  - dev_open() returns -ENODEV
  - rx_submit() and the usbnet_bh() refill stop submitting, since both
    check netif_device_present()
  - usbnet_stop() and info->stop() run with the device marked absent

That may account for much of the race closing the message credits to
other hunks.

The second is the new usbnet_purge_paused_rxq() call. The third is this
second cancel_work_sync(&dev->kevent) after ->unbind().

The third looks like a no-op. kevent is only scheduled from
usbnet_defer_kevent(), which is gated on !usbnet_going_away(), and no
minidriver touches dev->kevent directly.

Could the message explain which of these are required, so stable
backporters can tell?

>  	usb_free_urb(dev->interrupt);
>  	kfree(dev->padding_pkt);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015742.2804569-1-shunsheng1218%40gmail.com
