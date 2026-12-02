Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226038;
	b=wcVcesu9xIX6+FohHuGmHD97wxLjpiFGTBNIwGpOn74rLxSZ68Dhj1jMxvGum6Wz8E2r
	 jY4tqpIvA0vgz3AxQKwkmIuIQbv4WnTqDdmHdHxMAws7ZCewN1+MwhMC/0cnpIsrt+XeW
	 SisyTRxRiTLoE7BJo91BEdHgF/qvULb1GGX9YHn1ykQEbuYmB+TTVj/+F3uMG2kP7ESzO
	 KT1ZagKsb5SY0t/VqSu6KMtmmI3EebIhWthhX47ShlyX2ZKoAWTMzZMCOJ2C8nCzgv4Ao
	 DN9awnTj/adPj/6YOQQNSLGfZOGSLz+pYmpOFjF/f4k9sOJtn5oOFLDZ1MOzNuNB11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
	b=2m8WclpXDSKv1xP0+fI1ZpPR6GxcFy9gwGz4XrLTx84iF9wco5sFjjx9Mgi8C2Tx/tRa
	 nhDTu6CsbdeQdTdwSiEawf9bIsIbEnsri9mdISIuJd9hrrF9pp3MdhXUKcKf946GkgvQL
	 L2cNq/Az2FvJld4KIyEK12b45J9QJ5ycZmkoKKNq/o5nnNPvga06Jnj4wZQLHg6L3TfYw
	 ZjhlNtpgTT+0FT/igO6zH/4PuOdPCeRJdiP9lAnTiEtIHV/2OoR2XpUWzlD/3TcfR1VP3
	 4uMlNt19KDBqMRNXSQJdmBgs6cTSerg9IHbpXfqCcUfeIGaoDTNThZ1RDdSGlr8h2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=H7OeYwk+;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B1E606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=H7OeYwk+
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9212dac247aso128959186d6.1
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796226037; x=1796830837; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
        b=H7OeYwk+ZCpO64RQPAjFgVA9m1P579XTpbxE+oa9AVFpzuJ4Lz5aYJV5+eZwYGjhO0
         1qCHLaTvykde7ehFOMPF8scJ1ZDR8FsgdLzeyOd+BegHiExyOmx/GIAIp4sw6WmL3lk9
         ZoBxhK2uk9cdVSIoJSR0cmFRmlaJXXCW6Gg48NIbRnRakrNzDOVSpTEB7ssoV/9YUYlu
         G57a0q4BpU3aetRm3caAAstcU+0rlN+9HjQRz2porDB7kOAB0vS0toCFDaj0C8w/Sqni
         EHo/gyCigLNeZ/aMp+pCJ2XY4585+U4iOo/VesxF5oQkz8TUYDzWzk5DW/ICdL/Gmb2i
         Ub4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226037; x=1796830837;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
        b=gAObYZR1Z5xOn7j1FNuRqaVKpNsQzLkTiyvp81MvSE7OQRwjeBR6r2/93jqLXBVKBh
         Vo0hj07XXunpnDJ2Sh+klfzHmEjNeInc54MZIfduW+s79fzQB3GbWwpGDuckVUEI0wkC
         hLXPl3cNUaxl6+OYTEJPuiGn2NoBxD/LquQSPrBQQtlh6h8ic2dugIPcjypEBWXAmCZX
         2EIcYTha9j00O1rRL9pTDr93T+iLiDsERtrtmMV+wDT6jIWYjadXWM1ONGeW/iwStqlf
         iDHqowk4iZ52ZzJTFzvjWJ710ThNop30wsJvYsQh0za2PUHhf4A5h1f19y6OcktWwCCU
         RfoA==
X-Forwarded-Encrypted: i=1; AL+hErGThWbyY4i2KEMuvdMDsIpgTg8Rnd9yspY2L1r3JG6UVbpjZIKnI/2XbdA6ofVvP9Vr1KiF32N0DQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jRoZrI2Zr5dvVPnpBdt8qrqxOChEMWB6aSCz+oeAWoIobz5yS
	CynxrKcKIKs2y0Ci876ppjkwF6wwQu2ov3eMNA7ASL8HbkF7KnvH6C2h1m4oUx3UOQ==
X-Gm-Gg: AZFdTZclirKEHG5XGBm9AAjByF9tRypx0O3bEivHWx7Ou2gMpSrz3G0IHyP49QeHTiG
	hhCXa9oHiKG5D+xQbeFMTw5d9mlV2BZtHLNa+sAX8nmuD5/D6ZDsHOByI3PKjcrTRNvIbAFBQpv
	6WK2bUlS79Bd6SMULLBBQvyQ5XeUDPI25DiBwlFJtSH8TOitHrTEe0hNhOEOQkrYiftPgCQmNdL
	uaxXl4bpyadpAsYN+JBwKlUkGQyKJVYYrli9lB+50wb+wIvL6y9ZVpKQwqPBHComMOhTaYvcRKw
	GYU1NdCuy4D3saxfMacYhgETExh27oCDyS50YeW9/IzftVVQdoHTZGiZWdz3m+duYXMwr6VJrlm
	FXFERlJuoolwjvNS7so8Ha10PwI7IH5pHg1SpQT2WKCF4v8iwfLvs39H/2ESN+dqQdeXNpXjkEW
	x2lOlXZ8EW/ds7yWApNfIv7W068RFqY7+UCjTIjF864lUoAXEmgWdkpq+fichxDpwu2pjwVnKgD
	HnAHTL4hj0hH43XBCGLJ6IsvYJrccjj+FiyVClnyTQPNQXrTcztIatlTJEEdUJVn5t6RHPpKdxA
	Q4by/UCotD7dtSQFIr4JxqRykM+zHqtFQZYy0Zby8tm717o=
X-Received: by 2002:a05:6214:320f:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9213541f3eemr698653646d6.32.1796226036485;
        Wed, 02 Dec 2026 07:40:36 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d383asm352252106d6.22.2026.12.02.07.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:40:35 -0800 (PST)
Date: Wed, 2 Dec 2026 10:40:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: gregkh@linuxfoundation.org, mathias.nyman@intel.com,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: core: reject SG URBs longer than their
 scatterlist
Message-ID: <c8227ea3-c381-4d38-bfc9-bc8311a87436@rowland.harvard.edu>
References: <20261202041214.97186-1-artem@trailofbits.com>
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
In-Reply-To: <20261202041214.97186-1-artem@trailofbits.com>

On Tue, Dec 01, 2026 at 11:12:14PM -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB that uses a scatterlist can request more bytes
> than the scatterlist covers. usb_sg_init() copies its caller's length
> into transfer_buffer_length without comparing it to the scatterlist,
> and usb_submit_urb() does not check it either. xhci-hcd queues TRBs
> until the requested length is reached; after the final entry it
> continues from the last DMA address and length, so the controller
> transfers data outside the mapping. A USB device can cause this
> mismatch.
> 
> Reject such URBs in usb_submit_urb() so that every HCD is covered. The
> existing scatter-gather check is skipped when the bus has no SG
> constraint, as is the case for xHCI, so sum the entry lengths for every
> SG URB and keep the maxpacket check conditional.
> 
> Found and fixed with AI assistance.
> 
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
> ---
> v2: Move the check from xhci-hcd into usb_submit_urb(), as suggested
> by Alan Stern.
> v1: https://lore.kernel.org/r/20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com
> 
> Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN): an emulated
> storage device that makes the driver submit an SG URB longer than its
> scatterlist now gets -EINVAL from usb_submit_urb(). 1 GiB direct I/O
> over usb-storage and UAS on xHCI, usb-storage on EHCI, and xHCI with an
> Intel vIOMMU showed no regressions. Built with W=1 on mainline and
> usb-next.
> 
>  drivers/usb/core/urb.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)

Acked-by: Alan Stern <stern@rowland.harvard.edu>

> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ae0d61b5081f..2a3b317f2de8 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c
> @@ -493,13 +493,24 @@ int usb_submit_urb(struct urb *urb, gfp_t mem_flags)
>  			urb->iso_frame_desc[n].status = -EXDEV;
>  			urb->iso_frame_desc[n].actual_length = 0;
>  		}
> -	} else if (urb->num_sgs && !urb->dev->bus->no_sg_constraint) {
> +	} else if (urb->num_sgs) {
>  		struct scatterlist *sg;
> +		u64 sg_len = 0;
>  		int i;
>  
> -		for_each_sg(urb->sg, sg, urb->num_sgs - 1, i)
> +		for_each_sg(urb->sg, sg, urb->num_sgs, i) {
> +			sg_len += sg->length;
> +
> +			/* Some HCDs need whole packets in every entry but the last */
> +			if (urb->dev->bus->no_sg_constraint || i == urb->num_sgs - 1)
> +				continue;
>  			if (sg->length % max)
>  				return -EINVAL;
> +		}
> +
> +		/* Don't let the HCD transfer past the end of the scatterlist */
> +		if (urb->transfer_buffer_length > sg_len)
> +			return -EINVAL;
>  	}
>  
>  	/* the I/O buffer must be mapped/unmapped, except when length=0 */
> -- 
> 2.55.0
