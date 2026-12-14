Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245826;
	b=x1xlryC3hXpK7Rq5YR0i2xROrpyFK9PDtFk6ZWf/a3d4oQWecCkbRTB9vpSeTDvKLR2+
	 gP0307UuSv9fpKWB4CmBd+1riuOSrpiLvlUPOHN53/phDBNb4kdZumga4fDigtD0aIGDY
	 UI5b0YdNtbfByuiaChYwEJxBeQ/IJKx+2rqfQsiaK4HHTMBd3Plqc93Sh9rD6s8ZBRqHh
	 IIHEWopYWhfyDdKu+SaB55tEfZwUvkFqAs54wrETuy1ejPDQ02REc6zxB87w5Ki3+b34X
	 hzSCaW0DDLkJN/+7ql4jlxTVOspKRUXuqcpMrS/+0KZYWtlZ25MuLUbLHOzGC7/Nlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YJoZWYaBteIJq3pajRnwMScAIIExoczytUibECX7ybU=;
	b=kbWJT4JE99zXhcaQFAo+k9PuF19mLouEVfGJUq/XdV5NRUHisyH9X/RHh09K4znrl3HW
	 7lQSzyl/+kl/8Qglk6GOdBqcLuJH4n5q+ALmXmeSx22OwYesNLpgZvm64Kc4fuvAvl7Pg
	 QpAU+XPvxvRtyq3LRq5nZPjUQbf/mDDfKDOB7eeLREAHGFGzZTZkcVvnEudaGBIjfBlOd
	 wrMMDr3QClErrRS8C+OG/iF5Ab8rdCaWcQJT7HzgoHZgH6xI6Rdu3NlphbdYQcdMXtB9Y
	 3km0bGZH/ZxQHMGMRHyzPFTJtKNywziko7UXKWC3rsKcchLCAOU192MLY3l8sFxu6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYKf5K8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83955606A682
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYKf5K8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08FE21F01564;
	Mon, 14 Dec 2026 10:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245826;
	bh=YJoZWYaBteIJq3pajRnwMScAIIExoczytUibECX7ybU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYKf5K8Y+aDMerqsr7Hmhj93CCHNMxTfQ3dbqoZzS4bKiwhfGFMWu1Zn/vULBKFhc
	 zUlpe8u5JNeTBR2C4A3CU5Cd3vToIO/iip8+rJ72tQUsiZRsg6SxjBUrVDjJmv192n
	 iUJSG1bQnKB/WyKW2kH0GJOU84u2NJGH+p1XuqWLJStkikH8Kj32BOCZDnLv9LBnJB
	 0RxY5BL8+t66UbZjeWnZFKuDUG0yHrkVJqcIyBwnC3R+KdTV/Mgxht2XwjdFg6UQjy
	 4lLsGTFHG1r8OajitqZvW7xEcy7n3B3US4xPAHDKmRodsOZRKUkawetNapDnsMmQ+8
	 uU+GWJSsuVR0g==
Message-ID: <sashiko-outbox-268354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214104009.2928-1-luob87709@gmail.com>
References: <20261214104009.2928-1-luob87709@gmail.com>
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
Date: Mon, 14 Dec 2026 10:57:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: unlocked usb_ep_queue() races with
  disable/set_alt
- [Medium] usb: gadget: f_uac1_legacy: per-packet lock and atomic
  overhead in completion
- [Low] usb: gadget: f_uac1_legacy: f_audio_set_alt() leaves copy_buf on
  loop error
--

commit 035a1e95360e038ca72449441d23b46849563a4b
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit reworks OUT endpoint lifecycle and request tracking in
f_uac1_legacy to protect audio->copy_buf and audio->play_queue with
audio->lock, track live OUT requests and endpoint users with atomic
counters, and tear down out_ep and playback_work during disable, unbind,
and free.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index a376d3c5e9495..76a0ac72e117f 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> @@ -331,43 +455,126 @@ static int f_audio_out_ep_complete(struct usb_ep *=
ep, struct usb_request *req)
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
> +	if (req->actual > audio_buf_size)
> +		goto requeue_locked;
> +
> +	copy_buf =3D audio->copy_buf;
>  	/* Copy buffer is full, add it to the play_queue */
> -	if (audio_buf_size - copy_buf->actual < req->actual) {
> -		spin_lock_irq(&audio->lock);
> +	if (copy_buf && copy_buf->actual &&
> +	    audio_buf_size - copy_buf->actual < req->actual) {
>  		list_add_tail(&copy_buf->list, &audio->play_queue);
>  		audio->copy_buf =3D NULL;
> -		spin_unlock_irq(&audio->lock);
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
> +		goto requeue_locked;
> +	}

[Severity: Medium]
Does holding audio->lock with IRQs disabled across memcpy() and updating
audio->out_ep_users on every ISO OUT completion regress streaming latency?

Previously f_audio_out_ep_complete() only took audio->lock on buffer
rollover.  Now every completion at 1,000 Hz (High Speed, bInterval =3D 4)
holds spin_lock_irqsave(&audio->lock) across the payload memcpy() (which
scales with the configfs-configurable req_buf_size) and performs an
atomic_inc() and atomic_dec_and_test() on audio->out_ep_users, adding
contention with f_audio_playback_work() and f_audio_get_alt().

Using percpu_ref for teardown pinning and draining completions before
harvesting copy_buf would avoid per-packet atomic RMWs and IRQ-disabled
copies.

[ ... ]

> +requeue_locked:
> +	atomic_inc(&audio->out_ep_users);
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (schedule_playback)
> +		schedule_work(&audio->playback_work);
> +	if (new_buf)
> +		f_audio_buffer_free(new_buf);
> =20
>  	err =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> -	if (err)
> +	if (err) {
>  		ERROR(cdev, "%s queue req: %d\n", ep->name, err);
> +		f_audio_req_free(areq);
> +	}
> +	f_audio_out_ep_put(audio);
> +	return;

[Severity: High]
Can calling usb_ep_queue() outside audio->lock strand a request on a
disabled endpoint and hang f_audio_teardown_out_ep() forever?

f_audio_disable_out_ep() calls usb_ep_disable(out_ep) without waiting for
concurrent usb_ep_queue() calls in f_audio_out_ep_complete() or
f_audio_set_alt().  In drivers/usb/gadget/udc/core.c, usb_ep_queue()
checks ep->enabled without locking, and usb_ep_disable() only clears
ep->enabled after ep->ops->disable() returns.

CPU0                                  CPU1
f_audio_disable()                     f_audio_out_ep_complete()
  f_audio_disable_out_ep()              spin_unlock_irqrestore(&audio->lock)
    out_ep_enabled =3D false              usb_ep_queue(ep, req, GFP_ATOMIC)
    usb_ep_disable(out_ep)                if (!ep->enabled) // still true
      ep->ops->disable() // nukes reqs
                                          ep->ops->queue() // adds req, ret=
 0
      ep->enabled =3D false
...
f_audio_teardown_out_ep()
  usb_ep_disable(out_ep) // no-op
  wait_var_event(&out_reqs_live, 0)   <-- hangs forever

UDC drivers such as vep_queue() in usbip-vudc, dummy_queue() in
dummy_hcd, and dwc2_hsotg_ep_queue() in dwc2 do not recheck endpoint
enablement under their UDC lock in ep->ops->queue().  They enqueue the
request onto the disabled endpoint (and in dwc2 map DMA and program
transfers) and return 0, so f_audio_req_free() is never called and
audio->out_reqs_live never reaches zero.

In the same unlocked window, a concurrent f_audio_set_alt(alt =3D=3D 1) can
also race config_ep_by_speed() and usb_ep_enable() against usb_ep_queue()
or receive a stale-generation request on the re-enabled endpoint.

[ ... ]

> @@ -630,54 +837,134 @@ static int f_audio_set_alt(struct usb_function *f,=
 unsigned intf, unsigned alt)

[ ... ]

> +				err =3D usb_ep_queue(out_ep, req, GFP_ATOMIC);
> +				if (err) {
> +					ERROR(cdev, "%s queue req: %d\n",
> +					      out_ep->name, err);
> +					f_audio_req_free(areq);
> +					break;
> +				}
>  			}
> =20
> +			if (err)
> +				f_audio_disable_out_ep(audio, out_ep);

[Severity: Low]
Does this error path leave the newly allocated audio->copy_buf attached
after rolling back to alt 0?

Earlier failure branches in alt =3D=3D 1 free copy_buf, but a failure in the
request allocation or queueing loop leaves audio->copy_buf installed, so
the next f_audio_set_alt() call queues that empty or aborted buffer onto
audio->play_queue and schedules playback_work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104009.2928=
-1-luob87709@gmail.com?part=3D1
