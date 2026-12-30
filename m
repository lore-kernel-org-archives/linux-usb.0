Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636682;
	b=Z7J1mj835oy54oVC6UZg84CLy35iS9TqlQ6FGyJ6Te5hw6QIw3lVUO055D1JPYGqJLIb
	 FELEbA0ejbnjDKg37uC76x0E5uw7roUe8vNzorPIxQVE5GKCiJy6Zj2jwlJCEdGyICgLq
	 VE2a5WhxmSDJHHt8NoNf0yaF8rvRWJP6qFUisH/LPEjnKyMvCaYN4d8WL2EjdwANH8oJJ
	 cwCMtvJobdRXo4khlN0lu2btlGPJTjhM5YFOptw5SI8GzZxFIGmF8LTLW0e03wmGw3jlv
	 H7e3HQM80S67/gig0QqDtI28S2RTEPzA/DgAkRjIS5gqsoiID8TH207bOfQTzOfp6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kKsLfPGF9lFjESh6+iHHsE83oOHF/FVF5Od3bUMs26Q=;
	b=M6VC7KyW1pyAam80MpriK7CgK4PhoMBBSOzQSxWsX1GHiWh33xmQYWzJa9bUlzAkllmV
	 sH7llNWKOsYsWsxoS4D7zZFgE6rdKxZx3lg6xETtsnUBlUbilEoNYX2APd80qSk1RLAG0
	 jo3OqvlkNMBjJ+qEqjhyN7oYraL9WcpfKs/1HsyK3tg+ZaXAMaC0V3BKbYKInn/xzdZWb
	 rfE2lNCIrFccdQu0WMnLJP4QxqUoEdhWAJEB5l3HFoNNQDCwuREx3uqmXTX77KVtM2zea
	 64Zi5mTEfKn/s/llY20EJyrWSe/nkDuaCoq5Yd6ULq+PBRV57TKVcbtF/TDc9qA246A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rqDrwYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262A2606A335;
	Wed, 30 Dec 2026 13:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rqDrwYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A231F000D9;
	Wed, 30 Dec 2026 13:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636681;
	bh=kKsLfPGF9lFjESh6+iHHsE83oOHF/FVF5Od3bUMs26Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2rqDrwYQ9/n54zWWmORZV5LYFyhBCHGZAZINYBISbK3qy9KWRQncOnQ1F/nQq3WFu
	 xsfggHhiJKJNWA+J5VqTe/kVWEzbearwr/f5Z3gkub4p44JdoZR8rYIFZjvH25vl1V
	 CTnyTeNJ+RMUhhF7UdzqSH6O+umSvUaSWOPxyfHQ=
Date: Wed, 30 Dec 2026 11:14:17 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: ziyu zhang <ziyuzhang201@gmail.com>
Cc: Juergen Stuber <starblue@users.sourceforge.net>,
	legousb-devel@lists.sourceforge.net, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking
 reads
Message-ID: <2026123056-succulent-obedient-f9c3@gregkh>
References: <20261230083558.85512-1-ziyuzhang201@gmail.com>
 <2026123044-nag-tactics-7240@gregkh>
 <CACPoYJxR=3BbU_9FQe5quXrK99N_37Xu+tTRzvjyx6wnbh4_Aw@mail.gmail.com>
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
In-Reply-To: <CACPoYJxR=3BbU_9FQe5quXrK99N_37Xu+tTRzvjyx6wnbh4_Aw@mail.gmail.com>

On Wed, Dec 30, 2026 at 06:06:32PM +0800, ziyu zhang wrote:
> On Wed, 30 Dec 2026 at 17:04, Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 30, 2026 at 04:35:58PM +0800, Ziyu Zhang wrote:
> > > tower_read() holds dev->lock while looping until read_packet_length > 0.
> > > On disconnect, poisoning the interrupt-in URB wakes the reader without
> > > producing data, tower_check_for_read_packet() clears interrupt_in_done,
> > > and tower_read() re-enters the wait while tower_disconnect() blocks on
> > > dev->lock before setting dev->disconnected:
> > >
> > >   tower_read()                     tower_disconnect()
> > >   ------------                     ------------------
> > >   mutex_lock(&dev->lock)
> > >   while (!read_packet_length)
> > >     wait_event_interruptible_timeout(
> > >       read_wait, interrupt_in_done)
> > >                                    usb_poison_urb(interrupt_in_urb)
> > >                                    mutex_lock(&dev->lock) /* blocks */
> > >   interrupt_in_done = 0
> > >   /* loops forever if read_timeout == 0 */
> > >
> > > Convert dev->disconnected to bool, set it with WRITE_ONCE() and wake
> > > read/write waiters before taking dev->lock in tower_disconnect(), and
> > > check READ_ONCE(dev->disconnected) across read, write, release, and
> > > poll. Register wait queues via poll_wait() before checking disconnected
> > > in tower_poll() to avoid missed wakeups, keeping the lock/unlock barrier
> > > in tower_disconnect() to wait for ongoing file operations.
> >
> > Are you sure you need to change the type to bool?  And why not just use
> > a real lock and not the WRITE/READ_ONCE stuff?
> 
> Hi Greg,
> 
> I changed it to bool only because READ_ONCE() and WRITE_ONCE() don't
> work on bitfields.
> 
> Since disconnected is only set once, I thought I could avoid adding
> another lock. We can't use dev->lock as is because tower_read() holds
> it while waiting for data (and tower_poll() does not take dev->lock).
> 
> I'll rework this to use locking and keep the original bitfield in v2.
> 
> >
> > And how was this found and tested?
> 
> I found this with a static analysis tool we are developing and checked
> the relevant code paths manually. It was compile-tested only as I don't
> have the hardware to test it on.

Please test it on the real hardware to ensure that it works properly,
otherwise why make this change at all?

thanks,

greg k-h
