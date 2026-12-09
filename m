Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812430;
	b=k4fbYI7I0ZYk+tq7LKQguqbZdbacFCEVGP+5xvtUeu7EooSdqN3hN/VV+dBgarqM73lD
	 JzowYsdGQJ0PLDOknCeB8rwAhj6IloSKbMTBGozNbQ+tsw713fFtRL5uah+OqoAGBE/bU
	 BVXxodz/cJi6qyTeVk7Pt+KplydPUiMyt/4CYsd4iJYzduocpGPb6gRkrNy1D4caYWBa5
	 4n1jhAauwdCKNY1Ooo3yae6H9h9J6OrPdffzT9housvuuVC+/LsOt8yWs9zvyA7EP96mB
	 VJapIHFH5clFwMsGeTbgntmtNoj8RhtCKwAGEOD+1g2sfRgJ6itR+uYZOJD3qriJStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
	b=3fv2ItIVogUtlnjV7gVM/EFELAXA4yYsl9mbBWwVXPvuMCR4JmiaV2sATyJB6K44Lf3m
	 Ux9gFq1DaL4nlbW2UP9ouldyrfWt0zXS3pcJNcXSeRckuy2v+lLOimm2xhGz7BXGFoLYC
	 055qZl5pWJ3pfPuNKortwej2FI+Tkj3/vNz5asMhYwvwVZAqXS0zMO+Y6ahSJY3A/J2ie
	 x+pa4SbjVf+wOi9agcZEMgscyVJ4VTH0UcPyimwOHotTjrHt+zT3eLlAAHqdia6bLZXQq
	 PqQsGknDj/dMGlgZQLdAhh09iafn2qaxsragt3yD7/EOFD/lTlEOlUyEO/iY/6i1aCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VsUoxvQX;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1075606A330
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1075606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VsUoxvQX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so6236055e9.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 02:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796812428; x=1797417228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
        b=VsUoxvQXaCMy47M8Wavy9QiQg/nXg3I1H6l3MB6pypFxWGi6AG5mbD1RkPrIlXzl7/
         zfbLi2m7sQfPkCc/ZP67CpdwnDOphMdVWq5AsWX3YjjTnY6HDOjcmd4OZLr4h5KcF+Lx
         lcuFF3gVerHkm41mSGAaEUH7IFdlJoIZxLerEox7PCnk2ccv6VWujbPekl5M//jvX9Wf
         sKWamORMUBw4MK2L0Iw4pp8tkU770whIaHRG32cA180G5y4QfPZ0usJYDGMSSsM+szV6
         dgRNS90WpCZujylDM25qJxv/D3RAYJl5jlM1LGOEd3yVPEd3DLeD1tgybiIezsqY35fm
         tLXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812428; x=1797417228;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
        b=uzLhDDLfaxK8MCMPMBMtZHtQ7UiFAfk+VI6qHz3Ap/ZrLnA5x5QG+HKcN8UVbujEkR
         akCMIVggJq/AXvyBo8U/nIwP0hxRHd6r34zEOXg9tS/0KtCN0koXzzZ9LfCLKNbdZDQi
         GFbAOq/KlMjdq+91b8cxjFSwYisSAZYUKvJIkz6agCMz9LSQpo8PdYoyma/iNkuQISyq
         l7jI0dT0MS/t7vcm6GIqkTbhbgCq/lPNTYB+Hssn5+ytAD9FOeyoCcC4PiIUxDmf0ygN
         NkDN+JjPWkyVMnTV8AnmruZfKXiCqUjPyu4nUAVlFyfFtj58M0p2ZOhVwMrlwq0xSPdI
         zNFQ==
X-Gm-Message-State: APuU4Z9GmoxPyVCkFgA7cjoH3XhId+cOvRO3Ra/bpBtOrZ335oH5wLvw
	A8o+dHDHnZETEF4tKjMhopzUpGxGMzGRyKX4V5sGXGE+PVXimlTNNN8ZD2sAImHL4YM=
X-Gm-Gg: AZFdTZfYZfLvBx5EmNiDbiRERHAGaU7wznzttrIZJmhP4FW/MH7qvRl779dULrGUpGu
	C/zP+W8iZGPkFb5gekZgtXTyR3sAWkpSh8kEQn9pOJYK+ZNnsUxExqikIuvv2fV0c1qywWjMBxZ
	92rx4gGWsjjNW7GbYdokdziMn0yhBzKszzZ6uD+RWISjhYRvLjbg3eQu9OMFRPdTRKLw8k57ySE
	zroRlOlCUzLuARR7QRTovRu9WFpMP5+Tuqa2QwNUiKVBUgomK+N+vPfkKQ+0jMuj7jwVvuuLB1W
	fgz9IhmuZ5HSii5kXk5Of3t32tkaNC0K4ssAXOEaDpz2J8T6Zui1PkUpMM8y4RayGGRULR6SVEi
	wt+ut0IkXr/iwGs0DO0h0RWsrL86LiklNtITv3GRGFiv1LD0FRE2K8RX5JZqpUgTaagJJ+I4gvd
	bDcyprRSIPWA8nxrpFF/4ndwVj3P2bEAUX++DD5VNts5x32E0sawtVSvjMh2jQEsO6m5Mt3cB3v
	B1RZQkU3zGnZMJqwmfoIeZex13aVxbR/LNWs4GQn38guUsOMN6RojrYuup6/WCbYheeoNZFyjAB
	TMhdOMuR3DBaDwBs6NNXIx4feHd6fBBI2z44tBWeI5JM2Hm1DR1gFqHfZGQyxodeAVlUhbE=
X-Received: by 2002:a05:600c:1384:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc0ed3a289mr47089725e9.30.1796812428187;
        Wed, 09 Dec 2026 02:33:48 -0800 (PST)
Received: from ?IPV6:2001:a61:1390:4f01:37b7:f55f:9186:f9dd? ([2001:a61:1390:4f01:37b7:f55f:9186:f9dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11b0573bsm25155545e9.0.2026.12.09.02.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:47 -0800 (PST)
Message-ID: <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
Date: Wed, 9 Dec 2026 11:33:47 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: sashiko-reviews@lists.linux.dev, Mateusz Sikora <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com> <sashiko-outbox-257026@kernel.org>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <sashiko-outbox-257026@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] usb: core: usb_stop_urbs() redundantly calls usb_kill_urb() in
>    wait loop
> --
> 
> commit 63ffa6db157f4b39d70876736ffc2aecc2df65d8
> Author: Mateusz Sikora <ms1qaz@gmail.com>
> 
> USB: core: add helpers to kill and poison several urbs at once
> 
> This commit adds usb_kill_urbs() and usb_poison_urbs() to block and unlink
> an array of URBs before waiting for any of them to complete.
> 
>> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
>> index ae0d61b5081f4..5cb31a7bd73e4 100644
>> --- a/drivers/usb/core/urb.c
>> +++ b/drivers/usb/core/urb.c
>> @@ -806,6 +806,79 @@ void usb_block_urb(struct urb *urb)
>>   }
>>   EXPORT_SYMBOL_GPL(usb_block_urb);
>>   
>> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
>> +{
>> +	unsigned int i;
>> +
>> +	might_sleep();
>> +
>> +	for (i = 0; i < count; i++)
>> +		usb_block_urb(urbs[i]);
>> +	/*
>> +	 * Order the writes of urb->reject above before the reads of
>> +	 * urb->use_count below, as in usb_kill_urb().
>> +	 */
>> +	smp_mb__after_atomic();
>> +
>> +	for (i = 0; i < count; i++) {
>> +		struct urb *urb = urbs[i];
>> +
>> +		if (urb && urb->dev && urb->ep)
>> +			usb_hcd_unlink_urb(urb, -ENOENT);
>> +	}
>> +
>> +	for (i = 0; i < count; i++)
>> +		usb_kill_urb(urbs[i]);
> 
> [Severity: Low]
> Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
> usb_hcd_unlink_urb() work already done by the first two loops?

Yes, but it also waits for the completion handlers to finish. Hence it
cannot be left out.

> For every still-in-flight URB, the second usb_hcd_unlink_urb() acquires
> hcd_urb_unlink_lock with IRQs disabled and re-enters urb_dequeue() under
> the HCD spinlock, where usb_hcd_check_unlink_urb() scans urb->ep->urb_list
> only to return -EBUSY (and triggers duplicate dequeue tracepoints).

Correct.
  
> Since all URBs are already blocked and unlinked, could this loop wait
> directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
> == 0) for each URB with non-NULL urb->dev and urb->ep?

Yes, but that would be a layering violation. A device driver for an
interface is not allowed to touch the use_count member of struct urb.

If we really wanted to do that it would take a new API provided
by usbcore.

	HTH
		Oliver

> 

