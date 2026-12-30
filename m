Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647993;
	b=5S+Z4yzsCwhJ01r1WB7wtLl2Rl2Ncwv5rLcgSbcBltN14HDuCjcl45GFcphV7bDLVG2W
	 TsuipiLi4ptW8JSVkCSs+6XwGGRoLTTOSp5CIPWdUVo9mZxK0oW8OHylNopqfMy/1EFLM
	 YlP0NF9Bqt0Y2uYvn3eDFfsBqRyB61WuXot7XWyYetPRrUzINDpXthWIlN7kjZhpgRN4G
	 NccGeG3RRxgf04aOrbz095fyeU9CMMT8Ebu5/3DcpWufz0E2vI2PtfWjOjCbyU9/aGT1j
	 uqjuKaJ76sei2YrLgd3Wfyab9OOARSnErtByd+5mnFmq0STeRmvXH6pYsrjw2pG+3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jI/Dp1JV/FU6xDUQ/Kf6mgws8NUr2l5tMMpj+Icm93U=;
	b=HdTZJTFSgoWMt7m1XN1AVwNBwsw3iofuAEBBIey3ygdi2Us+xIYs9LmwLg9uFGIkwxOT
	 ckAztc7y24LxETZXIrbKlY8uHkU6w/UZcqfh1P9xizu3fu05BNuKUUJZXwRtQ1umcl8Zx
	 UaCbWPYv3mFJbPUR/lOpuVlIJTQepjnTB5DT+MvoMsOmfbe1RQ8McuLmF5PMD8Ggjg2IN
	 2iqo5l6waQRFghJfHwa8Qy+ikZtQfMpl4uLCaAJwBpsBOiB+dWwTYj3OTcOh+4fiF14Pk
	 PwkNljy2Y2QCQQKShuthUfNqGa/XWe9RYWy19MYA26De6aSXUTjg/QC0RU9oU98uztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BW/YwcXC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC710606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW/YwcXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5284E1F000DE;
	Wed, 30 Dec 2026 16:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647993;
	bh=jI/Dp1JV/FU6xDUQ/Kf6mgws8NUr2l5tMMpj+Icm93U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BW/YwcXCjhxmYY9YnQ4cdo+zfV6srFEio3mG/0y1FIFlm5Q7BKuNAr057qjUkWBuN
	 +/ucxAOcpgaezwc904q8xH3mU3Sk62FO0+O5d6iJ+2BC+jfrP6P99MpB2FUkH/5xUw
	 kX4aWZSKC/lH0VzPgavbRQ6RpecLXe0nLtgivCYgziAoyoJnDh9rShIJCGIXcXUxJy
	 4GH1Ejd36A+vv1vg6OI53I5uiqhMwB7Ra6fSjVuhkmtUs7ChibeVWWRlkOqtOAr+K5
	 iAjDKTcifGzkT2mWHmceJT8/Zp2JYAISecwjNs7hnpnk0QUhtjcDhSJ+TIRjw29bG6
	 baswCvXPLa77A==
Message-ID: <sashiko-outbox-293065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] usb: gadget: uvc: drop req_lock around
 usb_ep_queue()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230161227.2525169-5-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
 <20261230161227.2525169-5-sashal@kernel.org>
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
Date: Wed, 30 Dec 2026 16:26:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: uvc: UAF in trace_usb_ep_queue() without UDC
  core fix
- [Medium] usb: gadget: uvc: redundant req_lock cycle in
  uvcg_video_usb_req_queue()
--

commit 896e14f567eea382ed9ef62e77c7a6363cb2d39a
Author: Sasha Levin <sashal@kernel.org>

usb: gadget: uvc: drop req_lock around usb_ep_queue()

This commit drops video->req_lock around uvcg_video_ep_queue() in
uvcg_video_usb_req_queue() to avoid a recursive lock deadlock when a UDC
completes a request synchronously inside usb_ep_queue(), and moves the
queued request accounting and tracing before the usb_ep_queue() call.

> diff --git a/drivers/usb/gadget/function/uvc_video.c b/drivers/usb/gadget=
/function/uvc_video.c
> index 4c74b2f841af1..6379a0df343c1 100644
> --- a/drivers/usb/gadget/function/uvc_video.c
> +++ b/drivers/usb/gadget/function/uvc_video.c

[ ... ]

> @@ -320,7 +325,16 @@ static int uvcg_video_usb_req_queue(struct uvc_video=
 *video,
>  			req->no_interrupt =3D 1;
>  		}
>  		video->req_int_count++;
> -		return uvcg_video_ep_queue(video, req);
> +
> +		/*
> +		 * Some UDCs give a request back from within usb_ep_queue(),
> +		 * and uvc_video_complete() takes req_lock.
> +		 */
> +		spin_unlock(&video->req_lock);
> +		ret =3D uvcg_video_ep_queue(video, req);

[Severity: Medium]
Does dropping video->req_lock here expose a use-after-free in
trace_usb_ep_queue() without the UDC core fix?

In this tree, usb_ep_queue() in drivers/usb/gadget/udc/core.c still calls
trace_usb_ep_queue(ep, req, ret) after ep->ops->queue() returns, which
dereferences req fields in udc_log_req.  The prerequisite commit "usb:
gadget: udc: fix use-after-free in the usb_ep_queue() trace event" noted
in the commit message is not present yet.

CPU0                                CPU1
uvcg_video_usb_req_queue()
  spin_unlock(&video->req_lock)
  usb_ep_queue()
    ep->ops->queue()
                                    uvcg_video_disable()
                                      spin_lock_irqsave(&video->req_lock)
                                      video->is_enabled =3D false
                                      spin_unlock_irqrestore(...)
      uvc_video_complete()
        if (!video->is_enabled)
          uvc_video_free_request()
    trace_usb_ep_queue(ep, req, ret)  <-- use-after-free

With the udc:usb_ep_queue tracepoint enabled, this reads freed slab memory
when stream teardown races with request completion.  Should the UDC core
fix be applied before this patch?

> +		spin_lock(&video->req_lock);
> +
> +		return ret;

[Severity: Medium]
Is re-acquiring video->req_lock here avoidable on the streaming hot path?

uvcg_video_pump() immediately calls spin_unlock_irqrestore(&video->req_lock,
flags) after uvcg_video_usb_req_queue() returns, and uvcg_video_hw_submit()
does the same on the normal ret =3D=3D 0 path.  That adds an empty lock cyc=
le
on every queued request, contending with uvc_video_complete() IRQs, while
spin_unlock() leaves local IRQs disabled across usb_ep_queue().

Dropping video->req_lock with spin_unlock_irqrestore() before calling
uvcg_video_ep_queue() and re-acquiring it only on the ret < 0 error path
in uvcg_video_hw_submit() would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230161227.2525=
169-1-sashal@kernel.org?part=3D4
