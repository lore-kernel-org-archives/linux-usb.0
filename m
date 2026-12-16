Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387779;
	b=iNvaficYlX+TPWlfL3ehRmpfstX+5l0ME8XEhp5mEJITH+qCrFX4lNu2U2In9zrBWRL8
	 OnsdKtCPwWYdfds7nz1h34nMAyXwZMFTzC/brGO11UrgD+8qEqyg3K01CQpQAtRZCTgaI
	 X2ddLyA6CF4jrj0Tq6aArJLPrjaaIHV4jAb5S1JkJlUpFQ3bPsClJniotZsW2pQCmKiby
	 Ti/d276MnFRvTo3rC2pS8BlSYEMNlm6o2PuplFjzL/Wo00KdFED7/Ct20rQuMlVg6mbVI
	 /Nz5bQ1n82uhK3LAntP0525ZYA/ux0twathQn0cmsEgEeh2noYG/WOz3SWkRoz/3Rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CilhXbMHrav9MR0z3QmlQo6dEghF5bnkldn+VQbOU8A=;
	b=ByNZmCzotK1z3z0/zJDyiEhr42GENSQgebqvK2sdF/EVbGorWdQIh4ByePPRtXhGaebn
	 HiKSpx3bLB/5fhpRA1xLQpIjbPjMOOwmyLzwY5zOR6wHJGfoknxej8dBrFv2hzWUjWPaa
	 wLBrPCG0MG2C2hDbJJPiUF2L63/Jt4JkkB53DLdvphYL1KdDvpv7fyjDdkV83+zePhtv8
	 2l+cTpsyx65KLwEzhZn9hjCRjlIjchKiMbbnQjNrbTmlZ2axZQ8XLw8qEfOZItF9KxdMF
	 cvliqYpee/6gxCJJ7lz4JYUsthFR9/pPIVCV9eqsrB87GpxWr02+fZ87KD17aywuNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRntJeko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634A4606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRntJeko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBF41F00936;
	Wed, 16 Dec 2026 02:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387779;
	bh=CilhXbMHrav9MR0z3QmlQo6dEghF5bnkldn+VQbOU8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LRntJekohyrHYDCexTq6SndQ9lg03nkMBPVdWdcjIJsycvJhX5hIwKucsEFqbwToj
	 4/guNpKm6kOM9jjAQlNh6inVT6IAAmNgYXIXxbcFvwzhQLOxQgsYp64VMbVbpGN71n
	 1biWab0V+UAppFhfOy0uBxGZN0/nVxp4zSTeP+xGs+cN04NENIB6h3jZHJxhXZiIfQ
	 BdLI0yNyRnekVjbWGBn0H8+7O3fIpwtOYotgh2/gAMJFXJWf9vTReu3VlVOxYLzSFg
	 dJVIuYjKj8pwkgk03wqqMh3hCgOiw3KOUTDEYAgld3Vz8b8MM3ZwPBD6IECW9/G5XO
	 0wu1nQTtZP2UQ==
Message-ID: <sashiko-outbox-271861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: handle scatterlist allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261216021015.72213-1-tkdkei@outlook.jp>
References: <20261216021015.72213-1-tkdkei@outlook.jp>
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
Date: Wed, 16 Dec 2026 02:22:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: uvc: uvcg_video_enable() dequeues buffers on
  alloc error
--

commit d4c533166834c41b70dc9ac105fb234e0aac92f3
Author: Keisuke Tsukuda <tkdkei@outlook.jp>

usb: gadget: uvc: handle scatterlist allocation failure

This commit allocates scatterlist tables only for the isochronous SG
encoder, propagates sg_alloc_table() failures from
uvc_video_alloc_requests(), and unwinds queue state and is_enabled on
errors in uvcg_video_enable().

Link: https://lore.kernel.org/r/sashiko-outbox-167587@kernel.org

> diff --git a/drivers/usb/gadget/function/uvc_video.c b/drivers/usb/gadget=
/function/uvc_video.c
> index b0572111c2588..c816a31e6b6e2 100644
> --- a/drivers/usb/gadget/function/uvc_video.c
> +++ b/drivers/usb/gadget/function/uvc_video.c

[ ... ]

> @@ -798,11 +806,17 @@ int uvcg_video_enable(struct uvc_video *video)
>  	 */
>  	video->is_enabled =3D true;
> =20
> -	if ((ret =3D uvcg_queue_enable(&video->queue, 1)) < 0)
> +	ret =3D uvcg_queue_enable(&video->queue, 1);
> +	if (ret < 0) {
> +		video->is_enabled =3D false;
>  		return ret;
> +	}
> =20
> -	if ((ret =3D uvc_video_alloc_requests(video)) < 0)
> +	ret =3D uvc_video_alloc_requests(video);
> +	if (ret < 0) {
> +		uvcg_video_disable(video);
>  		return ret;
> +	}

[Severity: Medium]
Does calling uvcg_video_disable() here dequeue buffers that userspace
already queued before VIDIOC_STREAMON?

uvcg_video_disable() calls uvcg_queue_cancel() and then
uvcg_queue_enable(&video->queue, 0) -> vb2_streamoff() ->
__vb2_queue_cancel(), which moves all queued buffers back to
VB2_BUF_STATE_DEQUEUED.

The V4L2 VIDIOC_STREAMON contract in
Documentation/userspace-api/media/v4l/vidioc-streamon.rst requires
already-queued buffers to remain queued on failure, so an application
retrying after -ENOMEM without re-queuing will stall on VIDIOC_DQBUF.

Allocating requests with uvc_video_alloc_requests() before calling
uvcg_queue_enable(&video->queue, 1) and freeing them if enabling the queue
fails would avoid tearing down the vb2 queue on allocation failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216021015.7221=
3-1-tkdkei@outlook.jp?part=3D1
