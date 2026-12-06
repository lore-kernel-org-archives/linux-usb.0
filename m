Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552625;
	b=Tjm3GBHPrAdZD3Aawglm2zFaOlh+yUFc/jYFjVFroPRxUycDfZURVJdNqU+P7aiJV5bp
	 i2zVyv2Q0w+VKzM3iUND+ktpLF1aIDhD24YSPJsxqbzW+YqA8+40jOdjXv4FC7ATbIT55
	 JsDjxocPvZW1ken1l+AEdlZjljyKUTfa+Dalet3BR0luwYAgH1XoFczzyvZG5olIE2WIA
	 ApcyolUGpIxFykIEEyTnkLymyZ40XiFKU95Z94v9G7bVO1Mzu819ip15WVZRc473NYUFO
	 Cg7FXyFYNH1HAJasPGmE1fg+dInXKO29JWic/rKuL/MYw2Br9G2laMihubl26+E4VgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
	b=bau0PVbAJcdZmAmtjcOo8Rw3WbGn1eNNT4H78FLEhs1F/i9cLYfCmvXOtAiHOZ2QhkDt
	 qm+j76G0YEVDVX16JcPeweiurJWAlMPzTwTva8Mac4F35BT5U0JIqpOw8zt3bFY4ygPP3
	 VNrg82nO+GS5ehcAengPKIilWT2GKDwiubT6xsCI76/vlEjk/BqbWxPTuvB8xpaY8ZSs6
	 YFyQs4VcaOPSWQOpHIUrhdwmxIrGDvmNdsgfB4sNXP97a4Uw1ICfi88Ei+r3sthCytCP8
	 nBJEooZAxvshro6s8dYqdSNnx23t5CozdztIo2lwcgiN2CkN+svC1iZkjFrrooX0E2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGlMiD6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D4B606A322
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 10:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGlMiD6Y
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92106d5371dso29462086d6.1
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 02:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552624; cv=none;
        d=google.com; s=arc-20260327;
        b=OaCQ480yOFgd1LsqRl/9oHqWA7LFlomtVQFEbFI34Ro2jAAKtMqr6M+F+wq2WANHML
         vvpbIU3KPwTBibhAQvWBMO5iinIs4xwplYdCt20/KKlgLX9seBmPXW/xFa9GF2vkxtIA
         Albsdu7BG3P1j07nvPEI0jPVq26Ue4tt8xwBdvptLAjCJjcv1sNJCNE0jgvaJJs8R72K
         ChkomypYy2HNTevvKVyZe/dt4cc0W/QfkWTWj+VKyjf8SQbHMxr9F1CYMGJZUK3rRisg
         q6/doKccKGgoAMOchVaZfDCRYydYj6INK1ektlNJqFS4p33J7PMowRhPuxH9QzZTPYE/
         bdzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        fh=7XL+Rh0mlD/TKIMpbXid2pQOKOLU8yqGMnUY8+L0QwM=;
        b=pSfQILSxDiyeG9DMx8U2YKurtKqa7irt+zx8wPG5iAaLeOcCWHPiLm/xuNfQ9bBl40
         9VzO4biYryFFC/+bfqJ8ob4mQAlSj0xanUp9jSkTddFWghGcKyB9IlDbo2R4ltgdvC1u
         VdKwhyXw+bZMF39//eCuujYM6pY5pzBhUvgmtJumx8UC8dY5CIShLzvMjgHoIjhy+WNf
         qjwFQQv2fPkGCH1k/tZ031dbpbp9QDafDyR0V+pS+EM3l0ROTOpq703Vz65Qt5zSF7hd
         gE9IBS5y/0+x3/LvxnjMisicxptaCR8S72EBVuHuSJnzu+Xr15jTMGscwTRazJNJwMEY
         HBXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552624; x=1797157424; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=HGlMiD6YngmKkyFJ8NxhDw7wLURJVAkwhex9CSm9LlnEeBau0K/HsFhUzB1u7mjVqR
         9U+kbyjqpI5rzlEZFmOADGXlh+pUr+Pzr5u2kfa/l3KHbZxprnSrgyxbHlhIbqiCXnRM
         gWvtNwDgG6NDCZB54TE4vhGPUdamabRj3QLBOMMAx11mlZDZfJMK0O3XS2h35nnBe6ch
         BbCOhs7Jxat6p8i4435uJFDu8v3qcier3JmpXqQcl+kQZrrhorh8oAM0OWgUJaJmWHQw
         virJ/SXjVSS78PEMLanHANTja4K7tZK2D8w0KmR8/o8/xRztwmc/fxGbgHPn5bAtdGxl
         lDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552624; x=1797157424;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OiUvbyj4kX0TSUKs+wJCgT0jQtAy8B6UBXYKZJNd+XA=;
        b=NwFHNsmtORk78oGqDmqIXy6qaquWCX2PsC2c6it8ECzYXMfBsdaVPO4S6qYmEDiPel
         D9BsyJh4FYCp+nxVxHCNOOyEBm4lejldvSBQ8fhuBqCDTe9gH/hT5bPuW7/SMS+1EYlz
         iSCxw7IpzroITcBQEYcG77jwLhswOLk/KIULvHgFFQFUn45+ZtfDu5ivlfHNojecKSte
         yVweRrncmz7bN3IKWAeEOSUlKxDFwHEvuaMkYgW6r/d3gElAweJyAkawivaqxO6domvf
         cziZe24BWkDsyMV22uMcaebOOZpf+4eRW6B7hfvYJSJjgajiYvSy7exdHOHdxdve2d2j
         XsKg==
X-Gm-Message-State: AB4q+uG/nKaj4DuOs4atoJX/q8l6QoWUAuZFozEX2t98+TlkBJcnlQcQ
	av4xuI/yo2lhzGybC3t+Uw2pIZrnzn2GyrPHMXIHN30yq0Y2MMBMCsn9JPIkm3TaGjie5ICNbuR
	fsF+HhFbzr8q/2MVht454Qg9PHXGPDcg=
X-Gm-Gg: AZFdTZfQtyTNZmojx7azepPL8zgwBYeE1YPdrRorgGG/1QQ4Higd8LWwtK/yYBlbTxK
	HzfizHQLo+jh2sqFyBsWf/KL6w8/3gvcItRCH20KDvQTk4fvS5CKSFPe7yf3DquWxhVf0HEn9Yr
	tcNw38nWsv6lfT+We4z5GzPJAyj2s3RjOeFRusYKDzNXRds1+TWFmFVkIJDm2XAGIL7WEfzQl7f
	FluajxnpRYxX+qirDCZ7wAopI3FP1lguwPx9OjJyv0dsRu31iChDHkocuUeaTD76MhmQKLCmp1o
	XidtGTruvUebcIyvxHt1qGbKRJuIb/YIzuAQ+oZkwCNI7wwQbTVAAXOJ4BwXK5F3JCMt2vocnUT
	+KVVrPPtpYuyYkXzW3pFI5XFoTauoJq/AnrInNm5LetdstOg67GWVSg/PrSuNEIsJ7TPtE1DE2e
	nAc0NB7UgkXd0UwqRIMln5PUxv120nCzpnDQ6e0B44ijCx308se0ntei5X4+Rt8fHjRiqnThSnE
	EKEgbtifJsYjAe6GEqmMoyWNBWVji4mKNIzPR8=
X-Received: by 2002:ad4:5cc5:0:b0:921:ded1:2bb0 with SMTP id
 6a1803df08f44-921e247e70bmr109900016d6.21.1796552623755; Sun, 06 Dec 2026
 02:23:43 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org>
In-Reply-To: <sashiko-outbox-252017@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Sun, 6 Dec 2026 11:23:33 +0100
X-Gm-Features: Aa3M54rmHTvvTyDQiDgQ_bdQ0b7zdNHOqcv6-kB9sD5LUxRmQQ1Qw5EMo-YcWUI
Message-ID: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 01:32, sashiko-bot@kernel.org wrote:
> Does queuing 32 read URBs introduce a close and suspend latency regression?

It does make close slower. I measured usb_serial_generic_close() with
ftrace on the x86 laptop from the cover letter (Intel xHCI), 30 open and
close cycles each:

                                 median     max
  stock, 2 urbs                  0.46 ms    0.61 ms
  32 urbs                        4.7 ms     7.1 ms
  32 urbs, all unlinked first    1.1 ms     1.7 ms

I haven't measured EHCI or OHCI yet. I'll see if I can get an older
board with both running and check the 64 ms estimate there. cdc-acm
poisons its 16 read urbs one at a time in the same way on close and
suspend.

The last row is usb_serial_generic_close() calling usb_unlink_urb() on
every read urb before the usb_kill_urb() loop. If you think it's worth
it, I can add that as a separate patch in v2 and do the same before
the usb_poison_urb() loop used on suspend.


Mateusz
