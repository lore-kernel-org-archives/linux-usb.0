Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643992;
	b=hVIqCNXyLTLroXMi0BIR+Zv0eC817eT3k4pFYMxdybvanHDkSTEyeOBHbXRjOFHD3CVQ
	 m62ydZIiLPukHMKAsxwfUksvK2hJm+FXTJREOIsxHEV7MN+zCC9pjeYYzSls0BJqH8KU5
	 kJKb9u6pyB1MMkEiUOQpVxyXpareutWTw3tYOR7XPldniG67+qWmvKNhHnRiWa6QyhFzQ
	 BjZlhGNX3LibzHxqqxbUhJPS2Gt7rNaRatBT67s+KP+FSZV9u3C3YeKrIT/8GHLlf9gBo
	 vr7GR65kZJDveE4ily8/dKkdd92x/tP0VLbHqNWuN1So+IvHVdi0kY2Hyp5kCd0u+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
	b=hRxLEGi0Fky9lUqAwA7Crs8l/KrWCKhS07hJpdOJhNu8TvmUppuRKPav71Wi4EKjI2Pu
	 9HzEFaDscxMEryXt2NS2T0MsHFE4hYPqcmQKIcuv9PwU+rCFYlzbmfkaVaY6oEoZ4N9et
	 w/3auTR7YEbQqpngJX7MmJVP4TIueN1mX8+OU4265MPgZsmrezVfk9mtfmAvlzgfY4eGr
	 sDp9VQBhtYVG305DzIrSX1IfELLJadxmkFXXVMq3FM34WlgQq/vTf89gSzYN+jv3e+FXu
	 C+IvgeT4tAr+UFy77dC+HOB0Ldv8pYSjLFgkruP0N4+y8gGQtQHYYDJ4280Qo7Sk6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ta1KInib;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2E6606A33E
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2E6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ta1KInib
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21700705e9.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643990; x=1797248790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
        b=Ta1KInib210FnQ3t9aehAcM0/gOX9paXtXlwkaJn6g4I9nKIzB5v0uGe1WyqzVsm/L
         9289m+wPfl2PmWBBcUEjZHhQQPHH7gCEDX+K+nGOnLOvG0yKWv6wrIhLP1rG4+6AHmse
         HSzXk2wV2G1of9pPQ4mZu621NY8SufdBMGiDHYG3VfXMJa49OslgqRHrBQ+QW1skjO57
         fp4ULIZ14WiPp8ppjIwNJ2OE495s4Ayr/HsjWoqzJutHldRNus+iMnh4tSplly/MaIhj
         lo4gTXh+ibHofxp14PL2hCTm9KHjANSPFQqkNL/1E+iYtSJqJIkpsOjPg+017F4jDKSB
         nt/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643990; x=1797248790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
        b=JdyAZ38+zrnJzTAKdEPd3uyoWkE2kfir2aVuBWmuxD3RiYCy+3ZrqbdA/wss6pWQao
         jenu5KnCE2+UdUzBh5rszt2UD9HxUvPL1NVt7o8J6lxIm+Vsok9Sem9z7C+XO9GGNvQR
         KkdgWR2sHa0izaRkSLy9+tFVbezsJf5wgb5rAYkxvceSX0IBZRx4ye99LQ8SQB1K0KG7
         9B36M8VNG57gg7EDEcwZIZLLOZa/mU7aYlE9HmZkWZmeUwhGkv91Os+2GueGldk6CvLZ
         v958vOfmr4hykaNG0o6Eie7bzQAiLDHEsXj2B/vPSqS3LykTlBg1Tff8rCTyemHuGyAu
         CDUA==
X-Forwarded-Encrypted: i=1; AL+hErFn4Dl8t383g5loSPyvNAAtATouVdvLay3+T/rviG/WZRArqefn1nYyDAEeU98PdKnKB6pAiSpfJ34=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Uah6FGCpTLIcXCXiL2eprvGsmTIV3Mz1TWaZt8Qq55ImhaRm+
	dmC0/4lMkR39Y/s8hmy6blXSRd9LeurSl4B/1oFalO1mURtSiRsQBD/AxkURIWL5/aQ=
X-Gm-Gg: AZFdTZfLpVRwJ/nqJ2p1c8V3inBET2Uk9do4e+zv3PWqXA/cwlPX039pWM03rxUtAM7
	KxNBvvzHGmnN6Q235FJrofn2gVxO06LbeATOOJxgIHZd5w0fLXTKlQVAwSJrdjRYrYhV8bZzMy6
	FvZSUEO8S2myMY0Alg098rhRq1ddltpQm1ovU8iY+l540VcCo3eHs2rPE+wQ7alUC9BHMcItnRg
	vo0PQ3t79dh52zabC5b8QcAHZh9pbBHqusp2IW9IxMwSGcFJ+s5o3snhCN5Qdi3XqDntJEi5WH8
	Ot9MIKqthyyd4x0mGiXemDfSfE0pFhkGkJRjRQV+nSi5bwFy91fK+x1j9laDchEDCRhAw1Z9Y/3
	6iTP7f1h4k1tbhTCYMQ1HzVnz0YOwuZapgYW3vCuT5L1ZZ6loDqL9uXSpBRJopfB7rm6zqWE+oT
	HnsIyxpzB/lvM6hxGV7I2KYmrOB+9CEt2f02ZjgRBT/XhPBVpAST4bzg5zVbJcHPdgrsz4RRWJc
	y5qamNHhDnbtieRVxLRJ5adY5Vc6MkvLG6dHbTs838OawHvO9htEJVzdagajmn+u/e/Yvu3LIH2
	3knt0PNV648YOzZW8CIHOkptp3QBqhrkEsFjuOZA1ZRfp6noEHMS33+LvOORyHGEGzNCqZPBdCK
	LqMQz0Tgn6mc=
X-Received: by 2002:a05:600c:b99:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bbeb8c93e4mr210855915e9.14.1796643990213;
        Mon, 07 Dec 2026 03:46:30 -0800 (PST)
Received: from ?IPV6:2001:a61:1369:1201:ee:abc1:9291:8c40? ([2001:a61:1369:1201:ee:abc1:9291:8c40])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm25945766f8f.57.2026.12.07.03.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:46:29 -0800 (PST)
Message-ID: <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>
Date: Mon, 7 Dec 2026 12:46:29 +0100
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
Subject: Re: [PATCH v2] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?Q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>,
 Greg Suarez <gpsuarez2512@gmail.com>, Gui-Dong Han <hanguidong02@gmail.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261203121557.249197-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261203121557.249197-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 13:15, Timo Joannin wrote:
> Syzbot found a bug where "URB submitted while active".
> This is because service_outstanding_interrupt() doesn't check whether
> WDM_RESPONDING is already set and allows it to resubmit an already
> active URB triggering the warning.
> 
> An earlier attempt to check responding in service_outstanding_interrupt()
> was reverted in commit 1607830dadee
> ("Revert "usb: cdc-wdm: close race between read and workqueue""),
> because wdm_int_callback() left WDM_RESPONDING stuck at 1
> and service_outstanding_interrupt() decremented desc->resp_count
> before checking the bit
> 
> In wdm_int_callback check the desc->resp_count before setting
> the WDM_RESPONDING bit so that when desc->resp_count >= 1,
> we leave WDM_RESPONDING unchanged.
> In service_outstanding_interrupt() bail if WDM_RESPONDING is set
> before decrementing desc->resp_count.
> 
> Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
> Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
> Signed-off-by: Timo Joannin <timo.joannin@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
