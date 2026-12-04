Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356333;
	b=w/OuyYE0eS/G5T0D/r1KI3H864yzdswmeoVZlaXvH7XuxODoe0Ba3u3SQSL90jTLu+EK
	 Gc02RdXOHkhfQdYyrlG9ZCtbZgwtM/DiamfGweErzZEwAOn0UTve7lxAniOhrm2KgDVLn
	 Ts0xeLXmTMpVOtRrl1JH472DEnqE6FFWRVQyS92cZkXf3mJORNYYzNs2dDkYNEXZfllqf
	 AhHpVd0IjRCWA2fFGcX8JO3GpMYtTRN0fNYwmS/CvLmae+Z3p8Tyint4KVCcaVwogAtWl
	 98HqImFgsGfcBqx3hRSRLdLjXe58kJ6PRnUK/7qQw+XcjesYg5wRdT424qIR9UTZIUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
	b=VmLkt6CKBpAEzQ+DWrF/TZnJTa8lK4wU9iU8mZa0enFw4ULMNtgpmGE0TzA7ExEwXl5k
	 JEzJrSNLFFETqnrE/7HfCy/OrCtTqvfA1rAxdilh9+y+mLXt2ib+hukUhaFyww42rmVw/
	 6+36FhdT5VFLpXECJcq4uPvp/mxXAaSLQQerJ2dR/q/6tn3zi7uoLci1P40YvXcgFvjkW
	 hJShQD8+ZrQWrlaGU2S/fFILRua91XSpuzSZ2FENja1RQjwJGmCiAalA4TNnvVsv/djmW
	 u/wwPqj+CFIYO+af5dQ20bFB/LOphf6sMFD+adveKLNHNkN+NwomedFCJcI6tvcLgUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BB5606A32D
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-70059e4dab6so265702eaf.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 19:52:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796356332; cv=none;
        d=google.com; s=arc-20260327;
        b=bQ4SuoGw7MQtxsGfNSOnVhHJTk/wuYFJXO03QxsCscFAaZDfXQjJwAjOUSKhOyNDE9
         GcfRU10wPq+wLC6SMIdk6cPmgGCFn0BM/qbvYAyoEfgXKRj47M//BreLfpm3E3Suo5qo
         uJQJEvJ5hciIpTLqQBMiFmpdDddcao29D7v7V3vlHxyVfkM7vJVzVIJxiheoCg+ul0Cl
         oPAyVPKUXb1v6uARtXrwiOj1f7a2S4Ixvx0ke2j6uYCIPpJzuNj05UJh0If+u1tfvD7W
         oEJHc3b7Ga+h1g+GlA/IQz0hYvV3bDCyQdqPQjtfnh6ygyYoatN1V4JwU+B3ROEEUD6d
         0ajA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        fh=GgPSNI9dl3L5+JXjXQm09wE2PIeEhiuHk7ndR/2CwSo=;
        b=bbWkbo7Os4oN93BEI5SuivN5nBXJlDfA4akjUDrqlTTwgJsmguRwTX4BUfE6lkoKgX
         p3B3JhoA+8AM2n0vISiP/Y9uPpF+SnzSUyQtE2YS2F2cjMKmh1Ah8fsdylmHXDyu7axa
         w8DGrECf+KdiGTiRmT4qnLrCjvECfDzC9sRw20wCd2/rd5hBAnxevZB603Kg2NFb+rNe
         4MyoOBuESpvSuj0o6wKXAmaUAFF3LDGyoQA/X71dpEwmx8yKnraCRUWIM6+Yo2Ih634o
         bxJ2uVakYyQVgmwSEdDruPo6S1kd7zzb5KhjUFNz0mur1Xqlgq2PYhCyIiQwQJ7vnwqE
         YaYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356332; x=1796961132; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=q5CqrXWr9XhTt/xlrXyNN/j6EqCj6Vus7Qwtepxzi3QswFOV82fvdWRPStgo74Egza
         shl+KDtVo+qcW6Ay+R29pJsE1Wa2YL50d2Sq8T2NrCITtWIDNuXFMgviopNKl/1eR5HD
         ZPnbQTLTZvvTKoYIieB8ETc/1eaSBNwud1LcmHCwGqkrSKZYWj2SZ6nvj33XZ6OD/W4i
         1htGkteq3bFxinXC7CMxAl3zgYPK9BpHLyvOdmiAiHmu+HhewBtT3FIQpbN+wfz7ZeVZ
         JU7yd9ZzIsp+9/30c8FucegEH9F8tFGseJ1kA4dA/ROKUlk+4OSGZVceA/7/d7p93PwZ
         sZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356332; x=1796961132;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=wVTZEnFfdfQvey19IDW9ctz45GYluzNhLdt5p6NpKyPq91OsNN5F9mKLsdDA0bgH3h
         S+yTpwdr9VIcvi54ijrflf9PGY04skJ5j1hM1fPgKRgqXgDG6dphUgEybGD2u2sqDQXn
         hjRc/lKYakjHK3b3Q57LlKY3H3tTpmax/ZKTfXv8eAQ+Bj0aHQQoAq9vnOhBVpXe2I9Z
         gwwVm53fpEU5Roc7LyetAdUMpwh1PQS0dTneJbOAygX6iwCj97RxGik3UzR1456c3TpP
         aamV8s3KZlAIsgvPN278kJb474rnp5YHvN8NziHEf8c9qN+Nmj0hQFl/7RQaLLAkMDFt
         zXOA==
X-Forwarded-Encrypted: i=1; AL+hErFnNhj61/NYDF4qGCEoymbftWGXWBxuHG2dVHS865puW1zsMUJlCDer+V4GLX+AwiynOTImR6ZLPDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OFeA2aTa7li1/AKl7JqHMbUPg8bnMlQfw8WWBGnQ5dEArxMv8
	8zJkVVooscDxS6kEvP9ux+IYI0+bVieBmo/vb4kVJXz3oz9wvADH5lplHJWs8iCMXKaBDh2HMyf
	+GHrsOSOemxyb5QEPsUVeuJ2NtCgF5dI=
X-Gm-Gg: AZFdTZckIiZnkwjS2BiEhkbnqgxS81SH+lRMHXh8ifAbk2ZWGm+BPgeYKuA8/Owudgg
	MAe/PtrBbnuAcCHiXoEChAh4mQfi4gGEPg1B95qRs+zZzG5TYA/0DJI8HOh6H17ai3cnPseN3CG
	fgjEK+mjZc1G0AiG/d6nfThwn9CltFh6FI6Q8UTLXXK/e5ic0Imj5f7WeMXklWVCXnongPtmYE2
	8zPjRWlc5IdnkqCcP0oPYM1hsVCVxcL9exD9XK5W4AXeu0fmfcImIl3+6PmoeKn89s544Htf72k
	oHeuosdz/yZFl8nOp5kfl+2u8yRW8AVWU9L6OeWCW/RvlirtEKmrgC/JVNO1hS8yj0ETZZpajzA
	5G3JwcHYeXFiI8/qaOxq/JNZajfzqcUa/yZfqNV+8SkjpxRU5zV7M2HkRLvYz9afwGpMatYRIWq
	DtACuRqXijDLA=
X-Received: by 2002:a05:6820:1384:b0:71b:80a3:1041 with SMTP id
 006d021491bc7-71bf1ac3234mr734176eaf.5.1796356331680; Thu, 03 Dec 2026
 19:52:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 19:52:09 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <2026120349-animation-eatable-adb1@gregkh>
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
 <CA+m4KrCZuQg5s==m8C5HPOJcT9ZzB0LhnEkbWBgP2+1NeunXSw@mail.gmail.com> <2026120349-animation-eatable-adb1@gregkh>
Date: Thu, 3 Dec 2026 19:52:09 -0800
X-Gm-Features: Aa3M54oMsmC-iX6eFn1A3HdoA8I0USi290k8dXrZaP9dnvdDvv44xgKNI8oOras
Message-ID: <CA+m4KrADRYH9RJpa6=9TLVRPkZeoc6586Xx5HTnfJXgGvRsORQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] usb: typec: ucsi: gaokun: Defer missing USB events
 per connector
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

I omitted my name from the From: header when I sent v2. Both patches
in v4 now use Lee Youngjoon <getfeus@gmail.com> in the From: header,
matching my Signed-off-by.

v4 of this patch:
https://lore.kernel.org/r/CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com

Thanks for catching this,
Lee Youngjoon

On Thu, 03 Dec 2026 20:08:59 +0100, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
> On Mon, Nov 30, 2026 at 05:42:48AM -0800, getfeus@gmail.com wrote:
> > The EC IRQ thread dispatches both connector and USB events through a
> > blocking notifier. Waiting in the connector callback holds up the IRQ
> > thread that would deliver the USB event. The first USB event also
> > completes every port's wait, and those completions are never rearmed.
> >
> > Schedule the existing two-second fallback on a freezable workqueue and
> > return from the notifier. Track each connector independently. A USB
> > update cancels only the matching fallback. A newer connector change
> > moves its deadline even if the older worker is already running.
> >
> > Serialize mode updates and acknowledgments from the two paths. Stop
> > notifications and drain per-port work before unregistering UCSI.
> >
> > Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
>
> Does not match the "From:" line :(
