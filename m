Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621451;
	b=cSaFcFbM6zrKLAZ7ZP5HzFyB7D9A4lu/dTW6vkJqpi3WXYIIRclgFqqM2+/9cCEdOavJ
	 PA5F6c7DAmLJwgjPViP+X4F9Ets+BWM3i5vVyTj03pL9swOlQQ3EfbEB0yvkwG8zsicMD
	 QhFT0x+Lg5hYwfejAlpl14FforUyK4MQB7sxYOdAMKE2qOdOd4VzKnXIE2w8VNPE9uJxB
	 VvSPJK8c4SM+3hOCjI+5YhrnIxvw2d9Z4XicC55my5TMmiasZGC5Kc0NZFQ2uTFPvYCY0
	 tlvnns0iBvfApizablIcks/FidXKf1hBrfrxko/bDG0SLIktlZ26zo53pSe+XPGHuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621451;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cM/YAVMzu2fgJSU53q527+8dk++GsY5GaIUZJ+/NvDM=;
	b=wdoCz/Nomokh6G/TUR2xMdYeoJYl8UZGhDAitEhsY/1DXUeEzTAMa52zBxxJ8irxTKgd
	 /KXdqM+6gI3bL6hv+ZxQrv1WC2Kff+lqQMM49yOjEQ1XuYy7RjYdx8gk4y9VHQm21xcq/
	 9uKamZ9ANbci1a98NPd/+faaVqnsueoLONK3Ng8LEKdM9WRkQPX9/6E2b9uQxFfdoBPrn
	 HS5S2jUd0dDz2oclVXEHJkzcfa6l//jMti7A+fSMgAZIwUXwCRvNOM4KjY/myv0Z6XarR
	 W0DIeRaLnc5fzTROrKfAqFwF1DvleXbVwwhQUPiByt+A5Q+t4OlmUJQyHISZ0mRVfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H9evRWbZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59976606A31F;
	Wed, 30 Dec 2026 09:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H9evRWbZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C1B1F000DA;
	Wed, 30 Dec 2026 09:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798621450;
	bh=cM/YAVMzu2fgJSU53q527+8dk++GsY5GaIUZJ+/NvDM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H9evRWbZYlK6w826nTb5UcKvN3NMziMcERj3UsDr8C88jumGg6T+ljBphR2zq6jkK
	 PHLgZUnWSYnDltwoUZ5s8Qs7W01eexlGXKavUoWAlU2ISs4UahdbAEEkFjl7BYt1Yv
	 0c/DVcTEvIUyzew7NbqNs6JiJJyJr+9u+Ucov+fg=
Date: Wed, 30 Dec 2026 09:49:39 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ziyu Zhang <ziyuzhang201@gmail.com>
Cc: Juergen Stuber <starblue@users.sourceforge.net>,
	legousb-devel@lists.sourceforge.net, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking
 reads
Message-ID: <2026123044-nag-tactics-7240@gregkh>
References: <20261230083558.85512-1-ziyuzhang201@gmail.com>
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
In-Reply-To: <20261230083558.85512-1-ziyuzhang201@gmail.com>

On Wed, Dec 30, 2026 at 04:35:58PM +0800, Ziyu Zhang wrote:
> tower_read() holds dev->lock while looping until read_packet_length > 0.
> On disconnect, poisoning the interrupt-in URB wakes the reader without
> producing data, tower_check_for_read_packet() clears interrupt_in_done,
> and tower_read() re-enters the wait while tower_disconnect() blocks on
> dev->lock before setting dev->disconnected:
> 
>   tower_read()                     tower_disconnect()
>   ------------                     ------------------
>   mutex_lock(&dev->lock)
>   while (!read_packet_length)
>     wait_event_interruptible_timeout(
>       read_wait, interrupt_in_done)
>                                    usb_poison_urb(interrupt_in_urb)
>                                    mutex_lock(&dev->lock) /* blocks */
>   interrupt_in_done = 0
>   /* loops forever if read_timeout == 0 */
> 
> Convert dev->disconnected to bool, set it with WRITE_ONCE() and wake
> read/write waiters before taking dev->lock in tower_disconnect(), and
> check READ_ONCE(dev->disconnected) across read, write, release, and
> poll. Register wait queues via poll_wait() before checking disconnected
> in tower_poll() to avoid missed wakeups, keeping the lock/unlock barrier
> in tower_disconnect() to wait for ongoing file operations.

Are you sure you need to change the type to bool?  And why not just use
a real lock and not the WRITE/READ_ONCE stuff?

And how was this found and tested?

thanks,

greg k-h
