Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903165;
	b=Pqyobxu/sVmatvOSOlwI3tzcWPMkTAJQtxI/8zxeKOyDMiPo2lZbQjEu5rPMjK1PHS3x
	 zY169kQVxH9hup/p/Q3vy4iBcRyStMm5ecsj9N6UQrxGG8DdVY2yaIxvAxDa7mCrm8ByW
	 HH5pPIp+defqpBpQEOdcUw7pbCJhgmq+1eC1DbKAH/ZxkOFJTXVAJJSxCviuW1iZb5GqW
	 P7DlNXChgSkOYBtQFIim8Q8HtRtyc2TlLfUdJ/ndvP1vvQrQrv0FVhrBsf4Oxv8TETdvz
	 Tprb3ww2k6W+mFhuaphCS7yHmhiiVsaAFJWC/5EEbsBNjgOrHjV5NnkxQvRvyV0WTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
	b=co2gdeDFfgJSHgHbPG8lBt5t1Gnwn53HvEgLr9dPWEnvUIEUtYllaUgZdg0IEi1i+zi9
	 AQxVLEA5yBvrqkg5ZoKHLmeB+iRLDgIS/LtlEhmad0nWsnQpBIv6KImUsvf00/s5AoOJu
	 8wt8urwY5e25Aq8QDJ+2PoscTOXqpOHN2X7luN59Jo4NTDhk1aqopLUvJaYaIxxi+AQ1F
	 xxROypDG351AxlMS/IvYNE69esmhkPjxcGqORu3cHUmoyMM6b4DSS0mahzW/aC9vde28W
	 EbhpHVh+y8Zy4gREHOCPUAP+I8DE7K1Gba6A8o3kFWiWAgodIRQxxGOuQL0gcsB9OAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07B0606A32F
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 11:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OIJtzKMZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so464232f8f.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796903163; x=1797507963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=OIJtzKMZdmau7L8bhk0hppOuv1zOp/5fZP4EvggmY67MF6DqStf0rECSp9m9RnAYlx
         7hlmpHZ+wwrPTdTqTW/BTNam6A2n8bT4GUKeQl7yPqPmFfHLx+cDT/e8qsGuz7Rt9hwV
         bUKxxfLWLUGd0pXKZXYRRtKBsir/MmNlfoTOQ5hCA5dkzL6bVYc6b0kSABSJza1TlQ+1
         bTAg9Jxt9uctOJfGhrhuESBhvON5dhLhB6lRsqlrc0IknxPV1g/+BUHf/whO2vhmGHGB
         6chp7MgXGqOqbuvutR1d+hyD8AhPVVyGngNodq/UYPTuOnhn8BHNgsAwFJcRJQym3CQa
         ZIzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903163; x=1797507963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZdZguz4EHoY28kb9fN6JW4Kt1Jzw6NCIKP3QOCS0WY=;
        b=JVtk+9ExiT9Oklqgt9sYIAM5ofW8JJlD7qUnbLCJFanvJJVqOfPJHT0Rkm+LFAf7sd
         FVNaGy92Cgg00qOnOpHS+yBDEe/HVyMwLxZcBih6H+LTEvYllYY4AhyiKxJNVu7bsZ5Q
         9GHaeDNdOkckQNCndPNp1qVnf0ptioeEzLZQak71ZpIvbG+oJyo7EGvP2BZkSeZs9pJm
         15TRZuUOODSmzm/izLMYqeKAj5jnpK9Lcj9HVLhCigjPLx5NBSt6N8X73x8moRKs794X
         5BEEwGoIgVgOj45hpGUBLba17OH7DB0sZoZHVDjyhzWA4Mpf9ozF3i2QGVYuC1Ya/hmP
         MoQQ==
X-Gm-Message-State: AB4q+uFLQsp4B0HYXU8NDgNIf2BxrCdypDoOobtNU74qF2fHpzxtFx90
	8MzTzg5zsZ1V0mt8MbSES8WqPju3R0stF/5Sz3FKY2JsvDiKavA9h5G/7nkQHNhei68=
X-Gm-Gg: AZFdTZcAiEYP8nFbqmqpjkkMXNW2MDKUJYHtE1uSks9obWuhYKM3AhW80l+aL972xmv
	rrtqlqkBuRWPJGPuQ1h3y0YLFgEbHAWxXVFcfrZyBIYz/ovpCucH7s8dclWOZ4O7iu244SmqbJR
	2VoGCVCvBxqz5YzWuA8KJlMpCm6+w2TCG3RdljM+ofyfUryVX0UKYXvIlvWFEjLXZ2IdzTZRgRi
	1IoJgo1g6M17BNq89K4P+nNZgdw8sYGNW4yIsPajwxYpnsTHE8AX0QWJtHeegiHscwK+Eaq4VwL
	6v4mpFAoy18FXJRQwTuImFGL1JHm0sPR/SM3XIjKen5JStAAnuUVHxdCoMkNZPt8696WIyT54w5
	HGFGuvszbShZgMfxwiJYlKXYaUyRKZfzr+cCeR0gx8o8wULeOQfw5vai+KSRozAxiKFN4B2DXvA
	78Ne20Ll0uO0mdDLzsuHeQ6ZnXmtjvFf5PZ8ZuS1XS1ameVwpeHOz9PlXv2rKjwrb8zHDUMJr4L
	H1OyEwQLJaXZV82ugiTvnCTnN1z1Nuy3UfpsLta6Kxu+hlj+ud8AB+7edWMDO38SnPfMuMUsn5B
	tlO3bDJydDaR2WMjJW8p87Cs5nTnOlaEfxI+EKSu4pVslDK42l7KoEScUrvbEgKpy715LA==
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4e047fecdb6mr10396515f8f.21.1796903163146;
        Thu, 10 Dec 2026 03:46:03 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12663204f8f.59.2026.12.10.03.46.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:46:02 -0800 (PST)
Message-ID: <38f411a8-ec1c-498b-95fe-4c257308c009@suse.com>
Date: Thu, 10 Dec 2026 12:46:01 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261209220405.68881-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 23:04, Chinmay Singhania wrote:

Hi,

thank you for looking at this.
  
> Move tty_port_tty_wakeup() onto a dedicated struct work_struct
> (acm->wakeup_work), matching usb_serial_port_work() in usb-serial.
> Keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork, and
> cancel acm->wakeup_work alongside acm->dwork in acm_disconnect() and
> acm_suspend().  Because schedule_work() already re-queues running work
> atomically, the EVENT_TTY_WAKEUP flag is no longer needed.

There is an issue with that. Let me comment inline.

> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
> ---
>   drivers/usb/class/cdc-acm.c | 16 +++++++++++-----
>   drivers/usb/class/cdc-acm.h | 10 +++++-----
>   2 files changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..94c2106 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -608,8 +608,14 @@ static void acm_write_bulk(struct urb *urb)
>   	spin_lock_irqsave(&acm->write_lock, flags);
>   	acm_write_done(acm, wb);
>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);

This is the only record that tty_port_tty_wakeup()
needs to be called.

[..]

> @@ -1650,6 +1654,7 @@ static void acm_disconnect(struct usb_interface *intf)
>   	tty_port_tty_vhangup(&acm->port);
>   
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);
>   
>   	tty_unregister_device(acm_tty_driver, acm->minor);
>   
> @@ -1692,6 +1697,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	acm_poison_urbs(acm);
>   	cancel_delayed_work_sync(&acm->dwork);
> +	cancel_work_sync(&acm->wakeup_work);

Here you cancel the work before it may have been executed,
while the device is in operation.

You cannot reschedule it in resume() because you don't know
whether it needs to be rescheduled. Thus an event can be lost.
I see two ways of fixing it.

1) the conservative approach: keep the flag and check it
for a reschedule in resume()

2) let the work run on a suspended device

What do you think? As is I am afraid the patch is not usable.
We need to close this race condition.

	Regards
		Oliver

