Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926505;
	b=K1PFGVp8olXPZtpyJwmx6xA5mIU4wM+nl/bdAwc/WFBk2WUzEKalKERgvw28rmJ2dHSx
	 jpL8Kke4izDu848HaG23QVeq8GfwpS9lHLcZOGL2Q1itrBQkXmy0RTU/sEx0kUW8bJYf9
	 Z5C3MdKpyEqsVymqDbE4QBKrYGG7rzmCpEgxwoHMpBJdFwTUFEc1dl6Bpwax/RENdz1Z7
	 6qe+mUmtcWpFE1GADR/xPRG8H4+qcQIdTrQM7rZjfJSD7gHhTQe1H+8mR+KnJYZEVDBbM
	 xRsVkOCykgKzrGdCpSI0St0ZojUCwDSbBxHptw4Ld1qhMc7IC101BQ9ht3ni/0ZemmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=24j/Q62VP1Ru0FmbvlplrrU1AfuW0ILkqo3E/WVf7Jc=;
	b=Ru8UKDGfdgwoQajXhqr412Ai4uQ926grGM8wvtmAtjEj01+f+AoUfFoRdLqJ7lESLjGi
	 8SMX/glMLrukvw35kukDonLIaDzlTUCG3sdSwEsQXJ5tCIuT/Xpl5yyB42gDFBf5AQ/NC
	 3oBPldT57fpwOkaQ9CofovwIp0WFQonidrhpAySgQyUWzhgor/rPLYnN609wqIBOUooy1
	 0zTf0YZE4kfWMCMl9vdnl4n2ARvl7Ci1WDj4wrqGMjHveHorPykJM0T6/P9tkmQnGRUPI
	 xZq+14FxINVcUsOx+Ltx1PUyTuq5pfzcyC/xfaFz51u+1sD9bBCW/X8ZC6TYOtxVWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HSk+4lG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DC2606A336;
	Tue, 22 Dec 2026 08:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HSk+4lG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3941F000DA;
	Tue, 22 Dec 2026 08:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797926504;
	bh=24j/Q62VP1Ru0FmbvlplrrU1AfuW0ILkqo3E/WVf7Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HSk+4lG8lilL4jNs99JUAPdxJdhRMvfVsT4qX/6lDl/+EpkmUmE0CNdAGZOGKTkd3
	 BeCcFfub+mfzorLYlADD0Q0xEd9fpz6FSRfyhaUtEYWlvxMk460Uw7CynRsRMI+8Zn
	 p9jySqeISuRWSbJK0B0tLyWsteRo32lrdVa4qv2A=
Date: Tue, 22 Dec 2026 08:51:40 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] usb: renesas_usbhs: deadlock and atomic-context
 dmaengine_terminate_sync() in usbhs_pkt_pop()
Message-ID: <2026122254-filled-penknife-e865@gregkh>
References: <179787571613.243262.2098244453874417388@whu.edu.cn>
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
In-Reply-To: <179787571613.243262.2098244453874417388@whu.edu.cn>

On Tue, Dec 22, 2026 at 01:55:16AM +0800, Keqin Zhang wrote:
> Hi,
> 
> During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
> deadlock and sleeping-in-atomic bug in the renesas_usbhs driver when
> usbhs_pkt_pop() terminates an active DMA transfer with
> dmaengine_terminate_sync().
> 
> I am sending this as a bug report rather than a patch because simply
> dropping priv->lock or switching back to dmaengine_terminate_async()
> would either still run in atomic/hard-IRQ context or reintroduce a
> use-after-free against usbhsf_dma_complete().

Sorry, but we don't deal with hypothetical issues like this when you
can't duplicate the issue and don't have a patch as we are flooded with
real patches for real issues right now.

Please test on hardware and provide a working patch, your LLM can
easily create one if needed.

greg k-h
