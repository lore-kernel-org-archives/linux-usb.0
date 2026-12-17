Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506026;
	b=KN0qMn/QiBPcAsgNKzchI54lPaFQK/ov2uwR30sAbNBCOv6WHJ25WgDKwiLeSRtBB7Wm
	 dkKmU54SwnF9R/zraeQaFOip4880RPbFPSThc1mbm2YpukLwuf07ZDiPwft8mDGGJR7VC
	 SJWEcZaOQFfW/53EOGRltjHlj3dZD30b9VRHBfqTjKn/gf3LS2dUFwzUH7znTGkq2mwve
	 oiKM+KVZjdHwamN2MfekytqBE0iEAKhYcbOe+//V0uR98gfHUixGmdPwPlE8Leo6KcnbC
	 ibUrHYNVl7bDFFJjSLt28qoIUe6tFZ3qogWrZJW/vTPgpKVbgTpXWSYOT13dsItF3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
	b=mJgQSdxQHwXrOJfU/5h9+jdn0HP7/4ebSipKSqWMsikrvEj42u5MCHtNwas8Lw0GLVrz
	 g46TiO2CQIYIFYDStbBT7VZ8/8xgPiODhTqZSGeE+O/+fuOtD9b2XLqUZOK7bGs/J5EaM
	 Mt+bKNUFUvsill1km7x7xa32vKSsNL5lOBzsaKT91018J2wGm/2uoF2hXWyuB+hTAaUKr
	 pOVpf+IvB9qRbcy3OeR9iDug66vLnB1rro7huCAxJp3DSgsK5zPl6iROSc3T+UivgKcyd
	 ai159q+DVvfvAoum7gSJpdydt6ymChZ+QIRS55b1VQRSuzogOqoLRQ3n5o/cZLWv4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791E1606A693
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791E1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so569453e87.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506025; x=1798110825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=oT4thnEhKFX6o+dkY8EP5K7ieJhK+iq520TRQ8XBGRxhAmqQL/dSsdgL4iVYJbGTqY
         REytS1muXT1pFVAT2VqmRRj0fOh9FI+qFF/+hyz5+BIURB9E9fDn4cE1EcNl6Y4iMXsZ
         h5FDeZIxhYd85kTl+TzAPC04VkbJw428DXom4r+ovOpx7Btb2bdPj6i+YYD6488XHShV
         kYkNfDfF2+2jxupCQyMcV+7EWEtYpLVC8Om96NAEnEM3un2Ey82fLsyiZysUPyjM1pQX
         tTYDeeo7fCGl02xowHwtbfJ5kcpSQOd1e+6MZ0Uz5Q57ZpTeIveQbkQppQ0HwRZ+1qip
         jI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506025; x=1798110825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=i5v+BYwgjxYMUx2kYPJojAzkoFhFy8w78Up90vgyrAW2Wt5epYZQF5Tq6+7FNb81OX
         0oBAi5/QUUKZYHEshkLEPsvG63jYpLYlcu/51NjCH5oEMC/kYVd0z+9SDr2PbRvUlDoo
         dR2YFx4A5oacXnl6JqNC0gQg527Cu27XHlomyAepFk9Q1/qPvVnhVWxDjVHcDyTvteSp
         pw5aZyw3DGB9fdpDzoR9kapUHBQH2qwZZSK3emqpdslr3EPZlRsCZq1QQX9lUayQTvXA
         C7mVqjK+Eo/GKaPgTuYlujQOMq+71F6FBDtiBuK2LYF2wFrbKk+rv/WXTkvTTy889WhQ
         8xBg==
X-Forwarded-Encrypted: i=1; AL+hErHkDcomjEXqmmfNmMMO8mBqCGEU73K2u2WzQaGcKs+dbyaGPjdlNV7W8S3bCT1GoVs0zqbeXeHIHv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7IthsrjlunRpsU/tD6FdcAZB++y5seR4eIhlt31YeSalWOQG7
	OIBI+nM2R9FWDam02p6YIAThPN3vRaJYCtlBWemPUJ408xQT+yhlpkft
X-Gm-Gg: AZFdTZeRtHMgdMzmkrpPGAyBGF0nKakXwmls7SenOGTPLbecJrvRHJs54Z/PM/LyYT3
	uNPiIvCMfIdAh1eymyrTQrCQDxlYD4RLyM0OUgEcsJwis/WjHot9Vj6zf12wCBfwET/0JBKsNkG
	+23fzqj7yziZ7Z7hL+1XpWcj06nbes0yzSHog8yHLj+RIj3mKnAj0hPEek4MIZY+md7dADYkbUV
	uyuUqCs5PHAxatdnZuPib04sBnWd5tbrKjW/+HXQiVSGN7mf/B/19AZPGskeP7gh+KpJ11DVqa9
	XSipu3A7U5ca1MOULrclnXaN+x1ewlIhzrZTwqzjpdnfIAME+xIHCMoVKlr6R7IZcS7y4dss8nl
	IuNDPGuoFa2Lv+Em+dIH4tCNjC4UTiX2LbuAYp2xGpnCuwqfGvb13RNhn8f+J1fSM2YFJ645A78
	45SJ9UAKOYtMY7IWgrTbQEPEO3xj735VSn/Rn1lzysvattyyknvvFmt6exQm2qex6Cwpq44x+mf
	zlCObdbvYkfD5Iay+pDuv1jAs5BC+z7tqluolyME3Bmx4xrAf036nbL06uusCg7gZSXdfUpM3W4
	qLF4TwPwV7CHER1XlHzZSU6H3DOPMnP/MWT3/CQzM8lnhDF/R6SW6NyjcOxLA7ymOZ+FGCmOgx0
	/unB8nEEfRO9DYPrreV2DFCRue5mnEFqBZpTJKo4V/HIGaOXlN26bbvZCzJqRSD/ZwJwuNS5osn
	NfAm+Tq0jdYAk1GGFmGz3KMxaP/BidYYIQEtwC/IVOAJjvdVRESsvATW1rt1vUcJ+1glJHTjgxp
	LOFpURBqQ2pcNkZdKc6EUHhygaeM9vYBQ==
X-Received: by 2002:a05:6512:3454:b0:5bf:b6e9:7d58 with SMTP id 2adb3069b0e04-5c55af2ba03mr266387e87.46.1797506024491;
        Thu, 17 Dec 2026 03:13:44 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1707828e87.72.2026.12.17.03.13.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:43 -0800 (PST)
Message-ID: <70e8f487-ac2d-4704-ab2e-4ecc5ae07b93@gmail.com>
Date: Thu, 17 Dec 2026 12:13:42 +0100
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
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, syzbot <syzbot@kernel.org>,
 linux-usb@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot@lists.linux.dev
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
 <20261217100828.64336-1-krystianmkaniewski@gmail.com>
 <2026121714-directory-doing-5370@gregkh>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <2026121714-directory-doing-5370@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:31, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:08:28AM +0100, Krystian Kaniewski wrote:
>> Hi,
>>
>> I reviewed and tested this version. Adding Neill, who maintains the
>> gadget code now, and Christian and linux-fsdevel for the VFS side.
> 
> There is no context here at all, sorry.  Please always properly quote
> your emails, and don't use a LLM to write them :(
You're right, and I'm sorry.

I'm still fairly new to communication on the kernel mailing lists.
English is not my first language, so I use AI mainly to help me improve
wording, grammar, and clarity. I also failed to quote the relevant
context when adding new recipients.

I understand the problem. I will make sure future replies include the
relevant quoted context

Thanks,
Krystian
