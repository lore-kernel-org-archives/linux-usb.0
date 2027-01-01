Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828516;
	b=0BE9t2a77w9huBH/bOrjjmpHq29QaZ8NKOCf3qZ8CVPBZ0ZVaPyjX7/lGd5jfmFKT+7u
	 UZzIolsu5VtahyndTN0cMudHHo2QYSLPq+HhtgIuSaSTjo0pBoy6W0Og64X61gQrvxjrU
	 fjU+W0JBO17EszMwDxVVc8pl8Myh1d0vSU5flc2S+7wwAydefykM/trOHbYCGqNaICF8N
	 ORhLs159qNLqtyGeVxA+ggx3K3a511k25CuGdmP5MzgEwsgBbKnwY4vGS6CHSzPxLnvtc
	 XW4b5qFD2J1ahG82mWZsxbL874UvN5IhjBRz0xmxBO9wGkNZt1r9yDX4sOzr4j3VRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oubxm+jITs26fQDYOe/8ZxPGwrSO332LzzQXq9sr9fM=;
	b=LAVX02g87vWCbO2n9bZWfh0sSYLBvkqtfcmpQmMB9NQBJuQ/7FKagbhVMan3KsQn6pm0
	 LXeGNtIwCSz+uB3QNntRx2gUDyL9OtfZD0Ysa8SVJYMY/Uj/R2JecbP3OpuT10j9g7Lsm
	 UrfQgwsOZFhZ6OZDHJeklEU6RlFzU2BR1q1YTkobfKmANgqlvdO2LapSYB/pcy6Ww3sfS
	 Qo4dYw8GAkXS7rxi/KNq35H4Cmc+P/t+u9d06IYvRuqu+rtOcklZPoM+fph+oEikDyYcI
	 zo1l4lrDekK3gLKdoM/C00QpstdDBFMQNQcfX9XfB488ecuqhMhTH1mQ1KsGvacs+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=gd9MoJqA;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB486606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB486606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=gd9MoJqA
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9525216ba0bso1084859385a.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 10:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798828515; x=1799433315; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oubxm+jITs26fQDYOe/8ZxPGwrSO332LzzQXq9sr9fM=;
        b=gd9MoJqALZH/eQJ8qZerbxkakY6z+9TsGa752dpbl9kQmYnmeZ7anuLEY65izt+3rv
         cEajvJikaZmssTiGp0rU6g5MTH0yF2l+As7CTgpZuO7IbgTi1FrXOsHhCaKOe+lh/gi8
         TVEIZfwwD7ZHjy2VR3/LhU7n7VOWk7PLsMRnJbua/8e6EZEkFO8eUBMge9Jekj/snYOA
         uREW0t5X/GBzrHpeBtQao7DMBjpasMzfAryeCsaiiNVNJGUl5zXWJA0noeDk/Fu5u1pC
         NxDzzMfI+HyJDY7aPjBHYo5Mqv9rdMcyw+AbxXtF9t4PEBedozmAfnkWhXXc3W+EGf+d
         Wpbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828515; x=1799433315;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oubxm+jITs26fQDYOe/8ZxPGwrSO332LzzQXq9sr9fM=;
        b=jmRpSnnDsn2VSgO2I8itjcu26uagMd8Gc4rXBJfArCkrG1gBAZ20pzQ+CHSJuHhgkq
         5x8XxgpqqVpBGL9eX9xNGGH8RQxfwyy7SyoEBG1MQH5brHZD/9dUmdGrH2Oc69H4wIj9
         1ylzAJMLNZuatmC73XXrbwQQwIyIjd2a5mSjeE8iK815S+l6adGWzFARlLmUlABhwwp+
         SPvChUJmGd7lkAUVlDDE+w3hTSQ2ame0t3CmUZVTsJTGhPkP9qUhK1bobCA3KicswwFu
         xbw5+Y9qqK7ohRGqTo+t10ewMI9QoK1mGtHsWkoovSLhmu78VW2TDJH+kUQMS91NWend
         Ibxg==
X-Forwarded-Encrypted: i=1; AL+hErHBxYWHOL9cAYDnFKRSjxhKzz7I7Em108n1+YtlNI6HIln40KEtCHsNKajnWoe+deJ68iQH/8pHvtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF4znglqCB7zCw0e9QNd+Ni+xBVg7CNULrlrRvIbiyZeLl/Lkw
	X1vqTdjUjK7na4rdh8+JRD71SoxWbD1SbZCv65cRkwi8U8zYbj6X8w09Ldm7ivYrWA==
X-Gm-Gg: AZFdTZe20z8vFlINP7w7GhWthdRvwiqYxTTAg8eb+Vav0Aks+bKuvEi8QF8/9Ie+RIX
	1qndlP+nf7GTa8FhRi0rWzgupvUpqnAmTljRhsEjHbWjHkoGIZxh1G15lpnfPJ0iB6QRlm12b6y
	6qSMWQ8b6MhzMb4j8MjG6o1n653kdzifD2uRzBSRHsQyzq1z3QAm6XvoTVb+kfOo6iTFDJD+jjI
	bjGlELdxqGMC3v2Tr+q8Yedki+wi8zYWvsk5EpByoJVYRn2gSwvwVGs7QecsXXtdYNoG9SuJVHa
	B2LmUFsjsiwi+g9vbbVX5ohIQm0e8flYe/5IBc5PEPhbCzJw/b8rou/1vcMiSy2w8fR6eYY3FTl
	1Ye3yWlAiw1KG2Md/gmHTeMgumt8GQWqNNc7BYmW+Pi6b6SU24N3SyasBGLlfiustIW9N2SqJ1e
	3yK2H3wKKAIRTGA6Hv6HDFhK7zCNaCvP7462MnoziuIij0gdJ1Grvx9/Pufp+2KTegXtj+6Sfkn
	sULVDDiarnNnuYQ3mTwRlwNBY27y/2UP+geF/+bF25ucK3d6rpBvRE5PHXw2daRtnY14xQpwIQZ
	jujqM53pRKQXanCTS3wqpitoeOejYJOKCF4SEikdkb+IW6nL4w==
X-Received: by 2002:a05:620a:3193:b0:953:a388:7d17 with SMTP id af79cd13be357-9559e611e01mr5763477885a.5.1798828514727;
        Fri, 01 Jan 2027 10:35:14 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm2719185985a.11.2027.01.01.10.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:35:14 -0800 (PST)
Date: Fri, 1 Jan 2027 13:35:12 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: David Fisk <lord.xidious@gmail.com>
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net
Subject: Re: [usb-storage] [PATCH v2] usb: storage: ene_ub6250: bound the
 boot-block scan write
Message-ID: <30c4e93e-a4a0-40cb-9dec-951970c5465d@rowland.harvard.edu>
References: <CAJiLh+1=WOQ5kfqyPi+v0UW8kJG2runLAevM9yDwZ5A=44JJ8A@mail.gmail.com>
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
In-Reply-To: <CAJiLh+1=WOQ5kfqyPi+v0UW8kJG2runLAevM9yDwZ5A=44JJ8A@mail.gmail.com>

On Fri, Jan 01, 2027 at 01:13:03PM -0500, David Fisk wrote:
> ms_card_init() scans physical blocks 0-11 for one whose page matches a
> Memory Stick boot-block signature. When it finds a match at index
> btBlk1st (and optionally a second one at btBlk2nd), it hands that page
> to ms_lib_process_bootblock(), which reads SysInfo->wBlockNumber from
> that same page and uses it to size and allocate info->MS_Lib.Phy2LogMap
> (a u16 array, one entry per physical block) via
> ms_lib_alloc_logicalmap().
> 
> Control then returns to ms_card_init(), which writes directly into
> Phy2LogMap[0 .. btBlk1st] (and Phy2LogMap[btBlk1st+1 .. btBlk2nd] if a
> second boot block was found) with no check against the allocation
> size.
> 
> btBlk1st/btBlk2nd (0-11, from the scan) and NumberOfPhyBlock (the size
> of the Phy2LogMap allocation, from wBlockNumber) are both taken from
> data the card supplies, and nothing ties them together. A malformed
> Memory Stick can report a small wBlockNumber while still presenting a
> page that matches the boot-block signature at a high scan index,
> making this write go past the end of the heap allocation.
> 
> Fix by checking btBlk1st and btBlk2nd against NumberOfPhyBlock before
> writing into Phy2LogMap, the same check ms_lib_set_logicalblockmark()
> already applies to every other write path to this array.
> 
> Fixes: 33842cedfc33 ("Staging: Merge ENE UB6250 MS card codes from
> keucr to drivers/usb/storage/ene_ub6250.c")
> Signed-off-by: David Fisk <lord.xidious@gmail.com>
> ---
> v1 -> v2: Shortened the block comment per Alan Stern's review.

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/storage/ene_ub6250.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/storage/ene_ub6250.c b/drivers/usb/storage/ene_ub6250.c
> index 0da8b4b651fc..c7d23a08f5bc 100644
> --- a/drivers/usb/storage/ene_ub6250.c
> +++ b/drivers/usb/storage/ene_ub6250.c
> @@ -2052,6 +2052,13 @@ static int ms_card_init(struct us_data *us)
>  		goto exit;
>  	}
> 
> +	/* Verify that the btBlk values are in range */
> +	if (btBlk1st >= info->MS_Lib.NumberOfPhyBlock ||
> +	    (btBlk2nd != MS_LB_NOT_USED && btBlk2nd >=
> info->MS_Lib.NumberOfPhyBlock)) {
> +		result = MS_STATUS_ERROR;
> +		goto exit;
> +	}
> +
>  	for (TmpBlock = 0; TmpBlock < btBlk1st; TmpBlock++)
>  		info->MS_Lib.Phy2LogMap[TmpBlock] = MS_LB_INITIAL_ERROR;
> 
> --
> 2.43.0
> 
> -- 
> You received this message because you are subscribed to the Google Groups "USB Mass Storage on Linux" group.
> To unsubscribe from this group and stop receiving emails from it, send an email to usb-storage+unsubscribe@lists.one-eyed-alien.net.
> To view this discussion visit https://groups.google.com/a/lists.one-eyed-alien.net/d/msgid/usb-storage/CAJiLh%2B1%3DWOQ5kfqyPi%2Bv0UW8kJG2runLAevM9yDwZ5A%3D44JJ8A%40mail.gmail.com.

> ms_card_init() scans physical blocks 0-11 for one whose page matches a
> Memory Stick boot-block signature. When it finds a match at index
> btBlk1st (and optionally a second one at btBlk2nd), it hands that page
> to ms_lib_process_bootblock(), which reads SysInfo->wBlockNumber from
> that same page and uses it to size and allocate info->MS_Lib.Phy2LogMap
> (a u16 array, one entry per physical block) via
> ms_lib_alloc_logicalmap().
> 
> Control then returns to ms_card_init(), which writes directly into
> Phy2LogMap[0 .. btBlk1st] (and Phy2LogMap[btBlk1st+1 .. btBlk2nd] if a
> second boot block was found) with no check against the allocation
> size.
> 
> btBlk1st/btBlk2nd (0-11, from the scan) and NumberOfPhyBlock (the size
> of the Phy2LogMap allocation, from wBlockNumber) are both taken from
> data the card supplies, and nothing ties them together. A malformed
> Memory Stick can report a small wBlockNumber while still presenting a
> page that matches the boot-block signature at a high scan index,
> making this write go past the end of the heap allocation.
> 
> Fix by checking btBlk1st and btBlk2nd against NumberOfPhyBlock before
> writing into Phy2LogMap, the same check ms_lib_set_logicalblockmark()
> already applies to every other write path to this array.
> 
> Fixes: 33842cedfc33 ("Staging: Merge ENE UB6250 MS card codes from keucr to drivers/usb/storage/ene_ub6250.c")
> Signed-off-by: David Fisk <lord.xidious@gmail.com>
> ---
> v1 -> v2: Shortened the block comment per Alan Stern's review.
> 
>  drivers/usb/storage/ene_ub6250.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/storage/ene_ub6250.c b/drivers/usb/storage/ene_ub6250.c
> index 0da8b4b651fc..c7d23a08f5bc 100644
> --- a/drivers/usb/storage/ene_ub6250.c
> +++ b/drivers/usb/storage/ene_ub6250.c
> @@ -2052,6 +2052,13 @@ static int ms_card_init(struct us_data *us)
>  		goto exit;
>  	}
>  
> +	/* Verify that the btBlk values are in range */
> +	if (btBlk1st >= info->MS_Lib.NumberOfPhyBlock ||
> +	    (btBlk2nd != MS_LB_NOT_USED && btBlk2nd >= info->MS_Lib.NumberOfPhyBlock)) {
> +		result = MS_STATUS_ERROR;
> +		goto exit;
> +	}
> +
>  	for (TmpBlock = 0; TmpBlock < btBlk1st; TmpBlock++)
>  		info->MS_Lib.Phy2LogMap[TmpBlock] = MS_LB_INITIAL_ERROR;
>  
> --
> 2.43.0

