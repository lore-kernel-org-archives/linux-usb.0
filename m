Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054665;
	b=tNjNMck0osr19PARZNijXPdciId9W2BYbQTV/S8tttdk13SBzO5n5e4XxJFxEK6sO061
	 MhqVNVAmiXggap/mR19E1KqyW/NUw4+lpBsGwwsGAlf2LVtpwviK5ODjsWT66tcQKOWJn
	 ShXp1+Vlb6rUgsZj9uE9STBHpDs8uH4phN6t6XXjtfrLfw27PiSkbCZ9DeNAEQnGvjJPc
	 cjykdALYkoVrt2Ug936I/VxdJXLV1Bpj3HTG2TR+VnsnXBpaRh7lh+8SVtg/2gPAspD/x
	 TzK+g5vHOV/oIVqYMBldpeKRHcPSpRS395HQp8SwDbelP5Xa3LtpSiBgW2jY4Y7CK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LKBUYBnANEWNGyCBNczIBYtJzVpLC9r5Dv5IE0ohpus=;
	b=ztFUjT85Af6Po710PjWSIb2w1gcMIWERBG683/4YeqZIbucK7R1Y4HbZuZrszzufpbk3
	 youfZOEojEKk5HeSiamW/YfhHhQ15FwenXwNPY1f3oz4xWmk4Fisv+fCCJhoTPsIYOeRP
	 fw8/s0/x13UKSryJWOsuMXGdtNMtB2/eQGvE91Q2+epmbGIZ/9XdFGXHXC0K/6zvTcpNA
	 JTDuYOGv1BTuoGKnRZ6jKog0vnJIYhTeZ/slyCegMuzfRZCmI+bwFieQ9zdmSK11C85jj
	 EBebNO71IiqcdiAk+H4lzJSuIAw87RTVg7yRWNCHeHVQW6dtVR7Euep1K5aDM+8Hnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSXxqdNJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F97C606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 19:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F97C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSXxqdNJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so15863875e9.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798054663; x=1798659463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LKBUYBnANEWNGyCBNczIBYtJzVpLC9r5Dv5IE0ohpus=;
        b=lSXxqdNJS7UNPJzCVOYV4lhOrfDzrmlNZXzGF8iDfZFarcOqpcvDizxWlMcea6pxuF
         86KIMQUh1L1ZBZ7OQhSAU26qMoZB82XtItS4S4Idk8moFIoLYLnNpTMCRTsr2Sn1XkWD
         45wdUqf2wWXNBAiklIe0IXinMhYjz20BvpEUfmZU5uEuscs0Cte89oI7Hl81ZufnMKJq
         7zesM6FMUY3ip7gUJT5jEij4QcED4ngOKkNkP5s76ROKYjvhc5uowPX80tdioh8K++mF
         NVdTRywxlx6iua6ZE/10QnrW6ZAE+xtdoP3vMuNg7GkIj71PE3vodGBWdEhbIq2baWnK
         j0Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798054663; x=1798659463;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKBUYBnANEWNGyCBNczIBYtJzVpLC9r5Dv5IE0ohpus=;
        b=JedceQyW8adTty5nQZZC2KJMyipf74DHM8Gq57T0IgL3KEEOL1FTqZkvkOikZ0Iu3h
         D4aBD7sZXxwvNEQEkvJhxEsDfv/iSoSPfYf0ndIJey5409dwKeUTQ0jTSKPR1PieA6+n
         7tq/DQ+M0QVglyFEdoqCCV+PskoKZpiZ5BvE6uVmvJUCcDgil3NQ+VHIU0duQ/D53nu4
         neYBPxbvHupqECuYtX6XrfeI7sb2KaYxm9xYwHpq8Vm1yfMi5AZIwuFF3ae4YDsNclpD
         HUEJMu+dudKZQbbhzVL9bzSvgUa42WPj0/9VZXHYcXe5IlnWXbo+2kYjsx84s1LC37J5
         kZBg==
X-Forwarded-Encrypted: i=1; AL+hErFPyEdoi0ndsBqiHIptGq6/5m4QqCF2DjYblMTJdmCnVZ3uGuCZEGj6mGXKVrHpgLlQeiuRd+JZ7BM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG14YpRyyMoQ4SuewbPaS7xFfDOwexgXaUHJAeT02To8ftsfloZ
	UMLhvFDi8vijPOGaI3d+HFsd4tjvjLO9k6/y1oOwH9upE8DdWnY/vQ4h
X-Gm-Gg: AZFdTZfR76O0aV2H9udHkrYCrqhJlCFLvkOOIryx/3KHHJacq3DQE0WozWEqUiYZvmv
	L4GJ060rjPYOWVil/fuAEqSCHGyR+1FhNqjUByrpoFBALLaE6b/7EzZjDcyLxT+ZcMfsP0pRGw4
	pSSD8NVWXmd7Q59xhOBmzclFCwMMVT8S2fAZvGkS9m8r+pIakwRPs3IEZQciYkUmuBEYWQRApbf
	zVaegMuxYPyUaDEsWE6oQNPI0A5gN9audWTUSV4d9u8M9ECxZrkzi9YQiTypd6nODEYJrrsBQWh
	cAvx4lG01js78UaPLLo9sTHc9SZ9mn4APU6H1PDcjh/zePRkJSn6FCJlNW4CjIsIDvkc9i6pIyl
	LTA59ha8ODCMpOfr35XRGKtiT2faLDyIDOiimcQJCy/VfGK4U/3ivbHHmBgjF6pNn723I57Ei8+
	RvGrFyDe8rRBHcTEcgbse5wD4fuM/7pUxZ4hUj3FYEiQC9CvLqGdiOmscNHtLiyhkrRqzOJH3KE
	Pzun075bjTnLkv6UZQyTiMhmMlXeZUXKNKM6FYy7uYVPla8cIMXBk3jUcBzKqmkUE7HrTqnTKps
	9YtsnuRJ3gjLYEMwwdtlE3aT048oPPmFS6nZCjg0x2PoJQ9VUAq/s8zfYMpbEA==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr116212915e9.1.1798054663282;
        Wed, 23 Dec 2026 11:37:43 -0800 (PST)
Received: from foxbook (bgt156.neoplus.adsl.tpnet.pl. [83.28.83.156])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm241662075e9.10.2026.12.23.11.37.42
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 23 Dec 2026 11:37:43 -0800 (PST)
Date: Wed, 23 Dec 2026 20:37:49 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Markus Lindner <lindner.markus@outlook.at>
Cc: mathias.nyman@intel.com, linux-usb@vger.kernel.org,
 gregkh@linuxfoundation.org
Subject: Re: [BUG] xHCI hangs in xhci_setup_device() on AMD 1022:43ee
Message-ID: <20261223203749.5568d6b9.michal.pecio@gmail.com>
In-Reply-To: <GV1P195MB214855E2103F01DEE86991B3E158A@GV1P195MB2148.EURP195.PROD.OUTLOOK.COM>
References: <DU0P195MB2144F7F02443EEFB61A1FCE2E1502@DU0P195MB2144.EURP195.PROD.OUTLOOK.COM>
	<20261220202508.3865f5e9.michal.pecio@gmail.com>
	<GV1P195MB214855E2103F01DEE86991B3E158A@GV1P195MB2148.EURP195.PROD.OUTLOOK.COM>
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

On Tue, 22 Dec 2026 17:13:55 +0100, Markus Lindner wrote:
> No, the quirk made things worse. I could no longer get the
> device working by replugging it.

So it seems to have some effect. Reaching the point where the HC
hangs permanently may actually be an indicator of progress.

The bug which caused this hang is fixed in latest kernels and it
should be safe to experiment with the quirk.

> I have attached the relevant kernel logs with and without the
> quirk. I only grepped out the lines containing MAC addresses
> for privacy reasons.

with quirk:

It seems that the same thing happens on my system when I revert
the fix for that bug. Address Device generates an ill-formed event
(bogus TRB type) which is ignored and future events not matching
the pending commands are logged but otherwise ignored too. So the
command is never considered completed and the caller hangs.

This is actually recorded in the changelog of my commit, but the
hanging task was userspace. It seems a bit not ideal.

without quirk:

Reset isn't performed. Either the device worked and didn't need
it at all, or it didn't work but the driver never reached that
point due to soft retry bug or for other reasons.

Regards,
Michal
