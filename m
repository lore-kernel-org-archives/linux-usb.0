Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284792;
	b=5a/0b3bQDQFShTOKybynTyGsbrS4BZm0Ur1JhIzDOtM4si/aVX+GjopM9/nJy021plZC
	 ofpDrMl7las1bH56U8na2MboCeJgyKVBpTSkk5YDWUfwPVx0DeoHQd7kxV9O+DrfaZPww
	 hAUpK7AzuqbnbkzpI3FVHMVeU9c122NCH8B9zpEm7HoDHlkQG4r4UP25FYzZPy28znNRz
	 88jmXBOWXU6iXTAMBMETPWHo2QJJY2elE5+FPDG/EzcTCn69DiYnkRtzS8Vn/xQk0/Iaw
	 BnvwmQGPOwwXZt01qP7Btq8zJW2Wzh9UttqvR8+dbRoBwjdRNIgA+PegsyPRr2bV9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IQEgneIBJ3qCa8k3AxqxM2yIZG1lbaGO+WhHIc78zt4=;
	b=MaWJY9W/l4oAaewlv99us8PyU7mONq2ATGFwPkMT4jrF0cVKiVAU/Q4x7BB5ARhhLv/V
	 Ll9uVpa/rtTfLPojwpQmHQDtPwsrESqh8pk0EAcZn0l/vu1dLX4IGaHC59eCzy70SqgrP
	 OWV/z7RqkGwuykrEsjj7+Fs261y+E3OB3t6ZUUxZROORMFty8to+99qxtIQy1xRNQKh5L
	 yJYn4KJ1W85QqDZ8O5I/fXiUXMtyvHARimOcRPvaVd+conSlbItX5eGayc9zbVP9zs27t
	 lQn1zmd2NSrwE5cv2ny9smFHGaUG8hnSluLsyA96jgYW5chg9zydWgIdb7YNjjZCYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RW2QCVfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CD9606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RW2QCVfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7259B1F000D9;
	Sat, 26 Dec 2026 11:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798284791;
	bh=IQEgneIBJ3qCa8k3AxqxM2yIZG1lbaGO+WhHIc78zt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RW2QCVfB7GocIwsIljII+LcjzfynYrRTgTak/a2ueKbtsSQv9wPmXlqmRdWAYwmiS
	 oSdsaSRSe1aUXQSPiSi7j/PZ8XEPLAMFd7DpmueAikjbKL5ayY4ns22YCy0h850HDv
	 dfWSCvzbtqaaIrAD2O4JDDtMv82Vpi43CzoxTXfWxmC4s3lyjay+9qpanjqnFMNjQn
	 ZD6gKmN9C51bDQsflIoWb457Qw7EQVisN8DvROoGnVFh0bpApUe/mVGAW8jYb6g6qY
	 Y41bhkmizq+/0WFiFHWowEo8Ir7u1XLg+5pK5NfJ62YB1yfS5630SETy0D4WX3F3Sy
	 zjFw2T+GrJbXg==
Message-ID: <sashiko-outbox-288843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/4] usb: gadget: f_printer: clear the receive
 request that unbind frees
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798284044.7463-4-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
 <1798284044.7463-4-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 11:33:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: gadget: f_printer: build failure in set_interface()
- [High] usb: gadget: f_printer: signal livelock in printer_read() and
  printer_write()
- [High] usb: gadget: f_printer: missing printer_reset_interface() in
  unbind
- [Medium] usb: gadget: f_printer: set_interface() races with
  printer_reset_interface()
--

commit 9172ea7e6509cb3ef9c303efd17198627977c8a0
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: clear the receive request that unbind frees

This patch clears dev->current_rx_req, dev->current_rx_bytes, and
dev->current_rx_buf under dev->lock in printer_func_unbind() before freeing
the saved receive request.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 8febe73c09ebf..5278cc59ed76a 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -1541,7 +1541,7 @@ static void printer_func_unbind(struct usb_configur=
ation *c,
>  		struct usb_function *f)
>  {
>  	struct printer_dev	*dev;
> -	struct usb_request	*req, *next;
> +	struct usb_request	*cur, *req, *next;
>  	unsigned long		flags;
>  	LIST_HEAD(tx_reqs);
>  	LIST_HEAD(rx_reqs);
> @@ -1581,6 +1581,10 @@ static void printer_func_unbind(struct usb_configu=
ration *c,
>  	list_splice_init(&dev->tx_reqs, &tx_reqs);
>  	list_splice_init(&dev->rx_reqs, &rx_reqs);
>  	list_splice_init(&dev->rx_buffers, &rx_reqs);
> +	cur =3D dev->current_rx_req;
> +	dev->current_rx_req =3D NULL;
> +	dev->current_rx_bytes =3D 0;
> +	dev->current_rx_buf =3D NULL;
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: High]
Does printer_func_unbind() still need to call printer_reset_interface(dev)
before taking dev->lock_printer_io?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" added mutex_lock(&dev->lock_printer_io) to printer_func_unbind()
and relied on unbind taking the interface down first, but never added the
printer_reset_interface(dev) call.  In gadget_unbind_driver(),
usb_gadget_disconnect_locked() returns early without calling
printer_func_disable() when !gadget->ops->pullup, !gadget->connected, or
gadget->deactivated, and configfs purge_configs_funcs() calls f->unbind()
directly.

When a blocking printer_read() or printer_write() is sleeping on rx_wait or
tx_wait with dev->lock_printer_io held, nothing sets dev->interface =3D -1 =
or
wakes the waiter, deadlocking printer_func_unbind() permanently.  Even
without a sleeping caller, active requests stay on tx_reqs_active and
rx_reqs_active, hitting the WARN_ON checks and leaking those requests and
buffers.

[Severity: High]
Does drivers/usb/gadget/function/f_printer.c fail to compile with
CONFIG_USB_F_PRINTER enabled?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" left two build errors in set_interface():

drivers/usb/gadget/function/f_printer.c:set_interface() {
	...
	printer_reset_interface(dev, false);

	result =3D set_printer_interface(dev);
	if (result) {
		printer_reset_interface(dev, false);
	} else {
		WRITE_ONCE(dev->interface, number);
		WRITE_ONCE(dev->interface_gone, false);
	...
}

printer_reset_interface() takes only a single struct printer_dev *
argument, and struct printer_dev has no interface_gone member.

[Severity: High]
Can a pending signal cause an infinite loop in printer_read() and
printer_write() while holding dev->lock_printer_io?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" added retry loops after wait_event_interruptible() in both
functions without checking its return value:

drivers/usb/gadget/function/f_printer.c:printer_read() {
	...
	wait_event_interruptible(dev->rx_wait,
			(likely(!list_empty(&dev->rx_buffers)) ||
			 unlikely(READ_ONCE(dev->interface) < 0)));
	spin_lock_irqsave(&dev->lock, flags);
	if (dev->interface < 0)
		goto out_disabled;

	if (list_empty(&dev->rx_buffers))
		goto retry;
	...
}

When a signal arrives while a reader is blocked with rx_buffers empty and
dev->interface >=3D 0, wait_event_interruptible() immediately returns
-ERESTARTSYS without sleeping.  Because signal_pending(current) remains
true, every retry returns immediately, spinning the CPU forever with
dev->lock_printer_io held, making the task unkillable even by SIGKILL, and
stalling printer_func_unbind().  The retry loop in printer_write() has the
same problem.

[Severity: Medium]
Can set_interface() race with printer_reset_interface() during unbind?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" writes dev->interface outside dev->lock in set_interface() and
calls setup_rx_reqs(dev) without checking whether dev->interface is still
active.  On a legacy gadget unbind, usb_remove_function() invokes
printer_func_disable() without cdev->lock while composite_setup() can run
set_interface():

CPU0                              CPU1
----                              ----
set_interface()                   usb_remove_function()
  set_printer_interface(dev)        printer_func_disable()
                                      printer_reset_interface(dev)
                                        lock(&dev->lock)
                                        if (dev->interface < 0)
                                          goto out;  <-- skips disable
                                        unlock(&dev->lock)
  WRITE_ONCE(dev->interface, n)
  lock(&dev->lock)
  setup_rx_reqs(dev)  <-- queues RX
  unlock(&dev->lock)
                                    printer_func_unbind()
                                      WARN_ON(!list_empty(...))

In this interleaving, endpoints remain enabled and newly queued receive
requests are left on rx_reqs_active across unbind, leaking them.  If
printer_reset_interface() runs after WRITE_ONCE(dev->interface, n) instead,
it sets dev->interface =3D -1 and disables out_ep while set_interface() sti=
ll
calls setup_rx_reqs(dev) and submits requests concurrently with
usb_ep_disable(dev->out_ep) and out_ep->desc =3D NULL.  Updating
dev->interface under dev->lock and checking it before setup_rx_reqs(dev)
would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798284044.7704-1-z=
eroxjacks@gmail.com?part=3D3
