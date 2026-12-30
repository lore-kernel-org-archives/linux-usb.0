Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648616;
	b=Ri4WBRotCLgq+gZJRRowdpSBSWuQWgUrZsCxkaORZxnvAtyXZdhYi+GwW50e8cE0Zaeg
	 NBj3ty3ZA4l9QZ6YC7u49CdRGMUn0zXq6idleMTAt9qYk6b4NWRoeK9nclYEkCLswWZgW
	 +zbKNkO62CCSxPpwBR4d7UY/OQeWAXlyHOfszCiuawNpHzZiQTonrUk2xDDw7MmhIfBD1
	 xQFtD1f0pCtsDIpxQ2t9u5zw6+Gcrl8KKzpo//fiipup/NzvmCDnXMoPQanMjte8EEkJo
	 U5zro0a/M94lbpyljkMDfPNOtYSU9gbC8waAPPR2VUXQVLBCaWDPkGS36tdUZ+8Wl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UgQRcCm3wYS85g+/npCYZ5ie10DCogYwps+l7wiZ6X4=;
	b=VaPSHHQumUotjUwaSmDpztacTHt0abCfZUQfHoVH8b/HmZ0DX58ckCfDCPd5MdveklWE
	 /G115AG2hRRaN7jYkBAzm8evol3bDDfiFHxXRu1P1MM0V56MuXSSdIvv9MX8u7+RVpLmu
	 xbdtnIYgjYJVPJ9e9f33pdq54QWRpYaNnLmbuzO1lm6O5rhPGpmM/+J2oS40bvMpEy5RJ
	 2/Gz5GyPO6K9ft0BPrqR2KQssSd+eLjhuyI/xY8RXbmBrYz/QzOlcoazMEMqlSKRgYtEz
	 ndzQGFtspoWarhmjR3BKU+hXDmKPqutd3rNj8a5eRQygl3Q2qBZVCEvWvvayfA9qCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seGtNMfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8280606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seGtNMfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED77A1F000D9;
	Wed, 30 Dec 2026 16:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798648615;
	bh=UgQRcCm3wYS85g+/npCYZ5ie10DCogYwps+l7wiZ6X4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=seGtNMfAB/U1svtfDGNwytptyQ6nzBF0NRU2jNhQPYVAr/1YG7u4FpOgHc84lNhph
	 Qd2cyFRf+ZlNhyZYHzipnSwXfLRIlrnjx9nRji6dZF8RUzIyEe3LlSxEU6PIpZkYkf
	 zhyE6ot3446IsNxwU7kyXrfLkYHqUZWiDx60k0Vo=
Date: Wed, 30 Dec 2026 17:37:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Ginger Li <ginger.jzllee@gmail.com>
Cc: khtsai@google.com, nkapron@google.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: u_ether: Do not read port_usb after
 dropping the lock
Message-ID: <2026123006-trolling-gurgle-4253@gregkh>
References: <20261230160846.624714-1-ginger.jzllee@gmail.com>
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
In-Reply-To: <20261230160846.624714-1-ginger.jzllee@gmail.com>

On Thu, Dec 31, 2026 at 12:08:46AM +0800, Ginger Li wrote:
> eth_start_xmit() reads dev->port_usb several times after it has dropped
> dev->lock. gether_disconnect() clears the pointer under the lock, meaning
> that the dev->port_usb can go away as soon as the lock drop.
> 
>   CPU0 eth_start_xmit()             CPU1 gether_disconnect()
>   if (dev->port_usb && dev->port_usb->is_suspend)
>     spin_unlock_irqrestore(&dev->lock)
>                                     dev->port_usb = NULL
>     ether_wakeup_host(dev->port_usb)    -> NULL pointer dereference
> 
> This patch first holds what the port_usb while the lock it held, making the
> subsequent reads local.
> 
> Found by an experimental static analyzer for concurrency bugs. The patch
> is manually written, with partial textual assistance from Claude. The
> bug was examined through source-code inspection.

But you didn't use checkpatch.pl on this :(

Please fix your LLM to always do so.

thanks,

greg k-h
