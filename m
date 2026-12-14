Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237206;
	b=TND3iuWtJeQ1jwcs2Xk6aI33JBP3QuyfeP4WWNX+metkIaZfDfHp2PhkvYUMDyv883NU
	 uYFUezNOP2hAvgYE7HbeAiQ3v9u9mroxcP3yr4JmwrgBTUpshc39DTnA4IkArlYmu3WrR
	 00VzkGNX/3XeFrFP01sFFJgyouIBXSs+ObGG1h68rpCygLk2wvToHIDyRBMY2C6h4/87q
	 TuVTJnIuUkP0ZeEeYyVmy2oEYep+u/FBF+WTtQqsBvqq9mo8IiabdrQWyAdPD2lmoBhxV
	 A4ZykASPXD/FSIY1Ob9GNcBgzMQ1ai0Tpt0j/8SOfRt13i+wnm+Y7dWm6KHECB14GZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ji1N4GEFkQ2fXLmfkqemAzrQOvBq/JQjtXVBEdomt8o=;
	b=JQgqMES7FYs+9WaraazunnCJrING3ZPhKML5a1WqXwfKGgxag5OX3jyVPO1fwYS5irzN
	 f0KAW2RhtZfHXN+PfmNJ9fxu++zr8siA7AzIl3ZaF9/YIvJdZ/cIVutkmWCRZi51h/9SA
	 ftg+B+x2I09DqCia0qq2vvbKj6KM+gPgenYTjiwiDyDwfwrkBUcz8rbnWjuV2NijdPEX8
	 SS90zWtqP9zqPrL3QMJh3Kyud5R9aw6jJRseeB4nlFDHq5jvaY0fNpP9AEq37MM2vwtzQ
	 Fu1cG2ZJwJooOqNTNM/b+svSjcYHDIAa6Uic77tkl7SrwjmYJ2tiVWZ5FrZE1mumo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ORg/GVx+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BEA606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORg/GVx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE2F1F01563;
	Mon, 14 Dec 2026 08:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237206;
	bh=Ji1N4GEFkQ2fXLmfkqemAzrQOvBq/JQjtXVBEdomt8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ORg/GVx+6j1mh3WEbdf0gZck8P6XJVD5I8Wgo59nwgqV6DZGXPVHVRPjqAJyLjH7T
	 UiDlgCNTt6IeV2pZ+SI8AcjjCLeHQqL1dL1k0LJbXSWE1cF39eXzOzTnZcUjHvpoKg
	 jGheOercCvmDlFdlds4m8FJGdYOk11xWphpuDJFpBEcOwS694mLwWS4E49ECok1rut
	 Gj6WbGm+QjN38TeiHMPq9M1y+hszkTEb1qGwqsdi8m9qa1fd2leN4TBUEZBA7R97VX
	 165wN2Jx/IGR+Tq54bW/qOkJRrSLfK4zC3PeNxe36m6XtntFKimKtdTjmh6CertEnY
	 dt0WjFq1AhMmw==
Message-ID: <sashiko-outbox-268121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214081822.496-1-luob87709@gmail.com>
References: <20261214081822.496-1-luob87709@gmail.com>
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
Date: Mon, 14 Dec 2026 08:33:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: recursive audio->lock deadlock in
  usb_ep_queue()
- [Medium] usb: gadget: f_uac1_legacy: f_audio_set_alt() races with
  unbind/free teardown
- [Medium] usb: gadget: f_uac1_legacy: UAF scheduling playback_work
  after usb_ep_queue()
- [Medium] usb: gadget: f_uac1_legacy: audio->lock held across memcpy()
  and usb_ep_queue()
- [Medium] usb: gadget: f_uac1_legacy: per-packet GFP_ATOMIC retry storm
  on alloc failure
--

commit 2031e8d1c6f4ad364884f22ca3031d1224007ee6
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit tracks live OUT requests with struct f_audio_req and an
out_reqs_live counter, protects copy_buf and play_queue under audio->lock,
and tears down out_ep and playback_work during disable, unbind, and free.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index a376d3c5e9495..5ad6fbddca71d 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> @@ -331,43 +398,121 @@ static int f_audio_out_ep_complete(struct usb_ep *=
ep, struct usb_request *req)
>  			    func_inst);
>  	audio_buf_size =3D opts->audio_buf_size;

[ ... ]

> +	if (copy_buf) {
> +		if (req->actual <=3D audio_buf_size - copy_buf->actual) {
> +			memcpy(copy_buf->buf + copy_buf->actual, req->buf,
> +			       req->actual);
> +			copy_buf->actual +=3D req->actual;
> +		}
> +		err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> +		spin_unlock_irqrestore(&audio->lock, flags);
> +		if (err) {
> +			ERROR(cdev, "%s queue req: %d\n", ep->name, err);
> +			goto drop_req;
> +		}
> +		return;
> +	}

[Severity: Medium]
Does holding audio->lock across memcpy() and usb_ep_queue() regress IRQ
latency on the steady-state ISO OUT completion path?

Previously, f_audio_out_ep_complete() ran both memcpy() and usb_ep_queue()
without holding audio->lock.  Now every ISO OUT completion (~1,000/sec)
holds the IRQ-disabled spinlock across the payload copy and the UDC queue
callback, which in controllers like dwc3_gadget_ep_queue() acquires the
controller lock and performs TRB/DMA setup and MMIO writes.

The same pattern repeats req_count times (256 by default) in
f_audio_set_alt() for alt =3D=3D 1 while composite_setup() holds cdev->lock.

[ ... ]

> +	new_buf =3D f_audio_buffer_alloc(audio_buf_size);
> +	if (IS_ERR(new_buf))
> +		new_buf =3D NULL;

[Severity: Medium]
Can a transient f_audio_buffer_alloc() failure turn into a per-packet
GFP_ATOMIC retry storm in interrupt context?

With the default UAC1_AUDIO_BUF_SIZE of 48000 bytes, f_audio_buffer_alloc()
requests an order-4 (64 KiB) GFP_ATOMIC allocation, which exceeds
PAGE_ALLOC_COSTLY_ORDER and can fail under memory fragmentation.  Because
audio->copy_buf stays NULL and req is unconditionally re-queued below,
every subsequent ISO OUT completion (~1,000/sec) drops audio->lock,
retries the order-4 atomic allocation, drops the packet, and re-queues
without backoff.

[ ... ]

> +	err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (schedule_playback)
> +		schedule_work(&audio->playback_work);

[Severity: Medium]
Can schedule_work(&audio->playback_work) here use-after-free struct f_audio
after usb_ep_queue() hands req back to the UDC?

Once usb_ep_queue() succeeds and audio->lock is released, this completion
no longer owns req or its out_reqs_live reference.  On UDCs with
gadget->irq =3D=3D 0 (where gadget_unbind_driver() does not synchronize
completions), teardown can complete before schedule_work() executes:

CPU0                              CPU1
f_audio_out_ep_complete()
  schedule_playback =3D true
  usb_ep_queue(ep, req, ...)
  spin_unlock_irqrestore(...)
                                  f_audio_unbind()
                                    f_audio_disable_out_ep(audio, true)
                                      usb_ep_disable(out_ep)
                                        f_audio_out_complete()
                                          f_audio_req_free()
                                            out_reqs_live -> 0
                                    wait_var_event() returns
                                    cancel_work_sync(&audio->playback_work)
                                  f_audio_free()
                                    disable_work_sync(&audio->playback_work)
                                    kfree(audio)
  schedule_work(&audio->playback_work)
    <-- use-after-free

Calling schedule_work(&audio->playback_work) before usb_ep_queue() keeps
struct f_audio pinned by out_reqs_live.

[ ... ]

> @@ -630,54 +775,129 @@ static int f_audio_set_alt(struct usb_function *f,=
 unsigned intf, unsigned alt)
>  		}
>  		return 0;
>  	} else if (intf =3D=3D audio->as_intf) {
> +		unsigned long flags;
> +
>  		if (alt =3D=3D 1) {
> +			struct f_audio_buf *copy_buf;
> +			bool schedule_playback =3D false;
> +			unsigned int gen;
> +
> +			spin_lock_irqsave(&audio->lock, flags);
> +			out_ep =3D audio->out_ep;
> +			spin_unlock_irqrestore(&audio->lock, flags);
> +			if (!out_ep)
> +				return -ENODEV;
> +
> +			f_audio_disable_out_ep(audio, false);
> +
>  			err =3D config_ep_by_speed(cdev->gadget, f, out_ep);
>  			if (err)
>  				return err;
> =20
> -			usb_ep_enable(out_ep);
> -			audio->copy_buf =3D f_audio_buffer_alloc(audio_buf_size);
> -			if (IS_ERR(audio->copy_buf)) {
> -				audio->copy_buf =3D NULL;
> -				return -ENOMEM;
> +			copy_buf =3D f_audio_buffer_alloc(audio_buf_size);
> +			if (IS_ERR(copy_buf))
> +				return PTR_ERR(copy_buf);
> +
> +			err =3D usb_ep_enable(out_ep);

[Severity: Medium]
Does f_audio_set_alt() still race with f_audio_unbind() and f_audio_free()
while audio->lock is dropped?

On UDCs lacking udc_async_callbacks and gadget->irq, gadget_unbind_driver()
stops the UDC only after udc->driver->unbind(), so SET_INTERFACE can
overlap teardown.  Because f_audio_unbind() waits only on out_reqs_live,
nothing pins descriptors or struct f_audio while f_audio_set_alt() runs:

CPU0                              CPU1
f_audio_set_alt(alt =3D=3D 1)
  out_ep =3D audio->out_ep
  spin_unlock_irqrestore(...)
                                  f_audio_unbind()
                                    f_audio_disable_out_ep(audio, true)
                                    wait_var_event() (out_reqs_live =3D=3D =
0)
                                    usb_free_all_descriptors(f)
                                  f_audio_free()
                                    kfree(audio)
  config_ep_by_speed(..., out_ep)
    <-- use-after-free on descriptors
  usb_ep_enable(out_ep)
  spin_lock_irqsave(&audio->lock)
    <-- use-after-free on audio

The same missing teardown pin affects schedule_work(&audio->playback_work)
in both alt =3D=3D 1 and alt =3D=3D 0, as well as the error-path
f_audio_disable_out_ep() after -ESHUTDOWN.  In addition, the local
initializer "struct usb_ep *out_ep =3D audio->out_ep;" at the top of
f_audio_set_alt() still reads audio->out_ep without audio->lock, racing
with audio->out_ep =3D NULL in f_audio_disable_out_ep().

[ ... ]

> +				spin_lock_irqsave(&audio->lock, flags);
> +				if (!audio->out_ep_enabled ||
> +				    audio->out_ep_gen !=3D gen) {
> +					spin_unlock_irqrestore(&audio->lock,
> +							       flags);
> +					kfree(req->buf);
> +					usb_ep_free_request(out_ep, req);
> +					kfree(areq);
> +					err =3D -ESHUTDOWN;
> +					break;
> +				}
> +				atomic_inc(&audio->out_reqs_live);
> +				err =3D usb_ep_queue(out_ep, req, GFP_ATOMIC);
> +				spin_unlock_irqrestore(&audio->lock, flags);

[Severity: High]
Can calling usb_ep_queue() while holding audio->lock self-deadlock on UDCs
that complete requests synchronously?

usb_ep_enable(out_ep) ran earlier in f_audio_set_alt(), so the hardware
FIFO can already hold an ISO OUT packet while the endpoint queue is empty.
ISO-capable PIO UDCs such as at91_udc (at91_ep_queue() -> read_fifo() ->
done()) and net2280 (net2280_queue() -> read_fifo() -> done()) invoke
req->complete synchronously from inside usb_ep_queue() in that case:

f_audio_set_alt()
  spin_lock_irqsave(&audio->lock, flags)
  usb_ep_queue(out_ep, req, GFP_ATOMIC)
    read_fifo() -> done() -> usb_gadget_giveback_request()
      f_audio_out_complete()
        f_audio_out_ep_complete()
          spin_lock_irqsave(&audio->lock, flags)  <-- spins forever

f_audio_out_ep_complete() also holds audio->lock across usb_ep_queue() on
its re-queue paths.  Releasing audio->lock before usb_ep_queue() avoids
re-entering the lock on synchronous giveback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081822.496-=
1-luob87709@gmail.com?part=3D1
