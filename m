Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261695;
	b=Z+AZXu9y4m1F0i8dBZg1i90APFyhk+6chFuSIbLWSAyrD6ZCZ0gp1MrKcXujgHBW8Wnn
	 /DLFBjwDs/X2v+yed1QxTZISKmW1lnQEK6zdMuGhtU/u0+zW8zrR8AEB5OPDC7cYx9xbY
	 WrsJdUqcmBIlmHH39Rae67SdejPeIzJkVQ/fykAeQtSqPafYoH42tWbqcfpGyD6YSE0nZ
	 wy15+yqGUO50tFwmSIWGVbHfNJEXjpFlJv+qx508Bl10pUgIlGulePbe3WtZecd3ou10p
	 BTOrrp5GR7Y+Gj9gPQmZU7moNHpmi5gRm8LS7KFSf71MXl00R8PKFjdlXC+TP/dI3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=975ey72aqGcHz/vIO54yybZ7q40tGUOuc+zSqA6BR30=;
	b=E/miAjHW5GgC7t9g0rlC1c454NE/DjWqvexNerK2YQLY9lqbCtKRnohHcJ7EGFSp6Ei4
	 f9L0LSfwTIZ3wlyMegp2e5cSKZbBBc1FhOe5bWG/kW1AwMZtxYtN3TpAqMNpnTxdQ1RP3
	 evDSHGIuXcZA0hBnTGqmGXCQmwoaRFubBOyIBrMPEIX4EeJ0IS2gGVPiWocEsCC05gU92
	 Kxz+udM/COK+5ZkGzTGxDL9yUDhmhZXJDByGz+u3qaJmIVmf7Mfv6MyA55OYlnGX3H5B7
	 gm2m5UU4MX/QiMfGU8Bmao9NE8EF2qthXRkTppP0UAxSkWo8w/tFjcKbcwpfbEEjI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=buFPNi4k;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE80D606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE80D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=buFPNi4k
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so209425a12.0
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797261693; x=1797866493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=975ey72aqGcHz/vIO54yybZ7q40tGUOuc+zSqA6BR30=;
        b=buFPNi4kuvzpvuvQFJAiR6lnIKIz0EHaRLrydaMRRfjQWadDCbTs/dl8uCBdAx330z
         bWoqPTBcwEETMLWwHbBLpHOUYSPc3hLl/nNG6cu/Y5ex+taOiGuMbRTw45DITPCxk+GZ
         hwXgDS8n31C0PJZSzr0zjIhyhrLro0jP+0N6+/MFTCchKck7NcvXH1X2RD/VicURroDG
         MQx5+hV6c9VHggVaTgtwze0KhKT4zXPPspV4aHxElhhiVAeAVFhBndw9rwhh4Jsxht4K
         GYhk/g+yVTzQ/2ix3akbJSQt20KvE6JOEsEOQq025q2EqTTndXlwf55ZuOM0MjRDO63q
         APOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261693; x=1797866493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=975ey72aqGcHz/vIO54yybZ7q40tGUOuc+zSqA6BR30=;
        b=sJBRrY0fY9Qmzbu+bWDPPQYeuanbghVUnxJqHuu6WyCZIhbzJuwDLtOr3B/LO9THS/
         P8LvwlWCFqIbetAp2RHoPb35hNeRXnt0XE/bsT6L0bVXMU/hA9C72OeoxzSOx1RKT6gZ
         vSDy4RRCJWsmyyFSi27qHVae3jW9BDiAcglLGfibQFLXse+h1j3spszabIKpIdSpq2x+
         HeSvIbHGr5QclOXYNzL9+awI63a8hjX8VbOC+NICYNBbxoAJjkAQWxKieL+/5hJz0hGX
         TsECB11In6yV5IFQFa9m8eDyXSSXi2vHzblar98BbnrQ3iLhsN/IguxlV75cqtwStGRp
         /maw==
X-Gm-Message-State: AB4q+uEip8X/DxiXK7FtaSxebv4psU46Za4mALe50snLzswWHcJTaHs1
	e13/2wwtfab2Y2Gr+x6mV09me3giTFJkm9xehrjsCVReKt/IqlX3Ifcpm1tvKJpYhVQ=
X-Gm-Gg: AZFdTZdP7bT7CAI3Ju7q4s5txyfor2fDUzHmcChNII8RaQ/x6vVB+Kb+G9DCOhhREHb
	Qd5V4NUYv2UC0/oK93JXzs7VTpE156DwFbuiqm4zJYwaZjcHQwQ/Au/mQYjzqjezyQQ+p3rRki5
	qzUC9yS7b8GIAQU7mWP3p6oFVzgU6AbewhTrgXvOB9+mISMIdDWerYbNZiSGEHkW2q9v39ymjIo
	A1c1iF1OZm0mjBBmL5t5OM+qFh073IirVD1XTUcRpudPzyAv0/fiRFKPIrETyFu7a+Ql9jL/23R
	pc+fZaRtlMF16Ark8qpF9LpNS7HtNUzO1jeadThfj/8VO+KNahyx7fsbWHJNARyF3UPspQ6XY8d
	edS+Sfn9UR31bY4iRtIRiqgB9RNbGkjTN7DNB2u5R4nn+uahpAKXTeSDwTgXKXbwHfbSKsoruTu
	MbCBLRdC6kILRpD64b9qB2r7KQF3nJlnAqqGic3eiBp4tCnhtugiSEC/n+4yVKK0Oa0Xe9/fOJU
	rbYWaMTv0pc1ccxjXpsu2KMyzBk6praTqfbOk3UNlYwNv+IVG7doreIiJHlZrjhZUEcTGoabyfF
	B1wJa3UT1OsIikC23nfJiNJcsXQ8n9y4XTyaWG5LKTZJgxzMKAS8CepeG6oQ2jG/SPf10RvG
X-Received: by 2002:a17:906:794c:b0:c3f:d912:ff8e with SMTP id a640c23a62f3a-c55edd67c61mr486769066b.16.1797261693240;
        Mon, 14 Dec 2026 07:21:33 -0800 (PST)
Received: from ?IPV6:2001:a61:13d4:e501:6750:69cb:18bf:c623? ([2001:a61:13d4:e501:6750:69cb:18bf:c623])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2615adsm11143192f8f.47.2026.12.14.07.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:21:31 -0800 (PST)
Message-ID: <f5745f1d-c364-4f29-9299-005ed88a1707@suse.com>
Date: Mon, 14 Dec 2026 16:21:30 +0100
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
Subject: Re: [PATCH v2] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>
Cc: linux-usb@vger.kernel.org, Alan Stern <stern@rowland.harvard.edu>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <20261210154209.78149-1-chinmay.singhania@gmail.com>
 <sashiko-outbox-261521@kernel.org>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <sashiko-outbox-261521@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 16:54, sashiko-bot@kernel.org wrote:

> When acm_suspend() returns -EBUSY, usb_runtime_suspend() updates last_busy
> and relies on rpm_suspend() to retry.  With autosuspend_delay_ms at 0,
> pm_runtime_autosuspend_expiration() returns 0 because expires is not after
> ktime_get_mono_fast_ns(), so rpm_suspend() cancels any pending retry.
> 
> Because acm_wakeup_work() clears EVENT_TTY_WAKEUP without dropping a
> runtime PM reference, the device stays in RPM_ACTIVE until unrelated USB
> activity occurs.  Holding a runtime PM reference until acm_wakeup_work()
> clears EVENT_TTY_WAKEUP would avoid returning -EBUSY without a follow-up put.

Sashiko looks right in its analysis. However, it makes me wonder whether
the behavior it shows is sane. If a device is busy, it is busy.
There is no point in retrying without any delay. Should there be a minimum
delay of at least one tick?

	Regards
		Oliver

