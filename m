Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087774;
	b=0MPg5Ai/Ahjlxe8Fy/7/B+wAoYAqv9+8X/JxvYg9LUucQE3QEXLx6JpLdt1XZtqEIQs1
	 m/1P3b4sx5I9DyuqMdvB8V477UMOTroKnD4wnxReu7jj8p25i6ZL09PTLofwjw4o7lOQl
	 J3huNcRmrj13lqS35uf4q1NR74lo6DIIFod8ztvTUPz3KbwOw5W0F5goEX8glEzlE1F10
	 oxD2n6v4euHdGlfWhY4fp6dY+zxyne5H9LrEIXen+HE3xLl+gfHbxJh5kyKVgtza8snyd
	 mje8gWrRCGzTEj5tzqODfsxAGrYaQsrjTSzLRdBab7P7OyGQGHU6KhWA0osfRmBO1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N6HnMGoVyObFd/lwEOg7L4e6MYKF/1g/eUOW4/NMdu4=;
	b=waeOMLr+9kdEvQIps1S79gw6m9mPC1B9cdmszSSeiyYuZliBPb9atUzWAWcm9+x1AOtH
	 L8pAQZS/LpbgCS2NJZdH0ITAtoEzEKRnoxTmiH5ZXjjBus+TpKcucJWvCmIkWZBAEBcA2
	 3v1j1nJA0oafVh3R5b9Rh4lbqiWrJGwbNPjyxHCRy++kUbsNVJNEWHXLj7XZKwvP+pSiR
	 cCyeTQsljKY0raS0MdZsgG+msj6fbXWNKWIJYNZCpitwEjLyobCM+9u4f6M5M5qzLBL77
	 J3z7ZjAfR6NCXpsLZbef0MmlS/KcQLB6XILgzD2Sc1DExd9SzfVfZfma0nLW+sDHipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRfbBmrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C254606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRfbBmrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3331F00936;
	Sat, 12 Dec 2026 15:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087774;
	bh=N6HnMGoVyObFd/lwEOg7L4e6MYKF/1g/eUOW4/NMdu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRfbBmrkd1yAXHZ+eb0sjHjnftD689ds/E9KkigsCMM4xfeSgGTBwc7ntV5jw2qOv
	 EEl6QUky6aTVTUGL7OAzZL8eni3A9kBNzNY/uXQ8T59Hq7/vAbxVFiaiHpwhhfNcfI
	 mWx9z8nD/MsqZFGrRsBeFqntDIFS7pEoMxnIgrKE8rioBfTBVUx3UN7TkFpsOV2Hx1
	 r2hgH+XaCGApKbnATFHcP7GBDDVn3+FX5HtmxuhgF9E2mkllQidFcdxl/1hby9XvB7
	 OBuKia6ebPG2KM0CpHhH4bokZYy4jM8Aky2Mwx3BHWHLXGACo433gSOZbNcip+ciZL
	 qrdO4GUk6Oktw==
Message-ID: <sashiko-outbox-265693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:02:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: gadgetfs: gadgetfs_unbind() hangs if ep0 dequeue
  fails
- [Medium] usb: gadget: gadgetfs: stale ep0_write() clears newer request
  setup_abort
--

commit 91950dbfcdec7fb55d536a76e6e72ed32534cf33
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: isolate ep0_write() buffer and reduce setup race

This commit copies non-empty control-IN payloads in ep0_write() into a
private buffer with memdup_user() before calling setup_req(), and tracks
control requests with dev->setup_generation to discard superseded writes.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index f2047e9c0cfc1..024bae89fa708 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *bu=
f, size_t len, loff_t *ptr)
> =20
>  		len =3D min_t(size_t, len, dev->setup_wLength);
>  		if (dev->setup_in) {
> -			retval =3D setup_req (dev->gadget->ep0, dev->req, len);
> -			if (retval =3D=3D 0) {
> -				dev->state =3D STATE_DEV_CONNECTED;
> -				++dev->udc_usage;
> -				spin_unlock_irq (&dev->lock);
> -				if (copy_from_user (dev->req->buf, buf, len))
> -					retval =3D -EFAULT;
> +			unsigned int	generation =3D dev->setup_generation;
> +			void		*kbuf =3D NULL;
> +
> +			if (len > 0) {
> +				spin_unlock_irq(&dev->lock);
> +				kbuf =3D memdup_user(buf, len);
>  				spin_lock_irq(&dev->lock);
> -				--dev->udc_usage;
> -				if (retval < 0) {
> -					clean_req(dev->req);
> -				} else {
> -					if (len < dev->setup_wLength)
> -						dev->req->zero =3D 1;
> -					retval =3D queue_ep0_req(dev, true);
> -					if (retval =3D=3D 0)
> -						retval =3D len;
> +				if (IS_ERR(kbuf))
> +					return PTR_ERR(kbuf);
> +
> +				/*
> +				 * Reject the write if a new control request
> +				 * arrived while dev->lock was dropped.
> +				 */
> +				if (dev->setup_generation !=3D generation) {
> +					kfree(kbuf);
> +					dev->setup_abort =3D 0;
> +					/*
> +					 * Do not overwrite STATE_DEV_UNCONNECTED
> +					 * or STATE_DEV_UNBOUND.
> +					 */
> +					if (dev->state =3D=3D STATE_DEV_SETUP)
> +						dev->state =3D STATE_DEV_CONNECTED;
> +					return -EIDRM;
>  				}

[Severity: Medium]
Can a stale ep0_write() clear dev->setup_abort belonging to a newer control
request?

Because gadgetfs_create_file() creates the ep0 inode as S_IFREG and
gadget_dev_open() leaves FMODE_PREAD and FMODE_PWRITE set, concurrent
pread64() and pwrite64() calls bypass f_pos_lock serialization:

Thread 1 (ep0_write)      Thread 2 (ep0_read)      <hardirq>
gen =3D setup_generation
spin_unlock_irq(&lock)
memdup_user(...)
                                                   gadgetfs_setup() #2
                                                     setup_generation++
                                                     setup_abort =3D 1
                          consumes abort
                          reads SETUP #2
                            state =3D STATE_DEV_SETUP
                                                   gadgetfs_setup() #3
                                                     setup_generation++
                                                     setup_abort =3D 1
spin_lock_irq(&lock)
setup_generation !=3D gen
dev->setup_abort =3D 0  <-- swallows #2's abort

Thread 2 then misses -EIDRM for request #2 and the ep0 state machine
desynchronizes (for example, a control-OUT ep0_read() falls through to
event reading instead of reporting the abort).

In this commit, the branch also overwrites request #2's STATE_DEV_SETUP
back to STATE_DEV_CONNECTED; commit "usb: gadget: gadgetfs: fix ep0
setup_abort tracking and reporting" fixes that state overwrite, but
evaluating ep0_check_abort(dev) before checking dev->setup_generation !=3D
generation still consumes the newer request's setup_abort.  Tracking the
aborted generation so setup_abort is only cleared when it belongs to
generation would avoid swallowing a later abort.

> +				if (dev->state !=3D STATE_DEV_SETUP) {
> +					kfree(kbuf);
> +					return -ECANCELED;
> +				}
> +			}
> =20
> -				return retval;
> +			/* Pass 0 so setup_req() does not allocate a buffer */
> +			retval =3D setup_req(dev->gadget->ep0, dev->req, 0);
> +			if (retval =3D=3D 0) {
> +				dev->state =3D STATE_DEV_CONNECTED;
> +				if (kbuf) {
> +					dev->ep0_req_buf =3D kbuf;
> +					dev->req->buf =3D kbuf;
> +					dev->req->length =3D len;
> +				}
> +				if (len < dev->setup_wLength)
> +					dev->req->zero =3D 1;
> +				retval =3D queue_ep0_req(dev, true);

[Severity: High]
Can gadgetfs_unbind() hang forever in wait_event_lock_irq() if an ep0
request queued here is still pending on a UDC that does not support ep0
dequeue?

In commit "usb: gadget: gadgetfs: fix ep0 request lifetime on unbind",
gadgetfs_unbind() ignores the return value of usb_ep_dequeue() and waits
uninterruptibly for dev->ep0_req_queued to clear:

drivers/usb/gadget/legacy/inode.c:gadgetfs_unbind() {
    ...
		if (dev->ep0_req_queued) {
			spin_unlock_irq(&dev->lock);
			usb_ep_dequeue(gadget->ep0, req);
			spin_lock_irq(&dev->lock);
			wait_event_lock_irq(dev->wait, !dev->ep0_req_queued,
					    dev->lock);
		}
    ...
}

gadget_unbind_driver() disconnects pullup and calls udc->driver->unbind()
before usb_gadget_udc_stop_locked().  Several in-tree UDC drivers (such as
musb_g_ep0_dequeue() and mtu3_ep0_dequeue()) do not cancel queued ep0
requests on pullup(0) and unconditionally return -EINVAL from ep0 dequeue
without invoking ep0_complete().

Because usb_gadget_udc_stop_locked() cannot run until gadgetfs_unbind()
returns, ep0_complete() never runs to clear dev->ep0_req_queued, leaving
the unbind task permanently wedged in TASK_UNINTERRUPTIBLE state while
holding UDC teardown locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com?part=3D2
