Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615237;
	b=S97+ytp45yRpOyYeaEFH4b08WFQ83kX9FSkSkCMdvecW7rkg+F9lQ0R/x9o4b1AFsl4c
	 P77kp8+h0xQ42re7JoCZpMd1cefY5+PF60vYWSdEYbs5hZQkeEqvetZj8/tPla7k8qDmC
	 KSPKIbEwxkXFPM86Wtw80nw5pr56W3ksnB9bwtUjCUgcMEcPuXeTD6rHjfcKvhUDensZ6
	 18Ppwm1ZpCIMnEQI9mcf76zxQYuiVSVDrPaDt7SGEpRldWulEjABOLjTfzoQvoEdZsHVW
	 79ljgyNhVCQLZ1ox52ZnmC4hEFs8MwyhzEkwdNQg++txiNdsXBztsgIIY9G+VisJseg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
	b=e+LcrGGlqN2DdNNIeIdTrQSSOlSbqS7o2Wxu/BgHQQcE5uCzvhQaG5ipdJshS0JUtlGC
	 sLIGI2b6sIb3/x5ZJBi/CT1ej+6klhW/2UNkpfotXQxVqmElaeqw4uPOuGF5VUxTc7OkO
	 h7CQxq/6FmIHWcc4Zh422Hc6/vEpRrylBkj7x3s+yBkiJp3WvgKGgob3qj1uxCf8AY+p8
	 4RZUxPwTrifRGTIc2BxPCcOioHyrJaDRnirDoOJgLYDYzu3jizAPKyVIb12YWqsytEBGr
	 QhM1ZX67c5JX6jHd0Dynt6xYxxJIFiTWNNiCdDsKbEaNTNzXHRdU/4xevqEbetm/Mcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+DL+aRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD5606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 17:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDD5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+DL+aRY
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02cd1853cso2013621fa.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615235; cv=none;
        d=google.com; s=arc-20260327;
        b=UrlosixpCKrKJxQF1fCLbwBaKS3kVP1zUvM2ff7VSjF+3QZyGp3GcDFu9FNvNho4ZX
         GDq3FmZ6ClDrmhTl8RoEfemeHf01vbVRgOceelEAjdIw9GXWgKzGX5kuaGeSuCs047gq
         pNpV/czGOjtV3I8jr/J0QQBGD0Pr8CoSAFTOhn1OUYXHOY7xtm2dJU9pyhpeHbg69dgJ
         v1eIrG4863tCbvgGzDvDkyfF4HgS9LREMheSQN75W+E6w4T/ZkfTp2vRnzpiskSYsMCB
         v5KdXtlMYbzt1og9zW9+xkcoK0jT6r0jrq/5Hn6VEZmE/gLqwfFWoctrbrfupEFvLxMz
         BsOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        fh=twOYLo70uPfcMZnhlGI2lI6/S4OZWaaKa6sTt2ntA9c=;
        b=cFKDIzlcbnLdL0i52hJTPYXUJkebHal/I45TGkibFPIymqgYGn/ASKyKgGoQz5MjOC
         tN5MU8mE63qtBUpiSgooxtOgCHdn9FdvfQXQUU101dniMqHD8s/HgxOFjXsHGo2oCSmU
         MWg7bQDUcdePM2MhpAtNVrCqxNaxHIf46SeIrQUyf9nC8n42/KiZvfXvg5Fjgmi8bSeH
         sUsHP1fT4NnLKJ+CPQbOgXX74dfqSiv7v/Mx7P1aCJXwSThVH1ogCKfcI8PH62tKUuOd
         s72LGqmRKjZcLxGhIQXeBYBF3hgICWdVI/rGKMFtq4Bz0T0ULXGe28t0MBBoIk46PehD
         Za+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615235; x=1798220035; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=Z+DL+aRYrqD+KBUGOXF+jLeDOKeB0jPWbJ3lxKxVVn5zq2TMJvpmxyGf3WlHOas64E
         azUZigYmmhBrAYSLW6e0ad19ECPYEeb76YYYK0cr3ak4AIqk8+svOKy/nluNCIIy2h4D
         QHHOygLojU0KI2s+FBs6FARTWZkN/ZXluG5DzRMR1ZLq9lF32Y53hiC669sAYEQrKceA
         THig7xaM58PsCMbkP8IEUeYYNX949+PLNvE5zas/am0q4BgSJCn6wK41aY/0CTXq1j/z
         Bu8fl7fAtWv7lNwlxK0WOV1SBEywIfuHmZZVIXVQtX8wsCT4iQA4MBH2jni01dwhfiVH
         f1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615235; x=1798220035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3x0UC8fdC51453BXl/4CQvnchjtiU0rVmYacecU/5dA=;
        b=DCOyH33uXR/NzCZLzDsgA5gYAqpJBSv9YzoELUGz3UzJ474MoJkK5QRiWF3PbkqQOV
         H5qNlKSJto++qncvOTB8+UjUUaNVl3WHJbZ2hpjjo8XGk83E0VARLXOIVdO9fsBUAxt5
         zM9dka/MzTPZ6Cpd1xaFMUWCWr+KqNxhm8CC+fkBUmidipAORkkQSK9bxLIo39EPAkjc
         64NsRMnP65yvcS7YflKXnf0xh0EHTr6J0pLEUmSoFRJPmsZTB9nSxLf2NCeoe6xqUUl4
         q4OLWZlprFuV0YdTPCBE0VElkNvovuJB24Cd8Bf542/qA+orMpVRe2envF1yrpkIs+Ik
         evng==
X-Forwarded-Encrypted: i=1; AL+hErHoRCKD0OmuYdHZ0a2o9Z6HfZQ6EqLkl9dLy/guu4v6arU4IM1wnza+LkH3hp8aS5YRC9dRwYRAToY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkBatpc/TKflqx2NF2J6XgPjp547CMWvfj0amrtmPnjrG8M2Bh
	ISTk1RDvMC0PW1ViHSTPg4qrN+szqOpfJQH39kokIvPLo8Lwm/u07uTsDBVUUjsS2kK1ZNBfPSP
	ieKuqP5sv/eGDCSeqlOrbqXEIk/8+Qt8=
X-Gm-Gg: AZFdTZeucnMXXq3WVKmWKXb0fwZHgGnMvyVrbuXc+xFK3i1SwSyVSdZQM4AutVxlzlO
	Kx3MTdrouH8xhHo5fWBZTqbKhAnE/Bzr8Dp7t/G5aO87WJGr4Ydlt9Yhvc0gY+HZz99V9cjH1SU
	2JZSN4AkIbHUghlaRmh+Mz1dzwXLtBYQyPkTwui5Yv7g5dktgWmgP/EZf2/HiK5gfFFtWQ7bDZJ
	nLCfRUFfqheCiWEY4y1ipWzaEaF5MUp88Y4xbJEG6Ylu14XMsaFaSzZNTGpAnPsTsLoftmFy/XR
	SeSNvTpVCDSUWqqLt/87Jb7yILuo5GbOZZPIGuLLucUA2tf/QTmocgN6F2WfZdgIULPBSaLRiFw
	MeqotsQiUm/F0Q1SouW8xXpkpvpWVyrvefrd4C2YCG7sCp2kZASVfGbesCqQvwtMnxExGwsLXaF
	D0oPp5iDX/W1rVXSas5OplCjP0HWBbZVMwg9xb8ujUGw==
X-Received: by 2002:a05:6512:3b94:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c55ac4f6e4mr1840082e87.2.1797615234580; Fri, 18 Dec 2026
 09:33:54 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205130225.341741-1-vadim@yuzi.co>
In-Reply-To: <20261205130225.341741-1-vadim@yuzi.co>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:33:43 +0800
X-Gm-Features: Aa3M54puQPoD6Z2zrOmv1YyuExwm_OEY8mm3pANqyoc-TDc7PWstpDqCmxkoIHU
Message-ID: <CAKspUhLtEVZEYwJosKGnm1j0MvpGfaDtQLDE0hpRs2vr_hBtYA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
To: Vadim Yuzifovich <vadim@yuzi.co>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, inochiama@gmail.com, 
	sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 05, 2026, Vadim Yuzifovich wrote:
> v4 has not been run there; Chen-Yu, a run of v4 would be welcome.

Since patch 1 will be split for the next version, I will run that one
on the Duo 256M with the same setup as v2, plus v3 patch 3, and reply
with the results.

I am short on time in the next few weeks, so that will probably not be
before late January. Please do not wait for me; I will test whatever
version is current by then.

Regards,
Chen-Yu
