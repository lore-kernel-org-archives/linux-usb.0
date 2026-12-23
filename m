Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057489;
	b=GXcKwCThvWfK4clATbRh53M8R5r6SnfxhiAilgHoFbVxnCFj+WfoLp13/TyPCANDLVGv
	 DUdgbSQobSTZJCJq8lu1PzM0K0oxnvs48XC81Cwa+RAteQmHsqJxxRs9pxg3bcYybxFMm
	 pN+Jdg/YeXHsrlnVYmRQ/YnhDbizIcWpfxlDE/Os57d6e8oE8Tl5IT3Z90xoRw1aFwypz
	 xavdmrrUvMB/knaSDR/83kvvpmOavafxJ8KdIkiaYelEDuNKpCMbWQIQyF9SQBHGYt13y
	 cGPDCVEe/9nEo0FQpIVr8eRBkRHdWmJZrSRNoHSZt9uBZ4d9T0U3ngQ//nojRYKhZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
	b=h2DRJ4aI9qUCmQPj5eoIr8QgEKTVphejvSOFOwn3i6YEwWsjiLlYuKdG1RCgJ+k2y44z
	 MGGa1eQdLpsd3ie5405dbazEuwH0FL06a+reXX90d1bJedjnfYpauZDDoH2/U/s8eqcZc
	 JOKQzQS956o1grcD5mrFZRU1BV1qkpKwuGV0F+RZdVdnYT9Xz66+IBIIco6dk8OyvOSQO
	 vCSppWgm7zVC3Pp9YyrMKUUkxrtoie5WpOH8xnx8VjDkVbWckHphj616w+8VE1FiKlPev
	 cL5MpljmayN9k36DhYVjCaMexh7wf8MpWnFDm6MzsQr5BsR95x4lViXzVcOvRO5vc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A52C606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A52C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924848e9a9dso24808696d6.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798057488; x=1798662288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=obVUQGPGg3o62chlPB2a+jpu3wlffC1soEvP11foxAU2Ranhp1kooS1J17eSpezz4L
         Yq2rBSvIeBT+SDnEL1MDDqc1WML4UBksvKDt4VGJ/1sT8DuV27QI9GigsU5VR844uY51
         RAuPUQqkwXjIIQF0qeql/VXrnnTAHBlz1IrDK4nRMVJUM1o6hGmfmfWWqbqytc+tOOut
         CgaPl+G5jGG4AVZj+PSWmVvdliiaFIwhS0p7cYKREm0pe5eJQi62kkP0ldswG/F87A1W
         k+QArPzdxXOSlsxuq49nC8QASENP3hWDa5QxURMtcv3DkYc8uLeWMTdemzmtOzmT+iKE
         S9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057488; x=1798662288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=t3mdw5CimZPy+P6X6bPMQRmGEhm9c3yvT2Iyz4z7qPcsGF/KB1p0Mnaw4WVUeShugQ
         aM43dXI6nulcZnObme3haR0nqPX+Zfj1n77C1YIxIQPrMG7YWjjkEUPvxL7Kdkt4t7+i
         sUGfcsXKHtWKoQjvQ76mPOuPqvLR+WMYt1bX1I1CKm0pNa1wg9dIG8Fa6vIT/epgnu2W
         uuhHxjccJt2FgbxHTbSPspnK23p1mvZXFHPYbBA30LfvISmzSi9JQlhN/WoCNN/Xvbu6
         lIeipUJGl9jgJNhAgPhYrMUpm5WMkK4z8GG30jDKERFp3RzkikPdu05UqGolyx4kF4ur
         0jqQ==
X-Forwarded-Encrypted: i=1; AL+hErGklHNK+8hT762OZMb+r7YlEd5DbDmVnKUeLAjYu0RKGvXQcca3s1+BZpGQoE64RVwxAK4vXNMbXik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKqzCVNij9bT0k6+YO79sE5woc6pDJ0vzjhefDW+w1+zMniLeQ
	F83OfS9zuV3T/851+EOTFXH8PG76egwkPlMz0tbkoQoRCcXuL+WmglScVvA6CZNjBA==
X-Gm-Gg: AZFdTZcuUBrRm/PdxvcpCFHKg6W+KifC1RbqpnrbfPlQhPYJ/Q4lwvPKnvgDhoBE3RU
	F0vtszBp3rW6+jukilLaDjPqSntEtt1Zvd5JdWOvPNooTbvc4OOyDvlRrwc2odQbsZfq+nEvURq
	cvi3/zUj5duyx4JpxL7iG8qzX/MrVTRNbI06g++9asUQ3JN008xrrYvvodQxW8tsXMQ0br0Yfq8
	0mxQP5KBRw6tkpOt+MSafuQEktRIxjFN+XpYO34OuVqosYDOtLRZatzU16Zo4jaK99bAZncIsZZ
	fnC4REjyLDtyl1J6d8GOl7FqW4OoFMLeQWmK+TxiuLx8GWD9WHa9x6ZDKXVM6upbIPC/X6C1vxI
	qMhLGeN331Rg/nUr3WAxyOy5Qlm0ATVTGUIH/nFR3o3VkhWkFQJq1YPWGYQTIj6Qn4tJVOODhts
	uH9Dgqy4//GTjQNVnYwBvN1Pt9tPo+/VmU4ItGfv/nPdiCjxa7ibf7BooM6h4a9HYTH3KuRRY5o
	GmnLL3tOtrsHtYIOcP12gewEOb0kHG1qweqAFYdQSpeWG9tnQjqVxhcfjofk69O64HDWyn7XsPA
	koiGWFXWELgy/WjkzV9qBmNj9pubW2veESjqzE/A5aBqQ2u/MNx2Gk6aGN28fHn1uRjWRTYJFQH
	IXU9X/A9VA8JZuM0x0Q==
X-Received: by 2002:a05:6214:c4c:b0:924:487e:d783 with SMTP id 6a1803df08f44-9249fc5ac32mr127314706d6.3.1798057488363;
        Wed, 23 Dec 2026 12:24:48 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef37f30sm113912316d6.33.2026.12.23.12.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:24:47 -0800 (PST)
Date: Wed, 23 Dec 2026 15:24:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 5/6] usb: gadget: gadgetfs: prevent ep0 event counter
 underflow
Message-ID: <a080914e-b26c-4c54-838c-6398d0f4ebc7@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:19PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> ep0_read() snapshots dev->ev_next, drops dev->lock while copy_to_user()
> runs directly from dev->event[], and subtracts the snapshot afterwards.
> A concurrent disconnect, connect, setup, or another reader can reset,
> deduplicate, or consume the queue in that window.  This races on
> dev->event[], can drop newly arrived GADGETFS_SETUP events, and wraps
> dev->ev_next if the queue shrinks below the snapshot.
> 
> Dequeue the events into a local buffer and update dev->ev_next before
> dropping dev->lock for copy_to_user().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch seems to be fine.  Probably because it addresses such a 
limited and well defined problem.

>  drivers/usb/gadget/legacy/inode.c | 27 +++++++++++----------------
>  1 file changed, 11 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index 11a15040e..e0657b395 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1278,6 +1278,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  scan:
>  	/* return queued events right away */
>  	if (dev->ev_next != 0) {
> +		struct usb_gadgetfs_event	events[N_EVENT];
>  		unsigned		i, n;
>  
>  		n = len / sizeof (struct usb_gadgetfs_event);
> @@ -1292,25 +1293,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  				break;
>  			}
>  		}
> -		spin_unlock_irq (&dev->lock);
> -		len = n * sizeof (struct usb_gadgetfs_event);
> -		if (copy_to_user (buf, &dev->event, len))
> +		len = n * sizeof(struct usb_gadgetfs_event);
> +		memcpy(events, &dev->event, len);
> +		if (dev->ev_next > n) {
> +			memmove(&dev->event[0], &dev->event[n],
> +				sizeof(struct usb_gadgetfs_event)
> +					* (dev->ev_next - n));
> +		}
> +		dev->ev_next -= n;
> +		spin_unlock_irq(&dev->lock);
> +		if (copy_to_user(buf, events, len))
>  			retval = -EFAULT;
>  		else
>  			retval = len;

I guess it really doesn't matter that the events get consumed even when 
copy_to_user() fails.  Not much we can do about that, and it shouldn't 
happen in the first place.

Alan Stern

> -		if (len > 0) {
> -			/* NOTE this doesn't guard against broken drivers;
> -			 * concurrent ep0 readers may lose events.
> -			 */
> -			spin_lock_irq (&dev->lock);
> -			if (dev->ev_next > n) {
> -				memmove(&dev->event[0], &dev->event[n],
> -					sizeof (struct usb_gadgetfs_event)
> -						* (dev->ev_next - n));
> -			}
> -			dev->ev_next -= n;
> -			spin_unlock_irq (&dev->lock);
> -		}
>  		return retval;
>  	}
>  	if (fd->f_flags & O_NONBLOCK) {
> 
> -- 
> Git-155)
