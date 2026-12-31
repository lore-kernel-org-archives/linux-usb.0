Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691705;
	b=0iUloY68whESn1wi4bKtMM7TiX6oOtH/tmsNJSx4Ch4b4Z0nupitCYwKTAQChIZ1dqli
	 0szZW+QZch5QQWdKTIf+7e1lbUuQVX7FJ2lGqntAWOdTva3JfkBYeirS7WBCI/ipHQIlW
	 yq9UpT7PWFcIWiL/df4XKODHmWJgOPWGK+seFejuGZ4Q68mm8MkAMIlkzyHegsZpoUJ9S
	 1DwzMTRZTGzrNmzkfCKbFo1fjPOFbVHfOT8VIE16s8wKFRJuBPXTgTevKPy/BYYuGpi0K
	 xNEmFN+aZbUhPLsAzMgpFZZyQeZg2HLxW0i7xf9yXL77u/nrUjDTjlXl5eeP8sx58pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
	b=pxhG3vY0x0TUPUt6ISyAg1SbJOIAdNdACbLSN8LXnP2DiPTsslvaAqV1RQgwLlJh5yy2
	 S7PsSjr1E06XRx8DxD/e3iGW8B95fNcX1YxVo7yEpemmKmySYZbPzV6w6qeta7HdqXYTE
	 16yDRVz/yW4YZBDFb6OX8IsyBhG/LO2JB++6dLs4Xwm0MlTGNccj6ehzJk3p27jl+1WpG
	 K30a/HHM23ZZw9Oh6Eg9JV/o0kDENTxubeEs3KbGnP5QsgidSl0+R39qEp9yM/ZEpLG4G
	 q7h4V2Mfjybr7neIHXoiZ1bYVEIU1Oh/dhass81ZsE7HE2Np80mid/wWsSOKrJkcnsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEV+pW+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9A8606A68F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9A8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEV+pW+j
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so6801763e87.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691703; cv=none;
        d=google.com; s=arc-20260327;
        b=b0NVy/aKLLRBKs2NvH4G6p0aP7kSzj07aL/J5O9DbERhp6LkZl4t3gAdZwZK4uZmUp
         pnKY6oWQTb09QBpgI+YtS8yc0sx9Bb1DuIsdOK0KonrqUcZjq648YdxVKmMitN85PWf5
         r7ZcFcPyd5FGMEeKGoIbInDl8z2xRQEJcKNrKh3iYEIJUQclL3QnSDOzfAaUBlJvZkGu
         hOCfvjWrZDYFb7+U+kWgX91XrUIeYVt8PggDZ5Mo87y61FptSRog0U12CL1azjyF5F9V
         vKgvML3BAENTjsAu+liBw4njQpesPNEx1jiTsGjcEV5Pd5NHoTRIQbn5Bxl4RUVdBPfC
         ER0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        fh=8wJGGNNXd+QnCVb4Q4jCzSeSio9jP3Hk3Xe6nDlpEyU=;
        b=EWYyyBvr+8CIfSLBgL4+4VtCSL8huqVznR5hTywXGC+k7AjVxsJBWXnNlXMKz4VD3y
         /1m/SjK3aX15tGmAglBNVYVI+W/CKEjy+T8dwctHy8BFXOrs30EKNRfRDVFqj3Ka6hQE
         pvf8rDRDJeiNcoAkkX8mszOrUbM8aVyG4Ww86spJTOTIw+fp6v+qaBB0TTuRO6Wt+t9z
         yapV4zzNno4Nlp7BY3/WDVYE7iT6LEgULZhBc4Bqu4/vkM16niBPwA79bsci7gW+cJaS
         ab1+AjC9ce69GvvBPrd4YZS3E/WTFaVkNsttc0RMjoYLugUvIjmM7FldLDbHS73lwhnB
         cj8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691703; x=1799296503; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        b=OEV+pW+jSzP7JhQVLUerHAXYg4TuHc4OQSWg2NobeRKRtYQrPeWJFIrIbN4pWVw5Gu
         1JiwKFSpkSjdEbJcXxSTD6U/9RE2cJEdHNG5Jfg2app83wiJOs0aZDzLGdrB/BALAjtL
         r6qXKQpuJSlWVT2lWhkB0LuwCkF0M5OKZK69GMMBN0z8YqTmBqB0XGUH0H4245Jree3i
         0Pc7Sl/QDjROqpYjbdusnlV/hB0y5aEujsPsPmxCG2pI+0Mo4Qc/4QwR8ia/M9GwuvIY
         nzIUNa6rwCkw02rvW5DvMa9AGXvtV09GdecUJnlv3rO20HwZkhT/UAFrtFea7PkpU698
         vFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691703; x=1799296503;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sFZLB4kqx3owpMm5QtmR3Er2uVt0acsfavdvH5Jj6s=;
        b=lescGaJPJlvVib4ac2J3Xb1jUvaO4ooEXYA0/bvw6+vonXwSq3eZ9XHQA4J/Om1RlQ
         oqFOywkbuq6ZHey30YeDHdsiOMlhmyZoQKi/AJXbEwg5ZPycz0gVStjXxB31WRlZvJ/S
         Zg1COeJ6a9KmKCfqzBY6dckFPHELKSAfa5SuQPKWC5F0RyZk1R2Zf5hOuY+j/lmXa2uw
         7dHRXr+BPGWmxi+Di5dTnyBcSA1OasJhP0zVcQ5hjwmIrTJWSOvxBcPV5CU1zAPCXdmA
         ewh0Zq/7nlwQl9AKdb03UuHskq8kejsHvyviqhhegP8qKWe4Yhv9g37AMP/e9LbKAfKn
         P/aQ==
X-Forwarded-Encrypted: i=1; AL+hErEgRWaNRd9EciNhAUCwNxtNRvcQZ+2y0T3PJ+qtRVF48j202mwctvDwxavSq4IYEyHtlJP3k2IYnJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj0nWjb314JHF/9MrBMe/LqDsl8+RjXqquWffFMaFGMpdJyTqC
	IkOjG1UdUzkdKSGmwzTHnn2DGTQCMSfDQ1qR/8pjRKSkuhjUBgp2sqtdO+lQ/yZ1y5M5tD8UxJP
	TIs5v4RVdhCXjmgU3YTiiAIN1ChiipZU=
X-Gm-Gg: AZFdTZfsWlgSscKRN/ywAuOJyVzcxk9DadzGddjQ1A+CRzEEjhYAWnVi7HVGyT379f5
	Tz2ubVmyOtQfNn7LOKVbZThVcUD8fanvh6Z8v3wzRITTNlg9psT94T5BG1KG78R783ef70+9RhG
	kYsheHffww2OWtmldT44R/2ee2ENj+R8FIFeSKtH/Ym9+IuHjc46/WqM9sHSuSik/aG1Wgb6Mpm
	p2Na4Zo4attQYdS723si0PN749Ztt4wXFrBZD1g0CRcVh8L7kHyhei9mi9n7I9KNUc9PDcFkhQc
	tvTsH0lH1InlKHuvgAcRGMH4yRWzZniw9fUy2sS2MXIHFfq62KSP/YAh6TuSZceKUeBePlTkUft
	5AgSyPFUKi2GZdymFdZl6SvyKj0jb9OUZtQtvrL44DAQAO7SpEWhxrTkZC+rI3gTDGC8IRHmcFy
	c9zuOebDoU8PMLrQaZZTMerIptoCdLrfU9TXG8ylrBEY+UJBKJS9M+zk+Dmjmtxj18PQEADDo=
X-Received: by 2002:a05:6512:3d8c:b0:5c5:cee8:4825 with SMTP id
 2adb3069b0e04-5c5cee84983mr5158625e87.34.1798691702680; Wed, 30 Dec 2026
 20:35:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 23:35:01 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 20:33:28 -0800
From: Yaohan Li <shunsheng1218@gmail.com>
In-Reply-To: <179818867332.179043.5602596081771950133@kernel.org>
References: <20261222084816.1993819-3-shunsheng1218@gmail.com> <179818867332.179043.5602596081771950133@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:35:01 -0500
X-Gm-Features: Aa3M54o8IB1vV_8am7_nCGsji9BS2O89aM2FDR6THS0-Ikiuki0UlAS8M2kz2xI
Message-ID: <CAGTEBTZF3ETgenYJ1Pu67EEq6GdesUTi4EUSs+=UZLp==vgVLg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the review on patch 2/3.  Inline responses below for the
planned v4 respin.

On Fri, Dec 25, 2026 at 08:51:13AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > Note that defer_bh() still queues dev->bh_work for completing URBs and
> > other paths such as usbnet_resume_rx()/usbnet_tx_timeout() can queue
> > bh_work; full teardown synchronization relies on terminating URBs and the
> > work/timer cancellation order in usbnet_stop() and usbnet_disconnect().
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but is
> the usbnet_disconnect() part of this paragraph accurate at this commit?
>
> usbnet_disconnect() only cancels kevent before freeing the netdev:
>
>     unregister_netdev(net);
>
>     cancel_work_sync(&dev->kevent);
>     ...
>     free_netdev(net);
>
> It has no cancel_work_sync(&dev->bh_work) and no
> timer_delete_sync(&dev->delay). Those calls only happen in usbnet_stop(),
> and unregister_netdev() only calls usbnet_stop() if the interface is up.
>
> defer_bh() still queues bh_work unconditionally:
>
>     if (dev->done.qlen == 1)
>         queue_work(system_bh_wq, &dev->bh_work);
>
> Take a FLAG_AVOID_UNLINK_URBS driver such as aqc111 that was brought down
> with a normal ifdown. Its RX/TX URBs stay in flight after usbnet_stop().
> On a later unplug, could a late completion queue bh_work that runs after
> free_netdev()?
>
> The later patch in this series, "net: usb: usbnet: terminate URBs and
> drain work before unbind on disconnect", seems to close this gap. It
> terminates URBs in the down case and adds timer_delete_sync(&dev->delay)
> and cancel_work_sync(&dev->bh_work) before free_netdev().
>
> Could this commit message leave out the usbnet_disconnect() claim, or
> could the two patches be reordered?

Agreed.  At this commit usbnet_disconnect() does not yet shut down
dev->delay or dev->bh_work; v4 will drop that forward claim from this
commit message.

> > @@ -193,6 +194,9 @@ static void intr_complete(struct urb *urb)
> >  	struct usbnet	*dev = urb->context;
> >  	int		status = urb->status;
> >
> > +	if (usbnet_going_away(dev))
> > +		return;
> > +
>
> [Severity: Low]
> This isn't a bug, but this patch carries Cc: stable and a Fixes: tag for
> 04e906839a05. It also bundles several changes beyond keeping EVENT_UNPLUG
> in usbnet_stop():
>
>   - the -ENODEV return in usbnet_open()
>   - the TX drop under txq.lock in usbnet_start_xmit()
>   - the early returns in intr_complete()
>   - the EVENT_DEV_OPEN gating of the throttle timer
>   - the rx_submit() re-check
>
> The commit message describes each of these. The intr_complete() change
> only applies once usbnet_mark_going_away() has run, either in
> usbnet_disconnect() or in the usbnet_probe() error path.
>
> Would the backport be easier to review if the extra hardening went into
> a separate patch from the EVENT_UNPLUG fix?

Agreed.  As Oliver also noted on this thread regarding the netdev
unregister_netdev()/open assumption, bundling these extra checks into
the EVENT_UNPLUG patch broadened its scope unnecessarily.  In v4, I
plan to remove all five extra hunks from this patch so it only
preserves EVENT_UNPLUG across usbnet_stop() via
set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0).

> > @@ -553,7 +560,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
> >  		default:
> >  			netif_dbg(dev, rx_err, dev->net,
> >  				  "rx submit, %d\n", retval);
> > -			queue_work(system_bh_wq, &dev->bh_work);
> > +			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> > +			    !usbnet_going_away(dev))
> > +				queue_work(system_bh_wq, &dev->bh_work);
>
> [Severity: Low]
> Is this second test of the same bits needed? The enclosing condition in
> rx_submit() already checks them, under rxq.lock, just before
> usb_submit_urb():
>
>     if (netif_running(dev->net) &&
>         netif_device_present(dev->net) &&
>         test_bit(EVENT_DEV_OPEN, &dev->flags) &&
>         ...
>         !usbnet_going_away(dev)) {
>
> rxq.lock does not serialize dev->flags, though. usbnet_stop() calls
> clear_bit(EVENT_DEV_OPEN, ...) without it, and usbnet_mark_going_away()
> sets EVENT_UNPLUG without it. That means the re-read after
> usb_submit_urb() narrows a race window but does not close it.
>
> Would a short comment help explain why the bits are tested twice here?

Because rxq.lock does not serialize dev->flags, this re-check does not
close the race.  I will drop this hunk in v4 (which also avoids
touching dev->bh_work in a patch targeting Fixes: 04e906839a05).

> > @@ -643,7 +652,9 @@ static void rx_complete(struct urb *urb)
> >  	case -ETIME:
> >  	case -EILSEQ:
> >  		dev->net->stats.rx_errors++;
> > -		if (!timer_pending(&dev->delay)) {
> > +		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
> > +		    !usbnet_going_away(dev) &&
> > +		    !timer_pending(&dev->delay)) {
> >  			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);
>
> [Severity: Medium]
> These checks are lockless, here and in the matching tx_complete() hunk.
> Can a completion pass them just before usbnet_stop() clears
> EVENT_DEV_OPEN, and then arm dev->delay after the final
> timer_delete_sync() in usbnet_stop()?
>
> For drivers without FLAG_AVOID_UNLINK_URBS this looks ordered:
>
>     rx_complete()/tx_complete()
>         mod_timer(&dev->delay, ...)
>         defer_bh()                 /* unlinks skb from rxq/txq */
>
>     usbnet_stop()
>         usbnet_terminate_urbs()    /* waits for rxq/txq to empty */
>         timer_delete_sync(&dev->delay)
>
> FLAG_AVOID_UNLINK_URBS drivers are different. After a normal ifdown
> their URBs stay in flight, so a racing completion can still arm the
> timer. At this commit usbnet_disconnect() never calls
> timer_delete_sync(&dev->delay). Could that timer fire after
> free_netdev()?
>
> The later patch "net: usb: usbnet: terminate URBs and drain work before
> unbind on disconnect" adds timer_delete_sync(&dev->delay) and
> cancel_work_sync(&dev->bh_work) to usbnet_disconnect(). With that patch
> applied, the remaining effect would be a usbnet_bh() run on a closed but
> still allocated device.

Agreed: these lockless bit tests in rx_complete() and tx_complete() do
not provide a synchronization guarantee against usbnet_stop() or
usbnet_disconnect().  I will drop both hunks in v4 and rely on explicit
teardown synchronization in usbnet_disconnect() (evaluating one-way
shutdown APIs such as timer_shutdown_sync() and disable_work_sync() for
final disconnect teardown, while keeping timer_delete_sync() and
cancel_work_sync() for reopenable stop paths).

> > @@ -874,7 +885,7 @@ int usbnet_stop(struct net_device *net)
> >  	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
> >
> >  	/* deferred work (timer, softirq, task) must also stop */
> > -	dev->flags = 0;
> > +	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
>
> [Severity: Medium]
> This isn't a bug introduced by this patch, since the old dev->flags = 0
> behaved the same way. However, set_mask_bits() still clears
> EVENT_NO_IP_ALIGN here.
>
> smsc95xx sets that bit only once, in smsc95xx_bind():
>
>     set_bit(EVENT_NO_IP_ALIGN, &dev->flags);
>
> smsc95xx_reset() runs on every open and programs the hardware RX data
> offset:
>
>     read_buf |= NET_IP_ALIGN << 9;
>
> After the first ifdown/ifup, rx_submit() would take the aligned
> allocation:
>
>     if (test_bit(EVENT_NO_IP_ALIGN, &dev->flags))
>         skb = __netdev_alloc_skb(dev->net, size, flags);
>     else
>         skb = __netdev_alloc_skb_ip_align(dev->net, size, flags);
>
> Does that leave received IP headers misaligned by 2 bytes on
> architectures where NET_IP_ALIGN is 2? qmi_wwan_netdev_setup() sets the
> same bit for raw-IP mode, and it looks like it loses the bit the same way.
>
> Since this line is changing anyway, could EVENT_NO_IP_ALIGN be kept in
> the mask too?

Source inspection of smsc95xx.c and qmi_wwan.c matches this finding.
Because losing EVENT_NO_IP_ALIGN across usbnet_stop() is an independent
pre-existing bug with its own origin and Fixes: target, I will keep it
out of this BQL/disconnect series and handle it as a separate patch.

Best regards,
Yaohan Li

pw-bot: cr
