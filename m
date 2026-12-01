Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151100;
	b=EgzoDWBLFLOE4W9juztlEE/DQWBAHEeSLZzak1nLztloAQ2V0vdo820cTpr96fPioIrQ
	 2yV54xIDYS67ueaWlMAwsWu7KiS4t6i/ZJv6nrPbONuQpbe9z+TcwVSIw4x6b9yvyG+Db
	 EifsruhUUXCRsi0F4RVigueqeKxMoE/SC0prpSH/tMZOTgPDEdkRximTUa9sAaZAg6bnn
	 7TyBmiFp7mMbLaAu70mg2Aiv1o+s3hssEMrPrXTnAHrcCLjkegCFbfp1UPw4khw0m34rT
	 wHX3lrnXTJWaB8oc0zpPgX1l+RVXgPsQD9vL2PpPJJx3EDlARXtc3TEp8XIU9nteBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
	b=XIjyIbmJSSF/cQqB/9DkrVEFIfO0cKUx0C0v5EDaL/wzJTF2Swdw7YurhR5LcD7kiV/W
	 YVJacj1gmk9mVJ5UGo/tDzC0xaFhHFHmF+3ECEavuAMAcoHROxL7KfGxTfzGyMN5BTCRq
	 mByr4AJ6BpTqlEEPoYUMdQGZa+W0f4g7cJ+VY/KtLZqbY433m+6BnuMgr4NSXcaX/b/VZ
	 sCVGjArWmZMQcbqGxaJtPCETeGabmPpVgFmXksZ2s5AdMYBVI8LtUmP7aE55NlZTJxchn
	 K0JfjFHjFaoVvEtGiq3giGwtMgOgmz5m227LVsR/oBK+QHVtQukK5fevbJRfj8EQYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c31yUEIv;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA44606A32E
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 18:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c31yUEIv
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so68559555ad.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 10:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151100; x=1796755900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=c31yUEIvNXodstE0lqw5h95N2M7/s7uV8o9t/X/rYbCD2QGYWGANiEzPtmvuLKTmFF
         WeeTcXdvb9Xadm4fvnmnHz+Jbat/pGdxWP5qbiuQb6YBhXBBVau/YnY6X/gxFukeLWMZ
         7RbobseZslBL1zHwhVtT21S+Qvjs4CVkRgICGLBN33+x3k5VDBqIPA4+/F7svRFY0Ms/
         exX5Z2aMmk/hzroC5Jyhc/N9PWuliS4TnZwE98Ek5ynLBgrCMPmYU4W9waSUNE626YE5
         d+610eMwnbM39GRQEOAicXMhrbLrrD7QolY+ECgMZp9zIs48r71y0MWDVUOpNbmYLC6T
         jfgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151100; x=1796755900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=SWlJqo+8sfBV1gAhVYhTjiAiDpfvgSfUIWA89tgrhWKENcDoVZm7u8ZbfVbYlwHafi
         ZqIWVLR400ifdoQFNPLNZS4igtcZveoqwWXt0fEoDL/6/D4j36NFqwFCJZEbmj8WKqnz
         WVk5P4YirjoFufTbqHyd9bP3LapSjAF+0m/H3Bn646+JzASJXySHGj6u2yhD8Q+alxNk
         HF1ziIShV+f5dbZX4Gj84LZzcB1s0MhdUabsK7MTXhrvg+XybK5c7l369ScK7G8+orUZ
         e2iEOTFHG3Oru2XWwnhDUfOggc14J8DJKGlhHS18p6fCYiyrkGQQ5JYYtXje1Xt2BFrN
         l1+A==
X-Forwarded-Encrypted: i=1; AL+hErHSMNekUS9E9SlZ8shaR0ZVu0e5/fH7ljvsN1kjpDIweF0gNSSLo32F04D4vWilJyTV6VXdm9KHlqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TouAaO6bYyG969jlXmpcfUcU0oH+B+2Hct8UQBiRwYBp7/GHX
	rWAyDcLH3w+2ZAPPdiJ6v/AlKHOAzXzr2ZkndHMpLICqXZEJCcjOA70f
X-Gm-Gg: AZFdTZf9QN7zL+euYAdBnZ0fpeEkclxEB1kq3F09AtkUhWu06MmKyEyGtsyMjkddqc9
	hemktGbN3YVxaJhOrr1vsdh0tqdaURLTH7FZymP7Oa5DLflIh8+5MgMbHV6MZbEgUCgMeIN8nWP
	hZo8KbWyAMR86p8ALzePLNx9nmFVTGu9RW2lyBDA+zwwVvWHvxna2aaczXakqotYkJe4rMUkgxN
	j/3OboYb/AwiVP/j+S7EBKMKKMNlPQMv8xDWlSK4tittSotim6a1RYVl+xF4uN2UYh3wg2GNzLk
	VYLH76st/jbNAIhx+JuMjKo0g66RjEzWOtzK1qQslruhVuymUkA0fZ/1Cl9bcKqJ5EPXBS+T0OJ
	DNQenQ2ktIOr60uIr4UqfuMsAlCcbQBSYqDIyMxzlsObPqo+2nCS1a/wmpFbBSN+9lXE1xGA4m5
	TGSaUsPPvWctpejpNWchODBJvuTnUs2fxsIAT9+glDhiaMZiy8RKyE+jd60jvgE5juYpgoItcZH
	BPlEQpwhiDTw7Nxalr6q1Rwf4uzgqA8K6nd8EXz+eGnc5gGP7gC9fp3PHo6BIXlfx01n681Oh09
	A2V4L4f+Rlrh89vucIyS/eA3qN4MWN+GjohsTw==
X-Received: by 2002:a17:903:1c9:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f114345b77mr150313525ad.70.1796151099646;
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm185558515ad.59.2026.12.01.10.51.37
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Date: Tue, 1 Dec 2026 19:51:39 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: tiwai@suse.de, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org,
 regressions@lists.linux.dev, regressions@leemhuis.info, oneukum@suse.com,
 perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201195139.2f68b98f.michal.pecio@gmail.com>
In-Reply-To: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
	<20261201133002.3ca8e13a.michal.pecio@gmail.com>
	<87fqwhyx2x.wl-tiwai@suse.de>
	<CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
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

On Tue, 1 Dec 2026 18:13:50 +0100, Flavio Giacchetti wrote:
> Hi Takashi, Michal, Thorsten,
> 
> I ran the upstream tests I promised, using the physical X3 in QEMU USB
> passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
> 7.4-rc5 in the guest. The host was still running Fedora 7.3.6.
> 
> The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
> but presented configuration descriptors with two different total
> lengths. With the 1245-byte descriptor, all three guest kernels
> registered the card without quirks. With the 893-byte descriptor,
> enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
> during the ALSA probe. I did not capture a descriptor-matched 893-byte
> run on 7.3.4 in this tracing series.

Could you post 'lsusb -v' for each configuration descriptor?
Do you see these different descriptors on the host?

Would you still see different descriptors on he host or guest, if the
host is running a known good kernel like Fedora 7.3.3?

What happens if you run the good kernel in the VM with the whole xHCI
controller passed through, not one device?

This could possibly be a bug in the host's USB stack, though I have no
idea how any USB commit from v7.3.3..v7.3.4 could cause it.

> The host's "Event dma ... not part of TD" warning appeared later,
> when the device disconnected again under a new USB address.

That *is* a bug in the host's USB stack, but it shouldn't be a v7.3.4
regression - more likely it's related to known v7.3 problems. Though
please post whatever logs you have showing this.

Regards,
Michal
