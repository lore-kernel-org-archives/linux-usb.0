Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095298;
	b=b+4j7xO6159ylnqjjlihFd7A5BISaK/hwsECotiZgylKaPa181exD8BDy6ERUuK1tyQI
	 aH7O/6DHEsfBv/LFf1jj8zJPG8CnPwWuHYWFAf8kn4rfThRfSMBvhVrHckZWZm6i266lK
	 KIgsSI5Vvz+KEu1Pz7XZMIxQhj3x1Oomwr/n8/xaUz5cJP+VjUQA9guzyknPkOrVGIlJB
	 YWYvRt8BHLX1Bu5ROPGM0AByOnUkoukvIPJTGfmgqBY9N5lkB/ba+9tnQNTZgqI2tNZgz
	 nYfEM9LFzs1VPobHVjaHPqmwsdq9k+G1g2EE4O85BVsQh3R0dJeFbH83d35UYGKYIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
	b=iuGgs1Va+SVQU3Mjnk2aQYQNPTyJrczx+7C80mfu7aJEdxT/I27W5Xvu/2UlybPGkySF
	 Gf4CAEGU3DsJbXBSD6Z6GhsJ0N+i8SsgTLJBANDQVx1neNa64B/EkBvACwl4AVgKaFCaX
	 MScDkGO1qUs2cD4vOB8kjOY6QHr8uE+ocrY9cNS2VGCJZQy/dC+RZBFrpaRXgSV+SMWGz
	 i4qu9lDsasto+0jGlEKNsGnf52bFi0F0Tpa8nEdwsCxY61xB0jhu6t3KgtYynm6YGz9CG
	 xywPRLyj753qICJbIMXvfjMsCiNSV7J2uWmiy74YuddmhbpkdAC9TF0aVA1RMsRfV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D89606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D89606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e7af9a67fso13337816d6.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797095296; x=1797700096; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=t+u63IGvQIp2RQKnlR9xDlK3qtPLVuFt9gQahJN76OODOILFljjFGHqStJMpBqrLgp
         dUPoaU+7r8bJPjHkTw1Xs0IYDPQJFwgRwp4uC3HcaPvfyrDOwV3vkv5/4EpaT5hiWRUs
         tN39XzdeY3Eb7dFIhwDhD55ijpGim3M8JHCSQuudy/FpyKERtjoYHaAU5ioztco+V0L0
         HcRr9GjWyLqQnHk/ai2yA91YRnePXYrQBemiJKHabuPN3SC091NLKj+nfliXPdy/l8Dl
         q3ax9eSIW5fGt5Na39+TEtEAP3oSMgWxLJJr8d/Na7AI8kxOlG5T6HxAlF2WYeH6ay2f
         as1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095296; x=1797700096;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=MOsdOfa6rXkAgGArxen4sIVL8qd+H1tvcy62p96tXfu4eiLaj+03ei4p4VHGho+zZz
         IpT02IKdfi/nx06dBlDVrpw90rE/l2sMNrfYh3OpEZjp7/CfNTFV95BWqzUhv2HxFWxO
         eASOA+IcXjBT90v6w7EVX5PE86KpLdlXn7ZpR9Qbhq30ITlXrAdXpC7Wh27AegB1fv/a
         bO6YmUM/DPaYCq3ZQN4/pLvmWcynkkiwKpy2ywARk6JvAz0IlyKFDnvGcYh5zi/n+Xk4
         v/MvT3Hm6i8HGWgf33OSPVa8BnUflgjw7NcGQid4EQPHUlQs7gGqBKXJb+61FltpFJKf
         Rugw==
X-Forwarded-Encrypted: i=1; AL+hErHaE4WQquQwof5FBivgxod4C+clU8//urxfYwRYCRhjVqpqNEfR3K0Fb2Avi7+b0rYeq9dtLFNUwqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC3X2Wfpy74jB3m+4JU1UjhGEiDl2gFI4PULUj4KL1KiZzR8EN
	Aa+888wC2ad63VD9OhY7KDiDVF4hBLN3P+6/h3XsTIJvwLhSboiGAtnkkt7sev6D5XvFhNGa2Jm
	Hd6qB0Q==
X-Gm-Gg: AZFdTZe3i2Ro2O5JaWyuiLdapEx6yMPSSwEFyCZTWVbNe79aM5tAntMejQnR/xw1hGc
	+gMr1EBF8wurAOAMs4Fdz0UDWVC9qkvlN0i1s/GFveHjvF/vM8TRZd7DCB+RqmRt1XtolRtsQAh
	HFn33UMpTIchsWiYOVONZ+aFlhSjyUw8dWiGvdbnsrrClW9FqpPEZWfCZdL1WQVdnbwE2zvcYhu
	LqbMrmOrARtHzqPJxY30J1/3UID27GXFXBlRWjZQUJpc9NnQaivP9t42qWLlqGH0d1h3OCam9fe
	V+w3lkd8sSVdZdF1+FeXapttmC42JXiVx8Bbs4xF1i9mjc5/mabqJQKmzYOhxw6KM3EzLPLmc0E
	/Ph4wlrJyQOSBlG192wsgioAO+TtSXhABu++lRwKF3ZoHkdlg144zHTG/uslier4KB0vjfoYofk
	kFTACMWxEPG1kVX79VcObBtGHkrvRd2flFMZ8H5I9/gS3KZ+/R6covP3tcoGWPR1yoCaBgv3rlz
	KtRaR0sFDIn1Ky2fVaLP1AGMk1LKt3xUh3Ve6tODtI+ofEThnKCUJjEkJ4YZ8wkN4PLk92PYWX9
	9BWEpOh7QhDR9KIRieM3d7pQEIa6IOuSspQoDhFwTXiYEMM3rOM=
X-Received: by 2002:a05:6214:c66:b0:923:d044:964b with SMTP id 6a1803df08f44-923fbeb0144mr24938216d6.6.1797095296335;
        Sat, 12 Dec 2026 09:08:16 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f11cc0sm48810366d6.39.2026.12.12.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:08:15 -0800 (PST)
Date: Sat, 12 Dec 2026 12:08:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	"Jiangong . Han" <jiangong.han@windriver.com>,
	Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Message-ID: <2b7cf788-a064-4409-87be-5668330a8b1b@rowland.harvard.edu>
References: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>

On Fri, Dec 11, 2026 at 10:52:40PM +0800, Yuanfu Xie wrote:
> mon_init() publishes the usbmon character device before it initializes
> mon_bus0.  mon_bin_init() registers the device region with cdev_add()
> (drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
> while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
> run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
> which mon_init() calls at :350, after mon_bin_init() at :347.
> 
> An open() of minor 0 in that window goes mon_bin_open()
> (mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
> (mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
> links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
> mon_bus0 is a static object (:28) that is still all zero: the lock has
> magic 0, and list_add_tail() adds to a head whose prev is NULL, so
> __list_add() stores through a NULL pointer.
> 
> Observed on a v7.3 test kernel with CONFIG_DEBUG_SPINLOCK and the
> unmodified usbmon module, with an open() of minor 0 in that window:
> 
>  BUG: spinlock bad magic on CPU#1, dd/87
>   lock: mon_bus0+0x10/0xe0 [usbmon], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
>  CPU: 1 UID: 0 PID: 87 Comm: dd Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   do_raw_spin_lock+0x160/0x1b0
>   _raw_spin_lock_irqsave+0x48/0x60
>   mon_reader_add+0x29/0x1c0 [usbmon]
>   mon_bin_open+0x1d0/0x270 [usbmon]
>   chrdev_open+0x159/0x370
>   path_openat+0x96d/0xe40
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Move the three initializations to the top of mon_init(), before the
> first call that can expose anything.  They take no resources, so the
> failure paths below them are unchanged.
> 
> Fixes: ecb658d387dc ("usbmon: bus zero")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/usb/mon/mon_main.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN,
> lockdep, DEBUG_SPINLOCK, DEBUG_LIST and BUG_ON_DATA_CORRUPTION, usbmon
> built as a module from the unmodified v7.3 source.  A test module with a
> kretprobe on cdev_add() held the insmod thread for 2 s after that call
> returned, and opening minor 0 from the other CPU then reported "BUG:
> spinlock bad magic" for mon_bus0+0x10, "list_add corruption. prev is
> NULL." and "kernel BUG at lib/list_debug.c:25", with mon_reader_add()
> and mon_bin_open() in the stack, in 3/3 runs.  With this patch applied
> the same trigger opened minor 0 with no report, in 2/2 runs.
> checkpatch --strict is clean, and the patch applies to master
> 07aa4b02beee, where the order is unchanged.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/usb/mon/mon_main.c b/drivers/usb/mon/mon_main.c
> index 600c9de84c7e..c040ed6bec2b 100644
> --- a/drivers/usb/mon/mon_main.c
> +++ b/drivers/usb/mon/mon_main.c
> @@ -306,10 +306,6 @@ static void mon_bus0_init(void)
>  {
>  	struct mon_bus *mbus = &mon_bus0;
>  
> -	kref_init(&mbus->ref);
> -	spin_lock_init(&mbus->lock);
> -	INIT_LIST_HEAD(&mbus->r_list);
> -
>  	mbus->text_inited = mon_text_add(mbus, NULL);
>  	mbus->bin_inited = mon_bin_add(mbus, NULL);
>  }
> @@ -342,6 +338,10 @@ static int __init mon_init(void)
>  	struct usb_bus *ubus;
>  	int rc, id;
>  
> +	kref_init(&mon_bus0.ref);
> +	spin_lock_init(&mon_bus0.lock);
> +	INIT_LIST_HEAD(&mon_bus0.r_list);
> +
>  	if ((rc = mon_text_init()) != 0)
>  		goto err_text;
>  	if ((rc = mon_bin_init()) != 0)
> -- 
> 2.43.0

Acked-by: Alan Stern <stern@rowland.harvard.edu>

Although personally I would have done it the other way 'round: leave the 
initialization stuff in mon_bus0_init() and move the mon_text_add() and 
mon_bin_add() calls to mon_init().

Alan Stern
