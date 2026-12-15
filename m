Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306462;
	b=Y8rpih/2AGkFKoPXvWuuExP+2FbplJBXACjBkLxleFo3+9xW+M4GyYpKr/4R1JzEtdyw
	 iAfn6qY4SgefMP25Mq91Cxu+hP7XaV6BEGyVd5QJjjiEVmijXuJSSP5zHHjR+8yn0j619
	 wKKijyvINN3xSjwiuV/w9U7H88+hA1u00T3pq1OqqSpOUyEAffa56KyTwZIB3J/4XKIT4
	 U+7BYscPy7vpXs3/Rka5eppGx1KKqgHDw/J6aooVPTJa/cCao/JfYDgRZa9cZ1hC92Piq
	 h47LiWRX0xVORqPQyCw+9nZ5YGfcm6jnLmti7GwsWSiq2zH0VrQmxee+voxjXRQozKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
	b=n9YX1B18d+sRAmeUWFtJo8uQe/s454Fc+EqtyvxW3vSFZQNrxniWnWa2DVazj5kYQ30D
	 P95QhlTRmlJy3bN455jeL34uTf5O6HzuJRu5Rz/8ta00PN+xEXpjXP15XRSY1g9NAeOzX
	 W8uiF1QAaNMYZxaYG4WxHjLfdJl8G7bQx1tO6zslzi4sAeJY0+4TMoudiOGd6hkQCKUsm
	 TpABSshMBeLH1pzW1+BjOK0I9zhgjjO9+RUtyR1V/ykGAGZ6AZM3etD+yXroSK9+uPtQr
	 e9lR+6Bi7c15YYkoS5iB+wuTP7o4z8IBymF4BNL1D/jQBba0AvFd9526ceIfRKUeYzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RFxIFLVk;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15367606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15367606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=RFxIFLVk
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c95320a9fso35665085a.3
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 19:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797306461; x=1797911261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
        b=RFxIFLVksUE54qRx0z/5vOwBIkuqkMls1yDEX1SM3Qub2FAPgeUM22gpwP3L/3nD1W
         z1IkhNfiE8NZ+IUkisiFuSjmndLfcngufCsUf4r8IZlOOnRolkm84OZ+sWMLm0FoG5A3
         1tXhl+65rrwJH9V7qOs3KxUz9XsbeVLpnWf/CqllgMjkRRPZwTm5mmBF/SCmH6QjTQrl
         HMoXwwRZZhgMnROljdkdASQbG/CYFqvw5tJKpFJCuQ0hRkblfs3fUw2Gqb0ikJf1GlHc
         HxXXw/M+0PobOVAn8Ai8Hp+QORjYfg8482Aj3v5xuigOrv2+I5U3l4QgTCiHVstEGg7S
         yC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306461; x=1797911261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCI1hw3mnvP4YCz75+qb53h2nCa/XDSaZ4TajkB59CI=;
        b=wAgm2F9MupQRTP3XYJqRI7fAQrbX1hf5CUiqmzx+4KmhWT6/G8AGT0+LAIGa5g390u
         qgGE8cyCcPWnEJlyin1aWjrtOdv3BeL12NFk3FS3rLDSDEVw+yG5PP/77w6ZRaG52GY7
         qCxn4tqmbd3UF+jsyUhuahUg8jQ4WpFYtnufDjUJjGQ1P+mUjlK3CWXf3M6Wm+MUQE7a
         ltoEvDT3gT+zfl+kv+ZZvgTGvte+A/BQqQpIjT8ed0jchlo8lkJD79DtvDG+iNOX1/gz
         +jVxZ1E/E4PCNRv+CwlGsJJ+n64ftHc31mdTB70H4hvQr/uj4UDij5ZhAIWCspQ7YiCG
         2t+w==
X-Forwarded-Encrypted: i=1; AL+hErGvDg5r5XSoREGaYm6rHSoiMaURt6s/4EZfrNwOc7KnA49rIwdsaDvCwCw0G8lO7kEzp+cKidazenM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tpWiALQE/1QlGuyiDe3LhSmguwvsvsjrqUKaxC50jEOCJmpP3
	jmeiJm9+JEoBq0ovIxTyMRtTUhVFLel7A07rMq+END5sBq9NqJ/3RGRT0sjRzoCvB333LpzjIfx
	OTUO1cg==
X-Gm-Gg: AZFdTZeVaMFtKZ9coxTgt3lhgO3y0wl/gXYeKnwHhGq3ILONxK2W7dv2DV8hH7I5TL2
	N30GlkuTDzY1dixSDGJSroqE90dXBBumsi91/xxyK1dIjZculWzWoOh3JZ3DMxdJzpButcCHYbv
	hCQ53ElCdELmJAM5IJM88+nQxQXWDd+Ii0t6GJxtj7+pnccRCTNHzJ4BrbhPUkuQoLafezx4qck
	Mo6HveoRbM3GOufNQH60q2DE/hLQcqcp4X7gX5wY/spe3+4E444IgMpHXxUKbgMUh3lKZyNXBIO
	SdWVc2i7I6y8jSC1FARdVdk+cfYG72r/wCl1xdoUwPNl7LawsOZ/BR8JupYF7ZvWB6ERIr4FCQ2
	OcIR6ShBFJwr5nwe42aD+VDEJsnnDpSkFZiGY3iO0GEMGiLP2X9Kdk8x1sckTi8CM/fc+pFiB2Q
	5KaW2M3plCW5LKcyzn31XwQgS6frmH93XBvrQYKRPrz3/7g+OeAA3lNCfD0pw3vGQRZcq/pBGha
	GdKKXu/Z2i2mdwPrZPJ7FON5mRXJxognodeUNPh/ELlUjqdiYJkCx8lIRg9hZ6h35CUchCzl9kg
	Z4/pTl5jwwulFxSMN1kbbBuA9/aX07eWYEIp5hCwwKQlTnUw8Lw=
X-Received: by 2002:a05:620a:4411:b0:94c:b08a:2a01 with SMTP id af79cd13be357-94cb08a2f1cmr108120885a.20.1797306460976;
        Mon, 14 Dec 2026 19:47:40 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f1ce19sm20973585a.31.2026.12.14.19.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:47:40 -0800 (PST)
Date: Mon, 14 Dec 2026 22:47:37 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Oliver Neukum <oneukum@suse.com>
Cc: Andrew Hunter <andrew@hunter.camera>, michal.pecio@gmail.com,
	linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-ID: <b71e47ca-5ebd-474a-af76-2b379081b5b5@rowland.harvard.edu>
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
 <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
 <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>
 <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>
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
In-Reply-To: <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>

On Mon, Dec 14, 2026 at 09:02:11PM +0100, Oliver Neukum wrote:
> diff --git a/include/linux/usb_usual.h b/include/linux/usb_usual.h
> index 712363c7a2e8..3821b17bd9e4 100644
> --- a/include/linux/usb_usual.h
> +++ b/include/linux/usb_usual.h
> @@ -88,6 +88,8 @@
>  		/* Cannot handle WRITE_SAME */			\
>  	US_FLAG(SENSE_AFTER_SYNC, 0x80000000)			\
>  		/* Do REQUEST_SENSE after SYNCHRONIZE_CACHE */	\
> +	US_FLAG(QDEPTH_3, 0x100000000ULL)			\
> +		/* Limit qdepth to at most 3 */			\

Are you aware that this won't work on 32-bit systems?  The driver_info 
field of struct usb_device_id is declared as kernel_ulong_t, which is 
unsigned long, not unsigned long long.

Alan Stern
