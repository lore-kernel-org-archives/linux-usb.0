Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501262;
	b=bwDq394Z4+TXDwLhyCSLd8iOfsPFF9Qix43Vsp3CTm8mqpCPjHP7sNHI4br5ayMt5yf/
	 YaPCx8WEoeXZfcCCZ1tJRD4QsRYw2NRmh5UxItPhYx1mCUqrNSRwcB607uRJh7V0//Acd
	 M4G5K3webo1SEo/dgSoqGv3cqpbvBJNxIK3Gf/z3bjnIVyngM854KZzWmfTDaU/SgQ8rH
	 jmQL/ElXX2o7LZZX9Rx71X2pnsLDK7wApMkMrHBdfcWR1hSprzqaihYkxbWGjTMfpg0iK
	 YfmqQUsLlODW0RW4w3erb/t4xYq4Tkcf4FUKToEYEnM1mG+EFwlGkm/4bSpKseC9emA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
	b=0MwbiDm8ferbv+gs6k15wVEuVs+vofJJBXWWFrr0kPkLATdqiZgmyZrOjI7yfiGB3O1+
	 NmfQ0152EVNpDremr/BWcqGemrxhCXuyOT2NtAZ4lBf0tenLjZBNOORoChNI9vfFHiQGL
	 47qaEVS9Aa+85OsOH8Mtqjx2b0lFKBJghM9EGZ/p9UX9stWXIqTaea6d4wufGhfaVAEOA
	 R0CjcSRrnyGch1SATm/V4PPoHf6zEMP3Hh8tsPknOUPjFqRBiof/9VH734x8lGBtBYZ+z
	 a+PLASqVyTglKkFD/+ffGM2RQT+qN8n71C2HH7iX/UNiDKLsIIlG8GWF1/6SKWNLx3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cI3289I7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE286606A339
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE286606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cI3289I7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso5044385e9.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 01:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501260; x=1798106060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
        b=cI3289I7MLdKHKxHorpHxTENb+NrpvowuS6bcJdRT8oFl/0nucTQYWl5rcg1k+wfmM
         5+ZJBUIx7udLWaVxa7VVhmD5VHkoTnRMcfE/JOqUESLbViM8kT6Gyu/NxzHAuKD9mw2k
         vHG47nF0bWvuoyi2LqsUD5PZqjPTe5VSd/Wz5YndNSapRedN+H6+EIjjsXLAgc06z2s6
         TupDqv7JG6C2JKsf45k0frV9Ish1Yw62J8Z5oKQsPKiR8rb6G6bj63Zv1izYvX8NzlDt
         BL5digx5NemFxrzcJg3NzBPwjyZa6dsWRMPYbXCKVIVz0O5uqqGs2tkwkW5ly1wXBgPc
         Szbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501260; x=1798106060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
        b=jIGVidjRyo6m7GdGZu9liPTlHz6EJ4kagUsK3sHbbHUAHix6jk5DOg94KXIFDMFnZ6
         ociyHvjqu+zp6J84TImdCtkuoSLuyZppg8u/sUuoE6SXnKwrtH+VA9y/Zc4LnNqlaqb0
         LxZ3FDq/XElONo81xUVYthCIrLYPynQXo1gjeH1U+WZo+K3jd6gP/6cMpBM/ZRSuV9B6
         kC69dd/c2Aaotf0Ch4k4CtxYFXyX7/S0bqibz4HkIrICzWWBD1sPyDKsQMFdwrAlF7qk
         B5idle8EViXBtIuYyUcgEn2SOSqq33Kj9qrZUMv4PL7jq3Auf86TitzE6mWvE5njDPtr
         pYWw==
X-Forwarded-Encrypted: i=1; AL+hErEHaTophOtCqrfyRdU6nspQN6lHg2qZM2ot4p7Pv1ahMmDTTyDrGAyl8N5npU/HirRK6u2AmiWvkbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgSmt1TXnRNXr98L4m5fAdFme8vHF4rXOnMxu64bmsKCepKx2o
	S6BG1rhapF4zOUdD8OPbIOGFmNrPCze0fw7x4BaM806GDF8e523OXGWH
X-Gm-Gg: AZFdTZfWX8H2WMwHu54ZOT5wjJK4IEcYBwrVdzGas8ssHyRuwLNayFf6GeMDg/UUecI
	wJo97DdCwyeK8cKZytliHEg2fVO3Np6LaMwfKTut61FULRPM+wT2l6vbg3y6Webgq3TUr/zc6Gu
	6t+F5yAKVarCccSABBHu0DhoLCkMft4Czu5TYAe6PAYDWxrr9qtHLZM6RdEqPI4tK/N6cQNBEsu
	dZKXphUPqlhl++gPHzpDzGYe20LnQS1n8at6xCTveCR62v4Tg1uZdePyKeeBFEvGWEwyJrMZw+a
	Pcu8SVWAsE6w1T0y5sI4dzMP4IwQl30BG1yZ/mL2dzgkl04Jb+cUWT/oM0GjFfDz26pzUiFVLrK
	WkcyOTICMpOIpXklcxtkdDHGX+z3nTVPosZS56browFcxQFjU4iW9p+25mn/kIlN2QIL+i/l9RX
	7qaTf0LAk0M5vG9RYOsyuQlYrktkwOZ/Br9z/CBSskUtgdNOKQB4pU0ftzO0KEeM5DB6oIL/hxV
	DCtlfA1dfvtWuVPBAMlicwQdtdCAH2ny71PkC+VasH1ujTl7U9Kns9IcLw8stM/i20mZ+nQGoj+
	cg7uPvCn2YM2tUwBWqsFYaYhrA92MFIiPrSt1mEk1z7+zYw63ElJkXZHe0tdgPw=
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr15653015e9.29.1797501260350;
        Thu, 17 Dec 2026 01:54:20 -0800 (PST)
Received: from foxbook (bfj161.neoplus.adsl.tpnet.pl. [83.28.47.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm13873066f8f.29.2026.12.17.01.54.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 01:54:20 -0800 (PST)
Date: Thu, 17 Dec 2026 10:54:29 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: hi@yasunobu.dev
Cc: Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans de Goede
 <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Mathias
 Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS
 ASM2142
Message-ID: <20261217105429.0507d8b1.michal.pecio@gmail.com>
In-Reply-To: <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
	<CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
	<20261119141956.2f320b1e.michal.pecio@gmail.com>
	<8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
	<20261122235325.3526f7bb.michal.pecio@gmail.com>
	<179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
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

On Wed, 16 Dec 2026 16:27:02 +0000, hi@yasunobu.dev wrote:
> > Maybe it depends on burst size?  
> 
> Yes, I saw stalls when a TD ended in a data TRB longer than one burst.
> My StreamCam on the ASM2142 uses 3 KiB bursts on alt 7.
> Splitting a 6 KiB TD as 4 + 2 KiB worked, but 2 + 4 KiB stalled.

Thanks, that's useful to know. On my camera, forcing TRB split at 16K
boundaries (instead of 64K) worked so far, but I don't have such alts.

> Splitting off the last burst fixed the stall on next-20261215.
> Event Data TRBs worked too.

Would you mind posting the patches you tested? Maybe it's time to fix
this, now that we can reproduce the bug on two different cameras and
a variety of host controllers (IIRC several of mine were affected).

> Batching URB unlinks as you suggested also avoided the hang on stop.

I thought that this isn't happening on v7.3 anymore, even without any
uvcvideo patching?

Regards,
Michal
