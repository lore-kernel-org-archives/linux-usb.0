Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649368;
	b=mtPEXsmm6wvl8JG2LeUbgD37dX40bWPFVnu6w+9QajjY0LKLHONT4opoNnotsFUzwivm
	 lVDPNcsHQD40qT30z7zHm6dprpfxQEjdFwwgKHgQX3woTSv21LT78frk8em82WCm9NZyq
	 C7PSA4VGlXg44MubPapy+UbSjJyFzYJln4I4MRf6x+4IS8BBYCNBVc4UzVipfQMEYoCS1
	 wFUlmScC+ByKRsNBMPXBbBmxZ5X9HGRUJfq2ctZ6JRrZUD9qU+TDFLWd4JCuB1b5uxGDb
	 OmOnW+Isk/2NI5j6+ZJO9cUKtBP0WBxRL1z5rUL4vOGLyRDrQ7uduUpcsDug0muHW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2lBsf3Ry749L+3OeOXZ6HTLlUlbVHfeQM8p2roHxP/M=;
	b=frBXpCq/N3fIQU4EM2XlWzg7jtgdkkQfFONR/LjaB5WA1H0+8JEjdDQvYfxSj1xUjdNV
	 kRlaigwAK/a3wLX9HcDD7gOkTG75EUYJP4WNuGH6sFEiu+C071lHAchZLBKuiHinuBbzw
	 wgDVdAIt7j4n4IfuCfc7il970afKvT2mESzURvFSe07r9p+naudZ6dzgMjxYq0mi9mkwZ
	 ynqHq1Zp+ZqIWPz5fYUjIH97QmF1/4aTgBxx/999wP0EnyCVoRM997Y/cgIU9GFuhTpU4
	 vu5XKh2YKCM5mIe7njgFbUoLKde7iIu3qoHYRnlbeDzctyaOQV/2P9Dl78O1Sq8PPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU942y6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5506606A326
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU942y6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5154E1F00936;
	Mon,  7 Dec 2026 13:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649368;
	bh=2lBsf3Ry749L+3OeOXZ6HTLlUlbVHfeQM8p2roHxP/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PU942y6bP1RgYxOudVrElG6NS2OQr9eKo8D0hHPzDIf5KvPNsdHa9w2BuLNGBCchi
	 gmoruOTqTLyN88yWsqL9LqQlu4EVBH9sg4hZHmlqjIkrNZsZBOoV6AS3yPL38i0AJ5
	 k04OU98VyNlOJGQvLafOR/J1kmldwiJDnxpgVZ9qtL24mYhUtRqzBDNn3H1Pjqah+b
	 737ghYrKHzkEzAx0fSdnLl8r6pEl2ZQ3w+JNBZ+C4QqN2QEtNb+d+bU8VajRPa6ke8
	 XJwRhxMedAwSR+CGtbqJEXmqqQdXctAa5QVcX0rJ8LIrGbLY7bAK59YjGB24ee9nau
	 rwdg7EV0HZ40Q==
Message-ID: <sashiko-outbox-254112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207123517.514-1-luob87709@gmail.com>
References: <20261207123517.514-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:16:07 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: race between usb_ep_queue() and ep
  disable
- [Medium] usb: f_uac1_legacy: alloc failure drains pool in
  f_audio_out_ep_complete()
- [Medium] usb: gadget: f_uac1_legacy: lock held across alloc in
  f_audio_out_ep_complete()
--

commit b8f5f869c47e56ba4cfc3f8814bd55201ef54490
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit adds out_ep_enabled tracking under audio->lock, disables
out_ep and drains playback_work and queued buffers during disable,
unbind, and free, and frees USB requests on non-requeued error paths.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index 9a9e10bf4d7c8..e61874475f509 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> @@ -318,43 +319,96 @@ static void f_audio_playback_work(struct work_struc=
t *data)
>  	f_audio_buffer_free(play_buf);
>  }
> =20
> +static void f_audio_disable_out_ep(struct f_audio *audio)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&audio->lock, flags);
> +	audio->out_ep_enabled =3D false;
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (audio->out_ep && audio->as_alt) {
> +		usb_ep_disable(audio->out_ep);
> +		audio->as_alt =3D 0;
> +	}
> +}

[ ... ]

>  static int f_audio_out_ep_complete(struct usb_ep *ep, struct usb_request=
 *req)
>  {
>  	struct f_audio *audio =3D req->context;
>  	struct usb_composite_dev *cdev =3D audio->card.func.config->cdev;
> -	struct f_audio_buf *copy_buf =3D audio->copy_buf;
> +	struct f_audio_buf *copy_buf;
>  	struct f_uac1_legacy_opts *opts;
> +	unsigned long flags;
>  	int audio_buf_size;
> -	int err;
> +	int err =3D 0;
> =20
>  	opts =3D container_of(audio->card.func.fi, struct f_uac1_legacy_opts,
>  			    func_inst);
>  	audio_buf_size =3D opts->audio_buf_size;
> =20
> -	if (!copy_buf)
> -		return -EINVAL;
> +	spin_lock_irqsave(&audio->lock, flags);
> +	if (!audio->out_ep_enabled || !audio->copy_buf) {
> +		spin_unlock_irqrestore(&audio->lock, flags);
> +		err =3D -EINVAL;
> +		goto free_req;
> +	}
> +
> +	copy_buf =3D audio->copy_buf;
> =20
>  	/* Copy buffer is full, add it to the play_queue */
>  	if (audio_buf_size - copy_buf->actual < req->actual) {
> -		spin_lock_irq(&audio->lock);
>  		list_add_tail(&copy_buf->list, &audio->play_queue);
> -		spin_unlock_irq(&audio->lock);
> +		audio->copy_buf =3D NULL;
>  		schedule_work(&audio->playback_work);
>  		copy_buf =3D f_audio_buffer_alloc(audio_buf_size);
> -		if (IS_ERR(copy_buf))
> -			return -ENOMEM;
> +		if (IS_ERR(copy_buf)) {
> +			spin_unlock_irqrestore(&audio->lock, flags);
> +			err =3D PTR_ERR(copy_buf);
> +			goto free_req;
> +		}
> +		audio->copy_buf =3D copy_buf;
>  	}

[Severity: Medium]
Can a single transient allocation failure in f_audio_buffer_alloc() drain
the entire request pool and stall playback?

When copy_buf fills up, f_audio_buffer_alloc() performs an order-4
GFP_ATOMIC allocation for the default 48000-byte audio_buf_size.  If that
allocation fails, audio->copy_buf stays NULL while audio->out_ep_enabled
remains true, and req is freed.

Every remaining in-flight request on out_ep then hits the !audio->copy_buf
check on completion and is also freed instead of retrying allocation or
requeuing, leaving out_ep enabled with no queued requests until the host
re-selects alt setting 1.

> =20
> -	memcpy(copy_buf->buf + copy_buf->actual, req->buf, req->actual);
> -	copy_buf->actual +=3D req->actual;
> -	audio->copy_buf =3D copy_buf;
> +	if (req->actual <=3D audio_buf_size - copy_buf->actual) {
> +		memcpy(copy_buf->buf + copy_buf->actual, req->buf, req->actual);
> +		copy_buf->actual +=3D req->actual;
> +	}
> +	spin_unlock_irqrestore(&audio->lock, flags);

[Severity: Medium]
Does holding audio->lock across schedule_work(), f_audio_buffer_alloc(),
and memcpy() cause unnecessary IRQ-off latency and lock contention?

Before this patch, audio->lock was only held around list_add_tail() on
buffer rollover.  Now it is held with IRQs disabled across a default
48000-byte order-4 kzalloc() and zeroing inside f_audio_buffer_alloc(), as
well as the packet memcpy().

Because schedule_work() runs before the allocation while audio->lock is
still held, f_audio_playback_work() on another CPU immediately spins with
IRQs disabled on audio->lock until the allocation and copy finish.

Allocating the replacement buffer outside audio->lock (or keeping a spare
buffer) and calling schedule_work() after releasing the lock would avoid
this.

> =20
>  	err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> -	if (err)
> +	if (err) {
>  		ERROR(cdev, "%s queue req: %d\n", ep->name, err);
> +		goto free_req;
> +	}

[Severity: High]
Can releasing audio->lock before usb_ep_queue() race with
f_audio_disable_out_ep() and cause a request leak or use-after-free on
unbind?

CPU0                                CPU1
f_audio_out_ep_complete()           f_audio_disable_out_ep()
  spin_lock_irqsave(&audio->lock)
  /* out_ep_enabled =3D=3D true */
  spin_unlock_irqrestore(...)
                                      audio->out_ep_enabled =3D false
                                      usb_ep_disable(out_ep)
                                        ep->ops->disable(ep)
  usb_ep_queue(ep, req, ...)
    /* ep->enabled still true */
    ep->ops->queue()
      /* pre-lock check passes */
                                          /* nuke() drains ep->queue */
                                        ep->enabled =3D false
                                      audio->as_alt =3D 0
      /* appends req under lock */
                                    ...
                                    gadget_unbind_driver()
                                      f_audio_free()
                                        kfree(audio)
                                      usb_gadget_udc_stop_locked()
                                        udc_stop() -> nuke()
                                          f_audio_complete(ep, req)
                                            audio->out_ep <-- use-after-free

usb_ep_disable() does not wait for already-running completion callbacks
and clears ep->enabled only after ep->ops->disable() returns.  On
isochronous-capable UDCs that check endpoint state before taking their
internal lock (such as fsl_ep_queue() or ast_vhub_epn_queue()), the racing
usb_ep_queue() passes the pre-lock check and appends req after nuke()
completes.

Because audio->as_alt is now 0, later disable and unbind calls skip
usb_ep_disable(), leaving req stranded on ep->queue until udc_stop() runs
after f_audio_free() has already freed audio.

Separately, in f_audio_set_alt(), setting audio->out_ep_enabled =3D true
before usb_ep_enable(out_ep) succeeds allows a racing completion from a
prior session to copy into copy_buf even if usb_ep_enable() fails, or to
requeue a stale request into the new alt setting 1 session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123517.514-=
1-luob87709@gmail.com?part=3D1
