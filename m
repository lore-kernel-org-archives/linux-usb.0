Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413143;
	b=dz4Sq5TT03QloK6d4q9ktIGTxxU+MKhsZIOspdioKYzCzzCfDaDgaT/rmJJW07vU7P8/
	 v5tOZ/wUk7OPoXZDW2+AtbiOWeBTOMMX4O/zBYaYTvlnVc2PAP1DIcK1BZo0UFxYzpSaL
	 boqWguaYA7O8qf8bb3dJh4JGl4gtOUvfoCHb8dvtKRqluxqGkZYZIF0S3NlcQrPIx62ij
	 /xi+/GiSo91onC4GWiyumDtU4xbhMUUo9VrNLzvbkFo8vcdUgH20Bwf3bl/07F8WW0OKD
	 cwUqquEoN2GjaH8cljW4O+gRwWROi/eSgZdUFC6UlFclTwDmPWvKKuhgCc1p1i/FL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D8iTikEExoISiaNgAnnMB86OI2JHVPxhJLoqDnjE4Tc=;
	b=V1RgrmeFQzT9BrT7xH0Vx/3jAl/OAc8QW2dy8l1+BLuBUGOcs335uxFyiye4ASyq6Bct
	 bVsIZiQpE4JgjR1XHkvLn/XY3DkApqNMbsu3hfzL+2YScCyyJYBC3393fqRXb7hIcJNOR
	 fnrMvRSDb0dl2QFzU6S2Mx6ZUKb8r2M3YcOHJtXHLAkjUiOL8AoYGoxAhlQ2K4xPBvgB2
	 Fc+88SLcUR4DgdQvvz7vbyfsGbyiFDY5SaNTKW9uCTYxj8JjBlKVl5/JI1JLO2sW0bQyn
	 dYVmhNUnBzFK/gEjGtCD0kH5CEM8HR8qgHBdIVp2iKqRMfIgo6vVwUmTko7kFkpOrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfwGQQgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13F2606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfwGQQgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3D41F000D9;
	Sun, 27 Dec 2026 23:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798413143;
	bh=D8iTikEExoISiaNgAnnMB86OI2JHVPxhJLoqDnjE4Tc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kfwGQQgklDkCqs40zW3LGiE9CqiMUosIGbEbjVLYdtKKHmlIepj16fvkUeIPCodrJ
	 RZpBPCP/lM7UKYaDkFEBYE8tK9JthweTIBZY2kALDb4LDCIMiwMVA6gEK+ZtlMGCF4
	 ugQNTpJicVtvpVaedB82mNYFOb7bO/1BqIoeBR5uPqUViWh+P/V3UcEYMZSCvweRqn
	 V5A+oEcNpzVvMQ0IhZz0Kz46smTQ4E1tdEQmI9dvs2UZ9vAJgv9MxB8aJJ43rHhq5T
	 05LuvUMxtigmjJLReBzAQsifI9tXhBT7h7v+OQXx6tjoDkp2glIFbNCCCf01yCH4st
	 ewkWSg8NvqdIw==
Message-ID: <sashiko-outbox-289860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] usb: gadget: f_printer: clear the receive
 request that unbind frees
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <179841219813.1023.2540624832321129463@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
 <179841219813.1023.2540624832321129463@gmail.com>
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
Date: Sun, 27 Dec 2026 23:12:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: f_printer: dev->unbinding is never cleared on
  rebind
- [High] usb: gadget: f_printer: lock_printer_io held across wait
  deadlocks read/write
- [High] usb: gadget: f_printer: mutex_lock(lock_reset) called in atomic
  gadget paths
- [Medium] usb: gadget: f_printer: kbuf leaked on dev->interface < 0 in
  printer_read()
- [Medium] usb: gadget: f_printer: concurrent printer_read() overwrites
  current_rx_req
--

commit 5dd787ddd7a157295fdc8121d44c4e3b4758a822
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: clear the receive request that unbind frees

This commit clears dev->current_rx_req, dev->current_rx_bytes, and
dev->current_rx_buf under dev->lock in printer_func_unbind() before
freeing the request.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 607b821402d64..7c0b134ff64a9 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -1728,6 +1728,10 @@ static void printer_func_unbind(struct usb_configu=
ration *c,
>  	list_splice_init(&dev->rx_reqs, &rx_reqs);
>  	list_splice_init(&dev->rx_buffers, &rx_reqs);
>  	list_splice_init(&dev->rx_copy, &rx_reqs);
> +	cur =3D dev->current_rx_req;
> +	dev->current_rx_req =3D NULL;
> +	dev->current_rx_bytes =3D 0;
> +	dev->current_rx_buf =3D NULL;
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: High]
Does configfs rebind remain permanently broken because dev->unbinding is
never cleared?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" sets dev->unbinding =3D true in printer_func_unbind(), but
printer_func_bind() never resets it.  Because purge_configs_funcs() keeps
the same struct printer_dev for the next configfs_composite_bind(), every
post-rebind set_interface(), printer_open(), printer_read(), and
printer_write() fails with -ENODEV.

Tracking a bind generation counter instead of only clearing
dev->unbinding avoids a use-after-free if a pre-unbind printer_read()
stalled in copy_to_user() resumes after rebind and calls
list_del_init(&current_rx_req->list) on the freed request.

[Severity: Medium]
In printer_read(), does the dev->interface < 0 path added by commit
"usb: gadget: f_printer: return the read request to the free list on
disable" leak kbuf?

drivers/usb/gadget/function/f_printer.c:printer_read() {
    ...
		if (dev->interface < 0) {
			list_add(&current_rx_req->list, &dev->rx_reqs);
			spin_unlock_irqrestore(&dev->lock, flags);
			mutex_unlock(&dev->lock_printer_io);
			return -ENODEV;
		}
    ...
}

When the interface is disabled during copy_to_user() without unbinding,
this branch returns -ENODEV without freeing kbuf, leaking USB_BUFSIZE
bytes on each occurrence.

[Severity: Medium]
Can concurrent read() calls sharing the same /dev/g_printerN fd overwrite
dev->current_rx_req and leak a usb_request?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" began releasing dev->lock_printer_io across copy_to_user() in
printer_read(), allowing a second reader to run while the first is
copying:

CPU0                                CPU1
printer_read()
  list_add(&req1->list, &rx_copy)
  mutex_unlock(&lock_printer_io)
  copy_to_user(...)
                                    printer_read()
                                      mutex_lock(&lock_printer_io)
                                      ... (partial read of req2)
                                      dev->current_rx_req =3D req2
                                      mutex_unlock(&lock_printer_io)
  mutex_lock(&lock_printer_io)
  ...
  dev->current_rx_req =3D NULL  <-- orphans req2

On loop exit or !copied, CPU0 unconditionally assigns dev->current_rx_req
without checking whether it is already non-NULL.  req2 and its unread
data are lost from every list, leaking the request and its buffer even
across printer_func_unbind() and stalling RX once all q_len requests are
orphaned.

[Severity: High]
Can holding dev->lock_printer_io across wait_event_interruptible() in
printer_read() and printer_write() deadlock a concurrent printer_read()
returning from copy_to_user()?

CPU0                                CPU1
printer_read()
  mutex_unlock(&lock_printer_io)
  copy_to_user(...)
                                    printer_read() / printer_write()
                                      mutex_lock(&lock_printer_io)
                                      wait_event_interruptible(...)
  mutex_lock(&lock_printer_io)  <-- blocks while CPU1 sleeps

When CPU0 finishes copy_to_user(), it blocks uninterruptibly on
dev->lock_printer_io while CPU1 sleeps holding it, so CPU0 cannot return
its request to dev->rx_reqs, restore leftover bytes, or wake
dev->rx_wait.

In addition, the wait_event_interruptible() condition on dev->rx_wait in
printer_read() does not check dev->current_rx_bytes, so the wakeups after
restoring dev->current_rx_req cannot wake a sleeping reader.

[Severity: High]
Are printer_reset_interface(), set_interface(), and printer_soft_reset()
acquiring the sleeping mutex dev->lock_reset from atomic gadget paths?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" added mutex_lock(&dev->lock_reset) in all three functions, which
are invoked under spinlocks and IRQs-disabled or hardirq context:

  configfs_composite_setup() -> composite_setup() ->
    printer_func_set_alt() -> set_interface()
  configfs_composite_disconnect() -> __composite_disconnect() ->
    printer_func_disable() -> printer_reset_interface()
  configfs_composite_setup() -> printer_func_setup() ->
    printer_soft_reset()

Because configfs_composite_setup() and configfs_composite_disconnect()
hold gi->spinlock and composite.c holds cdev->lock, every host
reconfiguration, soft reset, or disconnect sleeps in atomic context and
deadlocks the CPU if printer_func_unbind() holds dev->lock_reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179841219812.1023.1=
0450969136779101254@gmail.com?part=3D3
