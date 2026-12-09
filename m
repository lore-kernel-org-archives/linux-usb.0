Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814188;
	b=SN4O8sjYzBRGnI56qGyMjLvdDvzBSx1goOwrmL76/4NYDkZih85W9StQOstZp36vr4O1
	 i3I+owFPSP8Qu4ZITwYagwDpbBw/cIHnTYZJ2ihG+O+JvVJ3JWUQoCOLkCg5bkEJgiTkr
	 +436BBmy8f0kYaezEPLNyGkfF+J4NkteMzonKJ8dT5EFqtH/4ipgD1UjLEndmF0A3CYb9
	 jxEk9teS8T6M/ngqDtjpbFA5921wb99cvhUR+L8EoIIhon0dS1bArx+3Y6d8duqD8r0yw
	 zwmBAK5NlCeRR4SCO8nfGlGuQ2zLfPVveCrFxLUTGFfiHA9qwbmpPUIKq8YG5N1NG/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
	b=Z6SBoS1kTy6T4n0i+QD2LWF2jmozQScMeYw3FiLeNasaGos2RZ5eWdPIjOBDJl6ybrzN
	 WC7yag/DgQiQgwCabJwWIgYj/Q2JMn/MlZBfJVVWSP6aah5U7uLGOK3BgKjnv4c0Lzsc/
	 H5l0JrHxH63QsKwsDQSSRuO4z9xdKgani4tuLzJPrxKEhdfwKi2KzVUkakGTIZH67/IFs
	 EMBAEx84rLBFmQgGcf19Cjx20A7WvfEMRz4FtdMOl7ztm2+gc3qdri800TF22VKZCgeX3
	 vhRNYF6/EbGOBIU8TaHX0MlCKWDcPu3+7WrdVsHq9UenIGUVLxFmWPaUSXI8DvWFnUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDs7AeFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4833D606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 11:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4833D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDs7AeFd
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213f004a14so11855986d6.3
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 03:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814187; cv=none;
        d=google.com; s=arc-20260327;
        b=Lp2grWr7XLrY8vWGIIvS2MN0uxVB5beKoy8s7Bzn8QlYQZnWwtUCBOhx+eOCyaAY8X
         /QRW8PNJBO8dkfQi/9XKBuVcWAg2mQ+OYBuRdtG3jzP5w2aBxAJetFyZGEL3DRM8j5av
         wTDBjQNuKQGWB+5WDJwRiKJlG5zB6jACMoGsZMztxj4MJ/aaU8o6h/FthyDxYADJhZab
         oFgZJDs1wdx25Fmpv3t2Pd7nVTNWQCySUP+A9gvAXFEABLRGu/rQbkZUXN/cLDhXlYt5
         rz8Zs9nfIUqqfHK0MyempayuvW/MFKxVbLXZndXw2GQuw/AzDW10yk2YgzZf2sQNzoJM
         umTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        fh=rveHJ9gq2DsFj+uFj0ZBobc/0YVvzU5CLAYbgSEVDHc=;
        b=J5zcRCat08pZoBrAbMePr/EX7/0Fp9aw5Yl4DmkAANldJXsj8PcYAEmBjRRiibwb1T
         ICH6asW6fRgMpAn50yfWwrLGLLQ6pNuI3P2PryyI2nBktNuLPJ32zIXl+hY0YsTmI0kv
         HVifPwDYc6Rp+MQXqoPXyczuVg2E76bTrvyY2RAh71Y35BIKYAgOXsfsyZKdJcLCGTbK
         nDG3ymAp0YqCWpwlpGzZ7Paih8cKwpl6t8Pgod0rYUSKVIHWN11Igy8PCXh6UVpt/Kwx
         Gk4CikLlIGRoRihDxOv4iRlreeZTZ+diN7fCbcJbAOwdwQBZ8XY9Nw2v7JL9k7Y0nXaR
         S/+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814187; x=1797418987; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=nDs7AeFdoConeZffntSalT+6wAarUX2g1PIG61XoCB9pH0I1mX0rge8HIImZWg+i2O
         cnUKVaOifFoEOPTc5o6P1rRmZt/PEE0g31Q6aYEVQLwTyzdqKNJsCACKTlU5KHkvipNj
         9CICfFzF5P27sJQol/FqQtwrizZpndXqCDJHXb+tMFfEbcJkY3xClopfvmhSq3diloJy
         eK9Pps6BK/dtaCpww80hA2JoE1w+UAYdNaAbD/3L81UPkqG+uiTwG1Ua2Wf2Y+RFLPQx
         jBEZaeRFMQ1WJbomTm4nw1QOr9wLzxaoe1bbpPWsHf4lkPFXf+/P4RZ49tAFGUVl2/Vj
         JH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=js+5IHozvtEY7nWC/FtTO4wVPBOcHLytHmgn/ppez40=;
        b=p8mByh1nPyoOoE7WFgKCHHa92Q5/X8b0dXnOpsz/hsXa5zMogEQzJsqcFjT7KdujXr
         0MjBK7RhOpdrYxuD0+MNPq3QApn9MHkGy/9BmuEO2ksdCfs053TCEJAg+wTfTmyDU+te
         kXvsGJ7osNQEv8WiD+N0EWzR2I3mr6/WC1UwFvUAfA/G6fkAGDSBS8+nxogW3fSmVO5P
         XBHqjvNMUAuD8kK9vdFrZzo/bK6lVmIm7GQ1e1K3zsnnOLDGPimAPk0gHUx21/NKPh1/
         TpkZ97qH1kwzztuDw2ceBZYGgP7HsOuysVMkpleHY1047TCy9dyyoboxchUXgbEs77/Q
         n/MQ==
X-Forwarded-Encrypted: i=1; AL+hErFtnvWud7tQu9XBbsbhHaDvpMQWcAcTtHDVGCiGUGwXOGtkvKu0yHkYNaNK7yh88ZHYuStdMNz6DJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPIDYXNWykryml5nzIkaMpYTdrY4LfFOX+9MR2L48RL7h3JO2h
	LLcasa5ytqiYZk5NUveq/+ZDbhDioLE0/+/yYslNHCxLPrABUFvwnQALu5lX/ToTvCqgUMPp8cQ
	XM6wkzxevkpSgwcRmpWXVyH/Q3kqfTU4=
X-Gm-Gg: AZFdTZfE5UZqAwgCooNqKFrIg0PZHt66rZO4mF/SaCiR6BcKzYTZhBUgOdizCKQJkVc
	k++1B7FSg4hlrb0XVtBkotv339zbd/GzrIQnMxNqUkZ7wg8boLJGPGVZd/P7Zn72Br5AuVxYz9/
	bQ72jOdUGyOvJOugjRp6Xniy7XHuB7hMqK0DoG+IquNmTK4wDJ7JjKqXr+wIDmcuEQK7JOgntLC
	fFA/47y5vJPMcNZSSJpHCxxi1HzJGfkxzrkF+jU2RYwo8RYQuL1QPGRL256D7xnpp6ag5LloBnC
	0tS72OnAbHz8Wd/11VISY09lVPcuvFyWMcgQaDtxUupD31kXxLbkI+A9H2VOSDcKVlKKTCj+Bza
	A2gK0YT8Ryj0H1/lUycaNJ0SJWhnjL8oU7zw9186G7EPo46KzUgi/fgdQlSCspOjHYLSJ5Iz3xh
	Iphfx1Lil4YdYkCwzOteQhrllV9m4uwiL6f6XbrOIULf+N6om9nD0Oj2u9vkNQ/ZwfsPCWeRy8c
	8HkRJWmeQZNGk1GLLYJU00HaxIzZP3CL6mh
X-Received: by 2002:a05:6214:27eb:b0:921:1e23:3e9c with SMTP id
 6a1803df08f44-923c36f315amr33663636d6.18.1796814187062; Wed, 09 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <sashiko-outbox-257026@kernel.org> <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
In-Reply-To: <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 12:02:56 +0100
X-Gm-Features: Aa3M54rnDUMAROF47dh-Vi_PTONUcacDxFWmSfo4_srQgjfoJmF5Tv4-RSOWZH8
Message-ID: <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 11:33:47AM +0100, Oliver Neukum wrote:
> On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
> > Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
> > usb_hcd_unlink_urb() work already done by the first two loops?
>
> Yes, but it also waits for the completion handlers to finish. Hence it
> cannot be left out.

The wait on use_count covers that as well: __usb_hcd_giveback_urb()
decrements use_count only after urb->complete() has returned, which is
what usb_kill_urb() relies on too.

> > Since all URBs are already blocked and unlinked, could this loop wait
> > directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
> > = 0) for each URB with non-NULL urb->dev and urb->ep?
>
> Yes, but that would be a layering violation. A device driver for an
> interface is not allowed to touch the use_count member of struct urb.
>
> If we really wanted to do that it would take a new API provided
> by usbcore.

The helper is in drivers/usb/core/urb.c, next to usb_kill_urb(), which
waits in the same way, so no driver would touch use_count. But the
second unlink only costs a lock round trip per urb when stopping them,
so I'm happy to keep usb_kill_urb() there if you prefer.

Mateusz
