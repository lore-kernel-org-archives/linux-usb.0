Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687906;
	b=a+PvniM24cGVzBZZAN8+qh79XX5fMNYs8RIbozuoaj2Im9MmH3spNejCAzIFVSv5Y5fM
	 ntArkCfS4AuZzCiLWqM6HFAHvT1DnDxDQ2+cr/HDzMxHVNclGURkRwVO8Eo92EowNWjKx
	 SEGbOVTOA/p03kW9XU9WtSpiiOtu/hD5YB+pvwcpnljrvGotprOTgdfBjzQ9Ko3XuFLxL
	 DKN27Ef9TEe6Imk6HYuwtQcIg4JYXxnrRriVGTdSJUXtrlXdDtFR9gacfv9fmNJOHIUEh
	 sRYMxUa6Lvya8xIn57vIz820sUDOgDwevjpUF4JfXA0iBpIHg5ZDsSNiYoDvphHhYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687906;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gxHP9rzSaItAVc9gIWp6LrOitjFq7TY2m8ZTT9yEiT0=;
	b=KHoZ9UWbiseEXpG7QgYhLzO8DZ9n1+q8ufmBCT34QZQoRExMUHzEOesm1Oshh1i42YND
	 xxa7FqfM5PLc7tZjIjQ0mQbCau2/mS3JN+szshQvWVOurJvEutMa3NsxwfUh95hNODsJq
	 YBiFfsU/17Vnu597GdtR7eppmdx993qZhHt4uCyPC3/FrgO66Jhjb1lZneaI+NRE2gTGc
	 2y+Ip9/16YrL+G9xn/3niDCd+RaoiluYTm2QC30sLlh6V1wrmognhettjm7Hx2TJEGbs9
	 k0XpZUrpshDQXmIEF5erCc7Yog/PpBVcRPH345b8VRlkwyMSj80r2YxXuGVFp+46cIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HB+HdjL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C865D606A32D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 23:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HB+HdjL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A041F0093B;
	Mon,  7 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796687906;
	bh=gxHP9rzSaItAVc9gIWp6LrOitjFq7TY2m8ZTT9yEiT0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HB+HdjL57M113vRLew6CyuLiqAe2TQiwkbbpX/XcTLIZ0oXfDnPHbZFznOwFJpxRo
	 fRBO8MMvs0NQqxVreXGJoGTs5+CWW/04ci4N+6ZbbU4Fs4kvgfxp6vEoYGtcNhP1c1
	 szvFk61lGWYeCD9Og9yyudOopXzpojQGSPofLJgc=
Date: Tue, 8 Dec 2026 08:58:21 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v5] usb: gadget: f_printer: close the soft reset races
 with the data paths
Message-ID: <2026120820-overlabor-plentiful-8e1d@gregkh>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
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
In-Reply-To: <179668436158.980.10879697130268249718@gmail.com>

On Tue, Dec 08, 2026 at 12:59:21AM +0200, Ibrahim Zain wrote:
> printer_soft_reset() disables both endpoints and moves requests between the
> free and active lists.  It runs from the control request path.  printer_write(),
> printer_read() and the completion handlers use the same requests from the file
> operations and from completion context.
> 
> printer_write() put the request on tx_reqs_active before it dropped dev->lock
> to call usb_ep_queue().  A soft reset in that window moved the request back to
> tx_reqs and enabled the endpoint again.  The write queued it anyway.  The
> request was then in flight and on the free list at the same time, so the next
> write took it and copied user data into the buffer while the transfer was still
> running.  printer_write() counts the request as in flight under dev->lock
> before it drops the lock.  It links the request onto tx_reqs_active only if the
> completion handler has not already returned it to tx_reqs.
> 
> printer_fsync() used the request lists to decide whether data was still in
> flight.  A request that is between usb_ep_queue() and the active-list update is
> on neither list, so fsync could return while the transfer was running.  It
> waits on the in-flight count now.  It also stops taking lock_printer_io.
> printer_read() holds that mutex while it waits for the host to send data, so an
> fsync waiting for it under inode_lock() sits there for as long as the reader
> waits.
> 
> printer_soft_reset() drained rx_reqs_active and tx_reqs_active itself.
> usb_ep_disable() completes the requests that are still queued.  It does not
> wait for a completion handler that has already started, so the reset could
> move a request that the handler still owned.  rx_complete() could then put a
> buffer on rx_buffers that setup_rx_reqs() had already queued for DMA again.
> The reset leaves those lists to the handlers.  The RX state and the
> reset_printer flag are updated under dev->lock.  The flag is set before the
> endpoints are disabled and again after them.

As much fun as this is, are you actually testing this with a real
device?


> 

> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
> ---
> Changes in v5:
>  - diff generated against 6.12.y.  v3 and v4 were generated against a newer
>    tree and did not apply to 6.12.y.

WTF?  We don't do work on 6.12.y, we work off of the latest development
tree.  Please fix your development process.

> @@ -78,6 +79,8 @@ struct printer_dev {
>  	wait_queue_head_t	rx_wait;
>  	struct list_head	tx_reqs;	/* List of free TX structs */
>  	struct list_head	tx_reqs_active; /* List of Active TX xfers */
> +	/* TX requests handed to the endpoint, completion still pending. */
> +	atomic_t		tx_in_flight;

Using an atomic is not a good idea.  Please do this properly as this
should all be handled under an existing lock, IF it's really needed to
do this in a locked fashion.  Otherwise be sure to verify that this is
doing what you think it is doing (i.e. does it need to be atomic as how
would it ever not be?)

Please take the time and redo this by hand.

greg k-h
