Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188674;
	b=KxuFSY5mkl3Dq4QwSCZx1Gwzm4YOhehuxHtwKdZlzfHaLhKl5biZT+95ZarUOYqbaOep
	 n1GThlhSKNdH4K63IqNU2ucZkAG8UACmHZAakq5HP30SzbiI/tkry1VJo2XB2a1Bp9j2q
	 lfAEiVBXk3afyS+48R6iOCQvjO0RwKlaj34/PUPrablqxMNRB6Nh5xFbK9qYmnSmkcqIv
	 vzQ4F665oIXd6r8cDXXAUwb3+abgPxoCSbPXRhMZuEdemAbswdSgTX0zBtgKdy7BOXroR
	 DjtN+QFjLLbEzkD1lgeyEyPQyScCQHcNqV7PKwnFZtEDWXFZXXROvN6DHqX8PyWpIog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188674;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BdVpCQuj49y3wRSAsVG+QN+iMTIiGdm5L12aj+Mfo8E=;
	b=06WWO/aOod4AKRUqIU5aQmW0OCIe5dmggQtjZn4Unx6672ggHFdh3NxIbCIM4icByGko
	 Y8L+X15MrTgypSroXal2EnuzzRPMRXNficxHg5kLL1sZ7e3hzeCaw+ERinswFgdfpkrf3
	 xAydYKtQ/Kt45eX3FPBZyF3k2sJztoiOmyxCLk5kKtHHhd9Kb2JaCz2yRdMyOiKRdQsfD
	 c5NH1YAGuUV8VEc8rdOBjSdoFMnkwVq9C/YR5jAjxdSN6wDS4cpqOWgREWgZr21eo87NY
	 4lUR3cO+IzdroKr1PR+RloigJZyDG2WD19etYT/2d0u4SSHQrwjB9OJy5HYmPyhae/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzRVIKDO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A523606A31A;
	Fri, 25 Dec 2026 08:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzRVIKDO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93511F000D9;
	Fri, 25 Dec 2026 08:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188674;
	bh=BdVpCQuj49y3wRSAsVG+QN+iMTIiGdm5L12aj+Mfo8E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TzRVIKDOOU+E3KmeBImy9xsTRl77fQqpQif/2Bd4/OjBd1T/JUvsQV76i2//frJob
	 3hzLDa19p0U5GM/r0e4WEUIAfOKA/hgtapia1JDcd740tNZOV9INSzRGwSkQYCEq1g
	 pJnlCdOIIFSSowpIZ8/0DGGd0gIqyumVYzFARIBSalsTw6sxaBTl2w48VEyvoT+jxq
	 44Jb+1ePkxwvskY1QfspfbVZbBLpxFL+/PuAQlcGl/34zHd4uLEt4fAgVJcncUgtYM
	 14s6w2WIYOPhLgClJWnnX4d2MHB6Uj9EDwKTnmvp6I6myihJs28xiTvyuC+yNE605f
	 WhwC1z2UY29xQ==
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across
 usbnet_stop()
From: netdev-bot+sashiko@kernel.org
To: shunsheng1218@gmail.com
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 gregkh@linuxfoundation.org, simon.schippers@tu-dortmund.de,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 08:51:13 +0000
Message-ID: <179818867332.179043.5602596081771950133@kernel.org>
In-Reply-To: <20261222084816.1993819-3-shunsheng1218@gmail.com>
References: <20261222084816.1993819-3-shunsheng1218@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The concern says the new lockless guards in rx_complete()
  (usbnet.c:655-658) and tx_complete() (usbnet.c:1364-1367) can be…
- [Low] The concern says the stable-tagged patch bundles extra hardening
  beyond the Fixes: target: the -ENODEV return in usbnet_open(), the TX…
- [Low] The concern says the new `test_bit(EVENT_DEV_OPEN) &&
  !usbnet_going_away()` check in rx_submit()'s default branch…

Pre-existing issues:
- [High] At this commit, usbnet_disconnect()
  (drivers/net/usb/usbnet.c:1702-1741) calls unregister_netdev(), then…
- [Medium] usbnet_stop() still clears every dev->flags bit except
  EVENT_UNPLUG (set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0) at…

--

net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()

The patch keeps EVENT_UNPLUG set when usbnet_stop() clears dev->flags.
It also adds usbnet_going_away() checks to usbnet_open(),
usbnet_start_xmit() and intr_complete(). It stops the RX/TX
error-throttle paths and the rx_submit() error retry from arming
dev->delay or queueing bh_work once the interface is closing or
unplugging.

> Note that defer_bh() still queues dev->bh_work for completing URBs and
> other paths such as usbnet_resume_rx()/usbnet_tx_timeout() can queue
> bh_work; full teardown synchronization relies on terminating URBs and the
> work/timer cancellation order in usbnet_stop() and usbnet_disconnect().

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but is
the usbnet_disconnect() part of this paragraph accurate at this commit?

usbnet_disconnect() only cancels kevent before freeing the netdev:

    unregister_netdev(net);

    cancel_work_sync(&dev->kevent);
    ...
    free_netdev(net);

It has no cancel_work_sync(&dev->bh_work) and no
timer_delete_sync(&dev->delay). Those calls only happen in usbnet_stop(),
and unregister_netdev() only calls usbnet_stop() if the interface is up.

defer_bh() still queues bh_work unconditionally:

    if (dev->done.qlen == 1)
        queue_work(system_bh_wq, &dev->bh_work);

Take a FLAG_AVOID_UNLINK_URBS driver such as aqc111 that was brought down
with a normal ifdown. Its RX/TX URBs stay in flight after usbnet_stop().
On a later unplug, could a late completion queue bh_work that runs after
free_netdev()?

The later patch in this series, "net: usb: usbnet: terminate URBs and
drain work before unbind on disconnect", seems to close this gap. It
terminates URBs in the down case and adds timer_delete_sync(&dev->delay)
and cancel_work_sync(&dev->bh_work) before free_netdev().

Could this commit message leave out the usbnet_disconnect() claim, or
could the two patches be reordered?

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index c5ad05b801983..8b862e991301b 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c

[ ... ]

> @@ -193,6 +194,9 @@ static void intr_complete(struct urb *urb)
>  	struct usbnet	*dev = urb->context;
>  	int		status = urb->status;
>  
> +	if (usbnet_going_away(dev))
> +		return;
> +

[Severity: Low]
This isn't a bug, but this patch carries Cc: stable and a Fixes: tag for
04e906839a05. It also bundles several changes beyond keeping EVENT_UNPLUG
in usbnet_stop():

  - the -ENODEV return in usbnet_open()
  - the TX drop under txq.lock in usbnet_start_xmit()
  - the early returns in intr_complete()
  - the EVENT_DEV_OPEN gating of the throttle timer
  - the rx_submit() re-check

The commit message describes each of these. The intr_complete() change
only applies once usbnet_mark_going_away() has run, either in
usbnet_disconnect() or in the usbnet_probe() error path.

Would the backport be easier to review if the extra hardening went into
a separate patch from the EVENT_UNPLUG fix?

>  	switch (status) {
>  	/* success */
>  	case 0:

[ ... ]

> @@ -553,7 +560,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
>  		default:
>  			netif_dbg(dev, rx_err, dev->net,
>  				  "rx submit, %d\n", retval);
> -			queue_work(system_bh_wq, &dev->bh_work);
> +			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> +			    !usbnet_going_away(dev))
> +				queue_work(system_bh_wq, &dev->bh_work);

[Severity: Low]
Is this second test of the same bits needed? The enclosing condition in
rx_submit() already checks them, under rxq.lock, just before
usb_submit_urb():

    if (netif_running(dev->net) &&
        netif_device_present(dev->net) &&
        test_bit(EVENT_DEV_OPEN, &dev->flags) &&
        ...
        !usbnet_going_away(dev)) {

rxq.lock does not serialize dev->flags, though. usbnet_stop() calls
clear_bit(EVENT_DEV_OPEN, ...) without it, and usbnet_mark_going_away()
sets EVENT_UNPLUG without it. That means the re-read after
usb_submit_urb() narrows a race window but does not close it.

Would a short comment help explain why the bits are tested twice here?

>  			break;
>  		case 0:
>  			__usbnet_queue_skb(&dev->rxq, skb, rx_start);
> @@ -643,7 +652,9 @@ static void rx_complete(struct urb *urb)
>  	case -ETIME:
>  	case -EILSEQ:
>  		dev->net->stats.rx_errors++;
> -		if (!timer_pending(&dev->delay)) {
> +		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> +		    !usbnet_going_away(dev) &&
> +		    !timer_pending(&dev->delay)) {
>  			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);

[Severity: Medium]
These checks are lockless, here and in the matching tx_complete() hunk.
Can a completion pass them just before usbnet_stop() clears
EVENT_DEV_OPEN, and then arm dev->delay after the final
timer_delete_sync() in usbnet_stop()?

For drivers without FLAG_AVOID_UNLINK_URBS this looks ordered:

    rx_complete()/tx_complete()
        mod_timer(&dev->delay, ...)
        defer_bh()                 /* unlinks skb from rxq/txq */

    usbnet_stop()
        usbnet_terminate_urbs()    /* waits for rxq/txq to empty */
        timer_delete_sync(&dev->delay)

FLAG_AVOID_UNLINK_URBS drivers are different. After a normal ifdown
their URBs stay in flight, so a racing completion can still arm the
timer. At this commit usbnet_disconnect() never calls
timer_delete_sync(&dev->delay). Could that timer fire after
free_netdev()?

The later patch "net: usb: usbnet: terminate URBs and drain work before
unbind on disconnect" adds timer_delete_sync(&dev->delay) and
cancel_work_sync(&dev->bh_work) to usbnet_disconnect(). With that patch
applied, the remaining effect would be a usbnet_bh() run on a closed but
still allocated device.

>  			netif_dbg(dev, link, dev->net,
>  				  "rx throttle %d\n", urb_status);

[ ... ]

> @@ -874,7 +885,7 @@ int usbnet_stop(struct net_device *net)
>  	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
>  
>  	/* deferred work (timer, softirq, task) must also stop */
> -	dev->flags = 0;
> +	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);

[Severity: Medium]
This isn't a bug introduced by this patch, since the old dev->flags = 0
behaved the same way. However, set_mask_bits() still clears
EVENT_NO_IP_ALIGN here.

smsc95xx sets that bit only once, in smsc95xx_bind():

    set_bit(EVENT_NO_IP_ALIGN, &dev->flags);

smsc95xx_reset() runs on every open and programs the hardware RX data
offset:

    read_buf |= NET_IP_ALIGN << 9;

After the first ifdown/ifup, rx_submit() would take the aligned
allocation:

    if (test_bit(EVENT_NO_IP_ALIGN, &dev->flags))
        skb = __netdev_alloc_skb(dev->net, size, flags);
    else
        skb = __netdev_alloc_skb_ip_align(dev->net, size, flags);

Does that leave received IP headers misaligned by 2 bytes on
architectures where NET_IP_ALIGN is 2? qmi_wwan_netdev_setup() sets the
same bit for raw-IP mode, and it looks like it loses the bit the same way.

Since this line is changing anyway, could EVENT_NO_IP_ALIGN be kept in
the mask too?

>  	timer_delete_sync(&dev->delay);
>  	cancel_work_sync(&dev->bh_work);
>  	cancel_work_sync(&dev->kevent);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222084816.1993819-1-shunsheng1218%40gmail.com
