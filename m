Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087676;
	b=c6mE5FKluNXMteKYKXeX3ICN8TLnLz1G0o4BsA/95QG54qZz/cmEQQImSyJ8QkcD0NO7
	 dTEvRUPYjtJvzkbFNY2wFrE/QaUFf/0SpWjrTKpT490Ogt1mzzMnBgzHRWis20l3rj2rR
	 rML0vMtFzaOtKnDggGYZpY4L1Xeiir3R4ds+YUJP1R7b/cRL3l5RULYuJWJe6uol09I65
	 P0AkdqLtmWcny8MzjvOvj9O9Xr7QopyiY1bjKcHRVGzjOk1QUtqsral7H2l/pKHpKTHNG
	 0wPlcjZ8Qkw9H3poGndI1w7JlVFeIdGxhnaCzPMJ0oPZp0uoIdjhciaJ8P0DDr1UuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HFHa3OX4J13+mkODIByppZgUG7NR8eGt91QUai/Ao4Y=;
	b=pOi/UPp1DykigOANfdY2WStTfJ39jsjFX9Gu6wWULRBnpwE59M1iy/l6Qnk+Xy3bo7OY
	 YNR47aXyDXIgaaF7S1zkVw1P24KINkrJ3bEIJOze2hwomJ65FMloKLGtkc1hxKFOv9Eee
	 GaHMfRnpu+Qn5C77QzFuMI4/Vw5vT3NJ2NRHFb0MvfsVzvrCWqTlmqRVPNGpICx2yjbH7
	 VgqpW6EQEycCSPg2awlCt1UsdW4bNXefzO2FtzbTzP11MWSIejXblwCS2njpmySQygOG+
	 BJ/wv7Iuq7AkTCTqs9CVcO8tOuqQFcp6fC10DG4IplWwl2MpYTiynevEFzNRa8JSg3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2eRiW03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ACF606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2eRiW03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D961F00936;
	Sat, 12 Dec 2026 15:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087675;
	bh=HFHa3OX4J13+mkODIByppZgUG7NR8eGt91QUai/Ao4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n2eRiW03hjxaEIWvCLvp36MAuLSnLg25l1jK61Eb1m3JBmhNY769jpdUiTOowf1RP
	 jC93PupHvkdnOjLkPfRUVdYwEWsr1PHFtMc+B13HteqB+3grGrIn+lx3wWLjDBmhPZ
	 XtjSKExHbZN8oQg5t4qdBY8IYI4g9HPOykmBNOCLleAvZYBZdO2zf6ysTHg43OAhqq
	 bRIHJkwZCialJUuQsJmHM/g2xac332/rt9LLG7CvipEzNkvHsL5Zi9otByc4XOI7cB
	 dNGUL0UlSAJ51dChsdT6gUYgmS24uuZ2LMaM22Dhm7BeQ3n3wjUqg2d2QBdRr+opek
	 wpy2A/mSrDw+Q==
Message-ID: <sashiko-outbox-265692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/6] usb: gadget: gadgetfs: fix ep0 setup_abort
 tracking and reporting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-3-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-3-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:01:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: gadgetfs: ep0_poll() sticky bare EPOLLHUP breaks
  poll() UAPI
--

commit 85f1dcd1eaf16123b122ef9caa56c556c713a129
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: fix ep0 setup_abort tracking and reporting

This commit updates gadgetfs ep0 setup_abort handling so ep0_poll()
reports EPOLLHUP without clearing dev->setup_abort, ep0_read() and
ep0_write() consume setup_abort via ep0_check_abort(), and
gadgetfs_setup() and gadgetfs_disconnect() record setup_abort before
changing dev->state or returning early.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index 024bae89fa708..daeb3bb7b0fc4 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1418,9 +1443,8 @@ ep0_poll (struct file *fd, poll_table *wait)
> =20
>  	spin_lock_irq(&dev->lock);
> =20
> -	/* report fd mode change before acting on it */
> +	/* report fd mode change without consuming it before read/write */
>  	if (dev->setup_abort) {
> -		dev->setup_abort =3D 0;
>  		mask =3D EPOLLHUP;
>  		goto out;
>  	}

[Severity: High]
Can leaving dev->setup_abort set while returning bare EPOLLHUP cause
poll() and epoll() loops to busy-spin forever?

After a disconnect or superseded SETUP in STATE_DEV_SETUP, only
ep0_read() or ep0_write() clears dev->setup_abort.  Because do_pollfd()
always delivers EPOLLHUP and goto out suppresses EPOLLIN and EPOLLOUT, a
loop dispatching on POLLIN/POLLOUT wakes, calls neither, and spins.

This also regresses drivers relying on the one-shot POLLHUP behavior
since e22fc27c87b4 ("USB: add poll to gadgetfs's endpoint zero") that
return to poll() without a dummy read() or write().

Separately, a select() caller waiting on writefds during a control-IN
transfer blocks indefinitely, since POLLOUT_SET in fs/select.c excludes
EPOLLHUP and sticky dev->setup_abort masks EPOLLOUT.

Returning EPOLLIN | EPOLLOUT when dev->setup_abort is set (as
ffs_ep0_poll() does for FFS_SETUP_CANCELLED) would avoid side effects in
.poll() while waking poll(), epoll(), and select() callers to consume
-EIDRM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com?part=3D3
