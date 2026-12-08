Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796725671;
	b=jkOoa+DuoAyfnR8+9x+FeeV2CP7H+QbrC4IKLgnkZJTPR0K+oeLqZfECzG8br/4VdDys
	 FXtZHRmIoHk75EBYJb6E1QKCRtjM7AKapJAkO092hkUKDRbbz0xg9xgb3KFVdE1RYP9kl
	 KNCSpyjEttQTGanMsokeuuItRI7J4tL0+kbq3ulTO8XL/NONqpko9wAC3XwgPftfl9GLx
	 8mDak+8FPulRJgDcgCsH3x134xuwND2l3+oEuq18A6v0ze6GsgldMnp1FxEB6GKj7cNqq
	 1X9sy6n+VAJgbxRDGru2cOI3UPaxnzmYTVicYMxI7JgULrYAXUMZZkCH8G0EjLDrsTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
	b=yeB4rM/LWx9TUL00/qEQ8M7A2JxdUkPQN+5p38/Mdazh6f5+c47UQDPJmwUEpQ9wJhJm
	 7Vlv5fT5T+JUoQuztWPYQbuID5qErQ0qq+N6q2x8qeDTY0Y80DHrPKMpuCRk4Zr22XE8f
	 r3B+5r0p+B2hevdJhUZDXtb2vdVvQsbUcshwx3oVFGVNpoZedAdI1JFyDsg2t0woLN9vS
	 /Hehx/0q/ZmxyrskSecZ9lgnzc0GfsY2fdiVf/449GRzWIYxFwXy6AGSp02dtqM5mPHBk
	 wdwJZXhFJcafvrKJLtFLff/4mJ9MUmRn73PljpZobxNoCJcINQL0MVulfvkiGRnAVgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGTbsIg;
	arc=fail smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E25606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGTbsIg
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92106d5371dso8550656d6.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 02:27:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796725670; cv=none;
        d=google.com; s=arc-20260327;
        b=hmJOaNdUSV86hI8kSlX4/I4bEdZeFFiPzVpSvjKT20SdfK51v3meMPCv27wfpeDzx5
         xfEBpMHEwNRWq+O4hk8JhFHswXoZcvxC8vFOvZyNYEfugPEdEWFyKCv62gFOwtx/VyVJ
         jA6qK0n9URssAxnQEuOPZdqUr9l7+rKx9nOfvWdIKig+TCJwr/yacOX9xpyssczZdjGQ
         VIfHgUoqiVH73L79c2jDvlMch0dd0sv+iwqX6xCOTQ9Kr6BWPoY/aoFGxhjPcdE/b5PE
         ytRW8wSsx+KUv35shtLZNcCvRV/N4mZVBqNi0QjiFHixuTsgYH/pkxIboQmoUIy1jG44
         ZO/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        fh=Qum1yKLlaTr4ZAgZDXJRPckpI3viKJHL3PF4IP97i+U=;
        b=M3FL3HY5kIt4VOfTYIdbW2qZ5KIEU9h/3yd0eWPmSIpqf1481vUUkkpey8TYyGoHf2
         uRhzMRcHHvXY89A7r8mWK2Cm6/TVuoRWFBWuc4cJ9DO+Xv7CA/dtchaWaWo3zvZhSRJH
         WLY3sKg0Q8ZEjGUQa1ODsFqRXNToDd/gF/FatjxpYg8HMhc5c2fGY66T4OC0vlVbTrO0
         mZsm1Piic/6OiRsXvnG7j4oVKoisEAEsA+qfyNP5GhdMfC6FgmVbQw5YE8LZfJ7r8AZR
         iXDcKulIEZDFLtRrJqIlooNnpUqyv4X65W7hvqjrjj+LReg7Ysew/HuSy45XFHrzsQ/o
         C5kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725670; x=1797330470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=xdGTbsIgdbtNQ6KhKaaiYozON0ckEij32q/R5yyAhZ7O0jdogJHOpXvVW+bqfPsg10
         LR4gOsVO2JDD2Fa9X16zPvQ0hDRkNDCRClMXIIB1TtPVpsMUoEi7NEYJb+JZuNQzcId8
         SvafxLtO1t4ebNwpXP7915khG27JIXYmGxedXAAioUn1dLvvBdBokk2xU1QkgHquX9DL
         kZw63YLA6LlhJtKD3wX4ajFuPB+mBDupPYFneuQbaJsD/4oZshQrwdyBX4+UIMBiFKUg
         o6X/VIJwG+kAde2LX32A7NHzl8PSgpAet7JVd1N7Vpa6gCCqFWQ/BxzQuXDjvpRlW1fk
         +VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725670; x=1797330470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=K1xE48PloArVfCQkFlez+PkaabaOZy4/BHAPla0Xm6viUxx+OjhNKuZ64cNcY8Bz0B
         btWzO344inlJsalRsRYjNabBFjuDT40pYOir/wrDu3KJDOJNRdnZJAlhgaLnr/Dvi8Ol
         dZ/hV2Jfy7JZfKPBSfEArHeyYHDhtqf+rjpOQkxo6xU7co3NWXYalpVISPjP+u9nE41q
         yN4DtI6NZU1Zp95oBqCSxBByNxIs87TndgApFge/MHdC0vlfHJu6lMSsTZfmPeHGJuyn
         a7rYzdsREkU6W9XBg8/ntyqh+xnt67wRbnHFRGNOq7oHGVXaviiTJdwdsnJCUeNVxa/G
         bRQw==
X-Forwarded-Encrypted: i=1; AL+hErGYk5n93V7H/4I9ucD1eLFZOgtVIYFy/Ys2jDmBMs3Ff9Z6bGrGus4TlipObUezAQ9dmZiwY2t1aq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6EziG4GpYaW/OwL14M3m0N4OXkJei0lHFQiNyjWtBWmFp+Ou0
	y8hwpPh8xkKTkSg0gdAcOHVdGJFhGSeWc+Tn/6LfhDEsMyUz3oWkLZPDBdY86QmL5p7AkAvVjGn
	f3vcK9VFjuLhBe4KxE0Lq494LBtpEWQQ=
X-Gm-Gg: AZFdTZd9QILHEz6lWNs6GIfod4p5U6ju8XXbUItUr3zP7RMG3wTEDKU/ww7zhxyWG36
	ywl9jJ9Nn0o+a3H7EKTgLyO8m2had+RHRhwKf/vup3WMjS0MDFGzWHQyX4Xo5UUteuBdieTlQcQ
	lzrGQwOcEC6iOvWs7QHCuAq6WcFGGpV3fhBfGNFUtVqJXZ02w7Bc8EOEZVyYw6HB9YKClisHoQh
	3rT5HPHr5TL8xj2XSUiI2NTgxiRk6rA5SsN8SRz2FiGLEeBs8XVy4qfw8OxfO964fC0ZUMQgmXY
	DI4hPQkJP3BiYOCG6rhbRU4cSeH46b9sRnouoPxhChm98Z1By4euCCvcceG9k5TCjTAxoVZNDIq
	P778JMCrh27ofgNt69Iw7aeiDZRHOo2LyO4CDTte2BNeZ+MM4pZtKHKPz8gXTsgiTmb5xIAQhin
	bKM4+bpphwTbY7JyKpPfoHnzrlENe9EBAcmgnH92EGXgh3GL5jnip3EvV9pa81cJNlea5MJ96sN
	p/4IocMfGS54f/pSUFfvv5IG4Nx5yKg841moMCOsONBfG0F974X2Smgzw==
X-Received: by 2002:a05:6214:300a:b0:921:d9d7:a15c with SMTP id
 6a1803df08f44-923b47f9173mr31428916d6.11.1796725669871; Tue, 08 Dec 2026
 02:27:49 -0800 (PST)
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
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
In-Reply-To: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 11:27:39 +0100
X-Gm-Features: Aa3M54p_fTRb1eoeF3PPoP9T8ovVpobsvr23refwsMSCebpkj66fLVEyiaV8Pdw
Message-ID: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 11:13, Oliver Neukum wrote:
> If you really want to do this efficiently, use three passes
>
> 1. usb_block_urb() on everything
> 2. usb_unlink_urb() on everything
> 3. usb_kill_urb() on everything

Thanks. Sashiko asked about the same window on v2 [1], which only
unlinks and then kills. I couldn't measure a difference with a CH340
receiving continuously at 921600 baud, but blocking first closes it,
so v3 will do the three passes.

> I would very much welcome if you could centralize this
> in usbcore so that we can share the code.

Sure. As usb-serial and cdc-acm both keep their read urbs in an array,
I'm thinking of two helpers in urb.c:

  void usb_kill_urbs(struct urb **urbs, unsigned int count);
  void usb_poison_urbs(struct urb **urbs, unsigned int count);

Both would do the three passes. usb_kill_urbs() unblocks the urbs at
the end, while usb_poison_urbs() leaves them blocked until
usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
first patch and use them in usb-serial on close, suspend and
disconnect. Would you like cdc-acm converted in the same series, or as
a follow-up?

[1] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u

Mateusz
