Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224188;
	b=Q430w8iRjp42UUFFqyOgr8V+/fXvc+0HcYKNtR4fs1kiblml5/woQt24J3oi31g05/mh
	 unJyuQghGviv1WtQoAPpLLf3dliv5okf4LBbnvWDA0hr6VZiRTalGnbtj3TTtXMadbSyK
	 lg4uICNBlx8QM20+gSTjSL7Z2rdOv082POs8ghZOh23MQKjLkTyxM348pfTSbQHF8AztC
	 6V10cldmI3yY2rwG1pFp8/UkrVIHUhnh/zvMmtNxRXaNZAgei+nkglSEDyyo4WOO/xoBQ
	 8pUoyctuSRk+hjzipBjl6tnNsKfAHMaFe3ev2BWXxIx4IR1Jd4ScfSgA1izCbeVUBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
	b=xpYkttuA0cBWAyQsFeNK74wLM573+g2QXRBs4Bd+lQHu8hb4SX0IWPhnEcXbw7omLIoL
	 Pr71wTCSSLgRgBoo2MuVBc4ZDAjqgvEMkJ/DzqVKG1Tle+Tb5/f/TLjK5K2rjZODdWQIk
	 xg3S6JswcUzENK1AtXXqxkzq+Lk5YL4tEpKrceLjHWb+W0oh/KrxJBFO04HVzIS6c9dP3
	 AflR8RFXbJ+I6wcuMNd12UKn6QZQjBlJXV3lwgaa7KFVJXIJSmwWN0ZSKfa5QW9d9tK6m
	 wsnzNoxnolGWnJ6FXh4Gd1DbMF48g0g5xrk/+OnZ1Y0kdMsc8grkiWmybmoBY78/mgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=iKfPHzyP;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D81606A339
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 15:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D81606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=iKfPHzyP
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e18e70eb3so9754151cf.2
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796224186; x=1796828986; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
        b=iKfPHzyPlE8wT2lY3MX+lqMMqFDcngckNkSaIDyWPSLih8oPlSELDHiiDSb7l0BerW
         6xJMk1sSVq6dZNvVX4nnRcRTwGaZ6jZSH/JMTtJL+DqMkTR7becW347hmhCyXVSkad0Z
         braIyJDWcgBz/ovaSzsNVRpbGrKtOXxFBHAvmZeoehNNu68PjYS4kGs7S94w6QyclMK7
         mgf7Zx2290Phk9Ir43neT7K+b0oQw+q3cCUII1QcLB/oc6LcbI7K3G7/joOwCEgWufN+
         cjsNhW2eAQnX6T2XoitydvBAzS2Z3JzaJTUQA4VKl+QJA/pjSsgTV5rskDLiuju2xYKh
         YfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224186; x=1796828986;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhl7Elybel+Rg1H4QW5gQHMwnwJEIDje4ikbDfyFrCI=;
        b=1PoTAfKGpV6cjiTm7gHSRkt/VAeEEfoc9scRAU7slGogAShsERnU2qbJL4PZcihmY8
         Psk59GEdmpH/ezOg6zncFgJg7ZAN9+iiCyj6gML4BGQNlb/tAyXyzOnk7tl+yI6kA66X
         NRspsI4XTmcWtzZ6JOglaJjzmHWlFh7+z+/D8nUefwM9Gy9+ZfFAITOa4dmz7ogpeZ0e
         AKfhxjHFTABt2f9L10sKlijr31bH8btJbiArnzr3GUiN5Y6NmWjdgtx2oexIZUp1qO8A
         G2ltORXeWDIaX+uWcrKq8QkKZO3BxsOXxi5ydNJtkWDurhQWFoaWbU5pBNhI9idpE/dk
         AqaQ==
X-Forwarded-Encrypted: i=1; AL+hErGtGNHkFQ5znSHBTnWjpYBPsmrqcPMw/hJ03lAi99Si0s+Lbx0f5BKJc1lU2AiYvGcB3eE5o9UAvwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gj8alK6kbKS4lAVX7c4QacGKdHLD3yXNe2d87TreZERl6+DqP
	jAdGsrA0OPLpixtslu95U5vSSaygXrL8V3BmqIaiKbMJ6ShzzoTe1vDKVn2wZT/YUQ==
X-Gm-Gg: AZFdTZdYsD1tT6MlaTluarmNHR/1qjCz4o+IFvbITcIN0l1E8c8sU4MvHFonLo00fcx
	bH/hXJMhYGypkpEWEh3R6Y/W9n2pIYU/+QXrpyDPgRenu0p26BiDm2OZE4qEncLNv+O9DhWhYxp
	IYMnhkxsEhb/ZI9gdaPP4yP374s78IGtMFbFKUBDlboISzyHHU7205MCQzphq8pXyju+Q0Yhnqb
	ifTTuYDXh5sYr1UlgUS08Bf39nXbqCTbruIhBk4YJeorQWf9bqwOd5Ll2vKAM569sXHA7Q/6TXU
	5p932yz0v8CigMduXB5sfxwjIql2j5C0p5yzrhYAuPocIw8n66nDE+jQQ9XWNijAv3GuDz1YJ9V
	eZby6WsjixGevsaTKcoznZWQ3KSAT0UYpdFvBw1WR6CYVyL2LzzaY+cKtxkzA87J2b0lIUpWvZt
	mTxWcLKth/PsHTcFe+NCDp+oE0wG8IGrnK2bbUFtNheKFdywuIku2629PofBCmADuvcrew+Q59M
	OUXlKJXaD8UfmzAStNNyZ73iV7PRfyDH+zchfopWldivscxrGjtuf69i5txR2IboL+tNjNsMy0V
	dJwbNN4J6BFNxlJlTZMnahiKtg0wJo8dludLjucudKJzaw==
X-Received: by 2002:ac8:5d08:0:b0:536:5c86:cfd8 with SMTP id d75a77b69052e-55d76a27b13mr744304701cf.12.1796224186241;
        Wed, 02 Dec 2026 07:09:46 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm338622981cf.26.2026.12.02.07.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:09:45 -0800 (PST)
Date: Wed, 2 Dec 2026 10:09:43 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: gregkh@linuxfoundation.org, lihaofeng@kylinos.cn, 13266079573@163.com,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: storage: shuttle_usbat: reject oversized
 device-reported read length
Message-ID: <fa628b4b-f1d1-4408-b137-f7592714831a@rowland.harvard.edu>
References: <20261202024441.52639-1-artem@trailofbits.com>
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
In-Reply-To: <20261202024441.52639-1-artem@trailofbits.com>

On Tue, Dec 01, 2026 at 09:44:41PM -0500, 'Artem Dinaburg' via USB Mass Storage on Linux wrote:
> For device-to-host commands other than READ_10 and READ_CD,
> usbat_hp8200e_transport() reads the response length from the device's
> ATA LBA_ME and LBA_HI registers and passes it to usbat_read_block()
> without comparing it to scsi_bufflen(srb). A device that reports more
> data than the command buffer holds makes the transfer run past the end
> of the buffer.
> 
> Fail the command with a transport error in that case instead of reading
> the response.
> 
> Haofeng Li found this first and posted a patch that clamps the length
> instead (see Closes).
> 
> Found and fixed with AI assistance.
> 
> Reported-by: Haofeng Li <lihaofeng@kylinos.cn>
> Closes: https://lore.kernel.org/r/20260822194728.4151923-1-lihaofeng@kylinos.cn
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
> ---
> Sent as a new patch with Alan Stern's go-ahead; Haofeng's has had no
> replies since August:
> https://lore.kernel.org/r/5e690176-2e2c-4166-af06-9a35ff190173@rowland.harvard.edu
> 
> Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN) with an emulated
> HP 8200e: an oversized reported length now fails the command with a
> transport error and no oversized bulk-IN is issued; a well-behaved
> device still answers INQUIRY, TEST UNIT READY and READ CAPACITY. Built
> with W=1 on mainline and usb-next.

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/storage/shuttle_usbat.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/usb/storage/shuttle_usbat.c b/drivers/usb/storage/shuttle_usbat.c
> index 563a2beeeb44..35129e82612c 100644
> --- a/drivers/usb/storage/shuttle_usbat.c
> +++ b/drivers/usb/storage/shuttle_usbat.c
> @@ -1673,6 +1673,9 @@ static int usbat_hp8200e_transport(struct scsi_cmnd *srb, struct us_data *us)
>  		else
>  			len = *status;
>  
> +		/* The device reports the length; don't overrun the buffer */
> +		if (len > scsi_bufflen(srb))
> +			return USB_STOR_TRANSPORT_ERROR;
>  
>  		result = usbat_read_block(us, scsi_sglist(srb), len,
>  			                                   scsi_sg_count(srb));
> -- 
> 2.55.0
