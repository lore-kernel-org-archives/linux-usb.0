Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231437;
	b=1yC+sS+kjVJwwDJmdngktzDy9O+M4ZLZ+YgskSMItpTpBFniDSkfaz8d+2gLjds/77/x
	 BA+YbfBl7mJcaBnywjMStXGHC8gGxlStHBzx1Ll4PvOInagN6qopgBwaadwFgYX2kR3c8
	 H2Banb3pXCutm/PqdgYlHosR+nuKvLu2JkYBK2um3qDPeU8M4VOlJOkf/eKKTli1mZAzc
	 UJVEToTxzQQ0XUGQoGwZPNuovvMzHTjovKUxvWHWLR/wcYanSYHnj8t0emLRg0m1swuAZ
	 M87QnU2mwMNcRHq91sShmbPM31Fki/KTVbNuZfSZHBewRro651EHAIImY/VB2tCuNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EFAFlXmsUZoh1yCfBMvElcVBJ4XU91QSAEJpmC+I3vc=;
	b=i8XavvONPBYcpsoEkvhH5jJqfrhsU+ZzswnKcz4Sc5gHM7H9blcXIXWc9TLZLmKkyBq8
	 /v8Ff6MwNxJOmHdoaunepwST6elmKCo4EY4b972QVP7o/KVJ6X0HOVUCp1y+zVPhT6zOt
	 u9gZjGL1EvLC8rPWgMgr4KlhzUcVz76TjeapNJMoUZqULmDk7SPV6tDZD2K30WHX3LRBs
	 dIUOJbV4H92aIGNOANyb6mLYCThiGoU4U1B39kXpFzikmOwHJpp0sDCSANgbUVVxmexlj
	 Go/IRcgecRlYwEgHialRzDNUW6tq+RnILgLudVxKrqB5JPXikqBoe2UuQkozXbwpMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvXGe4Ue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D27D606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvXGe4Ue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36C11F000D9;
	Fri, 25 Dec 2026 20:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231437;
	bh=EFAFlXmsUZoh1yCfBMvElcVBJ4XU91QSAEJpmC+I3vc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GvXGe4UeDnJuNpbp8C6xusnXSRrYBDFvvy8qt7de/QiTfthLV1ifBLcjflJBWEM/V
	 dVwBd+RdAjZcJTv53pvCzJQCkoLU24FMRrIYDnMqlZJACQ+iCo+PMGnTnCgNmtPOxF
	 jnlBgQkPBFP4i3chVQzDfZV4tih6KH2K3ErZJ07hHXRaRp0BoZjQvj6/FwdRYNdK5e
	 otCey7ue26uEqHMlrQiODVSXNIFiPq9ft5VaroC6C4lesXj7o7zpY18nvkz97jc89i
	 bOZg5sClM2K2d70srtwwqdMayolTkwIcsY5MGMyidKFx29v4IPgKnlTdZc/3urVPf4
	 lkGGMKJG0FeeQ==
Message-ID: <sashiko-outbox-288446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] usb: gadget: f_printer: report the disconnect to
 pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798230761.4384-5-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
 <1798230761.5755-1-zeroxjacks@gmail.com>
 <1798230761.4384-5-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:43:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: gadget: f_printer: unmarked dev->interface read in
  printer_poll()
- [Low] usb: gadget: f_printer: inaccurate poll wakeup comment in
  printer_poll()
--

commit 03d7e53982313212e96a527497730b8c3b351ed9
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: report the disconnect to pollers

This commit re-checks dev->interface under dev->lock after poll_wait()
in printer_poll() so an in-flight poll sees a disconnect, and switches
printer_reset_interface() to wake_up_interruptible_all().

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index df9b86258f975..4a62a11e95d27 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -808,12 +808,25 @@ printer_poll(struct file *fd, poll_table *wait)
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
> +	 * The interface can go away after the check above, with dev->lock
> +	 * dropped, and printer_reset_interface() wakes both queues to bring
> +	 * a caller that is asleep in poll(2) back here.  Test dev->interface
> +	 * again before returning the status, and report the disconnect the
> +	 * way the check above does instead of the readiness of a device that
> +	 * can no longer be written to.
> +	 */

[Severity: Low]
Does printer_reset_interface() bring a sleeping poll(2) caller back to
this check?

printer_reset_interface() sets dev->interface to -1 before waking
rx_wait and tx_wait.  When a woken poller re-enters printer_poll(), it
hits the first dev->interface < 0 check at the top of the function and
returns EPOLLERR | EPOLLHUP without reaching poll_wait() or this
second check, as noted in the commit message.

> +	if (dev->interface < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;

[Severity: Low]
Can this unmarked read of dev->interface trigger a KCSAN data race
against set_interface()?

set_interface() updates dev->interface with WRITE_ONCE() before
acquiring dev->lock:

drivers/usb/gadget/function/f_printer.c:set_interface() {
    ...
		WRITE_ONCE(dev->interface, number);
		WRITE_ONCE(dev->interface_gone, false);
    ...
		spin_lock_irqsave(&dev->lock, flags);
		setup_rx_reqs(dev);
		spin_unlock_irqrestore(&dev->lock, flags);
    ...
}

Because printer_poll() only holds dev->lock here while set_interface()
runs under cdev->lock, a concurrent SET_INTERFACE or SET_CONFIGURATION
races with this load.  Using READ_ONCE(dev->interface) or moving the
write under dev->lock in set_interface() would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798230761.5755-1-z=
eroxjacks@gmail.com?part=3D4
