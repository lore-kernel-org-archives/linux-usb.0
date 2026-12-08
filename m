Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689924;
	b=kCvKZ65bPxtGy2uk4CX2InEbhncvstOCykTliHTwuLyAY8Wzqk/i3NnkOij+GFPbBLD1
	 9ZIESAKseSxI6cQqGQ0cHW4oFg/rJbMxhaQJ/JO2JgvkuwrLAmJ3eQc+iUMpacdG8mbnf
	 zKDLk4XgvUhaVCbe+L00Sr3hUsVOzCwVAq4UPDOrKQYMFTdqtI0CzMQPrs/x4pRdgoLZg
	 Tcfx0FwQPE4BUfr65GKcJ2AARdnTrTf1/At4O2nnmn/8jXNQN5v9s8PcuxiITVILDny5E
	 IekLEnmtZA61GaINk1SbhiAGAObmYT8pBhQqer3n7LnfrZzYK03zUYpaX25CM/3scFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kGNZfVFW126TzcBwokQFTlzKN3CKBOSYMsBt4XaOzoQ=;
	b=brQDhzPTyHrqXB7W+jClR7vn9THly9FXMAkwz3ekWYit/Fn9C6mZiSLwVrROmd+bD9ta
	 XOF+cAanbH7112gCDOkqt4dyFtoZ1RBUsJwV7pRG9olCMRNn8Zrs8Jfn/K6DsoAlNtlT2
	 2H3ClgS0+qLrl014O9y1+/ynbkJjQU//bYDl0uxQnvXiEzO9PslIsumDtlgLmAkzFjmiG
	 12SsNz7u+Jf1goIwiNZ5/qY59l8BHblFO8L2DtrSKJd6XtqiLHkzz7YnsiWDETqTJ8UlU
	 yPGE9N/LkTHxg7B0itpYezmFuFWTYxCkPZxZ7JVvPqsILbfcp+eRlFEFrGR+3MxQ6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vbqu2TdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E999606A692
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 00:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vbqu2TdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA431F0092B;
	Tue,  8 Dec 2026 00:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796689924;
	bh=kGNZfVFW126TzcBwokQFTlzKN3CKBOSYMsBt4XaOzoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vbqu2TdBe5euN4mDQYQ2U4ic1NjxhkQGlYGbZ3PUE3gbMP7KX2JA/X+d7mw01BvkN
	 0cz28DiMkf9F1WQQIKWykhCTn7KqsJ8NEfaS7otxnhUbaTp5iyVaERzVBzJgMsSLgk
	 /7KxPy6eR92cpv8rPCv/xiRoMza1klVxLf7Z1I88=
Date: Tue, 8 Dec 2026 09:32:01 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Message-ID: <2026120849-revered-scooter-2c67@gregkh>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
 <2026120820-overlabor-plentiful-8e1d@gregkh>
 <179668897404.24219.9430274615838262356@gmail.com>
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
In-Reply-To: <179668897404.24219.9430274615838262356@gmail.com>

On Tue, Dec 08, 2026 at 02:16:14AM +0200, Ibrahim Zain wrote:
> On Tue, Dec 08, 2026 at 08:58:21AM +0900, Greg Kroah-Hartman wrote:
> > As much fun as this is, are you actually testing this with a real
> > device?
> 
> No.  I do not have printer hardware.  I ran the driver against dummy_hcd in
> QEMU with KASAN and DEBUG_LIST on, and it never reached the window this
> change is about, so I am not presenting that as a reproduction.  The
> analysis below comes from the code.
> 
> > WTF?  We don't do work on 6.12.y, we work off of the latest development
> > tree.  Please fix your development process.
> 
> You are right.  This version is generated against 36727e33dc6a (master,
> 7.4.0-rc6) and built there.  Nothing in it comes from a stable tree.

What "this version"?

> > Using an atomic is not a good idea.  Please do this properly as this
> > should all be handled under an existing lock, IF it's really needed to
> > do this in a locked fashion.  Otherwise be sure to verify that this is
> > doing what you think it is doing (i.e. does it need to be atomic as how
> > would it ever not be?)
> 
> The atomic is gone, and the counter it protected is gone with it.  Every
> access to that counter was already under dev->lock, so it bought nothing.
> It existed because the previous version moved the link onto tx_reqs_active
> from before the unlock to after usb_ep_queue(), and then needed a count to
> cover the hole that opened in printer_fsync().  printer_write() already
> links the request before it drops dev->lock, so that list cannot miss a
> queued request.

Please slow down.  At most, do a new patch every other day, otherwise
you will overwhelm reviewers.

And as you are just responding with the output of a LLM, this goes to
the bottom of my pile, sorry.  I'll get to it someday...

greg k-h
