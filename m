Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081842;
	b=hUwVBhDj94XKfLAXvjdoVOnlCnqqf15KigRg0aFKDPV0KKqBM3UdvfWH3NHRdlnSfxIx
	 d1JuHP5I7oyX+IPaOSuKoGdizY0WLcX7ivhhZqixd4CSI940x9Nw54lgePcULbW21GKHT
	 ngyYWh9Rcr/KDxTq3K3T1cUmZwtBk+z07e4DefViJLVUYSJdC/79UHSywEiXW0A+Oxcbh
	 7ruSwut7exMlRGaPenadF0dA2i3bQ+6c81igsdtdg/l4b9Xe/fpsrmcpsoA/vbf0As5EO
	 Ppz5UH+qzg/KvPXSMOQ+ZrqUB8xcJG0v5si8DGDYALX1hzfejIsphYGA0XxYgV5XZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
	b=GOhp3zwv66z0+LgTYvUirSGidSSBostzgVXh0Yax+yWFW53lMcVGGc+QayduraHgQhDM
	 2QvAtlIkx/BEXnCxw4NVcKeaUujeNcz/79kRlEOIgBAVlvkbBxus8Lh7a1eFc1O+J4Kcb
	 dV0y/9KY/LDAnn5yqxDMzaOvfiKtifo9sW5uSma+Xyc/ODTmn1ae0iVxE0RYEYm6epWE6
	 8F/FjuSdA67mXySDG9R21G/bJnZ10QtAgpJOHvYxA7fuj8r/ewW502fHeXEbZ0Wf/bBLi
	 xliTdIbVXz45MCtppxraAm5BN+9GATr7oGswHuq03Y1XBkF/fH4a6nQoAN5M0fCA7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CEC606A336
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CEC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so939932b3a.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081841; x=1797686641; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=NLbFIqWIjQ8xaXZ5FtbP3hwnW2rbMGdhQgeiV1Im/Jz5VYyXYWWTl+HwFHVrcwZP1H
         vPqRMjxmm+rAfXmLAfK9igVtPHJkvMN8vQ7giKoXIgv23Q2kJFlg+28WQDtb4H+FEH+V
         lB8ty1UTYmxy23y4tEH5QINQrzeEzz1omSdCrOfVciayXN0O2t6ix7zyIf5jklGM7ogr
         StNh5fr6mqlZ4+wa3CaqZoxjF3LRUNx9DI4MHE5g+K2W/3jUm3hc2SqcKitgsHmQ2Pv+
         cLLQf/GqRysI1ZdAQhKAtQ59fGUg0WgDfbeLtV0l477LNiehy5WFpVdiO4k8waNhpJ7Z
         w94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081841; x=1797686641;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=B0zplhS7tRkWd29HKzXhfIlRcYldY3uaROg4Yd74pQn6PLOSVJoc5J8DBp40l8OvV6
         nq1paaUY72wW9rQOHWAS+HKmTosjWlWDvjvaHQ2eNPZKirUp8DnI2reIfDYgwd9S+g1Y
         Zp3c6OlDLHl8TtqlfkRdxQ2VMMuzccLyPfrp5zg1jbLWjqRrbgF1E3XmWqWS0bdcVWRZ
         zZUGY6SjiUMGs0XNi4NJYqleB/n0RvQpnvHOcsFTj0xYcpM0agxNgt2H/fl20xLeS+8r
         5FXLjgap9UvGkYnipl981qA+cd9mvpgGNCZnKA1oYkfyfZ8TLrGjkRQwHEJjopa1y6YT
         AtOw==
X-Forwarded-Encrypted: i=1; AL+hErHK9G3l8lSE0On2YyksXLvtIf/0ZizeliYevdZPE5TiGa7jjjCG9a8dOlNew+AVfitYwguxyU+A9tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGE2dsFFcSczvyH8om676/TTP+YFVFJDO+em1LoFSzrye4LIHi
	SbSzN+c1cEdDHyaDazbnyN9lzZUTQP4HYAAORJMhV2Q9fEEyClYxmoV0
X-Gm-Gg: AZFdTZe+DdzIettWi8f3EzTe2LXiI1sdu71Z6pz5iAbUsVMlxaJyj4c2KFoM/mjICA0
	yLZoUcQSerfZRF/o4Qi38+4+B7BERj5l3bfeDBSqsmaF/NV9cnhTK48de5cdZkwXGGS422KEiua
	h6keXiS5LCAgb4/MeOax1sQOEWZZee1T+6UmBxO0RKmwwCpBEw0HKYw9TIdDdfwZWSQLgh2JrBb
	YeTay8vXgcGHc9JeSuBM6acm9I8yu9yoRiFEaHR2OZF2XiRfUqVf9FenxjYfU1IxRoCMK4fRGbC
	dTL8ZunOW/rnvF87uyTUZuWwBkCi9AfctYDnX91UjmnBxuzyvVK2kjAhOQZ5cBuX0EfhceMLJ3t
	f0e/IJVt4DhRb+G0BmzHdNhJDvXfB0L24ShaXHlQU5Y0Td4Y7vdCbS88yhdQhsA66IeTf/ihYf4
	Qdgk+nPGtmQ9SZeTi9dCakte8ZSVAT08ALztGLSHAlmsWMGREuhqfrgT0N2tCOhhBtIm0fba5Wj
	diHFa9cchCpQLkLbk6sw5pJXIPCgZqQ8A7Yrz8aOiMzKYH/VvueQ+c4xHEj658lOp+CqBznOemS
	jCkwm6FpGM8+BloXV6BgVTWnvFoZsQUEBGQoFjxOP5b94J8fZMtVaPQvYDPGQSa5wTj1gs7TS7n
	gKt4B/fM7Osyr7W6KXC2mHD4IvG4R/7bSrSKcAQPv01/hY6YYdmcGUaF4
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr698302b3a.58.1797081841298;
        Sat, 12 Dec 2026 05:24:01 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:24:00 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB
 events per connector
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-4-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-4-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174101.96393.7071592579081158475.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:23 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 22ffc13c49df..6a9d50c1c11f 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -329,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> [ ... skip 69 lines ... ]
> - * USB event is necessary for enabling altmode, the event should follow
> - * UCSI event, if not after timeout(this notify may be disabled somehow),
> - * then force to enable altmode.
> - */
> -static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
> +static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec, unsigned int num)

You removed the note. Please add another short note for why we need
a fallback.

> [ ... skip 10 lines ... ]
> -		gaokun_ucsi_usb_notify_ind(uec, idx);
> -	}
> +	guard(mutex)(&uec->usb_lock);
> +	port = &uec->ports[num - 1];
> +	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
> +	port->usb_fallback_pending = true;

If the port is already in queue, should we refresh/stack the ddl for
the same port? We need one usb event only, then the fallback is
retired.

A little explaination:
We need to enable PAN notifications, as in
pmic_glink_altmode_enable_worker(). A single USB event confirms they
are enabled, so the fallback is no longer needed. The default pin
assignment works for ordinary USB devices, but notifications tell us
when to configure the mux (the QMP combo PHY). The EC appears to
enable notifications at boot, but the DSDT exposes no enable sequence.

-- 
Best wishes,
Pengyu

