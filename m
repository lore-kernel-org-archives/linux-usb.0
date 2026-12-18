Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617517;
	b=Lcz6xjbwQ3YipZxJ9DI6MkAfiojuMGaetqzGVYQUePfjTwh7Cf/zrN/dbPrTXGx05sck
	 XGEFccOAHSAX9oDWiTJOd9Ru81wCz526ZzTJrqoIuuZSON43zSYR0lBnBqMMN0hHJhYSW
	 MXzbF4ic+6VqoA2BC7IL5wmJIT9G0JdrHoV5Y81LMvwGWt18gEjYeJfXHtPNEAeGX5ZGL
	 e5JKFH5if/ytenAF4jKLdBZ8pvR4Du4NBCjUtdpUSnl2dH0K0C9p1ewLrGvuRr+GQ/wAb
	 PuNAzsigRcSreehfxwP6QCFuc90Leg5nWnUZ2fiL2x+UhOX4gL39y1RhpWBEoho/6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7PfE5paxkdnNhfLouVcAy8TJFgKx3vxRdR8OgsxzBMQ=;
	b=iM5Z2sJ0TEa3bdBhm6AylS9T6xsvc5DGgLOVuXHyQ9HCU6yqzUMU5K9oRR8InWhVoStH
	 DuMUadiKijel9uqDKMzxJCLb6SMbue3EWaf3AdN1Wk50PforhrODTCR5oRd+ZtD3qqUJQ
	 P7ivXxZnj8aPCpsdhQUbdE4i2IXNN6QIRyP4xRjfomvQTvrMAjtqRRjnDAe3hhWMZdHsH
	 GnXdQcNy1HbKXMUx46bdJtcUD/1EiexNwULMW8kXxRXf5GY5UQzbvH+zbwlFf4Dj1otEQ
	 cZ+1ddaLoBYzWPa3P9OC7+Tp2VyTgezcBUsgU5DBGls4Hjr+ItgelupO4lF3NdKHXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2hq7XdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC09606A331;
	Fri, 18 Dec 2026 18:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2hq7XdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1CE1F000DA;
	Fri, 18 Dec 2026 18:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797617516;
	bh=7PfE5paxkdnNhfLouVcAy8TJFgKx3vxRdR8OgsxzBMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2hq7XdDdB1uhk0gFxoKaZ3lgr1ZsX4JjBr9LrqHMcBrSaBVGZ9phrPGFAZ/ytq2W
	 csF5lSXbjcfy9AT9Dl+anwjyooXpY5EZnJLI36Ul23wByHghszDD+hNI5Z987TBnWX
	 lAyIcdRPepH9CvXjpoICP2XRi8lpjXWfrtFwMQMk=
Date: Fri, 18 Dec 2026 19:11:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Serhii Pylypchuk <sergiydjan@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: fsl_qe_udc: use GFP_ATOMIC in ch9getstatus()
Message-ID: <2026121843-confirm-despair-7e0e@gregkh>
References: <CAM6ZSYzoZGp2M7hPH2qJoiQAg5QZueRKzAjw8f-qGu61yR95TA@mail.gmail.com>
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
In-Reply-To: <CAM6ZSYzoZGp2M7hPH2qJoiQAg5QZueRKzAjw8f-qGu61yR95TA@mail.gmail.com>

On Fri, Dec 18, 2026 at 06:24:43PM +0100, Serhii Pylypchuk wrote:
> ch9getstatus() allocates a USB request with GFP_KERNEL, which
> qe_alloc_request() passes directly to kzalloc_obj().
> 
> However, ch9getstatus() runs in hard IRQ context with udc->lock held via
> spin_lock_irqsave():
> 
>   qe_udc_irq()                     [registered via request_irq()]
>     spin_lock_irqsave(&udc->lock, flags)
>     -> rx_irq()
>       -> qe_ep0_rx()
>         -> ep0_setup_handle()
>           -> setup_received_handle()
>             -> ch9getstatus()
>               -> qe_alloc_request(&ep->ep, GFP_KERNEL)
> 
> Allocating with GFP_KERNEL in hard IRQ context while holding a spinlock
> can sleep and trigger a "sleeping function called from invalid context"
> bug under memory pressure. The other IRQ-path allocations in this driver
> already use GFP_ATOMIC.
> 
> Use GFP_ATOMIC instead of GFP_KERNEL.
> 
> Signed-off-by: Serhii Pylypchuk sergiydjan@gmail.com
> ---
> Found via static analysis on mainline 93204efc9; not tested on hardware.


There is no patch here :(
