Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620412;
	b=PhAuUVjA3x2ehfTLgQUmt3toGyqPtSnHw9lYY2FRXDqK0OSwG+ottSNgZM0324p9tjyh
	 zZd8vb8GAEApDvYkMMXe64HJk23F5FxenS7/90LtsTy4rsiyjmYj9aaMuVn5nQNdUbpc+
	 nUhbHiKXXCoHoINOtdvTB5/yWZYoW7L56bO/4vs/81aR2Zjo7WxN3sLASK/vhGT1Fo3gx
	 uG59/W/zkfy+CrSs9DfxWHLeoD3QIavtUUfoDk0FnUvdLi6RARwKkMf7iaOK9/5z7eRiT
	 N7GBJBpQnH5EqJ+BSldKg6ZElpthQWKMA9PrnVMhmx1mv7KdAlBeMNKblyQlfgNssHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9sWB58tg+8KkM4lNq2Lx7O5IDVJTMQiIhdm80Fm/xf4=;
	b=SkDXYOPwwdj1PNf1NoBFyjyxwdSKslO3/s1HIlllQGE7bzKGSmy5OHAD4oBap7uSxo+1
	 LWmNXjkwLJfmpH8q0xpKo9S4waluZm/MyhZqrW7YWtsD3vRv1qmahPG6gkwYXckVKj+eA
	 OHHMI9ea5DJsfR5QT62+PaQKOky0MvFzU775zTSrMd1iFh/0G2ueBPcbXvVeL94MjrJjF
	 qDyf5fjG0voa+390WtJK/V40YMngBqun9WxXKRP+cCI7osKovin+DREsaPOBjnk9KthaH
	 93wOzZoDNeUCr4RtpF8FeYxgPX/fBsX5EouV68rF1jk496kCAPfNDEDfIPMzczsIHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHNcHrk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A1C606A696
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHNcHrk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937E61F000D9;
	Wed, 30 Dec 2026 08:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620411;
	bh=9sWB58tg+8KkM4lNq2Lx7O5IDVJTMQiIhdm80Fm/xf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHNcHrk4076rUestGn/zWOWemq9j3NBFkkAIEQzTngolFCfbYmfYf8medFUwwdxdC
	 HAgPagpEzPj9sFyE6qsHejGr66GpJI1w63Dnj8dDuxYMI3x18tM+AcM45TaqEeNpT1
	 CShxUVzHVSb/zsww9VhNtgVeX00L6ZZxA/c5zAZF3xoLlhf32u3GophffSF0CuFiVA
	 s0St75dVjTEEfBFB8OOH5C1Mf2GXdwY3ZpfWy7nP6NmZ67n9l6keIxXmn/DSbaO7Bq
	 +3kL+X3nG9spEqYdvqUFOZ0PFthhcE/voAwm1uuPp6AYlxhSy80K1f18MTtOsUZ94d
	 s1pBHrwQQ/oaQ==
Message-ID: <sashiko-outbox-292512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with
 blocking reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziyu Zhang" <ziyuzhang201@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230083558.85512-1-ziyuzhang201@gmail.com>
References: <20261230083558.85512-1-ziyuzhang201@gmail.com>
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
Date: Wed, 30 Dec 2026 08:46:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: legousbtower: disconnect deadlock via minor_rwsem in
  tower_disconnect()
--

commit df9691f9a5ec56563ee431a954979b8cb5458bc3
Author: Ziyu Zhang <ziyuzhang201@gmail.com>

USB: legousbtower: Fix disconnect deadlock with blocking reads

This patch converts dev->disconnected to a bool, sets it and wakes read/wri=
te
waiters before taking dev->lock in tower_disconnect(), and checks it with
READ_ONCE() across the file operations.

> diff --git a/drivers/usb/misc/legousbtower.c b/drivers/usb/misc/legousbto=
wer.c
> index b849bd0e96642..50d189e026b8d 100644
> --- a/drivers/usb/misc/legousbtower.c
> +++ b/drivers/usb/misc/legousbtower.c

[ ... ]

> @@ -851,20 +865,18 @@ static void tower_disconnect(struct usb_interface *=
interface)
>  	/* give back our minor and prevent further open() */
>  	usb_deregister_dev(interface, &tower_class);
> =20
> +	WRITE_ONCE(dev->disconnected, true);
> +
>  	/* stop I/O */
>  	usb_poison_urb(dev->interrupt_in_urb);
>  	usb_poison_urb(dev->interrupt_out_urb);
> =20
> -	mutex_lock(&dev->lock);
> -
> -	dev->disconnected =3D 1;
> -
> -	if (dev->open_count) {
> -		/* wake up pollers */
> -		wake_up_interruptible_all(&dev->read_wait);
> -		wake_up_interruptible_all(&dev->write_wait);
> -	}
> +	/* wake up waiters and pollers */
> +	wake_up_interruptible_all(&dev->read_wait);
> +	wake_up_interruptible_all(&dev->write_wait);
> =20
> +	/* Wait for ongoing file operations to finish. */
> +	mutex_lock(&dev->lock);
>  	mutex_unlock(&dev->lock);
> =20
>  	kref_put(&dev->kref, tower_delete);

[Severity: High]
Can calling usb_deregister_dev() before setting dev->disconnected still
deadlock tower_disconnect() via minor_rwsem?

usb_open() holds minor_rwsem across tower_open(), which takes dev->lock
before checking dev->open_count.  If open() runs while a blocking
tower_read() holds dev->lock with read_timeout =3D=3D 0, usb_deregister_dev=
()
blocks on down_write(&minor_rwsem) before dev->disconnected is set:

CPU0                      CPU1                     CPU2
tower_read()
 mutex_lock(&dev->lock)
 wait_event...(read_wait)
                          usb_open()
                           down_read(&minor_rwsem)
                           tower_open()
                            mutex_lock(&dev->lock)
                            <-- waits for CPU0
                                                   tower_disconnect()
                                                    usb_deregister_dev()
                                                     down_write(&minor_rwse=
m)
                                                     <-- waits for CPU1

With the endpoints already disabled by usb_unbind_interface(), no further
interrupt-in URBs complete, so CPU0 waits indefinitely for CPU2 to set
dev->disconnected.  Stalling minor_rwsem blocks all USB_MAJOR character
device opens and registrations system-wide until CPU0 or CPU1 is signalled.

Setting dev->disconnected, poisoning the URBs, and waking waiters before
usb_deregister_dev(), and checking READ_ONCE(dev->disconnected) in
tower_open() after acquiring dev->lock, would close this cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230083558.8551=
2-1-ziyuzhang201@gmail.com?part=3D1
