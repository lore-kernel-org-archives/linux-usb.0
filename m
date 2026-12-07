Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632964;
	b=KXDMSszO5YyjiFfBLDJzmzdS0J3L5GIUzWiIagp3s7yddaVIInvfMZVIrLQ7Rw1xi+Ry
	 GH5y/BUA/BypELs9L3cS/EmYrLc2ZpMSFfC2RFiXVL16W4PWo4JHefyB+KL0qOTYzRe8d
	 7k9LKa8QHHUKghV5y3qexc0KKncunrLjSlmP84K+z5bz0RijIbUCc6ChacAVrCVYJlpG9
	 t5IPHp7Mf9Vb6w4RA6UmtUvd23YK1ewGhBb7j/8ThMEVaAd5Gtk+2ZHGFHgskIVYmiSMc
	 xbPRVd9tshKYHUY8IfeBAslb4HyfXXZ4sj2QloviuEZLiPdhK3OseeF9PXikm9bayxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=exCYH4LlfAWKp9MrmNeHr0TOshlDuPA6fb+BTAaKdXU=;
	b=bqnTC0STJfD7aIFb1eB8K0Whryn3NBG8+tuRNUvbewP0N4If0I8f+g4n9OfiRv9wZLqG
	 /o8s2SdB5Y0wC/Y2EF76rtN/v4Jo3L82Ldb0OK5MCs1DRHOr//EYqGWLfGQJyEZmPDkPF
	 +VB/S9ufie3f6bTXp1BlwoQaV87pKJeLX1WGwE83zGIyhwK2v9aPoQI1Oup1SM8/21qi/
	 h4Fqq8iIN0QuupXjjufR7QiF9S+6As9F+E5gqmK0iOqxoQHyGbNz3MP29RnwWye+jS19g
	 a0wC3kq18wsUDGPmWR/2WoiSG6w68Fcd3H73v7tvteL9sf+Ri8W60yeLH00WEvPfTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKNj2VMv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69352606A324
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 08:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKNj2VMv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2254A1F00936;
	Mon,  7 Dec 2026 08:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632964;
	bh=exCYH4LlfAWKp9MrmNeHr0TOshlDuPA6fb+BTAaKdXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VKNj2VMvO5eYaJhv0gIIfMuGdSHQg3BTSJnnu8fy+shvF5aKyEXXRFQ1CMeGybwLz
	 Zl6kSt83fTH1ADlULIh8/m1bFO9UCc5P/GKHlZRtpNm8Erbo+FDS7gbjiawx9s49oO
	 nIUw6XVMOJHdRVWHntQVM6rVuw7Bkm5EoWlg+AkSZB01yLURDi+SfgCw4Z4exU5YAI
	 V1G5kTh57Hyvdzr/cKLBD51GkYzN4nuWMAimoAh8bRpdEp1s2PhE6c9/1V4d7sTfrN
	 zNZO/HAK7YLvFfjp7EDKqBYe9JC4InGKsj1fd5xWOlZYOrZVtCp8wVxsMJQpQBgObE
	 BXUQ2VSCm5dJQ==
Message-ID: <sashiko-outbox-253605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207082345.513-1-luob87709@gmail.com>
References: <20261207082345.513-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:42:43 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: f_uac1_legacy: unlocked audio->copy_buf races with
  ep disable
- [Medium] usb: gadget: f_uac1_legacy: OUT request leaks in
  f_audio_out_ep_complete()
--

commit f9077d16949563439f6b383b601d6ab30648525e
Author: Bin Luo <luob87709@gmail.com>

usb: gadget: f_uac1_legacy: fix playback_work and endpoint teardown races

This commit disables the OUT endpoint on alt-setting changes, disable, and
unbind, frees OUT requests on non-zero completion status, protects
audio->copy_buf detachment with audio->lock, and cancels playback_work while
draining queued buffers during teardown.

> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/ga=
dget/function/f_uac1_legacy.c
> index 9a9e10bf4d7c8..6241fd6bb2b92 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c

[ ... ]

>  static int f_audio_out_ep_complete(struct usb_ep *ep, struct usb_request=
 *req)
>  {
>  	struct f_audio *audio =3D req->context;
>  	struct usb_composite_dev *cdev =3D audio->card.func.config->cdev;
>  	struct f_audio_buf *copy_buf =3D audio->copy_buf;
>  	struct f_uac1_legacy_opts *opts;
> +	unsigned long flags;
>  	int audio_buf_size;
>  	int err;
> =20
> @@ -336,9 +358,10 @@ static int f_audio_out_ep_complete(struct usb_ep *ep=
, struct usb_request *req)
> =20
>  	/* Copy buffer is full, add it to the play_queue */
>  	if (audio_buf_size - copy_buf->actual < req->actual) {
> -		spin_lock_irq(&audio->lock);
> +		spin_lock_irqsave(&audio->lock, flags);
>  		list_add_tail(&copy_buf->list, &audio->play_queue);
> -		spin_unlock_irq(&audio->lock);
> +		audio->copy_buf =3D NULL;
> +		spin_unlock_irqrestore(&audio->lock, flags);
>  		schedule_work(&audio->playback_work);
>  		copy_buf =3D f_audio_buffer_alloc(audio_buf_size);
>  		if (IS_ERR(copy_buf))

[Severity: High]
Can an already-running f_audio_out_ep_complete() still race with
f_audio_set_alt() or f_audio_free_playback_buffers() on audio->copy_buf?

usb_ep_disable() does not wait for completion callbacks that have already
started running on another CPU, and UDC drivers such as usbip-vudc drop
their lock around usb_gadget_giveback_request().  f_audio_out_ep_complete()
reads audio->copy_buf, copies into it, and writes it back outside
audio->lock:

CPU0                                 CPU1
f_audio_out_ep_complete()
  copy_buf =3D audio->copy_buf; // B1
                                     f_audio_set_alt(alt =3D 0)
                                       usb_ep_disable(out_ep)
                                       spin_lock_irqsave(&audio->lock)
                                       audio->copy_buf =3D NULL
                                       list_add_tail(&B1->list, ...)
                                       spin_unlock_irqrestore(...)
                                       schedule_work(&audio->playback_work)
                                     f_audio_playback_work()
                                       f_audio_buffer_free(B1)
  memcpy(B1->buf + ..., ...)  <-- use-after-free
  audio->copy_buf =3D B1;       <-- dangling pointer, later double free

If CPU0 instead takes the buffer-full branch, it queues B1 onto
audio->play_queue a second time without rechecking audio->copy_buf,
corrupting the list, and on UDCs with gadget->irq =3D=3D 0 it can also
re-schedule audio->playback_work after cancel_work_sync().

In f_audio_set_alt() for alt =3D=3D 1, the new if (!audio->copy_buf) check =
and
f_audio_buffer_alloc() assignment also run without audio->lock, so a
concurrent completion can overwrite the newly allocated buffer or observe
the transient ERR_PTR(-ENOMEM) before it is cleared to NULL.

> @@ -404,6 +427,10 @@ static void f_audio_complete(struct usb_ep *ep, stru=
ct usb_request *req)
>  		}
>  		break;
>  	default:
> +		if (ep =3D=3D out_ep) {
> +			kfree(req->buf);
> +			usb_ep_free_request(ep, req);
> +		}
>  		break;
>  	}
>  }

[Severity: Medium]
Does f_audio_complete() still leak OUT requests and req->buf when a
status-0 completion fails inside f_audio_out_ep_complete()?

f_audio_complete() ignores the return value of f_audio_out_ep_complete(),
which fails to re-queue or free req on three paths: !copy_buf,
f_audio_buffer_alloc() returning ERR_PTR, and usb_ep_queue() returning an
error such as -ESHUTDOWN after a concurrent usb_ep_disable().

Because audio->copy_buf is now cleared to NULL before reallocating or on
alt =3D=3D 0, the !copy_buf path is also newly reachable, and struct f_audio
tracks no list of OUT requests to reclaim them later.  Freeing req->buf
and req whenever f_audio_out_ep_complete() does not re-queue req would
plug these leaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207082345.513-=
1-luob87709@gmail.com?part=3D1
