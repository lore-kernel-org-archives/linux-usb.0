Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095042;
	b=aaSc66pSrwNKujUWaLALA8ZPKz8QsVGvSqxvA1yWfGep8P3ZJYyTM8+XAGD8BkV4yp+2
	 XRJ10iVhKP3/xEzX97NBW7iG61+BDYRFKKbQKN68nNs6TrOdqSRH7aEbWUsILNsq/MYS/
	 VIhA/h3eaxdaXh+JNIYAtuxjYvpil2Cc1FI6XkRfzo7sgrsEPtPyuaYwqgY3MCYuxL3Br
	 6S3Frp7ECd0Wz7BDQycRQId70njxXFSVMH8JetgwYDo8+hOJueFHC1jdmP+HkK2D1XDbV
	 CjRoiRK/7lB9RMlABgyL+i4lkdRR1i8VLv4fb5AcoDiG30mRfNPEUMmedoRDGRJ4hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
	b=KmiFzExegX7JAeaMJQhr8MeFotr8RDZLAqCx6szCsbNHcF+mr0ew4UFTVL3ONLn0uQC/
	 xzqXqtMlBftk4Xq9hcoKNMTjoJn1d8W1At13RmWl97MLijyxvq8RYh0aeRjWLWYB/B2F+
	 p+j4tTsAyetoa+Qy6bJWZqjddqXEiJ9SEr/wnzeR5Y73irN89w4yQ/hW5hZEIIoFEHOfD
	 j6CJl3Zeyqg692OFgPiVYcCOXE6sFnrREdFh+2/CLXotO3LXAKTb/USyN+obEy0kXVpQL
	 edBQ0poxsQX7Do8DY/6Zsmnez/3deMvuVrLX3HwmHP4IVOokvMBnjY7MupwiuN4aRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmst9XAD;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D4E606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmst9XAD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1237124f8f.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095041; x=1797699841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=Pmst9XADD/22BgiJdtH0whtGLxNBthoO1GnLPUPHLWbCayPLe+L/rdlp5IpEOB4vCm
         1sei4ryYkIQwjyZCbzB/NwL5xE100vu4ZBuyLO6piKqD9zhZ+sIWAo81EuHrRD2zi7AD
         icepEkYBjRE/dSIo9Xgjy2fe7bPB3nSX61JWe4YbK+TpSNL5QHNMrvuKLO9ASRWfrcBW
         aucJgbIOjHIO05uO/zANOXxvapbvHxpaqwhK4zNdKxxqyCKqjS33CBXNFe1OWVDJuhui
         eT6IPSaIx4BU4wuRXNq2RQSbQ3W6lG3bK1DfDnXAwVPBnDL0XVZmsr64RAl6L40DTHlx
         QfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095041; x=1797699841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=vmMQWSTgbgtdHsZ1bAc02Q8Kg8dZ4FDPMzCvhNlau8L3ExvA6KwNUTNq8w9vu9lLDw
         wopxyyjqLqApe10hE7P7Wm7/D+ONflaAscEiy4cfx8u/G/xRD5axMz+Tb4b7nHEZNk+c
         sZJ+9Q+spIoMKfBmdkNzKqysQW67eGDCFdHS6lwUV+5uqGT5PhVIONhhjw/rddNX1lE8
         ciMHidfqxqLu7D7XhQjETbqeJArq3q8JXnGof+FLFSQaVOizRBw0OUm8D+vRqbz7wTYL
         sqnXxDxHLqb4Kx4Sts2rFy8a0cd05ZW4UJXxHgtiWprHah/Xvxt0UQ0ANyVbqTSCA4lw
         q9MQ==
X-Forwarded-Encrypted: i=1; AL+hErHNYJNuP9K+FPqRzm23wDsT9jujDuXcx7qatqV/wI/YY9ODcDNVt9iqUk9h/Ehg8SIH+7owbwl06iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyWDJv3Yhy/LQXwt/yqeYOT/ECbzabsmgXKDi5CrcRP+yCy+EQ
	oMeId6ziM4Y6FFODxifEb2CCbjkLm+U9K8WVc/Zo5tlBPUZ1O83XJ5Y0
X-Gm-Gg: AZFdTZcUdMS6la7vXaxqYrUPVHU3+6QUrC7TwMEGDpiulGICdHREwtUcOSBCgSYJv12
	vAUaHklynUm3rYHLGX2Ojlu9yHSubx6gA116pUx1EENHO2bNI56ccS1HjdDEv8DpXw7tb0J5I2Z
	+1A4tx9LaeBFyYrBlVdwqDWSrnmuT8b0e+GZxXJfuFneBWWCjop4Inb+KeQByWrmFgvbjFaN8o8
	IegI2LX5q/yy4Iehc14yRaM5aUvWot859Lfz8MyqsApqPQkQ5shV+zVIQZe0M8+imAm7ypZ9XRX
	g+yO2npsPCH3BfddKkMXwLBxW33EME7aHgQm4evA6QB9eNVjzK9u+YjmvBtwIB7cCAdpdgRoWFa
	PvcNyFqqg53it4bGMi4RVZ8Tkm7kkqRKbFcmMQaZq5ZfmTfbdMV+sZJ98NwOmMhLeQfhTEOmhif
	vE/gCsr+ubKFCzDyrRHtGL1I3ASy3zT/NeCJC151eRM/OC9YNu9o0A9v4qWX3dNqaxLg5ZwLzzB
	qXGtpgn52wq1Un+P7gqXVwskC3BUkyS43PAHMdLSDF6v6yC3yCBR6pT+aVVjVvFIu2LWD5/v3j3
	X2GYsMANT2DBlXlkXV/Kl7A5VLlJIWB2kS6WWHZJki2GuZ/81kCjNrpz2sh6Vg==
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr4105014f8f.17.1797095040778;
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13869243f8f.9.2026.12.12.09.03.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Message-ID: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
Date: Sat, 12 Dec 2026 22:03:57 +0500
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
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
 sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
 yiyu@yiyuzhou.io, linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
 <2026121226-rifling-princess-ba0b@gregkh>
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <2026121226-rifling-princess-ba0b@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 9:09 PM, Greg KH wrote:
> On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:
>> Adding linux-usb, the regressions list, and Michal Pecio, who I
>> missed on the original report. The full report is here:
>>
>> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/
> 
> Always properly quote emails, otherwise we know this is just a
> LLM-generated report :(

I am sorry and I'll be transparent about the report being LLM generated
(this email however, isn't) but not properly quoting the email was my
mistake as I used the mailto link without knowing that I was supposed
to quote because this is my first time using this system.

I read the whole report before sending it myself and did the testing
(switching between both versions) manually too. This regression
definitely exists and I have currently worked around it by downgrading
to 7.3.7.

Thanks for all the hard-work you're doing. I'll be writing every single
email in this thread myself from now on and make sure to read the
guidelines more thoroughly.
