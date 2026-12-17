Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506654;
	b=cgEC3Vj9e9nTkvAGAeU8QnkIzjlJKhlgaokxzMMoksG5Rq4kxxvhfGYBAZQ7ut0gWuKP
	 VVC35LLX5GJlyeUAyg9m58S3qJxKYlFgYgxeQ90lDnELaqvXeGKEw2ns88dmTBwWMUBFK
	 vtAmRQZ+Hh/4GaPRUlHuXl5RaOzBxHUW0gACjhD0Vx9U+ho7J44shKkZHEhsUMuesO23n
	 +yifwzfheYvfCLZKruXv1BtlLN/Vt7KvP2lgj5wnSg9XajUavaIp4hgLEnaB/S2EytqaN
	 rdEEyLpc5/pOykaFPdsOk1waGMxf+YTihYNKLPVyO74nU6IOIbakh07u9rrPtkGLzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
	b=k14ruTirM2srBROP/23G08CGPRBAxLdl7/TEarYzjglzz7yzmc3pcbOi4hEijkjoE5Y2
	 TNdANiWCP4pciPoPySeeg2BEzZEKW20Zdttle3zjuX6NPeWk7zh05ybMAjUdr+s1NyvLF
	 7HQhaoped6GeSxdHTfGIHLmMUWUD5Nw1ZYjnmw23oFxBTPHWZ8Se5UKWEGjTiwSzm5pdy
	 vZNcpLycXyU3uLeHBAfgn5Wd3mLZOy88rT/cAOHp3bn+DdcgWeOcNWGTKpcVc4keWRkjd
	 NBzSDQ8Q0/U/2261auOUaIaTSJgUt5MO4J3UG56drfHCpYLH/AsweUKRjpYeNeP16gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dZJIhpqC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7132B606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7132B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dZJIhpqC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4377905e9.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797506652; x=1798111452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
        b=dZJIhpqCOfpZ/PVdQzkhkcNwddNcqDGg5u69phdvJXYPJajtMPXy+CO7EDDOLiCxdQ
         2Oq+y0LhyFQReaUqzTKMrJHNMuR8tG11PNijcgxdhUEKeurJ+NzlhHA2YhQyybmPZ1c5
         5LxnoBporzY+X0Zd6fVUw77nbYtRYwz/vPHz78z+IQWKuTbKeKPUDLNbe11DkhRdYsHX
         TOFiJqziBA7HBiGCdOtGISfquGl9QZAG5kCQy65BoEUkbxmui9jTpze8GKMZcl60ByEh
         dEIe87PS+T+6t+JohVOwb5akoDp7OB+9muEut1Gt1tXir9leI7AVCxnVLpBAjuw3qGLi
         5FTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506652; x=1798111452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
        b=O01XTw0G0nJSTDf2+nAF1Cdg5FcCGbeDyZCfDd3h34H5phB5V9dx9cqU1HzpFNSVJu
         +AN3+AOSfA8ZIq/Q5do+3by6wAdnnFgpLccirRR5OpV+tGtwZ1zWD+YcvfbNkFYo03S0
         a4FAoJrX2MJyk2otbkivvVCSuKtSyu7nI8X6bk8eZgg35tM4FSu2a/w8F5FSJ5T2LoNB
         nBjXyS7IGa623hgcM9vJ3rsbWQAcxRpKjwZX7GcPxC4IukAbDh5SOXwaR50U16UQrY2k
         kjANP11BAEN+uZQUhPqSvF9AweU0tbj9byWvTEoy0/9zuvvdJ/WAVDveepVL2ydAhv7s
         VXMw==
X-Forwarded-Encrypted: i=1; AL+hErHTmkl2qLMIT3dXl5nnhCfscFBSbV2FArqcAKuObY6RSAL6HeYMipOMHLG6rgy0GkTe+rHGJ+yyvHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0CidfX4TFmCQMVMoLRaL1x/iDUb1SfH27+gNrdYrvm1WPlUFh
	6J+VMs1VVFe+axpgiRSrVu+kKk2L8+ZZPhcTL2E0iPIn6CzuTPQsHJwevGnPHb9ivA4=
X-Gm-Gg: AZFdTZfPSk/ZR5evN62Fd94/qN/ZNjnGmlvH8L3vhHvC9IhkbywXI9SrQsm/i+Eg6sv
	wXWBl11VFrsmX39OiV8AnLqpfWI9CcZRo2DJcdvQ1YKiPfud9VhbLrqhVOB0GtcoBKcHkk4LOk1
	UA2rtogyJ9Pgbxhr/IxKio3rDAzgU/RK47tw/UTr1nj6WnYVnIPsB/vo4I7AyQ4S+qOGrJJdezE
	HRdT33Sd+d/hrZtUKaqTOsC7HTWyypAx4XSPurPPGkvxytPRC2k4rsWzwsq0KBlsbAOPBaxDtPq
	RZwX9m2wrxuoDmwZaeMXL18iGANmvVXJlill2oE2uozlUe+wL+iOM5vvyIWvrDiJnsKTWq2FKUo
	aYeGC7gIfHVA02vzidB9r+0c9PeAdgcp9Vh4bUSCSC1GD+Spa058HeTzz5RtmvvxGrqqPmKI31C
	LPCjqELsTzqHQIE9JO3hUI7iKAfrFCSddQNnGknNJLvXGuPxHXgbhkuaTpb35r4TQ0b9PZzESHO
	8hh7s8ndgilReppaRfJaGjuX08SbX+qmNv37j/dKqP2kodME1N4AqFCh49Yw71qMIlqKH6UV28D
	XqtE5JQbHz1iQ+LCZ+gfCw46i6YEsqeLT+9IAy0r3FdBLR1d0YzWo135+Ab+k8tV7/aSzBZV7W6
	qp9VE3cYaQAHM2A==
X-Received: by 2002:a05:600c:470d:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd9e0cc8b4mr27129765e9.25.1797506651795;
        Thu, 17 Dec 2026 03:24:11 -0800 (PST)
Received: from ?IPV6:2001:a61:1301:8601:edf:a5a8:4ab5:4e5c? ([2001:a61:1301:8601:edf:a5a8:4ab5:4e5c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm116906185e9.0.2026.12.17.03.24.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:24:11 -0800 (PST)
Message-ID: <a9e9d02a-40dd-4192-be43-32e423921451@suse.com>
Date: Thu, 17 Dec 2026 12:24:10 +0100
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
Subject: Re: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
 <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
 <ayQTy4qdLm1VtWVY@moxa-ThinkCentre-M90t>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <ayQTy4qdLm1VtWVY@moxa-ThinkCentre-M90t>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 17.12.26 17:54, Crescent Hsieh wrote:
> On Wed, Dec 16, 2026 at 01:17:27PM +0100, Oliver Neukum wrote:
>> On 16.12.26 18:00, Crescent Hsieh wrote:
>>
>>> @@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
>>>    static bool mxuport_tx_empty(struct usb_serial_port *port)
>>>    {
>>>    	struct usb_serial *serial = port->serial;
>>> -	bool is_empty = true;
>>> +	u8 buf[sizeof(u32)];
>>
>> Hi,
>>
>> I am sorry, but this is ridiculous. Just use an u32.
>> Sometimes a simple cast where you need it is the correct solution.
> 
> Thanks for pointing that out, I'll use __be32 since the firmware sends
> the value in big-endian order.
Even better. And sorry, if I sounded harsher than intended.

	Regards
		Oliver

