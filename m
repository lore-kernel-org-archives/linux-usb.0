Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620510;
	b=qQ+80E1GpaTOg8pfe9VTg0oS3u47Q318cov9bMunSduHT3LSGbpAzj+iNBxQwWtgCdmj
	 gWGky1iCQqUxPOQPOumMu2VUh+Hd3bdvbjoGTNdmgYQEhUMuDJwHPBdJ/6f2R5OxX6m3u
	 lgiPGTmKG4tnnZTMn4/7lt7Ljbv0iWeyqc3bLqCEQHENbO699uwX0XQWlPNiJhPOjMBiI
	 g3RjgZa2EwCvCG1MVJ9G9dzi/LzoPxEL8RDFWMkyd49pkTGgnI2vy8XFbLxNLPknY7VLR
	 Pw2V514lWPBDboRadRnpNYdr41cmPohFHsXRTll9/Sjs5TRj3WeUGDzwlZrLJR+raZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=75L+VZBLCZqfuVHIfa1aJI7pyZNtiflF+q5dIV7o4ZE=;
	b=kjsTVo3a8KPEgQ08mH5tokG5GRpMu0l9XzG9y7SBVnu/H7/vKGkRxDdmqu3v6hj1qU+v
	 xPM0z5SBqOhp9x22FvsR7Q8JiBr0JPtCAEoACf1gjDZlopMTSWinHSREMCuQgdIpdAz40
	 J80Sl3ucCRp5pvpGZ0OXSrhu9Pfbp0xBXgirr7F6vaJd1KNRjMjHoDMt4NXAw25iBwxzQ
	 sFTmeCg/meU39cWWKfnZm32bLyuApxQMZZcTRF3WEKGWY9WnsLkJPXRnd2Om3ERJ4DgHy
	 EQ2n3b2p1zdllVYocUzk4ZSYZd//W84PkcP8nsaeMpSnAs3c6e6n2gM7XI/xrNDLjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTYyDkuA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172D1606A32D;
	Fri, 18 Dec 2026 19:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTYyDkuA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9AC1F000D9;
	Fri, 18 Dec 2026 19:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797620509;
	bh=75L+VZBLCZqfuVHIfa1aJI7pyZNtiflF+q5dIV7o4ZE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oTYyDkuAy4S50445qi2Mj4Dpo3GpthjQzBr52efgPGlhVFagor676uL4xp2AFTt0T
	 fsLOnkDcm0KvuWAK7Rei0GQfK9FJNM4uVEWkR3jfuo0PCoLnqLiUqfDweyMrk+vNsO
	 rCDhlXmCeBUqaVtsXzX0bqFSrWZQmrwrIEVGwDho=
Date: Fri, 18 Dec 2026 19:53:08 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Serhii Pylypchuk <sergiydjan@gmail.com>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] usb: dwc2: hcd_ddma: missing dma_mapping_error() and
 direction mismatch in dwc2_desc_list_alloc()
Message-ID: <2026121845-deplete-spoken-6db7@gregkh>
References: <CAM6ZSYw+EmJFikjGGbYS6etUXn+wyAjiP4mnMbGgxO+jrUewiw@mail.gmail.com>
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
In-Reply-To: <CAM6ZSYw+EmJFikjGGbYS6etUXn+wyAjiP4mnMbGgxO+jrUewiw@mail.gmail.com>

On Fri, Dec 18, 2026 at 06:37:45PM +0100, Serhii Pylypchuk wrote:
> Hi, sorry if it is a duplicate, the first email was filtered out.
> 
> While auditing drivers/usb/dwc2/hcd_ddma.c on mainline (commit 93204efc9),
> I found two DMA API issues in dwc2_desc_list_alloc() / dwc2_desc_list_free():
> 
>   drivers/usb/dwc2/hcd_ddma.c:76-88:
>       qh->desc_list_dma = dma_map_single(hsotg->dev, qh->desc_list,
>                                          qh->desc_list_sz,
>                                          DMA_TO_DEVICE);
> 
>       qh->n_bytes = kzalloc_objs(u32, dwc2_max_desc_num(qh), flags);
>       if (!qh->n_bytes) {
>           dma_unmap_single(hsotg->dev, qh->desc_list_dma,
>                            qh->desc_list_sz,
>                            DMA_FROM_DEVICE);
>           kmem_cache_free(desc_cache, qh->desc_list);
>           qh->desc_list = NULL;
>           return -ENOMEM;
>       }
> 
>   drivers/usb/dwc2/hcd_ddma.c:103-106:
>       dma_unmap_single(hsotg->dev, qh->desc_list_dma,
>                        qh->desc_list_sz, DMA_FROM_DEVICE);
> 
> 1. The return value of dma_map_single() at line 76 is never checked with
>    dma_mapping_error(hsotg->dev, qh->desc_list_dma), so a failed mapping
>    can leave DMA_MAPPING_ERROR in qh->desc_list_dma (and pass it to
>    dma_unmap_single() if qh->n_bytes allocation fails).
> 2. qh->desc_list is mapped with DMA_TO_DEVICE (line 78) but unmapped with
>    DMA_FROM_DEVICE both on the error path (line 84) and in
>    dwc2_desc_list_free() (line 105). Since the controller also writes back
>    descriptor status fields, should both map and unmap use
>    DMA_BIDIRECTIONAL (or match DMA_TO_DEVICE consistently)?
> 
> (Found via a local static analysis tool; not tested on hardware.)

Please make a real patch and test on real hardware and send us the
change if it actually works.

thanks,

greg k-h
