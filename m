Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996385;
	b=Q8MSG3syLbiOGVIrCLr+3xlGQsxxgvsVeJKYWtAFhEXufYHhz1DPoBiyl+yoqlAOvsKh
	 3ivB2czp1cmxak5nqiFYSI85qAZWI+1ye1zZ6QYatX7yUAsY6S1lDTeE6BKYgkdL/3py4
	 I5a1ow/8ZKufqtJwV5UF5pKbbB6HjIdOT2Im35ZKJVkFJkt0TLTQSwjwJlPdDB5VKIzdz
	 ETaNMDZSub1vegL9lmje8+Mr6a3zi1wkx3146SavlRcSkjXFjrZ0AYRNL0gwP+iGDB7Qz
	 Vpq1VLKQ4MhfGCL6wFUNDJ7fCY+DYO8iudO48NxxxfFXMr4OLUDcNIrml0THay2x3Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Kr0uz/kTv/dpDQiurKn9XanMGEagg8J97XoVCi8P27U=;
	b=L8Ph2RT1d99MxG5egJNiRT8GVeLW+jMVHVNNi9xpk1eoQpueGoZ//6azOIoluPBmdGAe
	 u5OZ6Beop+grdG5nNQFvTIRD+Ko+daTwVzi8+IbgmoMVIHS0oHKoUFbs+X+kGb2ZicaHO
	 0aL4eGeJC/L2lh6bF1eGyNhwbiuxP0dagvP+SXUG4ZaQKCW9vEnCCLdAqoL+/GtO+Z49b
	 H8jO8a46lE92Hp6fWRWI67FPvErH2Ldz6izK0d+KbzpbdYIYdf3+PezC6J1/7h3VOobN2
	 KjnAQ4gjm0cnRjGOzELEfjrCf1qw9pqwAzpQUkBmoZZgIeFYW0Br49nBX9BsND7JsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Vb0Vlp6j;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2771F606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2771F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Vb0Vlp6j
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952643d2dffso167327385a.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797996384; x=1798601184; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr0uz/kTv/dpDQiurKn9XanMGEagg8J97XoVCi8P27U=;
        b=Vb0Vlp6jZhdFcH6hYjK+48f537k4KFh5MaJIoQ4hy5PiFf52b8IykoLAW9R2S+M6eU
         +XVwbpG85yckfUh8Xu7mTnhnyeagH5HR+aVyK4j/1JE85UwhadoFrATbhWyCuZpSsN03
         CsMDCFhSu0EDNpBxzOkSmPxTSIw0x3qpCC3EhHKZWccwquhsYAUcl4GguyaL4KfbCAXj
         cRij9ILHUOoKpQUmwhe/uf4T2pdR3NfUHFM+vmhOgpZH2ZDPh1XcxDufhNP+lHiIg4Nu
         EAf43kwUWvtLro3pbL4B1GdajboxGh2LZLBY/gbkXPQbqjIUNDe85brkinauSztVMABz
         W41g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996384; x=1798601184;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr0uz/kTv/dpDQiurKn9XanMGEagg8J97XoVCi8P27U=;
        b=w95UbBOlc59TfoTLBCLzgfCSxmztiBbUl6MZmeHQty/KzgaMG6C0JfyejSBp50TqFD
         33JaJCB9uwZqQ8wqk5wLCd20NnzUKt2qayy/CdZ3SbgnounL759N/hgMSrNfloyHQWLP
         EtJJNeUFfpEn9geut6gFP1D1ASaAAVphyzLpZ3ReZ9Oxmuva5Go8Nq5sYTTJkYNNISEA
         eTtvryvFRsJDhFnD6Q9F9DgoEwK1m6WAtWxk31MZSo8EPfU6bX9Vb3+6Pkf1jA+ytdm3
         CiXpCrMKxIiATPfBopRVvB6SiS7WL/Gnvah8oWGmSaPglv9OYGX/uUhk8G7182SDla7Q
         PBUw==
X-Forwarded-Encrypted: i=1; AL+hErHkRWfji8D/Hqb19qI9CHqht0hs6HTbOiaGnjNw9l4KieLE58JgL2c6Y5m50Ff+wANXt929ExuU3rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7hY9QrBjDTKMuuYEKizv2dgfRtyDC0zaHVqxwHrzFJ9NFdObf
	BoqJEcQ9kX5U/MG26BtjvdOejJJpvtxjSummIMP8WoMdMlveCcSMWScUWBN7HDZKkg==
X-Gm-Gg: AZFdTZdXtxgpLtt1dKTBylyEuA6w93se5HqbdDGDFF6gEk/Px0zIzfpl2ZM2Gis8wEK
	f3g5mks3Y1mhk+iUzEzdRquxxfpD8OVH5c3fkz91JNsEGPQ8Nx8suv0oYV9fZMulj9RblPlHxoO
	tLVOUcSowATkVYp6vLejWjJDb1nVu5Up6JSoGz1m+uYa95xmiyzequ5Z5rlH1vyhfVbM13RTSlp
	zZII8PRz2sJ2X+77hfDzo5Kzk0JIo7edu5CLPnNQEAvHiWecFz8k6B3LO8YuI5Z04tLFSK2+/JR
	QH6pUcc67P0yoSvNX/pv1qliqICsbFD5IU07nR133rRNW0EN3cGL9YgiXu5ZwMMQQ8eigcMHf0t
	TvlcwGlKw8dLPU7UAl01H6qhtJjXJBMzmHKckZvji55/t+1dOGKOQfdOWeSKbMUPLlVvH46AuX6
	aWKwnt4CdwjoNxL8AJvrz9lIsb8waqGGPRT4gSAor99jZJjvbzk5lgPYXi+GAVffOATxur83pvM
	DJPPLMN6908sg+eMCM9dgXWODf3oBbOlKa83tsf6AiSv27tTwLvkmOqY4p/8tXMR5jw/Log0N5Y
	2/Qf9AWA8hH71jmqdbzKE7UhOV0id0S+hkVHfU1KQNUX1hCNITA=
X-Received: by 2002:a05:620a:4045:b0:94d:81c9:82c5 with SMTP id af79cd13be357-9562c1f05admr824053585a.48.1797996383908;
        Tue, 22 Dec 2026 19:26:23 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm958334885a.13.2026.12.22.19.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:26:23 -0800 (PST)
Date: Tue, 22 Dec 2026 22:26:20 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 3/6] usb: gadget: gadgetfs: fix ep0 setup_abort
 tracking and reporting
Message-ID: <27ee2b09-4be4-45db-b3bd-953a08434eaa@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-3-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-3-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:17PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> Several ep0 state transitions lose setup_abort notifications or leave
> dev->state stuck in STATE_DEV_SETUP:
> 
> 1. ep0_poll() clears dev->setup_abort when reporting EPOLLHUP, so the
>    following ep0_read() or ep0_write() never sees -EIDRM.
> 
> 2. gadgetfs_disconnect() sets dev->state to STATE_DEV_UNCONNECTED before
>    calling next_event(GADGETFS_DISCONNECT), skipping the STATE_DEV_SETUP
>    check that sets dev->setup_abort.
> 
> 3. gadgetfs_setup() skips setting dev->setup_abort on early returns,
>    leaves an uncollected GADGETFS_SETUP event queued when a non-delegated
>    request supersedes it, and leaves dev->state in STATE_DEV_SETUP when
>    aborting an active delegated transfer so in-kernel responses are not
>    queued.
> 
> 4. ep0_read() sleeping on event delivery wakes only on dev->ev_next and
>    jumps straight to scan: without re-checking setup_abort or dev->state,
>    which can consume a subsequent GADGETFS_SETUP event while setup_abort
>    remains set.
> 
> Report EPOLLHUP in ep0_poll() without clearing setup_abort, consume
> setup_abort via ep0_check_abort() in ep0_read() and ep0_write()
> (including after waking from the ep0_read() event wait), update
> dev->state after next_event() in gadgetfs_disconnect(), and discard any
> stale GADGETFS_SETUP event and record setup_abort at the start of
> gadgetfs_setup().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

I've got a few comments on this patch.  Nothing terribly big.

>  drivers/usb/gadget/legacy/inode.c | 114 +++++++++++++++++++++++++-------------
>  1 file changed, 75 insertions(+), 39 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index 024bae89f..daeb3bb7b 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1076,6 +1076,23 @@ static int queue_ep0_req(struct dev_data *dev, bool process_ctx)
>  	return ret;
>  }
>  
> +/*
> + * Consume a pending setup abort and report it to userspace.  Called with
> + * dev->lock held.  Return to the connected state so that the next event
> + * read is not misdirected into the control data path, without overwriting
> + * a state that disconnect or unbind already changed.

This description isn't accurate: The function doesn't report anything to 
userspace.  Also, I think some of the text could be a bit clearer.  
"misdirected into the control data path" could better be phrased as 
"misinterpreted as a read of a control-OUT transfer buffer".  And 
"without overwriting a state that disconnect or unbind already changed" 
could be "but don't overwrite an UNCONNECTED or UNBOUND state".

> + */
> +static bool ep0_check_abort(struct dev_data *dev)
> +{
> +	if (!dev->setup_abort)
> +		return false;
> +
> +	dev->setup_abort = 0;
> +	if (dev->state == STATE_DEV_SETUP)
> +		dev->state = STATE_DEV_CONNECTED;
> +	return true;
> +}
> +
>  static ssize_t
>  ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  {
> @@ -1090,8 +1107,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  	}
>  
>  	/* report fd mode change before acting on it */
> -	if (dev->setup_abort) {
> -		dev->setup_abort = 0;
> +	if (ep0_check_abort(dev)) {
>  		retval = -EIDRM;
>  		goto done;
>  	}
> @@ -1230,10 +1246,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  
>  		/* wait for events */
>  		retval = wait_event_interruptible (dev->wait,
> -				dev->ev_next != 0);
> +				dev->ev_next != 0 || dev->setup_abort);
>  		if (retval < 0)
>  			return retval;
>  		spin_lock_irq (&dev->lock);
> +		if (ep0_check_abort(dev)) {
> +			retval = -EIDRM;
> +			goto done;
> +		}
> +		state = dev->state;
> +		if (state == STATE_DEV_SETUP) {

This looks weird.  As far as I can see, there isn't any real need for 
the local variable "state" in this function at all; you should be able 
to get rid of it.

> +			retval = -ECANCELED;
> +			goto done;
> +		}
>  		goto scan;
>  	}
>  
> @@ -1242,11 +1267,29 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  	return retval;
>  }
>  
> +/* Called with dev->lock held.  Drop a queued event of @type, if any. */
> +static void ep0_discard_event(struct dev_data *dev,
> +			      enum usb_gadgetfs_event_type type)
> +{
> +	unsigned int			i;
> +
> +	for (i = 0; i != dev->ev_next; i++) {
> +		if (dev->event[i].type != type)
> +			continue;
> +		DBG(dev, "discard old event[%d] %d\n", i, type);
> +		dev->ev_next--;
> +		if (i == dev->ev_next)
> +			break;
> +		/* indices start at zero, for simplicity */
> +		memmove(&dev->event[i], &dev->event[i + 1],
> +			sizeof(struct usb_gadgetfs_event) * (dev->ev_next - i));
> +	}
> +}
> +
>  static struct usb_gadgetfs_event *
>  next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
>  {
>  	struct usb_gadgetfs_event	*event;
> -	unsigned			i;
>  
>  	switch (type) {
>  	/* these events purge the queue */
> @@ -1260,18 +1303,7 @@ next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
>  	case GADGETFS_SETUP:		/* previous request timed out */
>  	case GADGETFS_SUSPEND:		/* same effect */
>  		/* these events can't be repeated */
> -		for (i = 0; i != dev->ev_next; i++) {
> -			if (dev->event [i].type != type)
> -				continue;
> -			DBG(dev, "discard old event[%d] %d\n", i, type);
> -			dev->ev_next--;
> -			if (i == dev->ev_next)
> -				break;
> -			/* indices start at zero, for simplicity */
> -			memmove (&dev->event [i], &dev->event [i + 1],
> -				sizeof (struct usb_gadgetfs_event)
> -					* (dev->ev_next - i));
> -		}
> +		ep0_discard_event(dev, type);

Shouldn't GADGETFS_SUSPEND also discard any pending SETUP events?  And 
set setup_abort if the current state is STATE_DEV_SETUP?

>  		break;
>  	default:
>  		BUG ();
> @@ -1291,8 +1323,7 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  	ssize_t			retval = -ESRCH;
>  
>  	/* report fd mode change before acting on it */
> -	if (dev->setup_abort) {
> -		dev->setup_abort = 0;
> +	if (ep0_check_abort(dev)) {
>  		retval = -EIDRM;
>  
>  	/* data and/or status stage for control request */
> @@ -1314,15 +1345,9 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
>  				 * Reject the write if a new control request
>  				 * arrived while dev->lock was dropped.
>  				 */
> -				if (dev->setup_generation != generation) {
> +				if (ep0_check_abort(dev) ||
> +				    dev->setup_generation != generation) {
>  					kfree(kbuf);
> -					dev->setup_abort = 0;
> -					/*
> -					 * Do not overwrite STATE_DEV_UNCONNECTED
> -					 * or STATE_DEV_UNBOUND.
> -					 */
> -					if (dev->state == STATE_DEV_SETUP)
> -						dev->state = STATE_DEV_CONNECTED;
>  					return -EIDRM;
>  				}
>  				if (dev->state != STATE_DEV_SETUP) {
> @@ -1418,9 +1443,8 @@ ep0_poll (struct file *fd, poll_table *wait)
>  
>  	spin_lock_irq(&dev->lock);
>  
> -	/* report fd mode change before acting on it */
> +	/* report fd mode change without consuming it before read/write */
>  	if (dev->setup_abort) {
> -		dev->setup_abort = 0;
>  		mask = EPOLLHUP;
>  		goto out;
>  	}
> @@ -1533,6 +1557,24 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
>  	/* invalidate userspace copies started for an older control request */
>  	dev->setup_generation++;
>  
> +	/*
> +	 * If userspace has not collected a previous GADGETFS_SETUP event,
> +	 * this SETUP supersedes it; drop it before any early return or
> +	 * in-kernel handling so ep0_read() cannot enter STATE_DEV_SETUP
> +	 * for an abandoned transfer.
> +	 */
> +	ep0_discard_event(dev, GADGETFS_SETUP);
> +
> +	/*
> +	 * Record abort of an active delegated transfer and return to the
> +	 * connected state before any early return or in-kernel response.
> +	 */
> +	if (dev->state == STATE_DEV_SETUP) {
> +		dev->setup_abort = 1;
> +		dev->state = STATE_DEV_CONNECTED;
> +		ep0_readable(dev);

At some point we'll need to return early here, to avoid interfering with 
the user program while it's handling the earlier control transfer.  
Maybe that's part of a later patch.

> +	}
> +
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
>  			/* Cast away the const, we are going to overwrite on purpose. */

The rest looks okay.

Alan Stern
