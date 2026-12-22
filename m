Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929294;
	b=q6fMea8y8X9uEGzQDxBiY1b3U4P6WZTU8AkxMOcat49k4fmvKHzT7t37mblhNebjNRaV
	 shvopLLPUpha+qKW/O15rylPGoj2MVryzNcGCPj0G7hgO/vt0KwNh9QuPEs53ISKZ1zt6
	 OCwkryFpmcfHcEdiGokATlpOwNd0+lqDdIrRiBebRvrYLQSae8daKmBS5JXxxOQLngILO
	 8N1VWZecgJNsYzk+ku3y2hGv9YFJ1cUFP43LY0Lz3BukLd9U8tqt5YJKfYrlHeH3ICzW4
	 HnTQhDBF1+X1zr7DJkrsEj4FjhDfjPX4ejFKprj5w1+JBYgFxsqgWeUtvMDuJG1vhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
	b=wIlqLbn0XioTXXKq6ENdoDwIHOYPoaDHzpC9mJh9UY7BykbyE/d1mqZtH2zXUJRHVne4
	 VRrhuVBuvx4B4a62SmxiwykKe0Qu8Mi7iU/aoJMEGW0V//xmbxVcERRyilSyai4lLN21g
	 o++zBEZcLdVnxsvGVQf5EJaky5ZmmWc9AQJQLOvx/ER7DAjUoj82d5MMudg9NtiWB4sPt
	 ZCGzDdIQANh5bXT56QkYKxW9rpJBuImMXKI7QEKX2Z5xD7ARXANgfWPtlxGc2XhBfdetw
	 760kOCKh9Oa5HXQ4nNyeNmHrgfIKl/S2USfq2/rJWfrLTFBGVc/lwlHveFNQZwSf56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5990606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5990606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so482518a12.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929293; x=1798534093; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=wvRaZ2m8CeRTeXF3zs5YW5OoQQLrnwqDlzNGmOtjKT12y77NdvKyATbqvUmQ3F4tem
         IqbMfiFjwGAKIURq7pzQXt8ahYWM/SpYTz3Cdbln6YJeVOtlCYxcAAvAlAErszfV0773
         dXyN+peKf5UmOVQ6GlECxuPhZ46FhvKkh4D0Gq5TTtGI44SacqTuKueUCrY9ldeCSMPo
         J6yc9kOHnpuUARkkqaqVEy1+cyJ2W+NkPZTXHFBVXs6zipCVN8W0FEM3yBAFhfbRm+SM
         xRJbZ6WcIA9Avxefw9iwwen+JEDBfLj51qZasvxqyV6wAXIVIuJkcBlsoSeTHYERvCuY
         JLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929293; x=1798534093;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=omYMMQ6Lb4VkrGN9+SRZE6wFGlww3lF3F2vbD8wc7MhUww5muz+Ke0T4yV8gMG6rbc
         mA06JeJemevOt+d0DFyXkIy6Ai5kigCY/Sebzm0ZQMcbUSuhWpMvgpM0O+PNQ8joceoO
         pBUQZWKGuMvnQ0ifmubdqcYmdCFtF5Eu7r/WtiS2UES6lzbq/JKxZE1xSCBBQCUH6lZ2
         yl/9KgVuya62XhdH8a6qvjbuMibioRVVqo+FAZa3Ha8+GKCjyuFOg5Jk1w0ejS39Yex2
         9U6OC3zwzHqc5QcqCmEBbirj/3Qk0ODpxN+JZPYI88qS1LhGH1ERTrJk+KYXfvB8/5Rs
         MlIg==
X-Forwarded-Encrypted: i=1; AL+hErHHxz90jVPIf6U4k5YPeN2XlmAHPQDy0oPUlUw7gzIk1tCojLs3nvehAmDjCcWiKW5UklSDzKejDFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9TtPuofCXQviLDeaUuS5HHTPCIc3f9b+8h8MQ+pSwaFWJ57Cb
	myc2Y+KWv162nXFdzEkFdk4oj3hchxWJ6e55wwqy8gknsbN/jBwi97GC
X-Gm-Gg: AZFdTZfgiRdcq9tp8M3z2vkpmNN+zDGLwIe7Ui5VGy855/W5VEGpcp3lg7GjCsc89cD
	DwR2A6tK9b+Hix9lyzfKEjiyLqG2XtVkBSu/Wvv7xeurWobIYXnj1rfrfzf6H1ZK1/j4ejcIfTC
	zMGWZ/1JfXAv0j8grUcYB9HLLTZxbyGu/MvdWC61ekRa5taIfyLc0LXM6502XHOTreScCUGSYZy
	AAaoERi8M5GcnHMYx370Amd6/T+MsWvKCmMQsgnssmbxdFENb/ehXFRCiodeQCTCuXL+6IXePdp
	dPde7O6TDUtUsrlAR/r5L1ZErei2F5/RcXwtvIHSk1iLm81FMLlJTG+7dzrwZnSn2AtWDf7mW4B
	0zxij+3oVJRLozgv46kUmZ51YN0i9sBizQusVXOEdTwxkQVuD7eNy0CNpjQnU7+XVsHTxOgJ0lz
	StVX4T20rmZXw/H0COTkjy+SDD+VhFnigNIAKfkpoXRQG8L4UEtjxVeRlIvxjGFdF8qZN0W6Tlr
	i/TEJNhbg8TXrZ7WI6iK9iRqvDZTCm8SdUpBPI9Fqnuqn2rQx16xwjdZrUxFvgP6HfRkD3pTUL6
	90nT9LUKOu/KguEAEV+9XhY6zrEOnFz+SFVNuSGGh4CYv0eWz7vnjO7OQjrYQp5JOWJf4hIbFNl
	2SXFaUTv51MT9b0aDPHsNrgEI4lwKVSiG7siU/2Jtimuk
X-Received: by 2002:a05:6a20:7f92:b0:423:eb8c:fd37 with SMTP id adf61e73a8af0-430e04d5b36mr1388592637.59.1797929292806;
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm7915804a12.11.2026.12.22.00.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-283691@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <sashiko-outbox-283691@kernel.org>
Date: Tue, 22 Dec 2026 16:48:07 +0800
Message-ID: <179792928728.1993600.7698799992105152156@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, Dec 22, 2026 at 03:22:37AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this trigger a BUG_ON() in dql_completed() when a FLAG_AVOID_UNLINK_URBS
> device (such as aqc111) is brought down and later disconnected?
>
> When a FLAG_AVOID_UNLINK_URBS interface is closed without unplugging,
> usbnet_stop() skips usbnet_terminate_urbs() and cancels dev->bh_work,
> leaving in-flight TX URBs on dev->txq or completed tx_done skbs on dev->done
> while unconditionally calling netdev_reset_queue() to zero BQL counters.
>
> On a later disconnect of that down interface, usbnet_terminate_urbs()
> unlinks any remaining TX URBs onto dev->done and kicks dev->bh_work.
> usbnet_bh() then passes the accumulated tx_done byte count to
> netdev_completed_queue() -> dql_completed(), hitting
> BUG_ON(count > num_queued - dql->num_completed) and panicking the kernel.

Yes, this is a real bug.  I reproduced the exact
BUG_ON(count > num_queued - dql->num_completed) panic in dql_completed()
on v2 in QEMU over dummy_hcd with CONFIG_BQL=y (holding bulk-OUT so real
TX URBs remain on dev->txq across usbnet_stop(), followed by a down-state
disconnect).

Follow-up inspection also showed the matching unconditional
netdev_reset_queue() call in usbnet_open() hits the same dql_completed()
BUG_ON() on an ifdown -> ifup reopen while FLAG_AVOID_UNLINK_URBS TX URBs
remain in flight.

I am respinning as a bisectable 3-patch v3 series (also incorporating the
Low feedback from the delayed v1 review):
1. Avoid resetting the BQL queue in usbnet_stop() (when URBs were not
   terminated) and usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers.
2. Preserve EVENT_UNPLUG across usbnet_stop() and gate open/xmit/status/
   throttle paths when going away.
3. Terminate URBs and drain work/timers before ->unbind() on disconnect,
   and update the FLAG_AVOID_UNLINK_URBS comment in usbnet.h.

(Adding netdev and the original v2 recipients so patchwork tracks the
respin.)

Best regards,
Yaohan Li

pw-bot: cr
