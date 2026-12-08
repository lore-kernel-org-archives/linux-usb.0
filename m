Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747676;
	b=Q/BKLPf9m3M/lGeM4r5eX+aWJRBCLMsc1BMg/A8nHAxaxz3Gj3NbSbY6vtZvFEliw52k
	 OuBQmVC0f3EJ9v2QWEcH6Z2V+BAF6AOfrTW3rC9qI00gMNOFVXOBQyQ4jm8+2ioVWBhxr
	 VXU0cWkh+/AJGUDeuNDyHdMVCHYwFqWNPu5ZTSD4lNca8mJm6uzVCN9Jke8k5TfG9FRO1
	 jMXxXajrO0GKdDePH1rdMGbs8yetu6JA4MUCRaz34o/K73uF0D4eoP+9dAV/+LZXbrknJ
	 W6SoyPQHBYW+1d0xa24yji9+nh9nyDU7q8Ve4sIPqVwpRBbGnDdJfdd67CxqqFf/AFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
	b=RDFssA06wLTTdxLw+YmOx4TS9EAzMrmtClDP+tiEyG/dqAhZ1If03sD3OAORoASk2koC
	 u6Ud7KI9EEBAAgrpVaS7+w59Mp3WVMyjZx4e8nFUgHdhnqyXt0rFQdFEnOGsycqeOEj0k
	 CrpLR+wWrq7rbZC95lA8Zw3Rl/E3R1PpYIy0WHvFtAKaIGuDPZVYzNkigOLscrDGSNtov
	 sjA6U6fbYDInS0FI8vCrwmSPTlWY0WyvapWetV4ao4Z5kGl3wRUBlyjPTliBiot9O40at
	 deG7iMMvDNBIc7m9xtENAvT7JJ1crwv/M5tIR90vl6Voi7PDfM+tU425gvav2POPn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DTVdxE6C;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEC5606A32F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEC5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DTVdxE6C
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9497a167a6aso120677585a.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796747675; x=1797352475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
        b=DTVdxE6CSLHLdyuRkvKPKEFnW2n+SkjTij5Q9hYgLRUk8RBgt9PSbg+MSHyxF7WHZT
         iGUZMaCmkFHRVF6dH7cCWpHm9tjQzbTq1/mLM1f6QgKrl6cYE4OwQNF87JEusrHdzY+1
         xescSyAYroTh8huGPT5nGJI/G87OGH+e+dd6GbR6fGBhZjEuu2xyMmCYGSsg7YQUJ3Fv
         Wg8zX5qPIr8zPnMu9Y39DL3cv0UjXSDVFPBkx/3Tt6mmGLX1Mc9z/BLy/Bn6UdOGP2Yn
         cKlPiTfvUiAFPMHnSIAdtMyH26TJG3Yws8a15TNHXQM8xDa3j56HzPTv+H9fe1D9FXad
         OQ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747675; x=1797352475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtO5jZ6OLcQQPbkBZg6/l9T1Phpd0M6Y2t9bp6LUOqg=;
        b=1ucx1DqTfk5unIFP1hZPFLA1NMTFnrd8pEgKc5E+yXx2/8T6MneUH8ZtZWULhld14p
         Srbv4Sx/7WGG1Xq/sD6HkGpRHqxPsQs5E9kSEhVo5CeHei+/9EBWjUL8kM2H/KYy14QC
         iHno06KSCHQPUtx9RHEh5rMYuukxCmRCnscXGp7tcPzmkP5PQQbxX2CjD6/u6oRTqim2
         xj74lX+CZkwcNmVeJJ3lds6788kahV7cH9b3m7sA54t0ii0S3l1HWcJwlkawDrOtvuQb
         lzns5qjHL+Y+cHOSFF6pLq3o24VZ39Q6XRRPifI5MNXLH75xuSmg8e9sSqiMWh+gMIRm
         pRjg==
X-Forwarded-Encrypted: i=1; AL+hErFF1O2ovYjz2Nwd5V7rYYjdxKrxKyjildirbuQwOkMmPpncbhgR1kOL4rLgKfbDSzRPqF9A+LImKqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e80TGGS+aq39zu97xybWbI4RnqZHfrosPOYhJYYEGHXWP0FSK
	IwyDgre5fXY1oYLXfq8F5KGrb1G8mqkAEhc04JzXEzCUDZC0qb5sjkJ+k/eMzNLXRw==
X-Gm-Gg: AZFdTZe/sU2LNyv1CNH2l4+/oBJEGEDEtrTUte49aJB2srzzEq9fK/RtWesM7GIXFxb
	6ik5pOyAs4HPPCVUPFvWMYKnduqsIHHVUYIP1esweaX9REeNLlwiS55+0/5HYNO3pEM83i/l+4P
	ccjREXGYo4bHncWEBoEZpeetSqVnbVzOCuZmgfxV8Orp7Bv9/K61lp/eDMJPBQbXhm7smq4uy7I
	zZ3/ch7ErULIf/1Ry5yRPjxF7A96ITnCoLKoawLWhuOt2QcqsFXZ9OooDInGlrwXJw3rzOfQQ8h
	OW/75itbTwHP/lLXQGWHV1Yy8TtpqI4XoEw4l9TnWjOrvfKh9tWeRHooMpqn5wROsEJMBWzoHX3
	m5es9L9/g1SIZnxNexBYGGILCC8U7j2fUuaO6Xob6p0okOHQ8a1ruiKmlX0WH+0T6w84eiMnrP4
	ODLjtKwkaHcyCOGuBFsup3Nn6QHc83yuGJOmizw00KDVqW1SkwAL6OdvkTBSLkvT6mECKDJHeTU
	IHoYpcadXA6Rn+Q3LNCvzM6Uk71XuelThVjHFUAYePC/8rn7uV7kipg2A4UTAb662FVbzlpjA43
	Bv0hKvDS003xvoiM4MCYVXF1Vs+X
X-Received: by 2002:a05:620a:40d4:b0:93e:7ddb:4ee1 with SMTP id af79cd13be357-94ac2e64260mr16713185a.31.1796747674413;
        Tue, 08 Dec 2026 08:34:34 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cd33sm1212416285a.11.2026.12.08.08.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:34:33 -0800 (PST)
Date: Tue, 8 Dec 2026 11:34:31 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v10 1/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Message-ID: <e8969474-ace8-41ea-9812-ff6097ef6345@rowland.harvard.edu>
References: <20261126-gadgetfs-ep0-v10-0-8add6d9cace2@gmail.com>
 <20261126-gadgetfs-ep0-v10-1-8add6d9cace2@gmail.com>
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
In-Reply-To: <20261126-gadgetfs-ep0-v10-1-8add6d9cace2@gmail.com>

I'm sorry for taking so long to reply to this.

On Thu, Nov 26, 2026 at 09:44:51PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> gadgetfs_unbind() frees the preallocated ep0 request after disconnecting
> the gadget, assuming that no I/O remains active.
> 
> With controllers such as dummy_hcd, disconnecting does not necessarily
> drain ep0, so a delayed userspace response can leave dev->req queued
> when it is freed.  This triggers the warning in dummy_free_request() and
> a use-after-free when dummy_udc_stop() subsequently drains the endpoint
> queue.
> 
> Submit ep0 requests through a shared queue_ep0_req() helper that tracks
> dev->ep0_req_queued under dev->lock and wakes dev->wait whenever the
> flag clears.  Track dynamically allocated ep0 buffers separately in
> dev->ep0_req_buf so clean_req() never frees descriptor storage inside
> dev->buf.
> 
> In gadgetfs_unbind(), tear down non-ep0 endpoints first, then dequeue
> any active ep0 request and wait under dev->lock with
> wait_event_lock_irq() for completion to finish before freeing dev->req.
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=c73e1942197af9f54ca3
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

Overall I like the way this looks.  But there are several relatively
small issues that should be fixed.

>  drivers/usb/gadget/legacy/inode.c | 199 +++++++++++++++++++++++++-------------
>  1 file changed, 133 insertions(+), 66 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index cc059a6ee..911419a4e 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -140,6 +140,8 @@ struct dev_data {
>  					setup_abort : 1,
>  					gadget_registered : 1;
>  	unsigned			setup_wLength;
> +	bool				ep0_req_queued;
> +	void				*ep0_req_buf;

Obviously the lines just above the ones you added declare several 
boolean values as 1-bit bitfields.  Why didn't you do the same for 
ep0_req_queued, and put it before setup_wLength along with the others?

The efficiency (in terms of space or time) doesn't matter here; what
does matter is consistency of style.  Inconsistent choices like this
make the reader wonder why they were done that way.  For example, if
ep0_req_queued were ever accessed outside the protection of the
spinlock, that would be an excellent reason for making it a separate
variable and not a bitfield.  But that's not the case here, and
instead you force the reader to expend mental effort trying to
understand something that doesn't have a real explanation.

>  	/* the rest is basically write-once */
>  	struct usb_config_descriptor	*config, *hs_config;
> @@ -984,21 +986,39 @@ static inline void ep0_readable (struct dev_data *dev)
>  	kill_fasync (&dev->fasync, SIGIO, POLL_IN);
>  }
>  
> -static void clean_req (struct usb_ep *ep, struct usb_request *req)
> +static void dev_req_complete(struct usb_ep *ep, struct usb_request *req);
> +
> +static void clean_req(struct usb_ep *ep, struct usb_request *req)

For a similar reason, don't do things like this: whitespace changes
that have no connection with the purpose of the patch.

Yes, I know that Dave Brownell (who wrote this driver originally)
liked to put extra spaces before the open parens and brackets in
function calls and array subscripts, and I've been bothered by them
too.  But going out of your way to change them just adds needless
churn to the patch and makes it more difficult for readers to follow.

If you're changing a line of code anyway, then fine -- go ahead and
remove the excess spaces at the same time.  But otherwise just leave
it as it is.

>  {
> -	struct dev_data		*dev = ep->driver_data;
> +	struct dev_data		*dev = req->context;

Once you've made this change, why is ep an argument to the function at
all?  It doesn't get used for anything.

>  
> -	if (req->buf != dev->rbuf) {
> -		kfree(req->buf);
> -		req->buf = dev->rbuf;
> -	}
> -	req->complete = epio_complete;
> +	/*
> +	 * req->buf may also point into dev->buf, which holds the
> +	 * descriptors; only the buffer allocated for the request may be
> +	 * freed here.
> +	 */
> +	kfree(dev->ep0_req_buf);
> +	dev->ep0_req_buf = NULL;
> +	req->buf = dev->rbuf;
> +	req->complete = dev_req_complete;

What's the reason for this last line?  The value will just get 
overwritten the next time setup_req() is called.

Also, what's the purpose of making dev_req_complete() and
ep0_complete() be two separate routines?  Can't ep0_complete() handle
both jobs?

Is it a question of whether or not to free the buffer?  That doesn't 
seem like a good enough reason.

> -static int setup_req (struct usb_ep *ep, struct usb_request *req, u16 len)
> +static int setup_req(struct usb_ep *ep, struct usb_request *req, u16 len)
>  {
>  	struct dev_data	*dev = ep->driver_data;
>  
> -	if (dev->setup_out_ready) {
> -		DBG (dev, "ep0 request busy!\n");
> +	if (dev->setup_out_ready || dev->ep0_req_queued) {
> +		DBG(dev, "ep0 request busy!\n");
>  		return -EBUSY;
>  	}
> -	if (len > sizeof (dev->rbuf))
> -		req->buf = kmalloc(len, GFP_ATOMIC);
> -	if (req->buf == NULL) {
> +	if (len > sizeof(dev->rbuf)) {
> +		dev->ep0_req_buf = kmalloc(len, GFP_ATOMIC);
> +		if (!dev->ep0_req_buf) {
> +			req->buf = dev->rbuf;
> +		}

This "if" statement looks wrong.  It doesn't do anything, since
req->buf gets overwritten in the next line.  Also, shouldn't you
return -ENOMEM somewhere here?

> +		req->buf = dev->ep0_req_buf;
> +	} else {
>  		req->buf = dev->rbuf;
> -		return -ENOMEM;
>  	}
>  	req->complete = ep0_complete;
>  	req->length = len;

> @@ -1482,7 +1532,11 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  		}
>  	}
>  
> -	spin_lock (&dev->lock);
> +	spin_lock(&dev->lock);
> +	if (dev->ep0_req_queued) {
> +		spin_unlock(&dev->lock);
> +		return -EBUSY;

I don't think -EBUSY is the right code.  We don't want to halt ep0; we
just want to avoid submitting any requests so that the gadget will
send NAKs back to the host until the user program has consumed the
pending OUT data.

Also, ep0_req_queued is the wrong thing to test because we want to
continue sending NAKs even after dev->req has completed.

Alan Stern
