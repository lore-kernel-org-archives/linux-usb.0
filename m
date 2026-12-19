Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668571;
	b=lrFX3mO1ztMzfOvVVzoiq3ndwTCLudFHzRsWrN57zTZ8q0bdPuajWbFj7Hv/6Pj/1G24
	 /M4+ecZ4973maWkdm97nC6tIrKTXdUwgnoAhRVo+xsT1cxwJKHveFLvxJ1PiGTmjT1ljB
	 2JiR3Xh1EZ2wdtcdcSuPJjzHTeOo4nKJy4917Uo5+t+aD0PlbKtstWUaXP6PV8xoUH7Os
	 TJ1SkgRH0J9UPxeYAbhEUuI7ADq3nRz37ZWOMaB7XhDEBpY5rFsTICgqejPPQDB683+kV
	 VbRduwelKJsK2ZyeIpZFBT8987zjrb33f5lVyndAcIdsOvxzSk177mje5XIIhON2AYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
	b=5kpJSuJsXrYFoFRNZR6bIomKZPEuPKdRauhYBr0MUZRjmz/JqgQU1xKE/iiEPD3A8jSl
	 KdZezlzHSRF0rknU3UsgTrirEw8E63BbJxS9yFBvWid4IhQ0fTF9MnfUNH5Z2qkqpfrd7
	 l0v4Z+BokRWSEz48XiKC43Cn4aztlz5n5vDC0KjZEER4E71AIsG6/wkCQQDGRzuDEptN/
	 zibc/tMjQu09v+XFEFDauroHaBAOGUCbaJZySGAgMDwXdbWUWdRmoQg9QeOFBXHpA5iKf
	 MtC5hS3xg1PqXQHlpm4v6/mNxccbpXmVZdvZLbruflDkZVNY9ynYhwm5IZ1rrVUkjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLWI7OcZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC413606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC413606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLWI7OcZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd999df950so19569645e9.3
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 00:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668569; x=1798273369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
        b=DLWI7OcZhfUvYd3UaN+Eqt3Wwh/SEGloY0xXJ9wYfTXy6Q4rc21idFovwcDVQlLWgb
         7cDEhAEmuaVaitNK3hEdl7CxL+KZ3lm42++gP3Bp9hHVp79PgB+IQcrnpJ/itKjY9JiU
         xsaXrTxaxu57up45KI4qw+rgdGwfOj3Y2z5L/2MnpUTvPhoby/LOY95jSROyM2hpFXs4
         /GiU5SdBKIZEFT3Nd90TBuuZ/5oDV1sWVfdK9h13HZdFfs2D8D/rbeOfVo7o2lwhQnkL
         ncNPtCOeuCh36AnnS+1rQA4NsN4jC9mxWzdujwewjH+fSqpMWpUlrxH+vzYLaZYJaxTw
         wdeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668569; x=1798273369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
        b=knc20CjmNnKl6HNJt6coFlVkvCeQAZaVyoSejydqF+LeerpPy4Fr87BeBCqAWEVZ7D
         8EacEJiVXfFHSf52azncX0DP6BqfAuz9fETNEyJEZQOHF2BfEQggUNacu2AMHogK2+mH
         WSYReY7lporR/OKtrrd7/u0WAfzkdtqSYDW2SpAib/m+F2rViTd9dv02L6KmpDrnmeLC
         Ow3hgw4DLGJXVVR7xE7ldiNpJGH905yDyfXRCLPhX9/yqKw8+GeNiXWgvqkLzNvfGlAC
         ei5Sq+JGmlqQDObqpV1ufkHqH029ul9+bTiFVrPq5N0+uPoAHYF9UtvApVU+mhSyVcUm
         MQ8w==
X-Gm-Message-State: AB4q+uFHyfTtTAzCnPdKn1E6VZD7DYgC0RikFmKIfEbAb/8zv4b1ambD
	m2y39KiP1FipbydVd1beOZwloq16bm53q0mpIHclV6b7y2mIp/KRZ+0H
X-Gm-Gg: AZFdTZeCgHdCql41N2/Rg9d3CoVZwstQs/GnM8ZXGILP6QdhwOK7VEpxFSO+kfZjpmQ
	T9iPN/PdaU7q52rntxcTPoXtRPPsLAVfLNP0DsYpuAUr17BV8pEP0BqvGikz2s3x23lPtHZc6EP
	Jpxz65HbtOflulKKgjeuvDMG4Wzfobrag8e6PzBQ7MYYqHXL8t8FfVw9Pxeg0rRfut3zi5OXPp9
	H0nxz935/HGUzxtEs8Ilvf5PlnJ+JxCQH7jYCQ/pKp6KmmNu2CoXjCAIh9yuobRfAJC31PLVCSi
	bagKCd4qtch0TSev6Sgp1bZ7RxO9Kdc0YSqjlWDkyfKgJEZioPcoKbhWcogBL+uyEteAmm7dOP1
	e5qhdCyCl/WUDgw5HD3zu+Vx4RnAzqjQIy70IxABmclwlE5VLwRhx8i4CXdPZwLAW3PKgB1bqPq
	aglvqqUaEJQWHG1f/K2Phf/7dHVMmw+N9gpWbUPo7WgDa60L/KbLKsPwOrNUosCIypwplt751Zq
	iZPqN+qwFM/L8Hy7u2EC5sIwYvk1SaWVcxr2WbdTukNgwLyaVPLRujTVx3yqh17Ziq/xbFmT+j5
	cDgW4FjxLVbvBibRXsJzmg4Yz7xTRWWTFS+2Jmxgj+gvDM5tbjChC5fvtcBoTroO
X-Received: by 2002:a05:600c:3e05:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdb253ca07mr13359395e9.13.1797668568953;
        Sat, 19 Dec 2026 00:22:48 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm24804165e9.7.2026.12.19.00.22.48
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 00:22:48 -0800 (PST)
Date: Sat, 19 Dec 2026 09:22:56 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219092256.35e07fe7.michal.pecio@gmail.com>
In-Reply-To: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 12:55:50 +0100 (CET), Christoph Krc wrote:
> Hi,
> 
> commit 5550405351199fe78f4a3cd606c07f5ad7220e1b ("usb: pci-quirks: always
> assert xHCI OS ownership") breaks USB 3 UVC webcam streaming on AMD
> 800-series chipset xHCI [1022:43fd] (ASUS X870E-E, Logitech BRIO).
> Fedora 7.3.6 works, 7.3.7+ fails with "ep 2 status 13 not part of TD".
> USBLEGSUP goes from 0x00000801 (7.3.6) to 0x01000801 (7.3.9).
> Same report from other users: 
> https://github.com/CachyOS/linux-cachyos/issues/1159

Hi,

Thanks for the report. It seems you have applied some debug patch to
study the effects of 555040535119, have you also tried reverting it?
That's the usual way to be 100% sure which commit is to blame.

It's incredibly weird that this would happen, but we have already
received a similar report so it must be possible somehow.

And the symptoms look like a known bug that was always present on some
machines with older AMD chipsets. Could you check if low-bandwidth
video modes (minimum resolution, compression if available) still work
even on the "bad" kernel?

Regards,
Michal
