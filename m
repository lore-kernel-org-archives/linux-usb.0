Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803000;
	b=la/E4iuOxIegAOsL/LrMiivZIbUgZFFi60E42S/A+HS5gu/0HaFqGJk0BrSUtV2E42db
	 1DjgCKHezFWE6/Tgp/RaY0ysxPs+mUJY4uME8mUROUmRWAoNc49UFmystEqAn3ZP7qV4J
	 ZCYDXGSaC7k0o8+NZ3aG+KgTRc3xPKtZosW+K3bXBXdR7w3z7Y6UrZmBtLUo1CeofA+GT
	 iGmTLYSW0ffsU/K+c1vU7pPBFRq/rXS60/rVyEXExH8bdgXCkCxJpUndrkuJh4IXc9eJY
	 KHwt/bI6SsxNpNNFrt4yFRqwByxbXjC0CVBgpRPW1PznJcDtZQRMGCufwzu1yoQsbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jz8zmVTO4LfPt/XPwvWiU1jGEZYmWXp92ABqRuDkZ7c=;
	b=zhzr7QwjW4fjn4jIqS/0YrnGLK9x0fOXPtfnqvQu3vlYaGV5ERDbcebgQVeuOmxp4z2f
	 2UbHvNOMKjaHjMwKNTkcfEG84OorVFH2eYZwFPbIlX9I1HUOVaQr0aW1xTcZYwbbeW25F
	 cKvVrY46GbczDkMwoi5mmRD+y2HWnYWWVHbe4jHyI1tt2DoD2/7mkCG39KPlHP9WgedGf
	 mtzpV5XW3QX8kkWLvAhIR7bfP9nKy+KWkamJ3yOAzj6qdBMQvArmkEaQ9kiFXcnNWHhEH
	 0LN8dtLutbl+yewN0pE7DD4Yg8xRHKH/ZJxNyVIAzt72CkbZokosuZ701Gni6XSH0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TA6t0eoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041E4606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TA6t0eoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767711F00936;
	Wed,  9 Dec 2026 07:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802999;
	bh=jz8zmVTO4LfPt/XPwvWiU1jGEZYmWXp92ABqRuDkZ7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TA6t0eoOR9O+1EUR0oXtXITOeNqavpcnBfEnkD9NCvD5b+53EQJovwZv+6PJO9I4O
	 Y053Y/b1inGpcuenHrHvV4D90FzNHGpgzZLfw8Rl2Z4tG7kwbXNbMei6EyLYRThJdB
	 KR53Jw1FHSbtLlKJdkdXz0Ny260Gozrrm2YxBwhcl7bQRjQwvy7fAAaEEXiMLuhe48
	 Ec2M/57mwkxX/QBBpEPBdr5Vnx3gOBUVY5dhPzV/ujrq/otJHGOhvnjFmyMkuZbbER
	 FEQWd8cx0ecbW7Jo+0+3gz5IdlFv91n/Fl3kGO7A+LfvC3/pPtfQ+5qXAv5oqKyYv7
	 m43XVYh82Rx9w==
Message-ID: <sashiko-outbox-258296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179680185898.1194.13769482070931973403@gmail.com>
References: <179668897404.24219.9430274615838262356@gmail.com>
 <2026120849-revered-scooter-2c67@gregkh>
 <2026120812-confess-perfected-e348@gregkh>
 <sashiko-outbox-255471@kernel.org>
 <179670987917.958.10145658306122598159@gmail.com>
 <179680185898.1194.13769482070931973403@gmail.com>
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
Date: Wed, 09 Dec 2026 07:56:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: f_printer: missing tx_wait wakeup on
  printer_write() error
--

commit 6c4210d6fcb9cafc40d86f7b2c6f43436f1b0f49
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: leave in-flight requests to the completion handlers

This commit stops printer_soft_reset() from moving requests off
rx_reqs_active and tx_reqs_active, leaving in-flight requests to the
completion handlers under dev->lock.  It also wakes tx_flush_wait in
printer_write() when a failed usb_ep_queue() empties tx_reqs_active.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..dea5c507881e2 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -696,6 +696,8 @@ printer_write(struct file *fd, const char __user *buf=
, size_t len, loff_t *ptr)
>  		spin_lock(&dev->lock);
>  		if (value) {
>  			list_move(&req->list, &dev->tx_reqs);
> +			if (list_empty(&dev->tx_reqs_active))
> +				wake_up_interruptible(&dev->tx_flush_wait);
>  			spin_unlock_irqrestore(&dev->lock, flags);
>  			mutex_unlock(&dev->lock_printer_io);
>  			return -EAGAIN;

[Severity: Medium]
Should this also wake dev->tx_wait when returning req to dev->tx_reqs?

Now that printer_soft_reset() no longer drains dev->tx_reqs_active, its
wakeup on dev->tx_wait can fire while dev->tx_reqs is still empty, before
printer_write() puts req back.  With q_len set to 1, a concurrent
printer_poll() can miss the wakeup and sleep indefinitely for EPOLLOUT:

CPU0 (write)            CPU1 (soft_reset)       CPU2 (poll)
printer_write()
  pop sole req
  add to tx_reqs_active
  spin_unlock(...)
                        printer_soft_reset()
                          usb_ep_disable(in_ep)
  usb_ep_queue() -> err
                          wake_up(tx_wait)
                                                printer_poll()
                                                  mutex_unlock(...)
                                                  poll_wait(tx_wait)
                                                  list_empty(tx_reqs)
                                                    -> sleeps
  spin_lock(...)
  list_move to tx_reqs
  wake_up(tx_flush_wait)                        <-- never woken

Because dev->tx_reqs_active is empty, no tx_complete() will run to wake
the poller, even though dev->tx_reqs is non-empty and dev->in_ep is
enabled.  Calling wake_up_interruptible(&dev->tx_wait) here, as
tx_complete() does, avoids the hang.

The copy_from_user() failure and dev->reset_printer return paths in
printer_write() have the same missing dev->tx_wait wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179680185898.1194.1=
3769482070931973403@gmail.com?part=3D1
