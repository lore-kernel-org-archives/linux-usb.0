Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240749;
	b=SvUib0oJ8WCAn8e5d1QTYr47ZfgEjZ4Sa5F9ZBY8nCC2W1JmvULXqNqEkHgp8AQeP2jT
	 2BEBUv2ZZ0p18aiUC9gXUsvo5ezgCvcn6hkH6verC5SSUYSu4KjlhK0Mmpolw4tJKNIVe
	 pmOq3L+faOqvdSzeE4+qKeVLDu9K+Caks5fvSEL8fj2mL9oD/pNPPpmfyPf+ucRRL8Yzq
	 efSgxeDSfrp8A+VotxY8ks9UPNW1UP/3hoAxwR+PeZ89WAhQ7pCaWcGcyjcHkzVkE5mbF
	 ZpwDys87GJr0SoI7YIJOsuxiZJfgf8mrZNIXHAv70O4i0NaoY/5oTdLZRiYRT4nI8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RIdWM/0N4ExamTwZ7mHeGzrK7vomV/6r57QwXi41W+w=;
	b=VzQ298zC7bXWF96vykSiIJJnedjKXzmmRrTKJNNrV4tnhSLysUyCk0jaRJ1nA33jZJ28
	 KuLG3Q0z8FKAMITxI0ApZRtLBIK3zElbp9tFfPIL7GN+NRIuzAXJgtmmN47vXNjzpV5VQ
	 1GpKQMu5VPJ+cfGaAELTkzmzIzdUY+HDtKpdSe0PtGoKOphkncLobmvmXCBnrvNr+zYRC
	 mmhNydhGfXU/mB8tJZFzEctdO+lXbYBgwVo8pdM/Uvh+rwY5whPIdQ+Rhhi9pB27oryDg
	 87LOUy5dzFmLXlHAWPv/Q+gEfqmpdaYxHPMl6aVRrGP8ySwe5d/MI6b4clTuubW6iPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCxVSPZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F1606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 09:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCxVSPZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3971C1F01563;
	Mon, 14 Dec 2026 09:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240749;
	bh=RIdWM/0N4ExamTwZ7mHeGzrK7vomV/6r57QwXi41W+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCxVSPZVUbonc4/Hl00Ui+urXoOt9AV1fh9DDp/0/FXkzI3cqLSEO/UdkqZw19G3E
	 kOZ48j3IaKIBHNVytBJkHhuzd4URB3gJrRIl3CZ/t3CHZ32U2DtKTjcSQ4G8C0aKsy
	 6QWWPUFR2IRoWKtMH56T8AN8P34FKL9raxLIloanD2vqTLRZCrUECLzg2PLr2mQXZU
	 Aar7u+/f1gi3xkXloO3zpD1xIdkkvkSyFH7Aq4VsJRem0XHE/cnMp3CcyZiu5T213+
	 AllcookH78hlrRk5vVNTYM8sCWJKl4uu7qwz8qPDpXMwMsISnHu0E5X2WRu4xVSdFH
	 EdKrauePSBK+Q==
Message-ID: <sashiko-outbox-268186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214091657.491-1-luob87709@gmail.com>
References: <20261214091657.491-1-luob87709@gmail.com>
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
Date: Mon, 14 Dec 2026 09:32:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: deferred usb_ep_disable() races
  with set_alt()
- [Medium] usb: gadget: f_uac1_legacy: stale alloc_retry_jiffies wraps
  on 32-bit
- [Medium] usb: gadget: f_uac1_legacy: per-packet lock, memcpy, and
  wake_up_var overhead
--

commit 2f00eed6a221bfc36614caad94ffad3775bcac7e
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit adds reference counting, generation tracking, and deferred
endpoint disable handoff to serialize out_ep submission and completion
against alt-setting changes, disable, unbind, and free in f_uac1_legacy.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index a376d3c5e9495..9ce069b8055d1 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

> +static void f_audio_finish_submit(struct f_audio *audio, struct usb_ep *=
ep)
> +{
> +	unsigned long flags;
> +	bool do_disable =3D false;
> +
> +	spin_lock_irqsave(&audio->lock, flags);
> +	audio->out_ep_submitting--;
> +	if (!audio->out_ep_submitting && audio->out_ep_disable_pending) {
> +		audio->out_ep_disable_pending =3D false;
> +		do_disable =3D true;
> +	}
> +	spin_unlock_irqrestore(&audio->lock, flags);
> +
> +	if (do_disable)
> +		usb_ep_disable(ep);
> +}

[Severity: High]
Can the deferred usb_ep_disable() here race with a concurrent
f_audio_set_alt(alt =3D=3D 1)?

Once f_audio_finish_submit() drops audio->lock with out_ep_submitting =3D=
=3D 0
and out_ep_disable_pending =3D=3D false, nothing tracks that usb_ep_disable=
(ep)
is still in progress.

CPU0 (UDC completion)             CPU1 (set_alt alt =3D=3D 1)
f_audio_finish_submit()
  spin_lock_irqsave(&audio->lock)
  out_ep_submitting--  (-> 0)
  out_ep_disable_pending =3D false
  spin_unlock_irqrestore(...)
                                  f_audio_set_alt(alt =3D=3D 1)
                                    f_audio_disable_out_ep_atomic()
                                    spin_lock_irqsave(&audio->lock)
                                    /* out_ep_submitting =3D=3D 0 */
                                    spin_unlock_irqrestore(...)
                                    config_ep_by_speed(..., out_ep)
                                    usb_ep_enable(out_ep)
                                    out_ep_enabled =3D true
  usb_ep_disable(ep)  <-- disables newly enabled alt 1 endpoint

Because usb_ep_enable() and usb_ep_disable() in drivers/usb/gadget/udc/core=
.c
have no internal locking, the delayed disable can race with usb_ep_enable(),
clear ep->desc in dwc3 (__dwc3_gadget_ep_disable()), or disable the new alt=
 1
endpoint while leaving audio->out_ep_enabled true and audio->as_alt set to =
1.

Also, if f_audio_set_alt(alt =3D=3D 1) runs while out_ep_submitting is still
non-zero, it clears audio->out_ep_enabled and audio->as_alt and returns
-EBUSY, stalling a valid host alt-setting request.

Similarly, f_audio_disable() returns to reset_config() with out_ep still
hardware-enabled when out_ep_submitting is non-zero, letting set_config()
switch configurations and re-enable the same physical endpoint before the
deferred disable runs.

[ ... ]

> +	if (time_before(jiffies, audio->alloc_retry_jiffies))
> +		goto requeue_locked;

[Severity: Medium]
Will this stale alloc_retry_jiffies wrap around on 32-bit kernels and stop
audio playback?

audio->alloc_retry_jiffies is set when alt 1 is selected and only updated on
allocation failure.  After 2^31 jiffies (~24.85 days at HZ=3D1000) on 32-bit
kernels, time_before() becomes true and every rollover skips allocating a n=
ew
copy_buf, silently dropping all audio for ~24.85 days until alt 1 is reset.

Guarding the backoff with a boolean flag cleared once time_after_eq(jiffies,
audio->alloc_retry_jiffies) (or using ktime_t) would avoid the wraparound.

[ ... ]

> +requeue_locked:
> +	audio->out_ep_submitting++;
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
> +	f_audio_finish_submit(audio, ep);
> +	if (err) {
>  		ERROR(cdev, "%s queue req: %d\n", ep->name, err);
> +		f_audio_req_free(areq);
> +	}
> +	f_audio_out_ep_put(audio);

[Severity: Medium]
Does f_audio_out_ep_complete() invoke wake_up_var() on every single audio
packet here?

Because audio->out_ep_users starts at 0 with no active-endpoint base
reference, the atomic_inc() and f_audio_out_ep_put() pair transitions
0 -> 1 -> 0 and calls wake_up_var() on every completion (~1000 packets/sec).

Since wake_up_var() hashes into the global 256-bucket bit_wait_table, any
unrelated waiter in the same bucket causes every audio packet to contend on
that bucket spinlock in completion context.

On the common non-rollover path, f_audio_out_ep_complete() also now takes
spin_lock_irqsave(&audio->lock, flags) twice per packet (three times on
rollover) and runs the payload memcpy() into copy_buf with IRQs disabled,
where the baseline took no locks.

Holding a base reference on out_ep_users that is dropped only in
f_audio_teardown_out_ep() would eliminate the per-packet wake_up_var() call=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214091657.491-=
1-luob87709@gmail.com?part=3D1
