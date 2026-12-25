Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230731;
	b=ZMN9iDfMUg+6aWui14LYCyXd0JcR7ReFBmAxBeAOdgMqcqjNwxLLGRw1iPFeIYCf4+gS
	 NVLF8x3Fbh23R46rtN1tSgNU7CNFxA8sATPix/ITLo5/aI6X1qVDNGzk8Fa1vzDpAz88P
	 PgYre43vuOzFkXFIyHTttkv/DhxyrzwGWhS90K0TtmVWsgbUIwkXiyhNgJigZIl6yHh2V
	 xk+dk9c+g02/eFM9Hd9a2bfM7xGz8uD4prWlA4x6iCoL1UUeH3uNYZfGDqxQv901XC37k
	 tFuyp7at9meozH+dvIxtdvLIwiZ01fYZJRbDMIzPYlWB6dBOH7iQTwljzMHDbmr/+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nPHB0yj6PwD6lLzy4r/3CirTu6eVGND/+SMMJt5Ow9M=;
	b=hCK9/O7CO27HBedBZxly127MShO998oz886iuUaMZErQLiIgEC1fVD88Aqj1+c7LgsDC
	 rsyAGh0dOcakbR0CIl6ceUdyd+IukrFMsnyEXhnmu0zJBmoZV3cF32Yc2sc2qJr2Ss9YB
	 aheLpcD5EhFqZ3VrHExwHsp+HioqPDKJ62PJ/Wsl3CW8WvG3ooGrtKZ12Q8CymXioCecw
	 sdOBbMwPRVoC8qzmLkJCDqCZuy0Ynpf2ktZwSlyRwR7VLT3cvr5yOrtW/+SinbTdqsu9X
	 RH67/gF2u+Hdzn/HuTSouJC5JTz5CCoqO6/PAsi5JDGGYMtEa2ZXUghgxol/e93dQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcNTHGGU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A40606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcNTHGGU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8382E1F000D9;
	Fri, 25 Dec 2026 20:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798230730;
	bh=nPHB0yj6PwD6lLzy4r/3CirTu6eVGND/+SMMJt5Ow9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CcNTHGGUtKCuIyjDN6wpxyeTJYA6isW7Gwvg/Qy2UQHAbuN+1IqaHKHwxEY4vpUyE
	 eLH1tpp9SrXlUPGEfcZaScazLm/fXgW5ZyefnM5bEQsMbpktyP7416z2Sp0ZIiqipn
	 dekO2Ru/dYNYRd9IyKDvFawgioh5euj6HwGFRCeC43ojIlAnkUS2AVjLn2h4TO9cwX
	 /Z5AdgkGR5e4wzXIT5w6jzFXcefwlvLT3vf0QReRgThWTQO2zbNpqJtom8pHDFuxI3
	 2t1fr2yxlMAgABTfyEPbleo3shuhaWIg6P3bPRau7DnIL4rmI8Z2R2TD+YE9tQ7YUS
	 hiNoQGMV2uB8g==
Message-ID: <sashiko-outbox-288439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] usb: gadget: f_printer: report the disconnect to
 pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798228699.4490-5-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
 <1798228699.3530-1-zeroxjacks@gmail.com>
 <1798228699.4490-5-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:32:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_printer: commit message and comment misstate poll
  wakeup path
--

commit 1f226b5895c8c8877c6c63e249572d0e7fc63f3f
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: report the disconnect to pollers

This commit re-checks dev->interface in printer_poll() after registering
wait queues with poll_wait(), and switches printer_reset_interface() to
wake_up_interruptible_all().

> The registration is also
> what brings a caller that is asleep in poll(2) back to this function
> when the queue is woken, and printer_reset_interface() now wakes both
> queues, so the second test is where that caller learns that the
> interface is gone.

[ ... ]

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index f8735ebcebd0c..02d5560e78215 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -805,12 +805,25 @@ printer_poll(struct file *fd, poll_table *wait)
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
> +	if (dev->interface < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;

[Severity: Low]
Are the commit message and this comment accurate about how a woken poll(2)
caller sees the disconnect?

printer_reset_interface() sets dev->interface to -1 under dev->lock before
waking rx_wait and tx_wait.  A woken poller re-enters printer_poll() from
the top, so the first dev->interface < 0 check already returns
EPOLLERR | EPOLLHUP before reaching poll_wait() or this second check.

This second check is only reached when dev->interface goes negative while
dev->lock is dropped between the first check and the second lock
acquisition, preventing stale readiness bits and a missed wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798228699.3530-1-z=
eroxjacks@gmail.com?part=3D4
