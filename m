Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636883;
	b=nz8/x13dqksYO9bnYJRl+TAFYaBxzwqvPNvZNctQdcbSD9I9431huVKU6vo1z0NszZ/o
	 WUyutxuSExXnwLD+9U2FtXgiDSXYl0oduSInLvkKKiv0kCmG/TykWxItcWGJGl58IaqY0
	 k/MyinfqsRPKx19iq63s5z07i6HlzfHzFlCe8DDw5/GZ0NW10hCo1evhKWrSpC5vUe9mf
	 AjGfbjnuwSnOUlk1uwue3UaQBfKaxgKrc7UlrKIPxv5QPc/yd2QeejXmIgHk1+AsTEhwM
	 wECka5ZDjNx1C31mXiW8CMjIQE3EIYthXgEcpUbYi10c/ZtSiYvwAIEzKHGSHcyYbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0OghexN8oYvkSfVrO+5ajKwkV5xPB9lYhdzzWHTKQwU=;
	b=KA0UUQvAfmY9Wk4CoOilplf7YPsoMOtmMtM+Ca707zErnSekD1nQ8oj9S5pLxvSHfK7E
	 vOByGDtJ4oRz6Tpyx4vRD3zu6ttbrJhEA42xvBlFu56w0bCtf/R1QLFy80mBhT8baBJKx
	 n2MgiS/pLAz2mFGYLKF7kp+N8dY53YvuOtargEGpL1gKp/Wi7elNoSCgYpsFd++lYDYM3
	 0eegcOXcqt0cWZkVNp6wQTaklZzjBNINmmryUr7wuyxE0piRfZbVd9WJ97W2MnfcB+7m4
	 ik3mg4Y1Nen12tx6i7ym4VAn08FXKaoN9Z0it9tNCeWsa9dvut0CI8SrAmxQOP/BhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC0k95PP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79F6606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 13:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC0k95PP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8CA1F000D9;
	Wed, 30 Dec 2026 13:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636883;
	bh=0OghexN8oYvkSfVrO+5ajKwkV5xPB9lYhdzzWHTKQwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QC0k95PPAhIfpoZ1w1iJM+pP+hzW631x9rf+lgnSKr+/2aLjwc+2n9+BvEHDmIDIg
	 ip20anLi5glUO1IMT2G5+921ovDd+AFWc4s2WZsbhDdLaclU+/kP/IvgnS9VQr2ukv
	 wCRYG+TuNM8G2EQqevd4fP1r901QGktj8zbsJRPAknkOblukswIATevMg8C9zrVbg/
	 Yl7CV46cW6kN1al69uRsKhJmwqoE5ImDvHfNebMEN+HHVn+wlVrdNvps5CYL5Plhbk
	 OmGPalSP7qTSDhwTi9u5fQ2SeMg+/cJo/woPeEpeCgr+zjolZpEZQvu3cQu6sr3eYM
	 Iw5NarSje+ozg==
Message-ID: <sashiko-outbox-292852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: u_audio: fix use-after-free and leaks
 in stream start path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-usb-gadget-audio-fix-v2-1-3be97d5fadd8@kernel.org>
References: <20261230-usb-gadget-audio-fix-v2-1-3be97d5fadd8@kernel.org>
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
Date: Wed, 30 Dec 2026 13:21:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: u_audio: stop-then-restart races with in-flight
  completions
--

commit dca911d493055fe7f224923eb587b049bdabb207
Author: Joshua Crofts <crofts@kernel.org>

usb: gadget: u_audio: fix use-after-free and leaks in stream start path

This commit stops an already-enabled audio stream before restarting it in
u_audio_start_capture() and u_audio_start_playback(), sets prm->ep_enabled
only after usb_ep_enable() succeeds, and unwinds endpoints and requests on
allocation failures.

> diff --git a/drivers/usb/gadget/function/u_audio.c b/drivers/usb/gadget/f=
unction/u_audio.c
> index 9459e8e11384e..f87cfb958a574 100644
> --- a/drivers/usb/gadget/function/u_audio.c
> +++ b/drivers/usb/gadget/function/u_audio.c
> @@ -599,6 +599,9 @@ int u_audio_start_capture(struct g_audio *audio_dev)
>  	int req_len, i, ret;
> =20
>  	prm =3D &uac->c_prm;
> +	if (prm->ep_enabled)
> +		u_audio_stop_capture(audio_dev);
> +
>  	dev_dbg(dev, "start capture with rate %d\n", prm->srate);
>  	ep =3D audio_dev->out_ep;
>  	ret =3D config_ep_by_speed(gadget, &audio_dev->func, ep);

[Severity: High]
Can stopping and immediately restarting the stream here race with an
in-flight completion callback and cause a use-after-free on req?

usb_ep_disable() does not wait for completion callbacks already running on
another CPU, and usb_ep_dequeue() can complete asynchronously.  On a
duplicate SET_INTERFACE(alt=3D1), stopping and re-enabling the endpoint in =
the
same call lets a running completion re-queue a freed request:

CPU0                                    CPU1
                                        u_audio_iso_complete(ep, req_old)
                                          if (!prm->ep_enabled) /* false */
u_audio_start_capture()
  u_audio_stop_capture()
    free_ep()
      usb_ep_dequeue(ep, req_old) /* !=3D 0 */
      usb_ep_free_request(ep, req_old)
      prm->ep_enabled =3D false
      usb_ep_disable(ep)
  usb_ep_enable(ep)
  prm->ep_enabled =3D true
  ...
                                          usb_ep_queue(ep, req_old, ...)
                                            <-- use-after-free

Because ep is already re-enabled when CPU1 calls usb_ep_queue(), the UDC can
accept the freed or reallocated req_old instead of rejecting it with
-ESHUTDOWN, corrupting the request list.  The same race applies to req_fback
in u_audio_iso_fback_complete() and to u_audio_start_playback().

An asynchronously dequeued -ECONNRESET completion that checks prm->ep_enabl=
ed
(or prm->fb_ep_enabled) after the restart flips it back to true also skips
freeing req_old and re-queues it alongside the new requests, aliasing
prm->rbuf.

In u_audio_start_playback(), overwriting prm->pitch, uac->p_framesize,
uac->p_interval, and uac->p_residue_mil right after u_audio_stop_playback()
also races with a running u_audio_iso_complete(), which accesses those fiel=
ds
under snd_pcm_stream_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-usb-gadget=
-audio-fix-v2-1-3be97d5fadd8@kernel.org?part=3D1
