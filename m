Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336683;
	b=UZ/djb6DH101Cxsxnr8uy2uYpqkWhlbnpcFuJzmUveJ5QFlIrjaVUS6nQhq1hgJO+d1O
	 MqpweqMnBl7vxS3UOTDEEgH3cXMlf5NsjMUb5Wq300ksKhx87UfmPO5rBgJ7huZoaO7VW
	 1lC/BEGv3xOhTqV7/zjDk2j7Q8b8JTswBCRDl1yQ+G1LAUm5u8Kf4mXuBRDYxmFI77fU+
	 A8jA4PH3n6P10tcDg++QBFYynsidry3LWOgJ4DE4tDMmyRbaboRlIx6wRpABsYfPjrsfA
	 3NuRzrKQ6FTHfOtoYP6reFmWiVzUoJF05piGJu96+bi13pa9TlhZxQkKO5lkK8N8New==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tLzfmVIUn0CAVIxIViXu1Px62GmQ+3yhquIUZMFxAqU=;
	b=S/Mfa76vasVlGcBJJKMgzuh+m0YxFKk9bGYS6Z1Ed66ij9kLNKduK3ygkms+M9DCTKqG
	 X8eIoHmUBaYzE6vV4KtFxd4d84Fn1UKgOtCx/JWXDdbKTGAi65VVBk89RVB8HzdQScNJd
	 h1FhtjVvvDb+1sDwx07rdge+rJ3OOjw2eC3fiYcpH5IMx0LS0LMKnDJBaDp39lhRJcB7S
	 CFfFWiUrw60qccFHUF/mQR741lLLBL6dnfw5Fypf14fm8gMZ/ZzNuzjJkg9PdcNX30fC7
	 96J5bF0pYjICabXLBvfqvE9IiZvzOdlrKHIn2QHVljAH6VyntJ/z9oZWMnZUCwzqaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpHp6h4q;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E43F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E43F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpHp6h4q
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so409895a91.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336682; x=1797941482; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tLzfmVIUn0CAVIxIViXu1Px62GmQ+3yhquIUZMFxAqU=;
        b=fpHp6h4qRHkQzBLcQeBN5ePJlyv0kTO+Xa7suBxl5IYJhN5CzLCsh4B45KGktF5UPG
         NCAlKMAX1hLiI8pqJDeMeykpjzvl6b/y7jLCoKKrYKe+kAzMMl40ULPbZzV5iDlFAKyg
         +5Q9pDhcTGWcOiWW/RuXWqBxdKy8ZXPOAofq3tvcXuj8U/xsaOiLZ0qQi8WJn0eJ9iTF
         9LzAM6UgUlYgDbLDZwHngW95vE93vHotcuLn6zLsV78e/q5Jf9JfaRaNrvV1lURONmUI
         IYQ6YskYLIeBDYnN2ORG6ai5v6ek9Duy+Hh8UNX2bmcHF/i47wYkIx7jeZ6b0Iu6ZEaO
         GYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336682; x=1797941482;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLzfmVIUn0CAVIxIViXu1Px62GmQ+3yhquIUZMFxAqU=;
        b=Pt7Umgjh1E4y+xdYvXKcZm0v+XIXEhDSwhhMysWAnJXJdOsJSRQBE2zR3FrKvuqOF5
         w9ZRascfmfaFlHLVK4KzpSoYoRBJC7p4NTiklwrqRvi2qaf73QQXBS3r2DSLRgmRFf3s
         Qb5Lox39d5Hx7JsfHSWxAtaXMefHDschtrCQwhilcMiutSdfDRz6IiIi2sWmWwOWbO9Y
         oucySHW7le+aAc7RAseRts2hMxYZBY+YQBYPKrV2cEUqlvaRvRKr8nxZUP+qlvabuCD4
         nuSHaYsg1L+E1IxcqIcy6LVwfqY9LCQm1qs29UNQvSYnO1kfxxf6aPbaibHEWtpRLMMC
         iHPw==
X-Forwarded-Encrypted: i=1; AL+hErGrIv860gL3SSKWHlt9uetMp0zhajypyYk1aOVgxFoWlcyy249j5/beQbQI8ePI/cuqw8lJCt/2FJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uETIzh3f1XXUjO1ryM6lDmb7AOAE+BAFxG+OI2ONMi/dROyknzy
	8EL6K2GcfHl7rJDmcRezxEk4DSSlnyN9fKlf3gLKYUBdv1YnncoWjlTD
X-Gm-Gg: AZFdTZeBeX3/kJ0LZDp0uIVqdOqkzg/Ju2YDs9UreoAkz1fURJJaBv0V8KI3y113yD9
	TmNkrV/9xNSN52dPdNDObB22bqMm9FYv2KbxA9RXDtQSd2puI3Nifogo6DUQCDhdEbLHw+b261U
	0gi8owhZm3WubFqey3dYdLW/bvyYcIGDm7eLoBw6SDms1ghO7iqycbedQk+7cgQZC2GewL3F41I
	H7sFrQkDwH92J8jbWjBtCpJONMNcpeZdA5TrtrLl7/4tL3IOQ/CO5jfxKgBxpe4xcjFqXwNPm80
	s2xox0r2u1u5FQh1PLxWYOpTLN3Bpsr/1kxk5OUgwRAvK0pbChczl2YT/ZCQUtxMwZ6I7dwBt07
	QwdBhPqyu4Nq/GTCU+hf30MmIvwX8Zl4I6m79CtDY6kZzFA6TxJr7gAcLHW4EyfAc50OH89QiV7
	P44eSSrN7RLUjOSxMm6SwQDYYy7SrKLsSnzsWez0C/6jMpwhq/c3ecpP5AIgm/yCoJtwmNA3OBQ
	5/6uNc+jvj0D4o7Ss/kK0GQJh5I4KHgE+jNEVe4YYxWN3DRnfoGmD+ab8o3JKV0DRS7CUud/zQ5
	ibuzaS6m5V1j25gXIs+OLR1DH5Q0F1UlVNjPGJcXcV2138tsZfV4i9kTTVErhts5AdmcvITyorx
	mXcNHbYmXIERJH5pWUmMAYDY9ZjPfOkt7uxIke4Lr
X-Received: by 2002:a17:90a:641:b0:3b9:3154:7e54 with SMTP id 98e67ed59e1d1-3b931548243mr894643a91.61.1797336681918;
        Tue, 15 Dec 2026 04:11:21 -0800 (PST)
Received: from debian ([118.100.233.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm1890652b3a.22.2026.12.15.04.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:11:21 -0800 (PST)
Date: Tue, 15 Dec 2026 20:11:17 +0800
From: Mohammad Rahimi <rahimi.mhmmd@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: westeri@kernel.org, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	gregkh@linuxfoundation.org, rajmohan.mani@intel.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH] thunderbolt: Do not enable TMU on routers that do not
 support time sync
Message-ID: <rhcfucuc6nb7tklgn3r6tbvhkjm2nmb5uydbd2oxwvmpvu42df@2ady5bkwgsuu>
References: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
 <20261214141451.GQ210128@black.igk.intel.com>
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
In-Reply-To: <20261214141451.GQ210128@black.igk.intel.com>

On Mon, Dec 14, 2026 at 03:14:51PM +0100, Mika Westerberg wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 09:22:18PM +0800, Mohammad Rahimi wrote:
> > A router that does not support the Time Synchronization Protocol sets
> > the TSNS bit in its TMU Router Configuration Capability (TMU_RTR_CS_0).
> > According to chapter 7 of the USB4 specification, the connection
> > manager shall not enable TMU on the downstream facing port connected to
> > the upstream facing port of such a router.
> > 
> > The driver never checks this bit, so tb_enable_tmu() always enables TMU
> > on the link to the router, falling back to bi-directional HiFi mode if
> > nothing else is possible, and also posts the time to the router.
> > 
> > Fix this by reading TSNS in tmu_mode_init(). If it is set, keep the TMU
> > mode off and remember that the router does not support time sync in
> > sw->tmu.supported. tb_switch_tmu_configure() then refuses any mode other
> > than off, tb_switch_tmu_enable() does nothing, and tb_enable_tmu() skips
> > the router without warning.
> 
> That's right but what router has this limitation? So far all of them that
> I'm aware of have been supporting TMU. Or you just looked at the code and
> the spec and found out this is missing? How did you test this?

I ran into it while testing with an exerciser test unit acting as a
simple device router with TSNS set: the driver still enabled TMU on
the link to it.

I tested the fix with the same setup and an ASUS EX5 expansion card.
With the patch, TMU is no longer enabled on the link to the exerciser.
For routers that support TMU, the patch only adds one read of
TMU_RTR_CS_0 when the router is added or resumed.

The spec explicitly allows such routers: the implementation note in
chapter 7 says that a Peripheral Device Router that does not tunnel
any time sensitive protocols does not need the Time Synchronization
Protocol.
