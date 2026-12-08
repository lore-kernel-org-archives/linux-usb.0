Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708384;
	b=z4Eh/pgl6sBTwntUTc3Jh3jZbvNb5LIk5oxDZCu8gPM9Dpg+7Q1wZEssLD/zAcqnd1jE
	 Go/67iVlJk8N7fpD2MmCpPMaH8CTA7jvWGjXrIOHwa8zECLg1Rn5LoJfVYmSiHLmAIHbA
	 Lo2+cD7YYnFG0KlHbu4P4Odz8Jc4hK5G1LbjePDXiu5eicVSc0eCm67GU5fmpzJWYdc7I
	 LqeY6cswPCSHtwhCJcOn9CRgnPFCAkN3g0kUvBRJ4JqYoIa0pbJ76Wt7KlV+9p4BBp62Z
	 Dvg+XStvi70NGxbyyjT0HFfqAfAGPnkERyxJLzCRv0X6p5R6yU7HPKpl0jlfv2UgZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uu8HJJPGDWaZZbXgs0drMmW77qmhJQlrfurQUxBdkj0=;
	b=I4u1NoQYATWK+q1ogD5X0CyFjPlZFAe9ncuQGxFvgyopReP+/Wp9PrHLsAze45cuUFmF
	 Hg8w2UlW4ydF87Q9l5vbhwQTX4je+ZM4sLfdct/D2Z5d8PpQCqDPXz0/11YFKHULw7ins
	 9JUAMqdoq0jOFR7gZzGeaWJzUqOF/6Chkvyluv5w7cRjb+zXxqy1upS1j1MNGczLROJ1Q
	 UAvJi8V4PEB+Qf66ZSSltq0QISfF3UDO6YKvxX0NK6e8oB747iGdPmosntlT/4iD6UikA
	 J6YdOOQzcwbeQRn0V5E+PqBLfZiKHiZV0yt9dy0T0KJuk5vArZz0pu9Z7XH8ZgC24YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXiuUN1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109FC606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 05:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXiuUN1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47641F0092B;
	Tue,  8 Dec 2026 05:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708383;
	bh=uu8HJJPGDWaZZbXgs0drMmW77qmhJQlrfurQUxBdkj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oXiuUN1GzispXhGuA1q3RFNa+ttId/E7UUQDcJfxJTDBSjJWg7qWD09Ta1BMh8xqh
	 OmnIY1CAmb6uyjG0+0tyVzjtDiQKaGiWtWIXtM9cKj2DFoiAgSgXCp/Lg/+1T3dVoe
	 52Av45GtXVSj/hf2LBlA2ycW0wak3MwZI8v9Nedgo0MnYXfBCPIpPf9Zn8A31oebn+
	 CUA47y/OQyj/xpbzc7CC7TWv68jl81irT36RBYrWph6LLZfIZ9rNJIpkDCoG3Vf//J
	 54hUYjIpNgssE+rEviInf8QoFzLjmoEUpMdKXHt1e1478XnvfdV7q7vvQYs7pCEO2h
	 uYjK6CvMhAuwA==
Message-ID: <sashiko-outbox-255813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208044631.532-1-luob87709@gmail.com>
References: <20261208044631.532-1-luob87709@gmail.com>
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
Date: Tue, 08 Dec 2026 05:39:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: dangling out_ep dereferenced in
  f_audio_free()
- [High] usb: gadget: f_uac1_legacy: UAF on out_ep_wq in
  f_audio_req_put()
- [High] usb: gadget: f_uac1_legacy: usb_ep_queue() vs usb_ep_disable()
  race
- [Medium] usb: gadget: f_uac1_legacy: missing loop break on disable in
  f_audio_set_alt()
- [Medium] usb: f_uac1_legacy: stale request adopts new gen in
  f_audio_out_ep_complete()
- [Low] usb: gadget: f_uac1_legacy: unlocked audio->as_alt access causes
  data race
- [Low] usb: gadget: redundant spinlock relock in
  f_audio_out_ep_complete()
--

commit 8d41fd05def11e5b0bb5d2f14d342da67019e182
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit adds refcounted OUT request tracking, generation checks, and
audio->lock protection for copy_buf and play_queue, and disables out_ep
and playback_work during disable, unbind, and free.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index e183251ec2599..18abb6c406782 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> @@ -318,12 +333,67 @@ static void f_audio_playback_work(struct work_struc=
t *data)
>  	f_audio_buffer_free(play_buf);
>  }
> =20
> -static int f_audio_out_ep_complete(struct usb_ep *ep, struct usb_request=
 *req)
> +static void f_audio_req_put(struct f_audio_req *areq)
>  {
> -	struct f_audio *audio =3D req->context;
> +	struct f_audio *audio;
> +
> +	if (!refcount_dec_and_test(&areq->ref))
> +		return;
> +
> +	audio =3D areq->audio;
> +	kfree(areq->req->buf);
> +	usb_ep_free_request(areq->ep, areq->req);
> +	kfree(areq);
> +	if (atomic_dec_and_test(&audio->out_reqs_live))
> +		wake_up(&audio->out_ep_wq);
> +}

[Severity: High]
Can wake_up(&audio->out_ep_wq) here trigger a use-after-free on audio?

Once atomic_dec_and_test(&audio->out_reqs_live) drops the count to 0,
nothing pins audio in memory.  f_audio_free() checks out_reqs_live =3D=3D 0=
 on
the lockless fast path of wait_event(), so it can return and kfree(audio)
before wake_up() finishes:

CPU0                              CPU1
f_audio_req_put()
  atomic_dec_and_test(...) -> 0
                                  f_audio_free()
                                    wait_event(...) -> returns
                                    ...
                                    kfree(audio)
  wake_up(&audio->out_ep_wq)  <-- use-after-free

Even on the sleeping path, finish_wait() skips wq_head->lock once
autoremove_wake_function() unlinks the waiter, so kfree(audio) can still
race with __wake_up_common_lock() unlocking audio->out_ep_wq.lock.  Using
complete()/wait_for_completion() or wake_up_var()/wait_var_event() (or
synchronizing wakeup and teardown under a lock) would avoid touching audio
after the last reference is dropped.

> +static void f_audio_disable_out_ep(struct f_audio *audio)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&audio->lock, flags);
> +	audio->out_ep_enabled =3D false;
> +	audio->out_ep_gen++;
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (audio->out_ep)
> +		usb_ep_disable(audio->out_ep);
> +	audio->as_alt =3D 0;
> +}

[Severity: Low]
Is updating audio->as_alt =3D 0 outside audio->lock a data race with
f_audio_get_alt()?

f_audio_set_alt() sets audio->as_alt =3D 1 under audio->lock, while
f_audio_disable_out_ep() clears it unlocked after usb_ep_disable() and
f_audio_get_alt() reads audio->as_alt without audio->lock or READ_ONCE().
Because composite_setup() calls f->get_alt() for USB_REQ_GET_INTERFACE
without holding cdev->lock, a concurrent disconnect or unbind on UDCs like
dummy_hcd or usbip-vudc can race with f_audio_get_alt(), triggering a KCSAN
data race and briefly returning a stale altsetting.  Moving audio->as_alt =
=3D 0
under audio->lock and protecting f_audio_get_alt() with audio->lock (or
pairing WRITE_ONCE()/READ_ONCE()) would keep access consistent.

[ ... ]

> +	spin_lock_irqsave(&audio->lock, flags);
> +	if (!audio->out_ep_enabled) {
> +		spin_unlock_irqrestore(&audio->lock, flags);
> +		goto drop_req;
> +	}
> +	gen =3D audio->out_ep_gen;

[Severity: Medium]
Can a delayed completion from an older generation adopt the new
audio->out_ep_gen here?

usb_ep_disable() does not wait for completion callbacks that have already
started running on another CPU.  Because struct f_audio_req does not record
the generation it was created in, a stale completion can survive a
disable/re-enable cycle and snapshot the new generation:

CPU0                              CPU1
f_audio_out_ep_complete() [gen 1]
  (before audio->lock)
                                  f_audio_set_alt(alt =3D=3D 1)
                                    f_audio_disable_out_ep() [gen 2]
                                    usb_ep_enable(out_ep)
                                    out_ep_gen++ [gen 3], enabled =3D true
  spin_lock_irqsave(&audio->lock)
  gen =3D audio->out_ep_gen  <-- adopts gen 3

The stale request then copies old-stream data into the new copy_buf and
re-queues itself onto out_ep, growing the active request pool past
opts->req_count.  Storing the creation generation in struct f_audio_req and
checking audio->out_ep_gen !=3D areq->gen here would prevent stale requests
from rejoining a newer stream.

[ ... ]

> +	if (req->actual <=3D audio_buf_size - copy_buf->actual) {
> +		memcpy(copy_buf->buf + copy_buf->actual, req->buf, req->actual);
> +		copy_buf->actual +=3D req->actual;
> +	}
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (new_buf)
> +		f_audio_buffer_free(new_buf);
> +
> +requeue:
> +	spin_lock_irqsave(&audio->lock, flags);
> +	enabled =3D audio->out_ep_enabled && audio->out_ep_gen =3D=3D gen;
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +	if (!enabled)
> +		goto drop_req;

[Severity: Low]
Is the spin_lock_irqsave() at requeue redundant on the normal completion
path?

On every steady-state ISO OUT packet, audio->lock was just released with
audio->out_ep_enabled && audio->out_ep_gen =3D=3D gen already verified (and
new_buf NULL), only to immediately re-acquire and release audio->lock for
the same check.  Only the f_audio_buffer_alloc() failure branch jumps to
requeue without having re-checked enabled and gen under the lock, so moving
that check into the allocation-failure branch avoids an extra IRQ-disabling
spinlock cycle per packet.

> +	/*
> +	 * Keep an extra reference across usb_ep_queue() so that if
> +	 * f_audio_disable_out_ep() races with submission we can safely
> +	 * dequeue the request without req being freed underneath us.
> +	 */
> +	refcount_inc(&areq->ref);
>  	err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> -	if (err)
> +	if (err) {
>  		ERROR(cdev, "%s queue req: %d\n", ep->name, err);
> +		f_audio_req_put(areq);
> +		goto drop_req;
> +	}
> =20
> -	return 0;
> +	spin_lock_irqsave(&audio->lock, flags);
> +	enabled =3D audio->out_ep_enabled && audio->out_ep_gen =3D=3D gen;
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +	if (!enabled)
> +		usb_ep_dequeue(ep, req);
> +
> +	f_audio_req_put(areq);

[Severity: High]
Can calling usb_ep_queue() outside audio->lock and falling back to
usb_ep_dequeue() hang f_audio_unbind() forever or crash UDC dequeue
handlers?

usb_ep_disable() runs ep->ops->disable(ep) before clearing ep->enabled,
while usb_ep_queue() checks ep->enabled unlocked.  On UDCs such as pch_udc
(and net2280, chipidea, cdns2), queue() checks ep->ep.desc before taking
the UDC spinlock, while disable() clears ep->ep.desc under that lock:

CPU0                              CPU1
f_audio_out_ep_complete()         f_audio_disable_out_ep()
  usb_ep_queue(ep, req)             out_ep_enabled =3D false
    checks ep->enabled, ep->desc    usb_ep_disable(out_ep)
                                      lock(udc)
                                      nuke requests, ep->desc =3D NULL
                                      unlock(udc)
    lock(udc), appends req -> 0
  !enabled -> usb_ep_dequeue()
    !ep->desc -> returns -EINVAL  <-- req stranded, out_reqs_live > 0

Because the dequeue error is ignored and only the temporary reference is
dropped, out_reqs_live never reaches 0 and wait_event() in f_audio_unbind()
and f_audio_free() blocks forever.

Calling usb_ep_dequeue() on an already-disabled endpoint also triggers a
NULL pointer dereference in fsl_ep_dequeue() (ep->ep.desc is NULL) and can
double-complete req in m66592_dequeue() if a new generation re-enabled
out_ep.  Holding audio->lock across usb_ep_queue() after checking
audio->out_ep_enabled would serialize submission against
f_audio_disable_out_ep() and remove the need for post-queue
usb_ep_dequeue().

[ ... ]

> @@ -630,50 +762,106 @@ static int f_audio_set_alt(struct usb_function *f,=
 unsigned intf, unsigned alt)

[ ... ]

>  			for (i =3D 0; i < req_count && err =3D=3D 0; i++) {

[ ... ]

> +				spin_lock_irqsave(&audio->lock, flags);
> +				enabled =3D audio->out_ep_enabled &&
> +					  audio->out_ep_gen =3D=3D gen;
> +				spin_unlock_irqrestore(&audio->lock, flags);
> +				if (!enabled)
> +					usb_ep_dequeue(out_ep, req);
> +				f_audio_req_put(areq);
>  			}

[Severity: Medium]
Should this loop break when !enabled is detected?

On UDCs without udc_async_callbacks and with gadget->irq =3D=3D 0 (such as
usbip-vudc), f_audio_unbind() -> f_audio_disable_out_ep() can run
concurrently with f_audio_set_alt().  Because err stays 0 and the loop does
not break after dequeuing req, subsequent iterations keep allocating
requests, incrementing audio->out_reqs_live (potentially after
f_audio_unbind() has already observed out_reqs_live =3D=3D 0), and calling
usb_ep_queue() on the disabled endpoint.

[ ... ]

> @@ -949,6 +1139,10 @@ static void f_audio_free(struct usb_function *f)
>  	struct f_audio *audio =3D func_to_audio(f);
>  	struct f_uac1_legacy_opts *opts;
> =20
> +	f_audio_disable_out_ep(audio);
> +	wait_event(audio->out_ep_wq, atomic_read(&audio->out_reqs_live) =3D=3D =
0);
> +	disable_work_sync(&audio->playback_work);
> +	f_audio_free_playback_buffers(audio);
>  	gaudio_cleanup(&audio->card);
>  	opts =3D container_of(f->fi, struct f_uac1_legacy_opts, func_inst);
>  	kfree(audio);
> @@ -959,6 +1153,12 @@ static void f_audio_unbind(struct usb_configuration=
 *c, struct usb_function *f)
>  {
> +	struct f_audio *audio =3D func_to_audio(f);
> +
> +	f_audio_disable_out_ep(audio);
> +	wait_event(audio->out_ep_wq, atomic_read(&audio->out_reqs_live) =3D=3D =
0);
> +	cancel_work_sync(&audio->playback_work);
> +	f_audio_free_playback_buffers(audio);
>  	usb_free_all_descriptors(f);
>  }

[Severity: High]
Can f_audio_disable_out_ep() in f_audio_free() dereference a dangling
audio->out_ep pointer?

f_audio_unbind() does not clear audio->out_ep, and f_audio_bind() also
leaves audio->out_ep set if usb_assign_descriptors() fails.  For a configfs
gadget, configfs_composite_unbind() unbinds the function and resets UDC
endpoints while leaving the function allocated until config_usb_cfg_unlink()
later calls f_audio_free().

If the UDC driver is unloaded in between (freeing the struct usb_ep),
f_audio_free() -> f_audio_disable_out_ep() -> usb_ep_disable(audio->out_ep)
triggers a slab use-after-free, or disables another gadget's active
endpoint if the UDC was rebound.  Clearing audio->out_ep =3D NULL in
f_audio_unbind() (after draining out_reqs_live) and on the f_audio_bind()
error path would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208044631.532-=
1-luob87709@gmail.com?part=3D1
