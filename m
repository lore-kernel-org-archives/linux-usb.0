Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622880;
	b=jbMH1boMfwF9yuL8nOedfnAiD50mbg5U7kA+w752WRBNSbnWbK7tcmsrGL80ZJ3rHm6l
	 4T9B85rTXnU/kIjQdZgsZrMKXVQRbl6C/rARc/8aop9FCyUJac8MsHRvURSC3Yg2FITe/
	 zP17h9WdTe3qSRw2BC1fRO6L2nBZKfEsSIFdCuzpAsbrTTlG1CcntdjBRBvOSMHknflHb
	 IJn0xIK7rKKD2+hl8Sv3tHkFyHpW56RVPelvYvgjLx3JjlhyETIDGiM+se4S/Js327juZ
	 eJPOUicI0zUd3PVCl59oWzfMzsaqQAP51Ds1rwb5j5X2PeBSps7xRGUt71N7qzX0dRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
	b=qh5OCyKTKmhJuWc+3pbKMAzGlys8VRS0IjOhyEG6+cUoDKvCS8Mcxnd6PKaQ5NNotlud
	 HWjv+970qiMmKNUR7XPOt4hnS9hcaBm/gj0hyhdrvc6a/fg6ChRLUu2zz7P7cz2wp1f9E
	 IslkiyVf8IqStEL0nE4wOcNchiCmjC5jaQSjg+XIVoz0jFEn/F+OtxAXGRrzJXSpwILvE
	 BLOz6cYaG7RpC/IleXVz+Opy2s1lo6Y6TlyZI90BFAZGqeuXCxAcunwrexsoaBYAvZ3qO
	 D3jafvvL2w2fSeF46oGWu6Z+n0ImWDndTD6BwYRFjZ0Z7xHjsJ4KtjlzkX+J67QyuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bPDqhJHd;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7373606A682
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7373606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bPDqhJHd
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso65668555e9.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798622878; x=1799227678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
        b=bPDqhJHdkob7HRFGHf7akEzLAcCan+f9FCobAacfGmNKbLB27MWd3fhFDLSsoCNJEi
         UH2liFwwZ8HrEelSPwMfDFvcl/jfjgOCCC5TNg6a9DiS0+ZnF5k4g+1UAX5lfFEOwf7j
         x9h3Hv5ndTtpuZtf0AG3OxinyyQ4b1iU9KnqcHZox7mAteWb6AMuAb8q2mrJbT3I74qV
         7XHKlVrCAj0o+/cwXHZKIJT/8l90JO8UbYg/mrFROLckxO1db/wSwtVokt59ykLrwQV2
         RrkLexTaUMR6gHGGMuYeyaonhIGQjRUilcq4mcwoYItJbfSpmoVZ+D0kLyGu7HbX/9jm
         WAaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622878; x=1799227678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQ28xKiSYRF+qt8V+aBhNld0GZIhR3FJUWjxJ5XeOyg=;
        b=o93hDADEtD+fXKuk50AOrN+C4M7briTQIfawB9cMIZ2rqBpyrzQDY5B4dFutv3Z4Rv
         qTdgZPSyt/Fcugbfx29wwMU2MCoiuINx74U5E/BaZ/7qn6QTkP4a5IljJXnOnqa0vpRS
         qXoJ17xNVMcF6OtkMDQgWozY3OYG78FJ58PIyhUEPfWvg3I++jfkpOLsKBSdXdnN0aIh
         jPPd9s6uxhBXnROWw3b79hnLAPWRaRDDy42ekpfd+vV7OdJX+Evf+ZmxnmtPX5N7hvXS
         Rrgdocb9lAx1/fBKjUhroaEpmSy/yvaW1SinQ4MxE8JRaBmAIYr3O9t2p/IujC896uXX
         jTww==
X-Forwarded-Encrypted: i=1; AL+hErH1RpIIJDC0P9CixZD0kzqtk5mvJ9wn90quHrCPOgWq7RrHr2CZA2SUQ5AeigRpPmJvXlP7b487AdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutWVKUETepb5DCxnk6UCVVvJ0At4Gn0qtHYJBfDRLByYhhiKq
	9/CKNc6vgm3fi6S/bHWirVDnI8d8uooEl7EH1rCVsey6Q8YWwVAHHv1vOO8QlNgyxps=
X-Gm-Gg: AZFdTZe/gkERccJi2mzpZ+Jzr2JekOjYuOOhzy2Tjzqwz8nu7zItuDJo2MBBmSsrlCq
	Z181Q1Iydsa6aE5ITO0NychRLlfV6AEkNnLt3eIbm4+OQQnOKWeIs8JSIkbwKOUDk31bAfXV6oS
	5z2XUYug0W+l8/cnjek4eNqv8nmNqfwlqwcqdmRqcShNKxgSSS734pVUY6hsAXuhHdAfK3rbRnj
	CNj+Uf2B/ZPqIScQAOMNUr1Q6kzfjijdRT8QKTgeSa5lC7X9/oakfmEi+EuGp50PAIootJn5XRu
	yF6l00SI4c4IHv7gbLR363XHLqOTdEgxVk7nmhfQlQOTIRGj9suy+xixEhQEYh4swl/5OC5TRRe
	T+gS6+iVEm32wPhFYM95KW5rLFuGwxsYEt3tK0IT/5zMvGci+/bCeIko4RUTxlldHDnE7on7nc9
	0n2nm/0wjOOiRuda0mBOHTIOdd01WuPOSXIxduNM+NsmOeceFza+K/nqdLdZ5SEXNjOV4O+uHPD
	i9X3xMBavOaI/G4Mjms5NrhuiOIuM9obgIzgiGNS4Vz4pQ0JlocWZxtti/83tBn7vbqjcoKLxc0
	ZL7USaOiXeLrG6JEuJxXMRefHn50LMrzUm62tPlj48vNYOTRrrPUgfCfYH4/UGX3rLJPTmMBHlS
	UPUwNyclszMXsrEM=
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr328933665e9.28.1798622878291;
        Wed, 30 Dec 2026 01:27:58 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm705462135e9.1.2026.12.30.01.27.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:27:58 -0800 (PST)
Message-ID: <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
Date: Wed, 30 Dec 2026 10:27:56 +0100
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
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking
 reads
To: Ziyu Zhang <ziyuzhang201@gmail.com>,
 Juergen Stuber <starblue@users.sourceforge.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: legousb-devel@lists.sourceforge.net, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
References: <20261230083558.85512-1-ziyuzhang201@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261230083558.85512-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.12.26 09:35, Ziyu Zhang wrote:

> @@ -461,12 +461,12 @@ static __poll_t tower_poll(struct file *file, poll_table *wait)
>   
>   	dev = file->private_data;
>   
> -	if (dev->disconnected)
> -		return EPOLLERR | EPOLLHUP;
> -
>   	poll_wait(file, &dev->read_wait, wait);
>   	poll_wait(file, &dev->write_wait, wait);
>   
> +	if (READ_ONCE(dev->disconnected))
> +		return EPOLLERR | EPOLLHUP;
> +

Hi,

thank you for the patch, but why are shifting this check?
Once a device is disconnected waiting for anything makes
no sense.
It seems to me that chacking and bailing before you do
anything else is the sensible order.

	Regards
		Oliver

