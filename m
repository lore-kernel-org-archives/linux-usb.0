Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842783;
	b=SCJe6ThYZjJ0zBJLtZ9sfy1L2PmUrPyEEqA+b/aPwP26EZWD6XPlEzMcjMWc6E6Vjwxn
	 vNxruXkr26ENtyD+0I+k/eNVPtDLJpNgzZxseJRGE3aFmjOcCiGF5LpSMhyjSisOetTxq
	 xkUhkhuyR0Zos4ZrolUKhQL8PUekA8O4ESQpK0WBe9WWF6wa6QtEs5g1yECGayQG65vWZ
	 H02aXe6O7BtEad16MFPJ815Ao0qAeJXO7GmnF+++akR3kozABsk2O0Lz/E2hpmU8Ri6pO
	 qqFEBdjUGUQWTcK6kXzjfgG9ltaHdDNjLP1RsUBZa7g7TUh9IjpMdoy0+TjszuH9aiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HOrRZF9ztvRbYTe31nuGpeQ4XQozrOjTP4y3/slccbU=;
	b=NPTCcVGbbFvs07ltl36jTPKG3KfhAXZ3IkvXNcDFfV6UJlmcq0u2QS0emEgKbwm3TSWU
	 deuJeuPW5/QRQdnUh+fc5ee4voQUeWdYkRxvqIfCJKiy4Bwk6xcFT2w4Al+XKysDqKzU0
	 shNuXBfXmyKx5+LStVxUnILdpL0xoSaYfTBVUBTNGD/kZPLsQkuhg5zjxv1W0Y4Scd47H
	 fZdShy/vWMpNYClYHZ43yq4LK3UqAJWhLiVXmyZv9G/KyGsW+rw9vWDVXfIAby8f8bszE
	 rVbFwsgBzmyRUgl07n5BPbYahYySkEC5ldcIJAL23xZT5YFUxJld5jkUPRX/bqqLmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=N1SJX8iS;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E870D606A327
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 18:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E870D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=N1SJX8iS
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e297d7a51so7681381cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 10:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796842782; x=1797447582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOrRZF9ztvRbYTe31nuGpeQ4XQozrOjTP4y3/slccbU=;
        b=N1SJX8iSBHH1k9j1/HcBdFf2XpCDvbCOF4s/N4TvQtCno4awNdnh/YbYRt49IkD+sN
         am7g05sZWsOLLmZ9JCneEycxNAogsscgl+2nND7H9nOaCVCGNhHNQp09urbxqZatk67A
         lSXOJob2XjCDLZsiN3VDZemlCy63ZuGm4NYilj5Ff72zwaekxRmQLZMw17qJZzfUngda
         7wekKPIkB22kadlOCx/w6CoeeYu9tM8rsgEe9LxhXGXNNC1jV1PfaY9H5Uizqqk0lWUB
         WUUTIWPrp+6IoZtKfFuA0CWxdBE9bhel3Tj76VRW3GrYuMcHjvM8KfUeh81vQvcN/R/J
         XgvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842782; x=1797447582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOrRZF9ztvRbYTe31nuGpeQ4XQozrOjTP4y3/slccbU=;
        b=OFzZQ3oRNpy9UFl2GdHqsmOfA5pOLqbytfn9BEKTt5t+VbAakOxUc7kCWwYWtOQe9Z
         IxDu6ZdjEZpFhCQiVby0qTvuQsGoTAAyGj/zt3W5IB+oFXyGjKGo/M5v8iAXcnVrie9g
         L4LmupggIa2H5fAn+pke/fawgaLIOZVHzzXGzddgXYNFJJFngwncluggYiOstq1hqMdK
         r57t0a027qAp+wvQXuCAEKyeul1CvsN5FT42eyPZuCf8OBI5PxIbqx51o9HcqrkAem2l
         T1vOjnmf599LWgfQZ3S8KEcUE+Q/RLTV+/mZ4kb+Dv7gn7KcpZ0Ihpr+xLqfC50l6VrB
         gUOg==
X-Forwarded-Encrypted: i=1; AL+hErEJ3op5sJT1kWne5YaSKc6IoBl+XrhtOfHBf3ZgKAjyfKcmH5OhalArkKd6dRQZ4BTvdXsDpSolYW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aLWRJ2WyiF1fmMHrN1001Uhlo6lgszz2Mv1AR2uGfEm4dJ8Uc
	d+VOHimHMYS4MYSSPsJTYnTTwntlxnS5DOjLJ/L5FAtpQ0WgMHF7MZfLWZ0c/vqYMg==
X-Gm-Gg: AZFdTZdEsvJ6aXGofYMlXDb+3+5qiIC2yVLome0yFuF5Q7WcPDSScxz0EGikopOQWH7
	EQnwN1pxPCtSwbNO3FdwvS4FG5ak0jedLlBaCrn8DEZnhNIiDsfH3ukU8+UsGtC2iSgzOH5LolL
	pG1Z20HxExsY3szCl8ZXtVPvQ1RRdQmS650IrhbFjW4Z7W88QhMULORIqZLaKsDwAyddGyODsCA
	j+FoomS7rPuD23i9cW4z1krc2EkKnh1k7tXqVFGYnz6Tx81GeG8O235oubttZly47Ub/VvTvhfR
	WoOAWCsouiTOOjkgsPwmK7TnkqsztpJeWwylb+eAVVLfXoI07cmDIqXgXlZCZ6sx21mH23ZNrgm
	mxFbLRHghwXf5usXJEXF6E4MX1bRcRN4MsTqJZcy+W6Bl0czYjSvwlxY5GFHb2wrTxu5lQ8yaDl
	b0k0jqb183AdsYBCWJa2kUjfxe6X9l2p9EBAAEQFD3qrs80DdUYXHPsSdK7XbaFqmAUaBK00TUy
	F0ukgqmtXeQNIo8oBoQI7kbXSm5tzBPU6lswpREPrhuN+RwTPQKRUYSIewaO6LGEoFKpKhU+3dY
	BaqElVgHg0m1951XwS3JrmVvXMeQsC9SOYJvrqiFk0vXC7ixOai0X51mqcKQ7T2jnLbC89g=
X-Received: by 2002:a05:622a:401b:b0:55d:3721:872c with SMTP id d75a77b69052e-55e7da79ed1mr58964951cf.72.1796842781730;
        Wed, 09 Dec 2026 10:59:41 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c46d438sm28017661cf.19.2026.12.09.10.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:59:41 -0800 (PST)
Date: Wed, 9 Dec 2026 13:59:38 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v10 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <bf96954b-9eb5-4af3-9e50-fcb7b9d17b60@rowland.harvard.edu>
References: <20261126-gadgetfs-ep0-v10-0-8add6d9cace2@gmail.com>
 <20261126-gadgetfs-ep0-v10-2-8add6d9cace2@gmail.com>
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
In-Reply-To: <20261126-gadgetfs-ep0-v10-2-8add6d9cace2@gmail.com>

On Thu, Nov 26, 2026 at 09:44:52PM +0900, Jing Lin via B4 Relay wrote:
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
> with memdup_user() before leaving STATE_DEV_SETUP or modifying dev->req,
> and count setup callbacks in dev->setup_generation so ep0_write() can
> discard a superseded response after retaking dev->lock.  This eliminates
> the copy_from_user() race window, leaving only the unavoidable window
> after dev->lock is dropped to call usb_ep_queue().

A few comments below...

> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---
>  drivers/usb/gadget/legacy/inode.c | 65 +++++++++++++++++++++++++++------------
>  1 file changed, 46 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index 911419a4e..a0dc350a7 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -142,6 +142,7 @@ struct dev_data {
>  	unsigned			setup_wLength;
>  	bool				ep0_req_queued;
>  	void				*ep0_req_buf;
> +	unsigned int			setup_generation;
>  
>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -1319,27 +1320,50 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  
>  		len = min_t(size_t, len, dev->setup_wLength);
>  		if (dev->setup_in) {
> -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> -			if (retval == 0) {
> -				dev->state = STATE_DEV_CONNECTED;
> -				++dev->udc_usage;
> +			unsigned int	generation = dev->setup_generation;
> +			bool		zero = len < dev->setup_wLength;
> +			void		*kbuf = NULL;
> +
> +			if (len > 0) {
>  				spin_unlock_irq(&dev->lock);
> -				if (copy_from_user(dev->req->buf, buf, len))
> -					retval = -EFAULT;
> +				kbuf = memdup_user(buf, len);
>  				spin_lock_irq(&dev->lock);
> -				--dev->udc_usage;
> -				if (retval < 0) {
> -					clean_req(dev->gadget->ep0, dev->req);
> -				} else {
> -					if (len < dev->setup_wLength)
> -						dev->req->zero = 1;
> -					retval = queue_ep0_req(dev, true);
> -					if (retval == 0)
> -						retval = len;
> -				}
> +				if (IS_ERR(kbuf))
> +					return PTR_ERR(kbuf);
> +			}
>  
> -				return retval;
> +			/*
> +			 * Reject the write if a new control request arrived
> +			 * while dev->lock was dropped for memdup_user().
> +			 */
> +			if (dev->setup_generation != generation) {
> +				kfree(kbuf);
> +				if (dev->setup_abort) {
> +					dev->setup_abort = 0;
> +					if (dev->state == STATE_DEV_SETUP)
> +						dev->state = STATE_DEV_CONNECTED;
> +				}

Why not do these two assignments unconditionally?

> +				return -EIDRM;
> +			}
> +			if (dev->state != STATE_DEV_SETUP || !dev->setup_in) {
> +				kfree(kbuf);
> +				return -ECANCELED;
>  			}
> +			if (dev->setup_out_ready || dev->ep0_req_queued) {
> +				kfree(kbuf);
> +				return -EBUSY;
> +			}

I have the feeling that some of these tests can never succeed.  If the 
generation hasn't changed then setup_in and setup_out_ready can't change 
either, right?

> +
> +			dev->state = STATE_DEV_CONNECTED;
> +			dev->ep0_req_buf = kbuf;
> +			dev->req->buf = len ? kbuf : dev->rbuf;
> +			dev->req->length = len;
> +			dev->req->zero = zero;
> +			dev->req->complete = dev_req_complete;

What's wrong with calling setup_req() instead of doing all this by hand?

> +			retval = queue_ep0_req(dev, true);
> +			if (retval == 0)
> +				retval = len;
> +			return retval;
>  
>  		/* can stall some OUT transfers */
>  		} else if (dev->setup_can_stall) {

Alan Stern
