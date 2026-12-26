Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247201;
	b=4+nZI1Fg3XH7VNObSG1Ndy1EFSzblyR+gURxWOc+7jA10UVIv3lighlA3laruXCCutr9
	 MYB/gLq8a/2SId5y2uUigD4us3Q2c/KAAPfv7pQyLPstf+Z2C5uAgT0+BMPnkzfKNAGc0
	 8t1weEf31M23XbLq7M5y5UfZeoVZylSU0Sb41dZz1Ep+KuClQGz67xitbT3X2cIMOfWF5
	 GQlaXZ9fCb4Le9vkp/PsCbcDWX54wh9I/rFwaajZUpjcgM3fPPslVoy/Wg1HTP4usqyJU
	 8KCQnAmIqjdF736dCuLMc561lNhMKNy6d+UTIGT82LQidkOybhJshADPGlF0G8cgyfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=etk7TzT7FvG7nHQ7BUnQGutrtoyTlNpPJRRIiKdrjLM=;
	b=lMe3LgKgPxMqvD2+mMpmwRzdYoo8jYRkHsDo/5knzcdx7YtHdAIvfo7voXPp1ByWEOW6
	 WqBWiat4e4T3mahbsYjcFrEoCCRZfzWONF3LKtWnZiJo2/hjIRkgVPgyV0XIoaymeTrGE
	 UEGxJgxFtTr1H92raT00QIWs+aZPJzKejwIcg3LNxwt6JOG3iSWMh/PAphIQG2MbQQUzn
	 pU806vuQxbMaRIWM44fntmUUG7FXnZxlmX2hpO1Klmt4Im88MIsQrA7mP+h+t4xeww6+S
	 VJWDbBgvQCTsode047icY7yq67Gx3mYYUz+mIG/vbLrd35FaRxcUGolb0FyP54eqyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69vwvaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA819606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69vwvaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BF71F000D9;
	Sat, 26 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798247200;
	bh=etk7TzT7FvG7nHQ7BUnQGutrtoyTlNpPJRRIiKdrjLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E69vwvaJAdwWEFrjIz6wUwRMQXTfcCPx8zKsU5RqlOxwPWYqF5yFlcy5w9QjuzBxY
	 zAfCQ+VWCiWpFrz397vNt5xWelnW2ApGif7QgUsUmg4lWf/TMZtYhH3Q9RCtCHK6co
	 ZDU1jG7aHbOvkisRMA8+n8N2oyHG8iRANZyjlZRsKJosWGSsFPoDYwMp+nkWVcEtM6
	 DrSvYB0RtzNMS+7qGsXiH430TfqctuznbIJwgdjn60PIkNgg3NSk9UknB4/w4zc+Df
	 KAcTaxgQihWaXujDkjoEuv0QaYRhI8FNokVdLIFPf2+GaUHCmKKezjN2kvqkGvTZ6Q
	 AuvlpKUYuZvmQ==
Message-ID: <sashiko-outbox-288578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] usb: gadget: f_printer: report the disconnect to
 pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798246576.3258-5-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
 <1798246576.3258-5-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 01:06:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: f_printer: endpoints disabled before
  dev->interface =3D -1
--

commit 03e6a2edb9bd3e6fb5478a3d14e30622050747a9
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: report the disconnect to pollers

This commit re-checks dev->interface under dev->lock after poll_wait() in
printer_poll() to report EPOLLERR | EPOLLHUP on disconnect, and switches
printer_reset_interface() to wake_up_interruptible_all().

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index b0f4a0baab34e..54aa8d5173a09 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -806,12 +806,23 @@ printer_poll(struct file *fd, poll_table *wait)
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
> +	 * The interface can go away between the check above and this point,
> +	 * with dev->lock dropped, so the status built here can describe a
> +	 * device that is gone.  Test dev->interface again before returning
> +	 * it, and report the disconnect the way the check above does.
> +	 */
> +	if (READ_ONCE(dev->interface) < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;
> +	} else {
> +		if (likely(!list_empty(&dev->tx_reqs)))
> +			status |=3D EPOLLOUT | EPOLLWRNORM;
> +
> +		if (likely(dev->current_rx_bytes) ||
> +				likely(!list_empty(&dev->rx_buffers)))
> +			status |=3D EPOLLIN | EPOLLRDNORM;
> +	}
> =20
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Medium]
Can printer_poll() still miss a disconnect and return spurious EPOLLOUT
while printer_reset_interface() is disabling the endpoints?

In printer_reset_interface(), usb_ep_disable() runs before dev->interface
is set to -1.  Disabling the endpoints synchronously completes active
requests with -ESHUTDOWN, so tx_complete() and rx_complete() wake pollers
while dev->interface is still >=3D 0:

CPU0                            CPU1
printer_reset_interface()
  usb_ep_disable(dev->in_ep)
    tx_complete()
      list_add(..., &dev->tx_reqs)
      wake_up_interruptible(&dev->tx_wait)
                                printer_poll()
                                  dev->interface < 0 (false)
                                  setup_rx_reqs(dev)
                                  READ_ONCE(dev->interface) < 0 (false)
                                  return EPOLLOUT | EPOLLWRNORM
                                    <-- spurious readiness
  WRITE_ONCE(dev->interface, -1)
  wake_up_interruptible_all(...)

Both dev->interface < 0 checks still evaluate to false, so the woken
poller calls setup_rx_reqs() during endpoint teardown and returns
EPOLLOUT | EPOLLWRNORM.  With EPOLLONESHOT this disarms the watch, so the
later wake_up_interruptible_all() is ignored and the disconnect is lost.

This also contradicts the commit message claim that a woken poller catches
the disconnect at its first test in printer_poll().  Setting
WRITE_ONCE(dev->interface, -1) under dev->lock before calling
usb_ep_disable() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798246576.2665-1-z=
eroxjacks@gmail.com?part=3D4
