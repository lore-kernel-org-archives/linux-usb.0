Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220408;
	b=0U9uvyLdYFtqbEr6pcaFhIY3xeYVCxV1+8jshED5MlrbGzrxA5NTLVsgqDDmEYb7lW/f
	 4GhzblRuFV8Dv+gF7Lkv7B+6aZsLzlthxbqe0/GdkuIlP/KQYp27YX0+ihY3aMaAJJnen
	 RBqJdupNO3/eBJy5Yes3MRViwGnU66BZhQFELXgH0i83h0zwIyNGdqR1YMcfkQH3fMnFw
	 o7Zj+u6EV8wxodSPDfOjqSteQGg3VPHtyjTJkZaJPrxqnhmrH5A2QgBYrKFrZQD+mQDZS
	 4A5Mz7W4gKv476JVe9kBzOpLtbdmT3Ep7WDfop3uCFnxUpmC9tt/060X/uFUUYm6dEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MO5RJnL1DHyTjop3gYRScSLUeuMAYlp1l3O5E1Y5B1Y=;
	b=b5ZnvTfEJE2df+E5QTyD5dZLzWLrx7beskS/sLEtjHWsacOpPryl6Pj05wD3TO3LxA8+
	 47TxdWH0kO8LoKgB50Xh3UWwP7LHlvT1Wvc/exMer7mJFo46fL+cWDSV9LybeKsLQ0svc
	 bSa56/XCr5caFgij53X/ZENQ8GGZ5RlCmrh04x5Wc5jaDBLo6v0uU1ySToSB0fQfK53/S
	 wnwJ2ZUqVo8cPOUxz9jiFftbY21NKl9Y3ZfF6L0rQJqC2i59I7d9ix7OUK5DvMOyuZybW
	 UKcCEddSuDqfCEo+4BKVgLya6gIMbaoIQp862UfxbgC2QrZExBXPUEnw87R2P8x1R+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ojzl/qJv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5EA606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 03:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojzl/qJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D2D1F00936;
	Mon, 14 Dec 2026 03:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220408;
	bh=MO5RJnL1DHyTjop3gYRScSLUeuMAYlp1l3O5E1Y5B1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ojzl/qJviGVPMq16rv4qGeaW+GWJ3KrCUb3AI3GsP5jr8lf4b7MQmEnOk1/y+z/nM
	 Tsvm4fyY9NMgjb7wJxrAYetM0d0OOxtiwDJeaqDIlhf5AH+dTSIVji1vvivy3pN/Mc
	 tQ5JpyfGiV9sz+rINpGRzi7J8ty3GEdyT7ckXtb4T5Q9+Zfvx2bZJFODiCsVphhzi+
	 a1IC9fNtdiqtBNRySOn83yysbhnHEBce0mJnijtcEnjjE6yE1DlEvbrw8odkrGyO8T
	 SfTfAfsX4e/g6od7Ch1xxEkCTDrnOTqmDvQKwabAS3ZJNo3Q1VPpVuBnFx2f07K8iM
	 gqeZI/E/tjllg==
Message-ID: <sashiko-outbox-267754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214033402.510-1-luob87709@gmail.com>
References: <20261214033402.510-1-luob87709@gmail.com>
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
Date: Mon, 14 Dec 2026 03:53:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: gadget: f_uac1_legacy: audio->lock held across memcpy
  and usb_ep_queue
- [Medium] usb: gadget: f_uac1_legacy: per-packet GFP_ATOMIC retry and
  queue flood
- [Medium] usb: gadget: f_uac1_legacy: out_ep cleared too late in
  f_audio_unbind()
- [Low] usb: gadget: f_uac1_legacy: f_audio_out_ep_complete() race drops
  audio data
- [Low] usb: gadget: f_uac1_legacy: f_audio_set_alt() returns 0 on
  concurrent disable
--

commit 1ed44a2aa04875e70a267f86dbd9f74e7264d487
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit adds per-request generation tracking and an in-flight request
counter to f_uac1_legacy, serializes OUT request submission and copy_buf
updates under audio->lock, and drains requests and playback_work during
disable, unbind, and free.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index a376d3c5e9495..1bbfdd9f10e47 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> @@ -331,43 +396,99 @@ static int f_audio_out_ep_complete(struct usb_ep *e=
p, struct usb_request *req)
>  			    func_inst);
>  	audio_buf_size =3D opts->audio_buf_size;
> =20
> -	if (!copy_buf)
> -		return -EINVAL;
> +	spin_lock_irqsave(&audio->lock, flags);
> +	if (!audio->out_ep_enabled || audio->out_ep_gen !=3D areq->gen) {
> +		spin_unlock_irqrestore(&audio->lock, flags);
> +		goto drop_req;
> +	}
> =20
> +	copy_buf =3D audio->copy_buf;
>  	/* Copy buffer is full, add it to the play_queue */
> -	if (audio_buf_size - copy_buf->actual < req->actual) {
> -		spin_lock_irq(&audio->lock);
> +	if (copy_buf && audio_buf_size - copy_buf->actual < req->actual) {
>  		list_add_tail(&copy_buf->list, &audio->play_queue);
>  		audio->copy_buf =3D NULL;
> -		spin_unlock_irq(&audio->lock);
> -		schedule_work(&audio->playback_work);
> -		copy_buf =3D f_audio_buffer_alloc(audio_buf_size);
> -		if (IS_ERR(copy_buf))
> -			return -ENOMEM;
> +		copy_buf =3D NULL;
> +		schedule_playback =3D true;
> +	}
> +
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
>  	}

[Severity: Medium]
Is it necessary to hold audio->lock with IRQs disabled across both
memcpy() and usb_ep_queue() on every ISO OUT completion?

usb_ep_queue() calls into the UDC queue path (for example
dwc3_gadget_ep_queue()), which acquires controller spinlocks, handles
DMA mapping, and starts transfers.  Holding audio->lock across it extends
the IRQ-disabled critical section on every packet in both paths of
f_audio_out_ep_complete(), and repeats the same lock-and-queue sequence
256 times under cdev->lock in f_audio_set_alt() for alt =3D=3D 1.

> -	memcpy(copy_buf->buf + copy_buf->actual, req->buf, req->actual);
> -	copy_buf->actual +=3D req->actual;
> -	audio->copy_buf =3D copy_buf;
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (schedule_playback)
> +		schedule_work(&audio->playback_work);
> +
> +	new_buf =3D f_audio_buffer_alloc(audio_buf_size);
> +	if (IS_ERR(new_buf))
> +		new_buf =3D NULL;
> =20
> +	spin_lock_irqsave(&audio->lock, flags);
> +	if (!audio->out_ep_enabled || audio->out_ep_gen !=3D areq->gen) {
> +		spin_unlock_irqrestore(&audio->lock, flags);
> +		if (new_buf)
> +			f_audio_buffer_free(new_buf);
> +		goto drop_req;
> +	}
> +
> +	if (new_buf && !audio->copy_buf) {
> +		audio->copy_buf =3D new_buf;
> +		new_buf =3D NULL;
> +	}
> +	copy_buf =3D audio->copy_buf;
> +	if (copy_buf && req->actual <=3D audio_buf_size - copy_buf->actual) {
> +		memcpy(copy_buf->buf + copy_buf->actual, req->buf,
> +		       req->actual);
> +		copy_buf->actual +=3D req->actual;
> +	}
>  	err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> -	if (err)
> +	spin_unlock_irqrestore(&audio->lock, flags);

[Severity: Medium]
Can re-queuing req when f_audio_buffer_alloc() fails trigger a
per-packet order-4 GFP_ATOMIC retry storm in interrupt context?

The default UAC1_AUDIO_BUF_SIZE is 48000 bytes, so
f_audio_buffer_alloc() requests an order-4 GFP_ATOMIC allocation.  When
that fails under memory fragmentation, audio->copy_buf stays NULL while
req is re-queued, so every subsequent ISO OUT completion misses the fast
path and retries kzalloc() in IRQ context while dropping audio.

Separately, if audio_buf_size is configured smaller than req->actual,
the rollover check detaches even an empty copy_buf onto play_queue on
every packet, allocates a fresh buffer, skips memcpy(), and re-queues
req.  Because f_audio_playback_work() drains only one entry per
coalesced work execution, play_queue can grow unboundedly.  Guarding
rollover with copy_buf->actual > 0 (or dropping oversized packets) would
avoid the queue flood.

> +
> +	if (new_buf)
> +		f_audio_buffer_free(new_buf);

[Severity: Low]
Can this race drop req->buf and discard new_buf when another completion
installs and fills audio->copy_buf while audio->lock is dropped?

CPU0                              CPU1
f_audio_out_ep_complete()
  spin_unlock(&audio->lock)
  new_buf =3D f_audio_buffer_alloc()
                                  f_audio_out_ep_complete()
                                    audio->copy_buf =3D buf1
                                    copy data (fills buf1)
  spin_lock(&audio->lock)
  !audio->copy_buf is false
  free space < req->actual        <-- payload dropped, new_buf freed

When another completion fills audio->copy_buf during the unlocked
allocation window, this path skips memcpy() and frees new_buf instead of
moving the full audio->copy_buf onto play_queue and installing new_buf.

[ ... ]

> @@ -630,54 +751,128 @@ static int f_audio_set_alt(struct usb_function *f,=
 unsigned intf, unsigned alt)

[ ... ]

> +				spin_lock_irqsave(&audio->lock, flags);
> +				if (!audio->out_ep_enabled ||
> +				    audio->out_ep_gen !=3D gen) {
> +					spin_unlock_irqrestore(&audio->lock,
> +							       flags);
> +					kfree(req->buf);
> +					usb_ep_free_request(out_ep, req);
> +					kfree(areq);
> +					break;
> +				}

[Severity: Low]
Should this break set err to a negative errno such as -ESHUTDOWN?

Leaving err at 0 causes f_audio_set_alt() to return success for
SET_INTERFACE(alt=3D1) even though out_ep was concurrently disabled, not
all requests were queued, and f_audio_get_alt() now returns 0.

[ ... ]

> @@ -972,6 +1173,17 @@ static void f_audio_free(struct usb_function *f)
> =20
>  static void f_audio_unbind(struct usb_configuration *c, struct usb_funct=
ion *f)
>  {
> +	struct f_audio *audio =3D func_to_audio(f);
> +	unsigned long flags;
> +
> +	f_audio_disable_out_ep(audio);
> +	wait_var_event(&audio->out_reqs_live,
> +		       atomic_read(&audio->out_reqs_live) =3D=3D 0);
> +	cancel_work_sync(&audio->playback_work);
> +	f_audio_free_playback_buffers(audio);
> +	spin_lock_irqsave(&audio->lock, flags);
> +	audio->out_ep =3D NULL;
> +	spin_unlock_irqrestore(&audio->lock, flags);
>  	usb_free_all_descriptors(f);
>  }

[Severity: Medium]
Can clearing audio->out_ep after f_audio_disable_out_ep() and
wait_var_event() cause f_audio_free() to hang forever in
wait_var_event()?

On UDCs that do not implement udc_async_callbacks or set gadget->irq
(such as usbip-vudc or aspeed_udc), gadget_unbind_driver() calls
udc->driver->unbind() before usb_gadget_udc_stop_locked(), and an
in-flight SET_INTERFACE(alt=3D1) in composite_setup() can enter
f_audio_set_alt() concurrently with f_audio_unbind():

CPU0                              CPU1
gadget_unbind_driver()
  f_audio_unbind()
    f_audio_disable_out_ep()
    wait_var_event(live =3D=3D 0)
                                  composite_setup()
                                    f_audio_set_alt(alt =3D=3D 1)
                                      audio->out_ep !=3D NULL
                                      usb_ep_enable(out_ep)
                                      audio->out_ep_enabled =3D true
                                      usb_ep_queue() (live > 0)
    audio->out_ep =3D NULL
  f_audio_free()
    f_audio_disable_out_ep()      (skips usb_ep_disable: out_ep =3D=3D NULL)
    wait_var_event(live =3D=3D 0)     <-- hangs forever

Because f_audio_free() runs via __composite_unbind() before
usb_gadget_udc_stop_locked() and now sees audio->out_ep =3D=3D NULL, it
skips usb_ep_disable() and blocks in TASK_UNINTERRUPTIBLE with the
pullup off and nothing left to complete the queued requests.  Capturing
out_ep and clearing audio->out_ep =3D NULL under audio->lock alongside
out_ep_enabled =3D false and out_ep_gen++ before calling usb_ep_disable()
and wait_var_event() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214033402.510-=
1-luob87709@gmail.com?part=3D1
