Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228773;
	b=witnUcOcWAGXtIwSA6s4OnU5lpa1xjmUepuObu6RvTGaQrVGppIv2/xX5lZJKZKzQ+XF
	 lVfQ9psQtrES1y5V3QTucVd96riNdmwLENBiE+exN2c9CHzIs8yoqYzz2ZuJc2jnbXa8i
	 /AARJBUmKT9ksHHnu1e3VDTaODW7BRj7gXall5CFtF2/GCBpKtICoGNncBAVpnbBSDaPK
	 lk2oq0n1rD16tBmJt/7vYq7bM4hjKXHlq2L5w03s/4xY8JXe60zRhg8PdMzPkRv/kktEH
	 MMWpt+B6tvEuRt1VIouxpjrQ77Etffq8iZyG7tWA2vtipVprOVLtXIwxJtDXmHLUciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=phQ5U2D4MtX0sE/cCAReAdMzTJZ39Ymp5OngJNJOr3w=;
	b=fBoNFoivvXJ0bo+3anGeWydOmPXe2c8yP13t68Rxvd7EQut2pdnpo5KnONL/wy29pxBB
	 UYCP/M5I+bEfLzS+7Rk2JvskK1doCLOR0PIRlkJZCRadGTmo0zqdAOmGe1I8EQvIhGY3p
	 hVDYMm1cvQPn0WPzn3TOP+qONqsPGX6ejq33SEz/U8UG7Tu5YioLXb6VIrDTzRqarEhOD
	 N5SzQOB8dD67KHJRCRuJrDRQAO5vEw3bVcbigzV5w4dj2umLjlT0f7QPp1LRisLQKZE0W
	 ZDR6FBUQ3FWEH6yd23+Y9b2U5ghqCfVCmjXrBiVWPfi+JTaYAX8/S7H1fpOY2hvwxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LlY/u9A3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61090606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlY/u9A3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0301F000D9;
	Fri, 25 Dec 2026 19:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228772;
	bh=phQ5U2D4MtX0sE/cCAReAdMzTJZ39Ymp5OngJNJOr3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlY/u9A35u/a7FBWrjWqheRUt1PtzAekmR/3EOBTrD7XGqkMqtoWc08afDxnK3eCF
	 AFjmTduvfluch7zuEVa11VUxMf555+mKagpej9izmwZnfHpAUS/2GEE614pEHjRgDv
	 tpFF6ljd5EiEBPz1t96QtVWV293AP7xFLb45SZlZ+Nhqtka0q2WGwRueHVKIwU2k2X
	 XGwYY6aHw0UM5myguw1wSLvbB9QVdi65TxMsdoatQFwNIXMJN+IckyLkmf7JDh3xge
	 WoMhCk7pBZPPXMZ1Y/Rw4LquMJy8kmtDaGTcyxElz1QIIkv46eescipesLW0RCO5Yc
	 HkQI/6wXxlBHA==
Message-ID: <sashiko-outbox-288421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798224336.7436-2-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
 <1798224336.7436-2-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 19:59:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Medium] usb: gadget: f_printer: spurious read error during live
  SET_INTERFACE
--

commit b3fffabbe78e2cf5a28f67c83cf3fd9b8950e066
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit requeues the in-progress TX request when printer_write() sees a
disabled interface, serializes printer_func_unbind() with lock_printer_io a=
nd
dev->lock, and wakes blocked readers and writers when
printer_reset_interface() clears dev->interface.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..e0df46e2ccdfb 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -490,9 +490,15 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		/* Sleep until data is available */
> +		/*
> +		 * Sleep until data is available or the interface goes away.
> +		 * printer_func_unbind() takes lock_printer_io, which this
> +		 * call holds for its whole duration, so a wait that only the
> +		 * interface could end would deadlock the teardown.
> +		 */
>  		wait_event_interruptible(dev->rx_wait,
> -				(likely(!list_empty(&dev->rx_buffers))));
> +				(likely(!list_empty(&dev->rx_buffers)) ||
> +				 unlikely(READ_ONCE(dev->interface) < 0)));
>  		spin_lock_irqsave(&dev->lock, flags);
>  		if (dev->interface < 0)
>  			goto out_disabled;

[Severity: Medium]
Can a live USB_REQ_SET_INTERFACE from the host now cause a blocking
printer_read() to fail spuriously with -ENODEV or -EAGAIN?

set_interface() calls printer_reset_interface() before re-enabling the
endpoints, which transiently writes -1 to dev->interface and wakes rx_wait:

CPU0 (printer_read)               CPU1 (set_interface)
wait_event_interruptible(rx_wait)
                                  printer_reset_interface()
                                    WRITE_ONCE(dev->interface, -1)
                                    wake_up_interruptible(&dev->rx_wait)
  wakes on interface < 0
                                  set_printer_interface()
                                  WRITE_ONCE(dev->interface, number)
spin_lock_irqsave(&dev->lock)
dev->interface >=3D 0
while (...rx_buffers...) skipped
return -EAGAIN                    <-- spurious error on blocking read

If printer_read() takes dev->lock before set_interface() restores
dev->interface, it hits out_disabled and returns -ENODEV even though the
interface stays active; otherwise it falls through to -EAGAIN with no RX
requests resubmitted.

[ ... ]

> @@ -1448,10 +1478,28 @@ static void printer_func_unbind(struct usb_config=
uration *c,
>  		struct usb_function *f)
>  {
>  	struct printer_dev	*dev;
> -	struct usb_request	*req;
> +	struct usb_request	*req, *next;
> +	unsigned long		flags;
> +	LIST_HEAD(tx_reqs);
> +	LIST_HEAD(rx_reqs);
> =20
>  	dev =3D func_to_printer(f);
> =20
> +	/*
> +	 * printer_write() and printer_read() can hold one of these requests
> +	 * off its list, with dev->lock dropped, for as long as
> +	 * copy_from_user() or copy_to_user() takes.  Both take
> +	 * lock_printer_io for the whole file operation and put the request
> +	 * back before they drop it, so this waits for them and keeps new
> +	 * ones out.  The wait is on a copy that the caller of the file
> +	 * operation controls: a page that never faults in stalls this
> +	 * teardown as well.  That is the price of not freeing a request that
> +	 * is still being written to, and such a page already stalls every
> +	 * other operation on the device, because they all take the same
> +	 * mutex.
> +	 */
> +	mutex_lock(&dev->lock_printer_io);

[Severity: Medium]
Could taking lock_printer_io uninterruptibly in printer_func_unbind() allow=
 a
stalled user page fault to wedge gadget teardown and UDC removal in D-state?

printer_read() and printer_write() hold lock_printer_io across copy_to_user=
()
and copy_from_user(), which can block indefinitely on a fault such as
userfaultfd or FUSE.  Because printer_open() enforces single-open via
dev->printer_cdev_open, that previously stalled only the open file descript=
or.

printer_func_unbind() runs under higher-level locks: configfs holds gi->lock
across gadget_dev_desc_UDC_store() -> unregister_gadget() ->
printer_func_unbind(), and driver-core unbind holds device_lock(&gadget->de=
v)
across device_release_driver_internal() -> printer_func_unbind().

Copying user data through a printer_dev-owned bounce buffer before taking
dev->lock and detaching a usb_request would avoid waiting on user faults
during unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798224336.9820-1-z=
eroxjacks@gmail.com?part=3D1
