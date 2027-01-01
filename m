Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818737;
	b=rWGFHaivl8ZuEjB67dgIydnhef1U24oSYZ8lUV1KQAJFgUyyYijMP8IbugZUmJgFZsLY
	 d5YxzghUSpBRJIJP8hAAjKW3R/Hw1dZpCtDTJ3Qu6dYrqn6vG0bDRKYlJLZrVIYzPxHms
	 TGGc9yI7eiCxQQVYTfSe4ZT3W3SlWmuXoywqAhUGvLshG55EIU1sgtmMT/gdxXgL978f6
	 bIf97RJpV/5l8ubN15qOcNGwTOXKEmFoNQGzHTewrh9fNoa0h76yzHCDkiMU6kkcu/SfN
	 +8v2fLmaKEzA/ucWjjxvejVxa6Jcfe4uAkWNfkFkdoCIVlncu/vShrNTmvVZBcrnpQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ATQY8J/Pm0ZUe66PP80DwtfdEuRugQq6cJ1yEJzK6bA=;
	b=KSEEu9aimM/8DePkDKTjcjDyunf65rnn+ljKzFaN65xUq++dyue20M7pUZxcra6l2URy
	 96Y9waoUPvT35TkfVjNnUDUw1hsXN3XYRWFUInwLWrghCskVgJlhbaQGilykuLgkXOyCi
	 ikewtW+RI489aphWBJKgPuUDhrtjV1QyJknYLp5hA1aU3ZNq0AIs8W5XaXCR7SxgT3TyD
	 ouiqww95I4j3wmodt0qkS5W9ln5FlwtqpamCqsdfqCog3I6YPI1982zf3ZZibJi2fviGB
	 ZUx+H4a9vOMBjo+glkC9hRNFlhBB5lbM8p4PL20PcxIAxf1QPOM1S0KER8rNrMKAaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKkJiM52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD8C606A31F;
	Fri,  1 Jan 2027 15:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKkJiM52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A051F000C4;
	Fri,  1 Jan 2027 15:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798818737;
	bh=ATQY8J/Pm0ZUe66PP80DwtfdEuRugQq6cJ1yEJzK6bA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IKkJiM52zqt5ynd2ZcTRhD3e4DyfL5e1rjgvQZVSFfnzBuCODb40PYZAEgd+dqid8
	 2jam3EsfGdC/uXS3Gt6bV5m+wlWcn/mLtI3qnIJH2897XiYd24q5kx9EluHdgnWb5n
	 dpMUH16bEePqVpy8ywiAzdSebRvbEeKONNZ2G6h0=
Date: Fri, 1 Jan 2027 16:52:49 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: core: add smp_mb__after_atomic() in
 usb_hcd_submit_urb()
Message-ID: <2027010157-fineness-trapdoor-177f@gregkh>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>

On Fri, Jan 01, 2027 at 11:42:27PM +0800, Yang Wang wrote:
> usb_hcd_submit_urb() increments urb->use_count with a relaxed
> atomic_inc() and omits smp_mb__after_atomic() before
> usb_hcd_link_urb_to_ep() checks atomic_read(&urb->reject) under
> spin_lock(&hcd_urb_list_lock). On ARM64 and RISC-V with queued
> spinlocks, spin_lock() is acquire-only, so the increment of
> urb->use_count can reorder past the load of urb->reject. Root-hub
> submissions and zero-length/PIO transfers also skip map_urb_for_dma().
> 
> usb_poison_urb() and usb_kill_urb() both execute
> atomic_inc(&urb->reject); smp_mb__after_atomic();, unlink under the
> separate hcd_urb_unlink_lock, and check atomic_read(&urb->use_count) ==
> 0 on wait_event()'s fast path. Without the matching barrier after
> atomic_inc(&urb->use_count), either call can observe use_count == 0 and
> return while the URB is still linked and active, breaking its
> idle-on-return contract and risking UAF.
> 
> Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
> in usb_hcd_submit_urb(), matching the existing barriers on the submit
> error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
> usb_poison_urb().
> 
> Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA mapping routines")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Verified against torvalds/linux 4282ca8931bb and checked under an
> AArch64 ordering model (before: submit sees reject==0 while poison/kill
> sees use_count==0; after: prevented). Not run on ARM64 or RISC-V USB
> hardware.
> diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
> index 7869403..445ba3f 100644
> --- a/drivers/usb/core/hcd.c
> +++ b/drivers/usb/core/hcd.c
> @@ -1523,6 +1523,8 @@ int usb_hcd_submit_urb (struct urb *urb, gfp_t mem_flags)
>  	 */
>  	usb_get_urb(urb);
>  	atomic_inc(&urb->use_count);
> +	/* Order use_count increment before reject check; pairs with usb_{kill,poison}_urb(). */
> +	smp_mb__after_atomic();

This feels wrong, are you saying that after every single atomic_inc()
call you have to make a call to smp_mb__after_atomic()?  If so, then
why not:

>  	atomic_inc(&urb->dev->urbnum);

Add it right here :)

How did your tool find and test this?

thanks,

greg k-h
