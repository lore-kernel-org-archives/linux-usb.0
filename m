Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355814;
	b=XJsI4GUfBpUQl+9NnTekU+o0NoELpzqsqGex8iyEriVR6SAIIcvwvR7l6mZJzEdY+/Q9
	 q2p4ixTPWsffKY3m8hq+49C8dmmGJXPVYTjNS/a+XY3EA1zGsHDyJGpzec06MSq3fy/WB
	 GJhJ5XqOx4nI61+TW1SBthNxDgBFL1PvbJaiScfiimucZ2l6PK5rEJdr4Y598bitbZ8X3
	 jlNJ+NDtd/Z/x4elOxA3OsVRtxYLuJkYojRrG4MjW6eoxWucZXqCzbCk8inmO1YeYJ42M
	 5m+7pGHOrEhIkvf6ctykoBwAbrO+3A2pAuB/5XNne56UgmvCNtvaujZfSuSD7VfWZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355814;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BnmTfmYF43x/Kl6EhTWQOyKM3kd9B65CQmOrIh2yFnY=;
	b=0hfhiRwm09mzjQJD/X/daWbl4HMmr/6CIgav4L/uayopFmClvoF51omEkGMHTFng1+Gq
	 wniXjrFkgBsf8XNXe7p+qSrID1cwTVlreDqhcLpsGTHAPI6PbMnc+w5w/4paPq11K38fr
	 g+wQvwF2vWWXFrbBS9enrbOu1CAAIsqLnwHB8Xmr+khPAuC4UHIu6mUevKDvPrpY1LblP
	 ysneUfQsnNxYy0WBfJpfpmFFzG2BVikkmGGsGlUuhTb0ahJLIbrnLJuhXFr4j6ToML6aP
	 BmCHuRHHTBZQYVcwcgTlGj9lLE2Mh68PF7jfGCI5/Azc95YLWp3bI4s118VSOzxg1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryezXTwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C7606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 03:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryezXTwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD68D1F000C2;
	Fri,  4 Dec 2026 03:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796355814;
	bh=BnmTfmYF43x/Kl6EhTWQOyKM3kd9B65CQmOrIh2yFnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ryezXTwtSoGmhiCNRSx1JOppENvMYojMZsJAvJieH9nvgJsJLZfBdxYqkEocCudM+
	 UvsmE6GVkcj4l7xBW2hu8qSd8Xa1SeSLRI54IpjXod183g28VV+22KlqUr2+huSH+b
	 SW/4KaPT3hLyefnYwPgO5otX8gB4ktc75MpCslJY=
Date: Thu, 3 Dec 2026 22:51:05 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shuai Liu <847807867@qq.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	syzbot+592c653b056459925299@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: uac1_legacy: fix double-close of sound
 device files
Message-ID: <2026120350-turbine-dividend-01a7@gregkh>
References: <20261123134853.1589732-1-847807867@qq.com>
 <tencent_574ADC21A5DB586EE40F9BE6714DC5382609@qq.com>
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
In-Reply-To: <tencent_574ADC21A5DB586EE40F9BE6714DC5382609@qq.com>

On Tue, Nov 24, 2026 at 04:34:55PM +0800, Shuai Liu wrote:
> syzbot reports:
> 
>   VFS: Close: file count is 0 (f_op=snd_ctl_f_ops)
>   kernel BUG at fs/open.c
>   ...
>   Call Trace:
>    filp_flush+0x...
>    filp_close+0x...
>    gaudio_close_snd_dev
>    gaudio_cleanup
>    f_audio_bind
>    usb_add_function
> 
> gaudio_close_snd_dev() closes the control/playback/capture device
> files but does not clear the file pointers afterwards, so it is not
> idempotent.  gaudio_cleanup() is invoked both from the f_audio_bind()
> failure path and from f_audio_free().  When a bind attempt fails after
> gaudio_setup() has opened the sound device files (e.g. because
> usb_ep_autoconfig() cannot find an isochronous endpoint), the files
> get closed while audio_opts->bound stays true and the stale file
> pointers remain set.  A subsequent bind of the same function instance
> skips gaudio_setup() and closes the already freed struct files again,
> triggering the file count corruption check in filp_flush().
> 
> Make gaudio_close_snd_dev() clear the file pointer (and the PCM
> substream) after each close, and reset audio_opts->bound to false on
> the bind failure path so that a subsequent bind reopens the sound
> devices instead of reusing stale ones.
> 
> Verified with a QEMU setup (dummy UDC provides no isochronous
> endpoints, so every bind fails): without the patch the second bind
> attempt hits "VFS: Close: file count is 0 ... kernel BUG at
> fs/open.c"; with the patch ten consecutive bind attempts complete
> cleanly.
> 
> Reported-by: syzbot+592c653b056459925299@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=592c653b056459925299
> Fixes: f3a3406b3f56 ("usb: gadget: f_uac1: convert to new function interface with backward compatibility")
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
> Changes in v2:
>  - add Fixes tag: f3a3406b3f56 converted f_uac1 to the new function
>    interface and made gaudio_cleanup() run on every bind failure and
>    instance free, which opened the double-close window fixed here
>    (before that commit gaudio_setup()/gaudio_cleanup() were module
>    init/exit and could only run once).
> 
>  drivers/usb/gadget/function/f_uac1_legacy.c |  1 +
>  drivers/usb/gadget/function/u_uac1_legacy.c | 14 +++++++++++---
>  2 files changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/f_uac1_legacy.c b/drivers/usb/gadget/function/f_uac1_legacy.c
> index 7c8d60c7e87d1..56b9cf8fbe92e 100644
> --- a/drivers/usb/gadget/function/f_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/f_uac1_legacy.c
> @@ -790,6 +790,7 @@ f_audio_bind(struct usb_configuration *c, struct usb_function *f)
>  
>  fail:
>  	gaudio_cleanup(&audio->card);
> +	audio_opts->bound = false;
>  	return status;
>  }
>  
> diff --git a/drivers/usb/gadget/function/u_uac1_legacy.c b/drivers/usb/gadget/function/u_uac1_legacy.c
> index 01016102fa172..f074804bba59a 100644
> --- a/drivers/usb/gadget/function/u_uac1_legacy.c
> +++ b/drivers/usb/gadget/function/u_uac1_legacy.c
> @@ -259,18 +259,26 @@ static int gaudio_close_snd_dev(struct gaudio *gau)
>  
>  	/* Close control device */
>  	snd = &gau->control;
> -	if (snd->filp)
> +	if (snd->filp) {
>  		filp_close(snd->filp, NULL);
> +		snd->filp = NULL;
> +	}
>  
>  	/* Close PCM playback device and setup substream */
>  	snd = &gau->playback;
> -	if (snd->filp)
> +	if (snd->filp) {
>  		filp_close(snd->filp, NULL);
> +		snd->filp = NULL;
> +		snd->substream = NULL;
> +	}
>  
>  	/* Close PCM capture device and setup substream */
>  	snd = &gau->capture;
> -	if (snd->filp)
> +	if (snd->filp) {
>  		filp_close(snd->filp, NULL);
> +		snd->filp = NULL;
> +		snd->substream = NULL;
> +	}
>  
>  	return 0;
>  }
> -- 
> 2.43.0
> 

Does not apply to my usb-testing branch.  Can you rebase and resend?

thanks,

greg k-h
