Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880786;
	b=AsxHAtxCn4lm05xBJ3Yph1nxkImgcMrzKSDrQsLDoH5e5oCyEFWvpWWKZCTCvCneB2jm
	 /5t0KZHxNqxcVF9o1g9vsaFFgQ0zfi/Pxz+2c8MfG4VPZMX2rOL7kjlnRd8Fg/gCRNcMm
	 UJJyTgIrtjrAb826AzDaNpiKIrg9xXVWF25fCRgMhJBXdfTiZx+U1/ZuoAuEdn0ymgTNg
	 Ifel6yOFiZqHamPgQFAX2MeZHbi9FaR1MaXRpfOMmzJT8hY4/0wTlhYBIyCe9csjnNQSl
	 T5LgNvcwtw8Xjq7gju77FLN5Nd/3QVClYE8++CzIQwiTeHZUGgVGxNBtSPgbH3+/wcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
	b=LjLSe4nqGydArjpdBxpfjmnBfsZ9rR3iBTEB8uU7KB/ln2724iwe15kKoJakJqIKrZB0
	 4A7OwJL1DR9SZetElzpz/r3UEcC8b5A06YqCMl95OynRYigDeRd/mogGican0SGNV0NXm
	 LJSeeQ6B47n4JFdbujn5Wly6tKAxOAHz2/TY9Q2nAYNvIydOB2ofxFzApYdHUFy8nz7vV
	 F+QxaAnt62Xaarqsy2DLxEBW4ZKZg5NXyZoIgz8+Qm7bHsMlEYsUbTJ/2yBt+hgI3HJeK
	 2O12kCMcEqX4bT3BM9mSQIF3ZbRwH6Sl+ZDM47BxQwE6/NTHUca/azf00hXj5K+JYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="I3ngL8/G";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E56F606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E56F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I3ngL8/G
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9545d18b1bdso121913485a.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 11:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797880784; x=1798485584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=I3ngL8/GlOau0YH+WXsNLQ+JoMgJ9xuc5N7WMDgcQiiRyqv3yyjq6BtEVvpbLlgQ1x
         pUOb6CUiivs8Hw5Alkv8XU1ySZi+orEfG40vq2lfbZR7REBbQ+D2n6xg/FIgLcQe/6tf
         YyibDxzMHhzJxvi2if1qcL05WothR+Z81naVpMTLytgVDBuqhN847F8pqq9MZNv+1rGz
         Sb0SaYWcBoH4/3ydLtTVNbV14uwnN7OOJ/K4z22g4LRR/nLPlf2TyZ0/+DU60aH/+h0F
         dgwgMOxF+fTeWx1i4d2SYqYdi33X61vwEIisQLuzANfm9/2PrEbdT9NZLXkCXxUaHm7h
         Z1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880784; x=1798485584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jj4CGbu4hmuUZER5ih+M7JBFr6LIItjB8lb5fIiM4jA=;
        b=wMvZlFusKsbTIPkeVGKP4i2tGyB2Y3ntbraJc6pXL+HxSLyyI+UQmQxy/BwDWSDZi6
         E9Vh/Ru9/IyDpF46FsHsDgM0lxllx3B5fIB32nZl4kEJrm8IXGFQv4+at358rnDjUL+o
         ZrKkgH+pXjkPKnExEXYhjMOxVlexOSoT40mob90E864xPSyjzIFPm+8exkYt8juzz4fL
         1k2bdOZsqxGSE/ba7shuTUTZZXto5mk2MbJgIkY1lHm1KVmY1gmP/eF75GIyrSHOX7GS
         BnrxIfLzRdD5YeANA835rde4fC31IdssfyglrExnR/9RersANDMVwla35phzwtAU/3Fz
         fcwQ==
X-Forwarded-Encrypted: i=1; AL+hErHf3yqCgYfvdFizbG0oIj7EGOEXnq9l8cZsbqSGBF9yWN4zB8lVAOjRELgPzgGkIurwP6lDWKVD4jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrDwCGPAYox7nejgPNGgeD4qffi0VSY0GI+L/g5RCkM7xv8aH+
	GTdFgP25SYRwV0CYPa1dDlpx+msXn9rlo/NFPpHcxedX/H0oR5drENdZGoSkmiS4Xw==
X-Gm-Gg: AZFdTZdsNLegejRcT4GO88ci/NUdOaIB8qJG8h+VvLar/QHz5GklPkO0wOngsR6xobG
	wG3kED9Hao7R194S+CK0v+f1K4B4cmg2/cPswxZkdCCHrnxEKvpCPxYTnxJQtgyFyl2iin6ywU1
	xzcFsMyM8cVoLQgvJu2aFqpCdgfXpNeyqm0AuTOU1/4B+LCDVMg0WT2e2liQUZWIRQlMKnJRMGa
	WNU+401whrgkKT0L4kuCKBNqY6ytK0AJPrjyZv4CjTnyrvfnTiqbzjT/hZuqOGkhsIr1ERVrRwU
	Ok9j6AqSeDL5taIcHSkxnuuQX7c4MdnU5ahQKpiF01xoPH2UEiu+q3ultLaHWYC+OCcEqMqjwDO
	aK5J0rV41drtbddiOONOKlVxRQejFwhf0ved1JORJR9raObMzNG34mKJQljCksyz/ucHlUfE7zo
	DPKF9BJHRldLbK3axNJtDoI7TX9O1z6JrnALEGmVZj8pYe+Mh19KE068gUSjRxhKhcyMMSFf5U9
	wTcJmOeEYEeNMbwPHTXzl9qMW4L8M30Nwnt8yg1J89G0FN+xsUuZmDr8a7X+8CxeDLjQdiMa2yq
	mY9iGj4qDVO4zDy/UkFz+dL6YXqdBOGW9dbRFT1MYdO+iQiBA+uf6q7j8iB7u1B4m/kZ8pQwLm5
	6r6PuMVJhmXfSNmuFaoackdVxce7+j0EiJtT4kwg=
X-Received: by 2002:a05:620a:230a:20b0:93f:5ab9:fda7 with SMTP id af79cd13be357-951de08a300mr1133123985a.42.1797880784183;
        Mon, 21 Dec 2026 11:19:44 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm614293985a.24.2026.12.21.11.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:43 -0800 (PST)
Date: Mon, 21 Dec 2026 14:19:41 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> For a delegated control-IN request, ep0_write() prepares dev->req and
> copies the response from userspace with copy_from_user() after dropping
> dev->lock.  A control request that arrives during that unlocked copy can
> point req->buf at dev->dev or dev->config, letting copy_from_user()
> overwrite a descriptor buffer, or supersede the transfer that userspace
> is responding to.
> 
> Copy non-empty control-IN payloads from userspace into a private buffer
> with memdup_user() before calling setup_req() or leaving STATE_DEV_SETUP,
> and count setup callbacks in dev->setup_generation so ep0_write() can
> discard a superseded response after retaking dev->lock.  This eliminates
> the copy_from_user() race window, leaving only the unavoidable window
> after dev->lock is dropped to call usb_ep_queue().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

A few comments...

>  drivers/usb/gadget/legacy/inode.c | 69 +++++++++++++++++++++++++++++----------
>  1 file changed, 51 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index f2047e9c0..024bae89f 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -143,6 +143,7 @@ struct dev_data {
>  					ep0_req_queued : 1;
>  	unsigned			setup_wLength;
>  	void				*ep0_req_buf;
> +	unsigned int			setup_generation;
>  
>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  
>  		len = min_t(size_t, len, dev->setup_wLength);
>  		if (dev->setup_in) {
> -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> -			if (retval == 0) {
> -				dev->state = STATE_DEV_CONNECTED;
> -				++dev->udc_usage;
> -				spin_unlock_irq (&dev->lock);
> -				if (copy_from_user (dev->req->buf, buf, len))
> -					retval = -EFAULT;
> +			unsigned int	generation = dev->setup_generation;
> +			void		*kbuf = NULL;
> +
> +			if (len > 0) {
> +				spin_unlock_irq(&dev->lock);
> +				kbuf = memdup_user(buf, len);
>  				spin_lock_irq(&dev->lock);
> -				--dev->udc_usage;

You should keep the increment and decrement of dev->udc_usage around 
this memdup_user() call, just like the code does for the copy_to_user() 
call in ep0_read().

Also, add a comment explaining that we need to allocate kbuf separately 
in order to prevent interference from a new setup request arriving 
during the memdup_user() call.

> -				if (retval < 0) {
> -					clean_req(dev->req);
> -				} else {
> -					if (len < dev->setup_wLength)
> -						dev->req->zero = 1;
> -					retval = queue_ep0_req(dev, true);
> -					if (retval == 0)
> -						retval = len;
> +				if (IS_ERR(kbuf))
> +					return PTR_ERR(kbuf);
> +
> +				/*
> +				 * Reject the write if a new control request
> +				 * arrived while dev->lock was dropped.
> +				 */
> +				if (dev->setup_generation != generation) {
> +					kfree(kbuf);
> +					dev->setup_abort = 0;
> +					/*
> +					 * Do not overwrite STATE_DEV_UNCONNECTED
> +					 * or STATE_DEV_UNBOUND.
> +					 */
> +					if (dev->state == STATE_DEV_SETUP)
> +						dev->state = STATE_DEV_CONNECTED;
> +					return -EIDRM;

It's not entirely clear when dev->state should change to 
STATE_DEV_CONNECTED, and the driver doesn't say much about this.

My feeling is that if the memdup_user() or the queue_ep0_req() call 
fails, the user program isn't going to retry the transfer.  It'll just 
wait for the next ep0 event.  So dev->state should be changed before 
either of those things happens, right at the start of this hunk, rather 
than here.  That's approximately what the original code does.

Also, I don't really see any benefit to clearing dev->setup_abort here.  
That flag means a new setup packet has arrived since the user program 
read the one it's responding to, and this fact remains true even after 
the -EIDRM code is returned.  (Of course, the same reasoning applies to 
the code at the start of this function, and the two places should behave 
the same way.)  In the end, the only difference it makes is whether we 
return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
reading the next setup packet, so it's not a big deal.

The rest of the patch looks okay.

As for Sashiko's complaint, I think we can agree that this driver is 
meant to work properly only if the user program doesn't make multiple 
concurrent accesses to the ep0 file.  If you want, you can add a comment 
to that effect at an appropriate spot.

Alan Stern

>  				}
> +				if (dev->state != STATE_DEV_SETUP) {
> +					kfree(kbuf);
> +					return -ECANCELED;
> +				}
> +			}
>  
> -				return retval;
> +			/* Pass 0 so setup_req() does not allocate a buffer */
> +			retval = setup_req(dev->gadget->ep0, dev->req, 0);
> +			if (retval == 0) {
> +				dev->state = STATE_DEV_CONNECTED;
> +				if (kbuf) {
> +					dev->ep0_req_buf = kbuf;
> +					dev->req->buf = kbuf;
> +					dev->req->length = len;
> +				}
> +				if (len < dev->setup_wLength)
> +					dev->req->zero = 1;
> +				retval = queue_ep0_req(dev, true);
> +				if (retval == 0)
> +					retval = len;
> +			} else {
> +				kfree(kbuf);
>  			}
> +			return retval;
>  
>  		/* can stall some OUT transfers */
>  		} else if (dev->setup_can_stall) {
> @@ -1500,6 +1529,10 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  	u16				w_value = le16_to_cpu(ctrl->wValue);
>  	u16				w_length = le16_to_cpu(ctrl->wLength);
>  
> +	spin_lock(&dev->lock);
> +	/* invalidate userspace copies started for an older control request */
> +	dev->setup_generation++;
> +
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
>  			/* Cast away the const, we are going to overwrite on purpose. */
> @@ -1508,11 +1541,11 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
> +			spin_unlock(&dev->lock);
>  			return value;
>  		}
>  	}
>  
> -	spin_lock (&dev->lock);
>  	if (dev->ep0_req_queued) {
>  		/*
>  		 * An earlier ep0 request is still being submitted or
> 
> -- 
> Git-155)
