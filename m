Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228473;
	b=rrxNM8FgyGTzawVZ4xYD85VcLvKDUrhehLW6LYGlPHtfD+iInLUrd1YMvA14sfwf49JY
	 Gzw1hcHk1sjNQBonTiV28y6S6idQmWW25Qb5vdQg5SfrJjBL/9aXCR+PPm0Z2CUXYDd1o
	 DJ53FdydbamBp48CfFdjuslZMxzVBlJBesJ4E65nyg1T7H9Wa3NEpNudCj3+VFYoORTWH
	 XnHo44hT8z7q6Pn0Yt+7kN2KmDOgLcPXwDXq84Hg8oMjQFZACfJufekpDJMvfKPywULHg
	 hLEJmYEa2u7EgKCZdkVGsIq34ICaky33ZSbG6jl7TxpCkIKwG9flliLk35bkmmkgqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h+DtZH+ut6YCIIYQotT7+snOlc2HYgKxrf3WDf4y95M=;
	b=noyLCb8U2W891xVyKybPyic4K8W/qtusvgvcb/HWrUN5Zx++zi4gUDL25zoy49YPf0Cp
	 UL+4bAEPsEbymtOh95D3SaGFq8fJYqUvtdD+q7oI2ClfA9LbyBdgv6OPpm5X3Js5m0j/C
	 k8xryF+c7xdFV3l3IHCcR/guEEUucrRgDrsgAMzlWiiSw0p53y0G1RHbYnUP3wAch7TP6
	 nhMPmgIP7zCCUXShmokA+vqalBbaXhLRZ3PrBtMYaNIM4FqrhnPwnGDilP3SozSn6oVcf
	 oqc5jSo/iTMdwrUDFYH5NH8IP+IRwZwML/lvVjswvuOUtdMD3uhnRqgUrTFRv+j6c/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8HCWgEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC88606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8HCWgEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDE7A1F000D9;
	Fri, 25 Dec 2026 19:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228473;
	bh=h+DtZH+ut6YCIIYQotT7+snOlc2HYgKxrf3WDf4y95M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B8HCWgEY3WRLYYqazDgAbTvZxi62NQtavIjEl4XanDmKCA3zgquIfv34LY7755QOW
	 eTOrBnKYEkeiZa7gktsK34Rg+aoqRHr+E2VMSwRc7yXqxbZlONQ8U0x2p9R1cytKQA
	 89I7fDwYX3M2jMN/23bY1/4Ukio9YX0u7gRDjpzrmNJkQUasdb37KVrFj+EaR/L37T
	 8ACxCMDqp6tH1qaNDa2GXUjEtgmxqCx4D1QFn+S3pEbL1GFrP7QVUjwg3z2yoVcDx7
	 nrhrJrAPyh8mzuwWN1aTM9GsNnLhkSCbRZjJWTtpKHDeO3zVNyHwz0M1j0cC5wdWP+
	 2eZ3Eeh35nxKg==
Message-ID: <sashiko-outbox-288417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] usb: gadget: f_printer: report the disconnect to
 pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798224336.6797-5-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
 <1798224336.6797-5-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 19:54:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: gadget: f_printer: commit message and comment misstate
  poll_wait() sleeps
- [Low] usb: gadget: f_printer: Fixes tag cites e587a7633dfe instead of
  7f2ca14d2f9b
--

commit ba040ef49e9a19d85a0c94ba94602a4d76fefb1e
Author: Ibrahim Zain <zeroxjacks@gmail.com>

> usb: gadget: f_printer: report the disconnect to pollers
>
> printer_poll() tests dev->interface before it registers with
> poll_wait(), and after it sleeps it looks only at the lists.  A poller
> that was already asleep when the interface went away is woken by
> printer_reset_interface(), finds the free list full of requests that
> can no longer be sent, and returns EPOLLOUT; the write that follows
> fails with -ENODEV.  Test dev->interface under dev->lock after the wait
> and report the disconnect the way the early test does.
>
> Use wake_up_interruptible_all() for the two wakes as well.  The fd can
> be duplicated and added to more than one epoll instance with
> EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive =3D 1, so
> __wake_up_common() stops after the first exclusive waiter and leaves the
> other epoll instances asleep on a device that is gone.
>
> Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

[Severity: Low]
Does this Fixes tag point to the right commit?  e587a7633dfe ("usb: gadget:
printer: fix races against disable") only modified printer_read() and
printer_write() and did not touch printer_poll() or
printer_reset_interface().

The initial dev->interface < 0 check in printer_poll() without a recheck
after poll_wait() was added in 7f2ca14d2f9b ("usb: gadget: function:
printer: Interface is disabled and returns error"), so this should be:

  Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabl=
ed and returns error")

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 96ffcd87a62c5..6cca30420c3e9 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -805,12 +805,24 @@ printer_poll(struct file *fd, poll_table *wait)
>  	poll_wait(fd, &dev->tx_wait, wait);
> =20
>  	spin_lock_irqsave(&dev->lock, flags);
> -	if (likely(!list_empty(&dev->tx_reqs)))
> -		status |=3D EPOLLOUT | EPOLLWRNORM;
> =20
> -	if (likely(dev->current_rx_bytes) ||
> -			likely(!list_empty(&dev->rx_buffers)))
> -		status |=3D EPOLLIN | EPOLLRDNORM;
> +	/*
> +	 * The interface can go away between the check above and the wait,
> +	 * and printer_reset_interface() wakes both queues so that a poller
> +	 * that was already asleep comes back here.  Report the disconnect
> +	 * the way the check above does instead of the readiness of a device
> +	 * that can no longer be written to.
> +	 */
> +	if (dev->interface < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;

[Severity: Low]
Are this comment and the commit message accurate in saying that poll_wait()
sleeps and that a woken poller resumes here?

poll_wait() only registers the wait queue entry and returns immediately;
sleeping happens in the caller after printer_poll() returns.  A woken poller
re-enters printer_poll() from the top, where the first dev->interface < 0
check already returns EPOLLERR | EPOLLHUP.

What this second check closes is the race where dev->interface becomes -1
during the current printer_poll() call while dev->lock is dropped (inside
setup_rx_reqs() or around poll_wait()).  Both the commit message and this
comment should describe that window instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798224336.9820-1-z=
eroxjacks@gmail.com?part=3D4
