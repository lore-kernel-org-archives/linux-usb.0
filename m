Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082586;
	b=AW9uVObrgZHWrz76EHcMX+WBZwUVzt3fqMSx5uOBGxKNNVYHgHoDnpuEo5pQglnuGl0w
	 sRL3dI2ogXM5JON1U45tZ3W0W9V3Q2jO7mjWw3k5cS7Ldz0lHUIRyxRe6zXgZfNzgMPE6
	 symLxz3UzXbMWEphNf76tjVoFWhfcE6LCZqxo/yClwtQgPb66in/m98tDRFYGyifAmYQh
	 uyFmc/SPLRDKTs0YZMy4jNUudpHIwxdMVv4xT1/9l7hsDHmSIXLJCKwP+hXn2q8iWX6S/
	 Hdn7RzYBxz0oPd05jqm1ZtgzfhOc14p42dh5WSWkKlI3GrJEqeifmuGlRZDQgnm0c0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082586;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2LI9TY7cIM2puWqt/IgCCuvfOW1L+Py82DpcPlkOduI=;
	b=v2aLHbp8cxYqzg16HKkZft7aR27ake7n52mlZ67quTxLK8BX5bj+F9Nj7xL652opbaDE
	 rn+OOm0TR22RmTVT2x10ZC8XoD0JjKVBGdfDq7CSC3d0x3s9Ooi24qIuhqjll9Su6rZwF
	 1YTEDbHbm0fMgii72ALMYGEHEK2pLNxLlLpHLriEFNtOlFhtX/A7VzFZeNu3BYuncVRQi
	 ikl9cEiVXRc+toUfVitrHg6gMyoeC/W1la+apYwjIkEJ8Yh7k2DkHNY8yXwaVDZUnvYjz
	 LElIT8qsftKy9FtUv5csFdJxnKYNdJgdEmaHVg4UBQdZeMUj1TxFAKcjHKXkkxAJVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y4a/y0PN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4267606A31A;
	Thu, 24 Dec 2026 03:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4a/y0PN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F95F1F000D9;
	Thu, 24 Dec 2026 03:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082586;
	bh=2LI9TY7cIM2puWqt/IgCCuvfOW1L+Py82DpcPlkOduI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y4a/y0PNOcNxb9WWZC00/apIXTY1mRD2M2rwDqkbTm8QJ0F3rNu00FP1YjTjkbRfB
	 NazvEUYgWhjCPV+Kko4L8BfyUy9McmyGlSF88mFbeTMicL0J5TEJu1+CwBfuFPHwR3
	 Pczg0c84xcNHiR8ioB2VjWCwh7mHBGdfahmu+8B/gnBmiCqmfDNmkvPP5co8woaz3f
	 wIEDfF/+4mlorhtDmRSK+YIbCD76wh2B8D60F21+jhPURCeQq2huAg7q4zu+G8LxeR
	 k3vSH8/UX8ZoO9YGB5xcs7zLBS9xTj5qq8oymeHWO3EQALiuTWTRPC1Gf2AU42hRQ+
	 0MGD0bzYBlJbA==
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 03:23:05 +0000
Message-ID: <179808258570.179043.2382539598652810530@kernel.org>
In-Reply-To: <20261221032225.43089-1-shunsheng1218@gmail.com>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new drain of orphaned dev->done skbs can hit a kernel BUG on
  a FLAG_AVOID_UNLINK_URBS (aqc111) device.
- [Low] Point 3 of the commit message says that for
  FLAG_AVOID_UNLINK_URBS drivers, 'bulk URBs ... can remain active…
- [Low] The commit message and the usbnet_disconnect() code do not match:
  - The message says the patch will 'Kill dev->interrupt and drain…
- [Low] This Cc: stable patch bundles many independent fixes and
  behaviour changes into one commit under a single Fixes: 04e906839a05…
- [Low] The new close-path gating in rx_complete() and tx_complete() is a
  lockless flag check that is not atomic with the timer arm: -…

--

net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races

This patch reworks usbnet disconnect and close teardown. It keeps
EVENT_UNPLUG set in usbnet_stop(), and gates TX, open, throttling and
bh_work scheduling on unplug or close. It also drains URBs and dev->done
for FLAG_AVOID_UNLINK_URBS and already-down devices, and kills the
interrupt URB and cancels the delay timer and work items before ->unbind().

Link: https://lore.kernel.org/netdev/20261218015742.2804569-1-shunsheng1218@gmail.com/

> 3. For FLAG_AVOID_UNLINK_URBS drivers (which skip
>    usbnet_terminate_urbs() in usbnet_stop() and may already be down when
>    unplugged), bulk URBs and completed skbs on dev->done can remain
>    active across disconnect.  If usbnet_stop() cancels bh_work while an
>    skb is already queued on dev->done, subsequent completions will not
>    hit the 0-to-1 qlen transition in defer_bh() to restart bh_work.

[Severity: Low]
Is the description of bulk URBs staying active across disconnect accurate
for the in-tree users?

The only FLAG_AVOID_UNLINK_URBS user is aqc111. It binds a single interface
and uses usbnet_disconnect as its .disconnect.

No driver under drivers/net/usb sets soft_unbind. So usb_unbind_interface()
flushes the interface URBs with -ESHUTDOWN and disables the endpoints
before it calls ->disconnect():

drivers/usb/core/driver.c:usb_unbind_interface() {
    ...
	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
		usb_disable_interface(udev, intf, false);

	driver->disconnect(intf);
    ...
}

As a result, rxq and txq are already empty when usbnet_disconnect() runs.
The new usbnet_terminate_urbs() call there only drains dev->done.

The defect being fixed looks more like a dev->done / bh_work lifetime
problem. On a down device, the baseline usbnet_disconnect() never cancels
bh_work, so bh_work can run after free_netdev(). An orphaned dev->done skb
also makes wait_skb_queue_empty(&dev->done) spin.

Could the commit message describe that failure mode instead of active bulk
URBs? The soft_unbind=1 testing in the notes also covers a setup that no
in-tree usbnet driver can reach.

> Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
> Cc: stable@vger.kernel.org

[Severity: Low]
This isn't a bug, but would it be better to split this into separate
patches? The commit bundles several independent changes under one Fixes:
tag:

  - keeping EVENT_UNPLUG in usbnet_stop()
  - two early returns in intr_complete()
  - killing the interrupt URB before ->unbind()
  - rejecting usbnet_open() during unplug
  - dropping TX in usbnet_start_xmit() during unplug
  - gating the throttle and bh_work paths
  - overriding FLAG_AVOID_UNLINK_URBS on unplug
  - kicking bh_work in usbnet_terminate_urbs(), which also changes
    usbnet_suspend()
  - draining URBs under RTNL in usbnet_disconnect()

Some of these predate 04e906839a05, such as killing the interrupt URB only
after ->unbind() and the missing bh_work cancel in usbnet_disconnect().
That commit only added the EVENT_UNPLUG gating and the second cancel pass,
and it still used tasklets.

04e906839a05 is itself tagged for stable with Fixes: 1da177e4c3f4. So this
patch will be picked up for every LTS tree, and many of those still use
tasklet_kill()/tasklet_schedule() rather than bh_work and system_bh_wq.

As one commit, it can't be partially backported or bisected. For example, a
regression from the bh_work kick in the suspend path (see the comment in
usbnet_terminate_urbs() below) would mean reverting the whole set.
Documentation/process/submitting-patches.rst asks for one logical change
per patch.

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 5f39e54cca87a..e6d9a1cbd6b24 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -643,7 +653,9 @@ static void rx_complete(struct urb *urb)
>  	case -ETIME:
>  	case -EILSEQ:
>  		dev->net->stats.rx_errors++;
> -		if (!timer_pending(&dev->delay)) {
> +		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> +		    !usbnet_going_away(dev) &&
> +		    !timer_pending(&dev->delay)) {
>  			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);

[Severity: Low]
Is this check atomic with the teardown in usbnet_stop()?

The flags are read without a lock and then mod_timer() is called. Nothing
orders this against the clear_bit(EVENT_DEV_OPEN) and the two
timer_delete_sync()/cancel_work_sync() passes in usbnet_stop(). The same
pattern was added to tx_complete().

On a normal ifdown of a FLAG_AVOID_UNLINK_URBS device (aqc111),
usbnet_stop() does not call usbnet_terminate_urbs(). Bulk completions can
therefore keep running during and after stop:

CPU1 (rx_complete)                 CPU2 (usbnet_stop)
test_bit(EVENT_DEV_OPEN) -> true
                                   clear_bit(EVENT_DEV_OPEN, &dev->flags)
                                   timer_delete_sync(&dev->delay)
                                   cancel_work_sync(&dev->bh_work)
                                   ...
                                   timer_delete_sync(&dev->delay)
                                   cancel_work_sync(&dev->kevent)
mod_timer(&dev->delay, ...)

Can dev->delay end up armed on a closed interface here?

defer_bh() is also still ungated:

drivers/net/usb/usbnet.c:defer_bh() {
    ...
	__skb_queue_tail(&dev->done, skb);
	if (dev->done.qlen == 1)
		queue_work(system_bh_wq, &dev->bh_work);
    ...
}

So these completions can still queue bh_work after the final
cancel_work_sync(&dev->bh_work) in usbnet_stop().

The commit message says rx_complete() and tx_complete() will no longer
"schedule bh_work or arm dev->delay while closing or unplugging". That
doesn't seem to hold on this path.

[ ... ]

> @@ -827,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
>  	/* maybe wait for deletions to finish. */
>  	wait_skb_queue_empty(&dev->rxq);
>  	wait_skb_queue_empty(&dev->txq);
> +	if (!skb_queue_empty_lockless(&dev->done))
> +		queue_work(system_bh_wq, &dev->bh_work);
>  	wait_skb_queue_empty(&dev->done);

[Severity: High]
Can this kick reach the BUG_ON() in dql_completed() for a down
FLAG_AVOID_UNLINK_URBS device?

On a normal ifdown of an aqc111 device, usbnet_stop() skips
usbnet_terminate_urbs(). Suppose tx_complete()->defer_bh() has just queued
bh_work on the 0->1 qlen transition. The cancel_work_sync(&dev->bh_work)
in usbnet_stop() then leaves that tx_done skb on dev->done.

usbnet_stop() then calls netdev_reset_queue(net). dql_reset() sets
num_queued and num_completed to 0.

This patch adds two paths that later drain the orphaned skb:

  - usbnet_disconnect() now calls usbnet_terminate_urbs() under
    rtnl_lock() for a down device.
  - usbnet_suspend(), called from aqc111_suspend(), also reaches this kick.

usbnet_bh() then counts the tx_done skb and reports it to the reset BQL:

drivers/net/usb/usbnet.c:usbnet_bh() {
    ...
		case tx_done:
			bytes_compl += skb->len;
			pkts_compl++;
    ...
	netdev_completed_queue(dev->net, pkts_compl, bytes_compl);
    ...
}

That ends up in:

lib/dynamic_queue_limits.c:dql_completed() {
    ...
	/* Can't complete more than what's in queue */
	BUG_ON(count > num_queued - dql->num_completed);
    ...
}

At that point num_queued - num_completed == 0 and count > 0.

Before this patch, the same state only leaked the skb on disconnect, and it
hung on suspend as the v2 changelog notes. With the kick, both cases hit
the BUG, and the disconnect case does so while holding RTNL.

The commit message says the kick ensures that queued skbs "always drain".
Does that hold for tx_done skbs once BQL has been reset?

[ ... ]

> @@ -1696,9 +1719,20 @@ void usbnet_disconnect(struct usb_interface *intf)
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
> +
> +	usb_kill_urb(dev->interrupt);
> +
> +	timer_delete_sync(&dev->delay);
> +	cancel_work_sync(&dev->bh_work);
>  	cancel_work_sync(&dev->kevent);
> +	cancel_work_sync(&dev->bh_work);
>  
>  	while ((urb = usb_get_from_anchor(&dev->deferred))) {
>  		dev_kfree_skb(urb->context);
> @@ -1706,10 +1740,14 @@ void usbnet_disconnect(struct usb_interface *intf)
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
> +	cancel_work_sync(&dev->bh_work);
> +

[Severity: Low]
The commit message says:

    - Kill dev->interrupt and drain delay, kevent, and bh_work (repeating
      cancel_work_sync(&dev->bh_work) after each kevent cancellation) before
      ->unbind() and again before free_netdev().

After ->unbind(), only kevent and bh_work are cancelled here. There is no
second timer_delete_sync(&dev->delay). Should the message be updated to
match the code?

The message also doesn't mention two other behaviour changes in
usbnet_disconnect():

  - netif_device_detach(net) is now called before unregister_netdevice().
    So netif_device_present() is false while usbnet_stop() and the
    minidriver ->stop() run during unregistration.
  - usbnet_purge_paused_rxq() is now called on the disconnect path.

Could those be described in the commit message as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221032225.43089-1-shunsheng1218%40gmail.com
