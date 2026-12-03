Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292144;
	b=yWOOiA+Q6NKjCexpvxmWXNxqqYxoyNl4BOu2KMu4o8WVei4FtQzKdFYdxMycZnxpNOIk
	 TU0fYmB8MjxuE5zBh7PM6J+0B9LXt2e6laKqPAyeOyD4+jDUMQW157OMlkw04CIlYU6gt
	 T3NpC4RdAxg8u2h+qNKg+VldhAjP6N3WtBBr4jWuPTPUBtfi/SmTuoALMkjVehpxyyrAO
	 M1PZF9mnfxIxZncQE6H9qPlZayZGo4hEMDm6H8B1UY8G71N+ubBKJHFj1pwIXTLrSOqbc
	 pvtE2t3XNBmUZkib09k5xY20TIU3HiWWoLwfOwQ4+/FyB5d7HIhyzNQpTAwwm7/IDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
	b=bei+jN1cF6D0pupybBCYYxbvl1+GJlu/jyi+PpKoCtur4gScKsz32p/2M3ccmTC/5ThU
	 frrHmYvEBxDhP0cnGKaeVDsLCb+VaAA4P5xwMrnnsF6ZYT5wkbvR8DmbSrZ5Ti4co9IM1
	 c23kk9Iu3zGoKpqFIXPtr+ZsTB0Fsx8EejNymgR4SpML3gz5A4gpCheA2lmsBt3L4+Xn5
	 43sHzUfrkG4py0JsEt5zyFTOHXwltqKHdlu86/yg1/+lBoJK/DV959mTP68Nu6H1OUFwR
	 MZk21T3t25BYBnJjcCAvNXIdgE7Fgl75sn5ebwUPtvjNkM6xr3VZ+ea/6rN7UT1JNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RXbK6OLV;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40762606A332
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 10:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40762606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RXbK6OLV
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c51d158acc6so1028591566b.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 02:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796292143; x=1796896943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
        b=RXbK6OLVJbJgyUuUVeELpIMr7a75V1NPJ0FVoecHEUNxxdweTOjDJvERK9EV67yBOI
         2RXhJI4M2/bvyVfKf2epvjZ8Dy3U9wwKQp80tMJmSGtqkLOHS525nOrSfKkEebFp4foH
         IZDnjzgmNG6zJ8+LEhMk6WSjMQeL/WexlTBRvYMGwfx1nBobz/lhTHe3Y11ky+G+wd86
         I5UFq+MZNTS7EEOkthW1a74qB5UHu+jj413D0vf1oXI9acTYnuSEmQtnjuub5I+AdxmF
         Xs21sFpJcqjR1QL+rb/hF26RxOK81xTYcy/VniPZLn9Jsbp17nwSJeZb24UbHAzU1l3G
         pMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292143; x=1796896943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
        b=ZDbQ4/9sHkjaduVLOQsy1U2ElEpzImKsNWh2XXplKYkVUFWeJisnippQaIGWtAmplT
         fH42Rg0zRx5tYVts7ueqwIKM58yPrvGp8/ed7+Dba3k815Imb13F6tYPQN6kLk0X/+o3
         PpPVvgroOceF1rhQtStznzWv/d+WmREg54g/qQEImWfWrH3LvyuOJor74253rBLHNhmD
         kdx8LPO4fLxcAyEYHVVhDJQR9c+FODQe15l5oP7mLa5CKqVpjvfW0cDbRXoKCFe05YGc
         Ow4L6gQ8eWOv1oDAyiCxy0N2ZODNZZZkBx6SRfC94HIlZ218gDdBmZgaK0lp87DiYJAq
         n+TQ==
X-Forwarded-Encrypted: i=1; AL+hErF0snedGjBIdukzUnhXdc6k/VlhnoVkuOUJDaHnVda14UpWQv3EAi0iuaVWXqyAZihlD+Xsx6eFrPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dJ07t0hwUFjHe+khf/yaLL8f8kG0H39qqPFuwH5qUbGi/Kak7
	pbpqV7OED+hwsK80FrlNDz5szgABl2W0IRZs0ipOFSQwPRTeaCpD04S1/mxAAw6+LSI=
X-Gm-Gg: AZFdTZdBPy9Q068gaOrz2KIPRJaljhu3x7G97DFWf+VnnsAzaJAuvHzNoM/XoZLW0jq
	4Uve/c4GXIeMbs9NrXlPiT3+KRgNDe1U2mQxMXf6GxSaI2YWNncwZ+MSn/HlBzq4IxOGqJPBqCl
	Vd6LsKKKdDeh2J59MCnSAA4bL2wnTJl0SyMAxWFSK5ejvoNRYfRBa1c9oUmW6Air3jHiP+zSYpf
	T3dDcl5KprlS0hfYwi3DVfuAItf77yH7ePqeyBWIat6MEnNctnZXq72IvtugMQn5pWSTaDUz1r6
	51kB7Am/JbAXXSqqgggGk2E8sjalJoMiWsxkgS9rMPKzKkGmrjAKt8xD+rNN3mrRzY3ZH191wAf
	mfXLudnPrmWAJpxPQW8EpNzBjzAndZ9Rb9Jm1AwvgaaL5HkC4aBAur5RG3B/NmPvEBOqTEvuxII
	3Ku9HvlEWeQrYAD8m84wwXNxIeCxjfOiP2FHzTTBHbjWiqfuIgosGbslmcR0S9zS2xoZM+Dn7Dw
	0c6ByjBP6RVM6U8HT+uNMaWK+0HuXqH+1e/eMftBYLyyl65ztYCROvljdYZVCFNzFB8VXjuff5Q
	JSGKFl5yatrCWIQI/ecfZwzwoMOe6rUK+P1yaugqWdnLqdqGA+aP6V74KcPl/+YN2PSZjv8=
X-Received: by 2002:a17:907:940a:b0:c50:94be:22ab with SMTP id a640c23a62f3a-c513a805245mr3933778466b.18.1796292142682;
        Thu, 03 Dec 2026 02:02:22 -0800 (PST)
Received: from ?IPV6:2a02:3035:e88:1d3d:72eb:de3d:b962:a322? ([2a02:3035:e88:1d3d:72eb:de3d:b962:a322])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm932578566b.47.2026.12.03.02.02.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:02:22 -0800 (PST)
Message-ID: <a0cfd8a7-e937-4156-9ba4-1f8365a23ef6@suse.com>
Date: Thu, 3 Dec 2026 11:02:21 +0100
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
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>
Cc: bjorn@mork.no, gpsuarez2512@gmail.com, gregkh@linuxfoundation.org,
 hanguidong02@gmail.com, linux-kernel@vger.kernel.org,
 linux-usb@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
 <20261203092136.247497-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261203092136.247497-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 10:21, Timo Joannin wrote:
  
> Yes I believe we can divorce testing and setting the bit
> in service_outstanding_interrupt(). I verified and every
> path entering service_outstanding_interrupt() holds
> the desc->iuspin lock throughout the test_bit(),
> desc->resp_count decrement and the set_bit() sequence.
> And every other path that sets WDM_RESPONDING (wdm_int_callback()
> and wdm_rxwork()) also holds desc->iuspin.
> 
> Does that seem valid to you, or did you refer to another path?
Hi,

OK, that is valid. But it is not obvious to a casual reader.
Could you add a comment stating that we are protected by
the spinlock and resubmit?

	Regards
		Oliver

