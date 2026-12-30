Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625375;
	b=mPl//BjC+wHe2sLQmAIAnZxQ7Txj60uz3WU7bK7bc0Y6mG3dQkXldh0R6FAcV0R4wM/j
	 WuSlyTJWWERdG4UNy2XZAFIStSffhKzOLivrPiMO6VwS7Qu17zn7XWSVmxma+D5Vaw95z
	 4aLO4l0XA4+hGdw7WKzOlmtuHRwkWYlghyVrFdJb+3MNz2EeU1unIhochXC9vS+lnf4VH
	 xbRIMF2alyJjG4CnfWLt+tDClQeW13/ahifc+CBMhXfbDv3/fAsYTapFFWpsWxFX4ZKJN
	 aO5/waH0IsQA8psY+2FiflGMFpux2dwxX/0ZvvkCHmlsAlMxMHJobB5ZVLJUPwZbzvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
	b=dBnSwnKi5/Hc96tHFYKu8PGZgml0eyPPLz57LKl2r6vKztSeZXPj9SgisTp/OH+mcfOp
	 5g8qYeBOCazFgfRUMHCe9WLF7A1uyQbrAnrf1jUsQnePJDsMdN4ZAPllD6s5uf5meiGmA
	 PqNjZp3xIcmZmhdlBOJ4fBN3Iy/pAYEWe6gX8f8Atx9VKrOXfnikznHKfzjAHz0F74wJs
	 5xa6Y8h2NjuD2/aoJSVO/f098g1t5WK3EdIIrgsnvLd8/KBj8jpBPH72tz16oJ4q8CWQ1
	 KPuPTD4/HhghSX/L4/jkCcJ6jdACbHB4rgLEdWzgaBw7u3y0MRiEL8l6BXKT/MRM+BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vm4z2j5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94D4606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vm4z2j5b
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso5637535e9.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:09:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625373; cv=none;
        d=google.com; s=arc-20260327;
        b=FGRdaJBULbcDfwozioj4xIcqfmRGNBj6yHSFgtUP52woiQFnto6AWFImbOfr8+JQ8E
         FZdN3b68A8nt5veXIxle1eKuPzM2QAvIk/tJV2XT4p8D+fpmOGiIgRPRfv6r29RE256D
         YsohOjd1TOViPYIKR4Q49T+LLoO2wsXQUKjnQkPwI41u5yWJeJjXyOgadJz7Bmh1Le65
         XkQrMCdG1Yp42LUNUfT1zdTaCNjoD0ky7iCMV9uqsMjNY9pj0SfeSk9CGSLTEJ7SIQ0X
         37HflXe03eQyDBVfVTRYkVrvL45gtu1sXAqFX1MXJwZwt39jjUTsP9O4jTjONrIipPnJ
         QWqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        fh=Y9RH68g3sMa2iSiWTFHHD91v7MbfLiaXQbdDSerao88=;
        b=JnHiaik9MLOFG8BEwJxJMXom0Cr3sJFyMtiO/WRtrDzxj3yWjUqZJtYiuxeHeH8709
         JENKfqz2RIVc5KAJ+QefKL0P1m+K9w8lBL36OVRRpRtZkHPFW6u8pDOzGelXDuB2xXAP
         iB3VMpaAoyYBxYnr1dvcfOQWZEqBhMVIhocxg6Fdse6kcoLzYZ6b9kfxoLrn80BvFIvA
         O2LXrfqwluO11ENWplUGWePONN5j8MEtW8+HBq9TiuDreRwIgf4Rg7eIj9sc6hC7W9xs
         u4iwPJwNN6SPzCyIrAOoyTOIZK0xgaP5LYuJrpfEa7d7/bTKt9vRjqKEAFO0SV1neRxC
         gwww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625373; x=1799230173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        b=Vm4z2j5bv9TjI6yVrvvAKH2gODN0M0FTUBlcUjCwAzOCwZiN7Qj8/XnYC2aAdlu3IC
         Q+Y9Ts7qCCbzFgvVOxh2mpYSmWxXIXU+6KaM/xvhcpFsNlg4l+/NQvMWa7gk6Ryn0I4D
         0HQszMlxskag5/FrVkpesvSKKQcu/yB/Ux9Gi8VZ+Joee+x5qlCtGsiZK3Jgm1Uluy5D
         rQMTnySbAo900jrtLift3J5XUKF3OgxiRQmcGkwUIjwxk611u7ji16OfIsvrt9nGLdXh
         HSKcvKu1W3sFoN4QZ4Bkp+YVZ0raK2ksyTg44KIPzMYlaAIpEZCR5uJwAYpTLxwju9O0
         LqhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625373; x=1799230173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BgplshZZNor76gEZ/nyLMeBmMXJ1zbLTFw8Cb5iCOOc=;
        b=EYcWBhMo9H1Yd8y3Qov/Tb4VOpLMNQJXMu2rqR9fDFmICJ+MiUVhD9CV+pbSRhAftw
         SetzCw31hIWGbGxeJ9++XZu08vDSM4OLV0xWI/kEPeZqJj0f0NzPVDlFYzVwW20mgrTn
         FOceK3kfo5JIq3hQ/jkpv3OMDkcgyvANqleC8GL0OAdpnrNVzrQQ+u4FGvuaUmQUrzZL
         CSQunm90qEUXoVz0L5QPeWgy86yhIwQ7AyUnW6B0pNBqwE36IKgBgc7PEEhheZAak4/d
         TjBDHFDjAHw4UPrOsI/kN5ZJfif4GmAJjoI+jBkLI5C1cYbJkjGBEhfNXpOvpP5M+DIJ
         maFw==
X-Forwarded-Encrypted: i=1; AL+hErFlmn1L3sWZDdvkA9KM0rQEM9PT20bueVAuk77gS5zOpdOj8o+oKIldW7uPZJ20fQJgyDcuD5n/Yyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+NXYVLcIynFaPLSji/mmhGadnC8LUGOcRPswRGA4ckhRLK/m
	g346xiIOJydH82fby0qrj9zVjT3i5xjRCg24OsipMlH8XB+bNMZ54Bj5E0pHRBcAEgjhC9piLjS
	rZ9Khsfg8BMnyYpt0SSOfNsQOvBDQi/s=
X-Gm-Gg: AZFdTZfnXKUc7f0orIs1h3k2xA6v7UW31MiyhruoFr+ADzhVUjRcSZjqTokoHIuKupT
	9qvBSACx/Tg6hd1TQ+qaSyWWhPXBEmKPwDJhyJThUJGLY1/oovSifGQbvB6DBm58mtisl4Z+5lM
	CJV705FctnXl7101FNayNhCKWbyIZhv44n+0gWDGZdwQohCxI8tzQKmA+HYfezQ/NjevmRPXQ/J
	5slSZRjruyhKt4l5TTwa5hiEq72LNNU9Cn+5me3uPR71/ihkBmsQp8/aLsk1Y6SnhNlRB8GiezX
	V7T025r5sJmCeH2/233iNM04RTlR4A7Y/WgYegvWDAZ+vOVrSIcjAGufMUTZfvOvDKR7oAAVcMY
	W6Q4rpWa9Px2xX4m6nACwW2E435Z/5iMAnOnzktfUGNhInfxZ4EHhJz15bZ3B
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id
 5b1f17b1804b1-4bdcf88f4ccmr403454025e9.1.1798625373245; Wed, 30 Dec 2026
 02:09:33 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230083558.85512-1-ziyuzhang201@gmail.com> <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
In-Reply-To: <1735e5bc-3536-44f9-b894-2bb3e3cecbfb@suse.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Wed, 30 Dec 2026 18:09:21 +0800
X-Gm-Features: Aa3M54qPlCxcOss1ymJrynJPLm1Agl2rwGUQoMzDN05Ui97YRR8fJqdz1srG_Os
Message-ID: <CACPoYJwSDJ-aWnwbwAXukexT3Rgx7FcJk9_uFB+-OHf78Hd7jQ@mail.gmail.com>
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking reads
To: Oliver Neukum <oneukum@suse.com>
Cc: Juergen Stuber <starblue@users.sourceforge.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, legousb-devel@lists.sourceforge.net, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 17:27, Oliver Neukum <oneukum@suse.com> wrote:
>
>
>
> On 30.12.26 09:35, Ziyu Zhang wrote:
>
> > @@ -461,12 +461,12 @@ static __poll_t tower_poll(struct file *file, poll_table *wait)
> >
> >       dev = file->private_data;
> >
> > -     if (dev->disconnected)
> > -             return EPOLLERR | EPOLLHUP;
> > -
> >       poll_wait(file, &dev->read_wait, wait);
> >       poll_wait(file, &dev->write_wait, wait);
> >
> > +     if (READ_ONCE(dev->disconnected))
> > +             return EPOLLERR | EPOLLHUP;
> > +
>
> Hi,
>
> thank you for the patch, but why are shifting this check?
> Once a device is disconnected waiting for anything makes
> no sense.
> It seems to me that chacking and bailing before you do
> anything else is the sensible order.
>
>         Regards
>                 Oliver
>

Hi Oliver,

I moved the check to avoid a missed wakeup. If disconnect happens
between the check and poll_wait(), tower_disconnect() can wake the
wait queues before this poller is registered, leaving a caller
polling for POLLIN asleep without seeing the disconnect.

Since poll_wait() registers the wait queues rather than waiting
for an event itself, returning EPOLLERR | EPOLLHUP right afterwards
still avoids waiting for an event.

If you prefer, we can keep the early check and check again after
poll_wait().

Thanks,
Ziyu
