Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467450;
	b=4KChucy3lvzhVq2Elgsadjz+5e83kxr7kZQob6Nz4JqVKfdx8uhY/Xd5BMJbh//qkgQE
	 0kbB6+oq1qDC0/ECG9t1IG5jbvR7KSVDhU9p4qH80edUvMp9pPEvuAeyTTXrJ5g9D1jo/
	 42ZneZSMOCL+PBN/JLZsY8xSotLEwWKYE7CtHktwi/sda/ZVnCo5moYh0waYuZrIrtxsp
	 LSvJdgn55mD44I6bg5mrX/m+3Db19v0owYTekxL0DO1ha8h3DjL7wM3FXMXaOnbKRw6KX
	 wmMXtUFWe2QgDVQPg22iBCIqycoqLi5fTGHQ2jvLP/ihVJR6sO4Ui4y8zyAlPlwp48g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
	b=FCEjYQV9xJfopTKvIbtmPh4aLyuNirU8uABIoOrpNuSN2WQtpTG9DOdXAVeLO9rX+HPS
	 zjM1koQX7FkOMvywbC5EDVwvc7dNlEIUmw5dZxAKLIS/MQS/BiTQ3F2rw2WvGhTS4GoSs
	 yXqJg2J76gSxR73dzoWw0yNGXB6jMiCAfumhif+lkLVNdxBHAVHzCCSJev6S4g46WU4UJ
	 xUosdFj6oVGEpinCMtpzmw4rdA6CAPibrKtOV5fJTAFwDyg+YtdrnBaQ7bWKm6MjNwz4U
	 7U/qlcjMHkG6PlB0FUFHmnDQLHbs5KG4HDSsUVeEoVE7Kfzhr0fQqhVkMypbUTiGk2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwNO66Kg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E01606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwNO66Kg
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso82496e87.2
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:30:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797467448; cv=none;
        d=google.com; s=arc-20260327;
        b=I+OFHlL5c5WMkLeBVwNUhLJlO35oM7vHDDKGyFGCTZ6ma0GAE891AWnjHsPceRX9dJ
         cg3fDPf6BqaQy3kBI1p2P5nQLJlJG15d5kdZIYrEpSym2NCGSolSSbr9ro1AHCFjYQ0V
         pcIWcEat7nsZXFqdIrxJeXbgLw9MxtPhNOVPMekY1CaANdQLLkzteMjZBQwT4HBb8o1I
         f0QOLCr5MLFPptAg63akaMev4nZUHT99lBa8Vy/4moyNrBeNHE2669v+NM8rNz0rKq5E
         l2mQrn2CoALzKo4I5dBvYSHfTRFMrbku1sFTNrLuhZL+sKwMHwoBjSCmiy/8FUyV8IVK
         8wJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        fh=Ql11DoI7DBcVvPNuFPGAiO9bKSxu/YiNrL5DAJW01tI=;
        b=ZHa6424bj1nm7dIn9G0TUKkLN7AYvtvd4MxJGLmVTNEGdXzK9GDANAqYvjI81q6hzD
         S0gAEHp5wxqpUqI3FLN2ok6CGd5lg2fT8QYiscgr2LL0pgvNv8PJLe2jd5t4eWQ5BobJ
         5Ps9tO7vlJQoYzhK8aaQBZCtchHGk+vwxCV48IgUoSxff9zWFjexIFmrsEPlVAadpRSl
         iQ6N8kYI8YKwiflsp3YYy8oCrW8c99Zfar77x59uSltJcD55ZlIKgeZR5ZFEELLE33lW
         ms3zwsv6xm1jZ1LjRsw/kuM5s6TFG1v4sgjoeGMzE2HkGNWzFVKd/BB6ra1B0UJ5aAgK
         jpNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467448; x=1798072248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        b=iwNO66KgwX1RYZ2kiiuOghyqfS/dZbrqfj+LJZxUKCZiWz7NTgv+DwpkPSLuJlfO3P
         ix/QXzu4x0EKu62QhiRlMuxtq2RCIqc6y0t+I8ezfJwvTH3SPgd9jInsQvO0euCorkjL
         u++707loO8GeCqbGbNEmX2dsYw4Qcu2t155tJ8+67mvvtnVj9LMpEuJ/YiskGeBpxOBk
         ERZ75YAfL7xmBd8hu3KrZ0HZL7cjfyVnMAHiR+6de9mhm9aoWWmiAaOmNZRNyZr/4XZl
         CZ3T+MjxN9nucL60nJSrUoOi76yAzBvxb0B4P78PU25ERnlKuJMDDb9ae00qlFWhb06I
         tv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467448; x=1798072248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        b=DjlYGj7lb+3b0tOWqaKwcmxiFM9aSOShYm2P/ugsLyBHAkNXJtTrm3JcN0JAD38tnr
         LhbmrJMt+sLcP9JVH4XpMctFHVZtBVpfr28kf3ABZ0YEFWlJdYrHLk/o2AQ+EMK/w7E9
         ehMeQ4jU/o7QsBzZ18c4Lp4GS3Qyb2kk1xNn3CovCnV2iSvtyQMhya4j5bUXolVgxTQR
         RKVRrlLMywrpcaYdHMDriuSFXW6/mR+6wqYLHUDzIhdGsGTMhAZKULDjv9Wl895qq3iN
         ndFoqBXdNEyILMNuC5ciGJSCKO+PoDTbq3oMQAm5UY+l/3lt49PDyucY42sDFZk0t17O
         QvNA==
X-Forwarded-Encrypted: i=1; AL+hErHDhoo0jAz/c8cLpGAXo8ssToIlObF2ArQxmn0uJJVSZEm8kd0G9YyBM7swLd1rM+RyWxwBjd7Ne/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmAfwRPJ46BTlUXgtlBy/6QJ9B24GNkLrYo941w92R6L3AZeWy
	aNX5J6800uhtMBdYSYrqtJmniwm7pRdtlFG8Y6qqSvb928h+Iv7dDB4UV3j9T5KgXD/9mDajr+d
	tHYjIrkKeKH/XTVHiRJmiCWsiHktZaew=
X-Gm-Gg: AZFdTZdbU3NDP0Cbx/kSXEbgistXum7Gx7n8nCiqigR1Nwc6XN4ssLgEm9BhoViL83L
	8biMAf5pzj0AZ9eeD8n3UonNfY1bF1O7MU3J3HT8ynkkvt7ARgGuWpujcb6I9DG25NxokS1Uryb
	ZxhjSMFMB2wawLbDe3lWpCqQUt4s8i9OwTthK5Z4utNyngYgHv6jAUfL676aC4zp37dzC6c4XGf
	FKuf5sn7og1nGO1PVbPtaTM4o3+0nwLMn3uJHdYWcCs/I9iSwxAhUDpJDTuY5lnHJheMRtMO4y9
	lgT7JVl9I8w30RJqUN4736ZU50ODD/wHiDdmMq2KfM6txzna6gS+nNzfwdJMbd+RoBw6flow2A5
	dHjvYbMfsa5bGg+2vxDs2/7RWvu5V8UUUyD097I+Bl7c/sPYu1T+9XtFqWItaP5OuySjYikZYGB
	fZXKelPAPyi97VU9Tb
X-Received: by 2002:ac2:4f16:0:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c55ac81cdamr55925e87.7.1797467447622; Wed, 16 Dec 2026
 16:30:47 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124012837.2071714-1-hanzhijian1991@gmail.com>
 <CA+fCnZc1qd7hpgp1sN00CHw3JzhkhBCtHMjQhw_OKbzfVMeEOw@mail.gmail.com>
 <20261201173001.3141592-1-hanzhijian1991@gmail.com> <2026120352-dimmed-coat-6660@gregkh>
In-Reply-To: <2026120352-dimmed-coat-6660@gregkh>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Thu, 17 Dec 2026 01:30:36 +0100
X-Gm-Features: Aa3M54rXLbqhsq9a88TvgrmUuRj8dmoNaZdthNMh3fiarrPLgdiWTo23eZ6v9CU
Message-ID: <CA+fCnZeSnr4Di_0F7U-8N7ircW8SuHpS1TwLOW3CJ9Y6UEjeGg@mail.gmail.com>
Subject: Re: [PATCH v4] usb: gadget: raw_gadget: fix ep0 request leak on unbind
To: hanzhijian1991@gmail.com
Cc: Greg KH <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+d83b3c49738aea97c0e5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:25=E2=80=AFAM Greg KH <gregkh@linuxfoundation.org>=
 wrote:
>
> On Wed, Dec 02, 2026 at 07:03:02AM +0800, hanzhijian1991@gmail.com wrote:
> > From: Zhijian Han <hanzhijian1991@gmail.com>
> >
> > You're right, thanks. I re-checked the syzbot console log: it never
> > prints "failed to queue connect event", so the reproducer does not hit
> > the raw_queue_event() failure path my previous patch targeted. That
> > path is also effectively unreachable: USB_RAW_EVENT_CONNECT is the
> > first event ever queued for a freshly bound device, so
> > raw_event_queue_add() can only fail there under OOM.
>
> What is this in the changelog for?
>
> Delete this whole thing and write it on your own, no LLM at all.

Just FYI: these Raw Gadget issues (along with [1] and [2]) don't seem
to be a low-hanging fruit that an LLM can statically one-shot. Fixing
them with an LLM is feasible, but expect to spend some hours having it
set up a debugging environment and investigating/fixing. And then also
please make sure you understand the issue and the fix yourself (your
changelog for this patch looks like just an LLM response to my comment
on v3). But if the goal is to easily score some Linux kernel
contributions, you might want to try easier issues.

For reference: [1] and [2] are also related to a bind/unbind sequence
with Raw Gadget. There's also a patch for one of these other syzbot
reports [3], to which I left some comments. I suspect that a proper
patch should address all 3 reports at once (or, if they are separate
issues, explain why that is, and address them separately).

[1] https://syzkaller.appspot.com/bug?extid=3Db7534c9b380f81a3b4be
[2] https://syzkaller.appspot.com/bug?extid=3D596b59aea1a9deaaab67
[3] https://lore.kernel.org/linux-usb/20261024190758.2526-1-igorpetindev@gm=
ail.com/
