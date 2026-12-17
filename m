Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497789;
	b=Wsz6youVttvUgj8ySvMcY4KEC+lAHhVZO399a5GxxZ1+ie036g8rNrh3c/tJuExKLbzk
	 p4VD3uFhRiXqyDCqpml+ORksj+fQ4ka3lIMM/3h+nFxyKTOjsXbGzh4A9KGtmjeCTjnwU
	 C39ABy5pMYWmimZPFDL1+hn9C3o/VYdOW478+rlug56xKn6O+0tzzKsKERyfWgkJJfG8z
	 4QSPlWrW4WsfkTD1czcKxTj6AY2n/EdWxMcTRfGuP1ngzd4/u4WokH1NU5aUsqhQTfoV6
	 syBVG4WAP4uGYBKQJ87ywD7gwkWcDbBBpEgXJ+ALgTveO22L6DWmzZRNc8P1VRU3xYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KdrJMtLU8XgbRpoCSjZ8zMMO9Uw3tUklXY5Vsikoy0I=;
	b=GCzpulP06fC9oOp2Dzj7+ufM/SFPXuhEE1IjDh1KzxFzHIo3Z8cIPnBPPWcvzoJFCc7+
	 r9M8T8M1JhBCpTqKCj5oA3B/EYkCIvpSA5g551akBIkPs3qXcCixCnrX4CF1ZnHVae0KN
	 UdGxCmbRZ0cPUxiPKIQqhgF3hqJ+xLLiZAQl+ejE/BWA6xWHGIfQTN0BGOpQqRLid+hBp
	 Gvxv++0YbsuDbMnYqfDkspSQby33K7vYu5mh4bJ5Cmsl5hVrHzO0qRlIGnubSeTzlnRF5
	 qPFSzjM2yrLIWmrlN+Fwwxtd83QG2iaSPuKZvr+bNvkCKg8fL1hU0GdhhXIll4XeapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ygabk5oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1BB606A33F
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ygabk5oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8751F00936;
	Thu, 17 Dec 2026 08:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497789;
	bh=KdrJMtLU8XgbRpoCSjZ8zMMO9Uw3tUklXY5Vsikoy0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ygabk5oVKxsR/WkE8taBUhjQnOHNb5PXQ3jfI6zM77taUCZRvg1SL4p5O/FotH0/O
	 Cj7s4jSGhb2ih1tSn/gce8dBc31WmphsobmbmeAt/X3xw4xBiTWKzc4GBmJwbfhEui
	 1cqeLvgBHL7Qg+8cMIXT9T8usici4glL+elJSE11fmc5I5bQHkkrdnGNapobfA32TD
	 SDLk15hy5T94I3Ovz9K4GKlSTas/mbZf9hALjsmhz5tNZWjLm7Z641QXkSnW4wD0Vb
	 Skmwvnjf5Jf0ALQC4IKfsAEC6hJOEt1eQfTcRUzaHPIe+o9RlYhtXIUt96VbzmKMDJ
	 mBpDZ1CubVwdA==
Message-ID: <sashiko-outbox-274835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: defer mm teardown during AIO
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Thomas Pampackal" <jeff.pampackal@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com>
References: <20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 08:56:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_fs: mmput_async() breaks !CONFIG_MMU builds
- [Low] usb: gadget: f_fs: missing Fixes trailer for mmput() deadlock
--

commit 02bdce29c562305e3eb0f387731539c9a1325c00
Author: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

> usb: gadget: f_fs: defer mm teardown during AIO completion
>
> FunctionFS supports asynchronous I/O requests that are completed
> through ffs_user_copy_worker(). For asynchronous reads, the worker
> temporarily accesses the submitting task's memory context to copy
> received USB data into the userspace buffer.
>
> The FunctionFS memory-lifetime handling keeps the mm_struct valid
> while asynchronous requests are pending. During completion,
> mmget_not_zero() acquires an active reference to the address
> space, which is subsequently released using mmput() after the
> userspace copy operation.
>
> If mmput() releases the final active reference, it can trigger
> synchronous memory teardown through __mmput(). This teardown
> calls exit_aio(), which may wait for outstanding asynchronous
> I/O operations to complete.
>
> If these operations require completion processing on the same
> ordered FunctionFS workqueue, the worker can become blocked
> waiting for work that cannot execute. During USB gadget teardown,
> ffs_func_unbind() waits for the FunctionFS workqueue to drain,
> potentially resulting in a deadlock.
>
> This condition was observed during USB gadget teardown, where
> ffs_user_copy_worker() was blocked in exit_aio() while
> ffs_func_unbind() was waiting for the workqueue to drain.
>
> Replace mmput() with mmput_async() in ffs_user_copy_worker()
> to defer final memory teardown to a separate kernel workqueue
> context. This allows the FunctionFS worker to continue processing
> AIO completions without synchronously waiting for memory teardown.
>
> Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

[Severity: Low]
This fixes a deadlock in the mm lifetime handling introduced by
5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling").  Should
this include:

  Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")

> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/func=
tion/f_fs.c
> index d003f85156b0e..6507be3e262ab 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -883,7 +883,7 @@ static void ffs_user_copy_worker(struct work_struct *=
work)
>  			kthread_use_mm(io_data->mm);
>  			ret =3D ffs_copy_to_iter(io_data->buf, ret, &io_data->data);
>  			kthread_unuse_mm(io_data->mm);
> -			mmput(io_data->mm);
> +			mmput_async(io_data->mm);
>  		} else {
>  			ret =3D -EFAULT;
>  		}

[Severity: Medium]
Does calling mmput_async() here break !CONFIG_MMU builds?

mmput_async() is only declared in include/linux/sched/mm.h and defined
in kernel/fork.c under CONFIG_MMU || CONFIG_FUTEX_PRIVATE_HASH (which
depends on MMU), with no stub when disabled.  Because CONFIG_USB_F_FS
does not depend on MMU, !CONFIG_MMU builds will fail to compile and link.

Since CONFIG_AIO does not depend on MMU and struct mm_struct already
contains async_put_work unconditionally, making mmput_async() available
on !CONFIG_MMU kernels would resolve the build failure while keeping
this deadlock fix there as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084715.2146=
163-1-jeff.pampackal@oss.qualcomm.com?part=3D1
