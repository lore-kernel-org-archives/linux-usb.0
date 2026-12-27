Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412931;
	b=M0sOXdwZRLieCP+TRTsB01bAWutOMMSay4LHq7jxdBu5qHGzo/RoHV6NpwqFlVM/0HkM
	 gQATrHm/TMusVOweO6w2yC3QjqKGnjBivWsSYzyurhl+IneIImmrYvVs1u8ave/yYIwdQ
	 rwPIT8tgRwcU9nPeXc2JdkEB4khKze6QY0rndTc4TeK9zUvT0cFha0tUpsHJBZJRlEUOL
	 js5pa+qfmRaK53SN+184U81rhoQjrKikkUy4iZ682c5yuFM4TSr4BlDa/UQZf6NUH0p8Q
	 W92YpCqhZOYjhw8zBwMopJYdC+VxVkQdXpuYBvHd6bOzu/Yyix4PLImU4oIbNkRKT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VIVPdcJt91VbTJFyay9Y0fgh+qBari5Sw7xfdEXuWp8=;
	b=zjmPc/SnNXBBWanAfv1XCcnDvWfd7j8J25ImRgdO+Mnf7qESw2m9BAC1fJaFF2BwK+Yi
	 z5EJAHfidB+PW8aFLhsakee06RzuWf8Fw/T4DGfRUioicFm7vZob6R/DN5vDOp2sCVtmy
	 sCGRdNuU/Rwi/+JmKpLYGShQi5W5pWg4FZPZCpoG2ypsj3IuacdzQJBudAjsEPjhM9b0y
	 22s0gc9OYQUMUFjMuOC3xgvPQtc0hnx2bPj391C6zBZ2ggdcVoj812Z1tl4FA7D9hV2Tb
	 r5bAnrkeJ/7/14wItB9MkjpqrkJknEKxYdNuEqrqIZs+dqOGzaMxb5rrt3pDg4eSPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vk6ux5CX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6E3606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vk6ux5CX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07051F000D9;
	Sun, 27 Dec 2026 23:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412930;
	bh=VIVPdcJt91VbTJFyay9Y0fgh+qBari5Sw7xfdEXuWp8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vk6ux5CXmpFRt0JxsXIl71O/rpf4QUgbUsavs1Z/WDUZOxRoBxSqOpzsvGngxEn6N
	 GJcUbIBjbRphOwwFszpDf5HVGxBswVb7UaMEJCoMVXKkMXjLJeEyDxLLICvIrPT4vZ
	 GSmxltNn524UeMJnQjz1GG82vcA8QGgmxpKvlsv3HxLjoY5JFS27ASkAGqkOv/dX/m
	 AgV8r5frQQ4gft9wkrZpRFdW8DJoSbKIARKjzFA1bOhGilFBMJK4aYdX13i79sBHDG
	 D669HKMC4H5n8WZFO6qE66Ex2RUHUMtF1vruwIeHT+h1/W3yHIyyILqNNjPa5EsVsX
	 dgyfLFPu1A/SA==
Message-ID: <sashiko-outbox-289855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] usb: gadget: f_printer: return the read request
 to the free list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <179841219812.1023.16440700564623393283@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
 <179841219812.1023.16440700564623393283@gmail.com>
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
Date: Sun, 27 Dec 2026 23:08:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: f_printer: dev->unbinding never reset, breaking
  configfs rebind
- [High] usb: gadget: f_printer: concurrent printer_read() races on rx
  state and reset
- [High] usb: gadget: f_printer: sleeping lock_reset acquired in atomic
  USB callbacks
- [Medium] usb: gadget: f_printer: leak of kbuf on interface disable in
  printer_read()
- [Medium] usb: gadget: f_printer: deadlock across copy_to_user() in
  printer_read()
--

commit cb40d2fdd619938a2d24d2caa19bd2901d93d7e0
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the read request to the free list on disable

This commit changes the dev->interface < 0 exit path inside the copy loop
of printer_read() to return current_rx_req to dev->rx_reqs before
unlocking and returning -ENODEV.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index d88f392ecd8c8..607b821402d64 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -618,8 +618,18 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> -			goto out_disabled;
> +		/*
> +		 * The interface went away while the lock was dropped for the
> +		 * copy, so the request is on no list.  Hand it back to the
> +		 * free list, where the teardown finds it, instead of leaving
> +		 * it in a local that nothing frees.
> +		 */
> +		if (dev->interface < 0) {
> +			list_add(&current_rx_req->list, &dev->rx_reqs);
> +			spin_unlock_irqrestore(&dev->lock, flags);
> +			mutex_unlock(&dev->lock_printer_io);
> +			return -ENODEV;
> +		}
> =20
>  		if (!copied) {
>  			dev->current_rx_req =3D current_rx_req;

[Severity: Medium]
Does this path leak kbuf?

printer_read() allocates an 8192-byte kbuf via kmalloc(), and jumping to
out_disabled after list_add(&current_rx_req->list, &dev->rx_reqs) would
free kbuf and avoid duplicating the unlock sequence.

[Severity: High]
In commit "usb: gadget: f_printer: keep the io requests reachable across
disable", does dev->unbinding ever get cleared on rebind?

printer_func_unbind() sets dev->unbinding =3D true, and nothing in
f_printer.c resets it.  On configfs gadgets, purge_configs_funcs() keeps
the same struct printer_dev across unbind and rebinds it in
configfs_composite_bind(), so after the first unbind/rebind cycle
set_interface(), printer_read(), and printer_write() permanently fail
with -ENODEV.

Note that simply clearing dev->unbinding in printer_func_bind() without a
bind-generation counter would allow a reader stalled in copy_to_user()
across unbind and rebind to use-after-free current_rx_req.

[Severity: High]
With dev->lock_printer_io dropped around copy_to_user() by commit
"usb: gadget: f_printer: keep the io requests reachable across disable",
can concurrent printer_read() calls on a shared fd leak usb_request
objects?

Because printer_io_operations uses noop_llseek, VFS does not serialize
concurrent read() calls sharing the same open file via threads, dup(), or
fork().

CPU0                              CPU1
printer_read()
  pop R1 from rx_buffers
  list_add(&R1->list, &rx_copy)
  unlock(lock, lock_printer_io)
  copy_to_user(...)
                                  printer_read()
                                    pop R2 from rx_buffers
                                    copy_to_user(...) (partial)
                                    dev->current_rx_req =3D R2
  lock(lock_printer_io, lock)
  list_del_init(&R1->list)
  dev->current_rx_req =3D R1/NULL   <-- leaks R2

R2 is detached from every list and permanently leaked along with its
8192-byte buffer even across printer_func_unbind(), losing its unread
data and eventually exhausting the RX request pool.

A concurrent printer_read() or printer_write() entering while CPU0 is in
copy_to_user() also clears dev->reset_printer =3D 0, masking a
printer_soft_reset() from CPU0's check after copy_to_user().

[Severity: Medium]
Can dropping dev->lock_printer_io across copy_to_user() in commit
"usb: gadget: f_printer: keep the io requests reachable across disable"
deadlock two concurrent blocking printer_read() callers?

CPU0                              CPU1
printer_read()
  pop req1 from rx_buffers
  list_add(&req1->list, &rx_copy)
  unlock(lock, lock_printer_io)
  copy_to_user(...)
                                  printer_read()
                                    mutex_lock(&lock_printer_io)
                                    rx_buffers empty
                                    wait_event_interruptible(rx_wait)
  mutex_lock(&lock_printer_io)    <-- blocks forever

CPU1 holds dev->lock_printer_io while waiting for data, preventing CPU0
from returning req1 to dev->rx_reqs or waking dev->rx_wait.  When
dev->q_len is 1 (or the host waits for a reply before sending again), no
request can complete and both readers and printer_write() stay blocked
until a signal or interface disconnect.

[Severity: High]
Does commit "usb: gadget: f_printer: keep the io requests reachable
across disable" acquire the sleeping mutex dev->lock_reset from atomic
context?

printer_reset_interface(), set_interface(), and printer_soft_reset() all
call mutex_lock(&dev->lock_reset) from USB gadget callbacks invoked with
spinlocks held and interrupts disabled, for example:

  configfs_composite_setup() [gi->spinlock, IRQs off]
    -> composite_setup() [cdev->lock]
      -> printer_func_set_alt()
        -> set_interface()
          -> mutex_lock(&dev->lock_reset)

The same applies to printer_func_disable() via __composite_disconnect()
and printer_func_setup().  This triggers a sleeping-in-atomic bug on
normal host enumeration, reset, or disconnect, and can panic or deadlock
if it contends with printer_func_unbind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179841219812.1023.1=
0450969136779101254@gmail.com?part=3D2
