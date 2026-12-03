Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287491;
	b=2X7wMeWE4Ilca3Dz2uDq9VV/E37PnvHneWTPZX69g/o47KwM7c2v270UfCdA4WPC2Jd1
	 2M9dw8PjOr5VDSsfDDs9r7QYvNzkyIz+6jcnFd+L3qpLTQuQD492OOGV88n8upto+Hn1+
	 L31J5sSMrWxxKRMz/+EMt7QmuKeRBeYRKxX7NN/T4vwauTImksJydXgh1IZ7J+zkJEPvm
	 iEKFWSdJQi0RBOGgwr6k3q25UxOmIF1hPE9qwfeMOxgmST/+ZeHCXryWNV8lyjt7Tf2GI
	 /gFKoLC1KUxsQ42aSZSvP9bLLiqNZBA0nuiPLW34XG/iirpoGQrZacF9COQz2YuChyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
	b=xnEavYGVK+tja3m/eJPG3uAFHc5woC2ud7T3ks9p2ccFJBlB2u72JhnXoXgcNi1aT77F
	 rFli0POFx2lG/ZviGndcgEcmImO7FMei+oRpMUG5xjlezV4mD10vM0+xo+B81ZlxxFlLy
	 osJ3qRia2Elil0Bh5JlBfqMnPdVDJ4CNThNWn7fKD9HNCr6ljcKQEddmqhqcCXxF8eqCc
	 FAb4M6ErThqTW4xwCesgKJbTexSLNtzDkPHKq0gZXMoeRxupLbD4FZHofYPKTGJyiK98f
	 HqWHjua73dmtVfDDcAsT16qgqwepfgMypPuLeKJ8kcKt1vv59kCL0RkjjSfMr8f9rAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BNAwONqH;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF07606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 08:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BNAwONqH
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51bf011392so1108490766b.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 00:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796287489; x=1796892289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
        b=BNAwONqHPUPsVK5D5amJ2Mjov6BI7tzHXiXJnpPMVQllom5zj0zo8iFQegh30ZPnkc
         n18QWxdt0OKLl+rZwX2V1v49KHdYxca5tDd8OkHW0SrAW+Y4GnS867hif6aKU2zi187d
         I3zxRt7baz0p+z1/YBuCO3MzL8Ko6l6wETLbhLpFGGG/ki8ldMfyW3xJk3oxr+mA+2UQ
         +apLSfZGUzToGG5rXitWeVLl0/F+AKnSukwUC+p2ivI1ddiEpwdfE1cGEE1T4h83BO+X
         ovKbKiue/8y0Q+OWU0svihwS9WPecThPIGxSqignrQ2IfKhfctdFzqj38o2QAOqvfxFq
         seaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287489; x=1796892289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVxIHMAv2e8NTiHGmWjMKpPXbO/3/c/H8LoVbNVKlys=;
        b=MCyK38Hck8hkCm08j0dzHksJHRo42gLi2+jfLK7tErxKzAwpIGWqH5MbNzJgXBZe7Z
         jhc7xolPS88/3dPh393jg5M/vecCrY9065hf7uSmxJGY7HWIHXr3dnR2fwRFnDgOO9rn
         WL0iDfEkWz/Bs8fi/MeYTmsbqwgdK0N8/DbiQg5eVgFnz1w6FLZuEAwv27uMF11zG5Hj
         xGjBWw+A5hZiZt05dPQVTHwi50gRfw1OHMzrFiyjw71nq/+W4FrkTGxXysMqngQLvCnF
         naoqTpGBZCZ1qVqCcV8273aEgaGe5N6Zf1rJM61Ny9+SYSFxHo5o+814Xx3nsX7XPHSE
         OPuA==
X-Forwarded-Encrypted: i=1; AL+hErGRFzxcR8m130bCf57GeKbjRqjfiGl5oKJxTM86FFW+r8oDQCBDsWzUEKKXrR8lGKbP+JnPeMJ4NKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PaWuXzmoHEQO/yGZIEBJGQF92IIljl8BL6+H6RKLICvG3zd2/
	LfPLavgf1yETlw8IrVlulJAeUdpenpV6sjjwntk3DeRmRO3d7IljMlFMAlz7jqhS96g=
X-Gm-Gg: AZFdTZc3TAZyFipdDyCYo/VAB6PNBmuBpVJt5T7Zb6W2StafbuhWVKANboLRx7+a8pi
	Ihso+88n3hL7mJYywVWiehzwH1coLj5P+lJoosMVuzIssW8OVcaW/Qkv1UcClLdrmYxafKwjPEX
	2KRw8rUSZ8/RcrLcmrwNpALO9xqPjWYrygHGqNts2hqnjR1uBD3xTLl3fjDwBHgEgHSi7yfLVfL
	viQ8/CUoekXSW2zOyYG57zGLywrnCrBNI2Hh+hHhjVeBWqlWzgXAEjL6dtR7w9Nsi9bYWsRQsPH
	U6e9e2bXMEZoqtzo3usSMGQNhtmq7dXvqP/nzYXSka2VTT4pagruS653Yc1SPFC4QM6i0qRhSAm
	kj6B+ic5cqS1cD7k/NbreqxHEZayg4yA/Cy+2joXlKq6NCBqWlAf/GhVDPu9Pid6/hI+FH1ZcxD
	evx9UX6Ozc+2qMkg2ilIMdhhefj1lcBxDtXw8nsjv8aOwv1smQ33JZx+8F4lMuXW4wl3bbj2BSk
	3ivj6TQwg6JsOgKIeM3Srz2rSnuLs1tXu20uXzws78aB8MlKUnDL2It/8j6p9m7x6/coYNOonYV
	WHOYLKjJxdMRMs4sIFNxLBNKBPUfuIqnymxRNQEmXM6TFtw5UyX48ShJVSw2KDu5AuCpTB4d
X-Received: by 2002:a17:906:b296:b0:c40:4965:72c3 with SMTP id a640c23a62f3a-c513aac36eemr2449948466b.19.1796287488838;
        Thu, 03 Dec 2026 00:44:48 -0800 (PST)
Received: from ?IPV6:2a02:3035:e88:1d3d:72eb:de3d:b962:a322? ([2a02:3035:e88:1d3d:72eb:de3d:b962:a322])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5251482fddsm5478366b.3.2026.12.03.00.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:44:48 -0800 (PST)
Message-ID: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
Date: Thu, 3 Dec 2026 09:44:44 +0100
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
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>, =?UTF-8?Q?Bj=C3=B8rn_Mork?=
 <bjorn@mork.no>, Greg Suarez <gpsuarez2512@gmail.com>,
 Gui-Dong Han <hanguidong02@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261202210431.242596-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261202210431.242596-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 02.12.26 22:04, Timo Joannin wrote:
> Syzbot found a bug where "URB submitted while active".
> This is because service_outstanding_interrupt() doesn't check whether
> WDM_RESPONDING is already set and allows it to resubmit an already
> active URB triggering the warning.

Hi,

thank you for looking into this.

> @@ -491,6 +490,10 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
>   {
>   	int rv = 0;
>   
> +	/* don't submit or consume interrupt if URB already active */
> +	if (test_bit(WDM_RESPONDING, &desc->flags))
> +		goto out;

Are you sure we can divorce testing and setting the bit?
It seems to me that this leaves the race open the open way
round.

	Regards
			Oliver

