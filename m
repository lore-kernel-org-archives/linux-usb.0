Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763839;
	b=FQO2TM4/cCdgDocMQPSIL3/aNMsh1yDnqY3MVg7O2yQWBd3/DSDdLmXv0tH8s0H5UKST
	 CIRrSuIlGX/HmkWXjShzygPyVnPln/xf504RRK9Z5NFVQukLDRX3XvRkR7eUIzkONTxxD
	 kkLjEtkHfGhrUBqqz7U1tf8qnmooomlBMYAgcfrSbpS+3wFk/zjHh7TE1J4lPo2PrN+16
	 tACm1tragUolud2BXC5yC1cR0dsnxtmQjTXJ0PRHUE0QQCr/aIXcuL2+liSO1rEjY9Mz/
	 JNZVuhM47GxpYpvo8Oluoq3EosKWbxPvZ7y7GZ97oTdUnlQMG5eZIVkm79mfn8F9AlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
	b=H+34OuGO1wLKhbs6hX5W6zTd5etNCyYfYCBq2lLj+NqUf19TcJ5XsyNlWEzrlRisHjXC
	 oLxZBQQR3bnBCcpWZakGWC9X0s+KBv2XjS73qBgGtdfLVaO7fmMrhUmPLbxYrSe+zVo73
	 jdpP9Xa/Hz8i5macvSsywrfaUg+Vkmw198k8L6rgRTXVCP6SCe9kZ79mGJI8SbORjooPz
	 yG3un6WwE6fdy/3T3x3w67GpvrISmBivyWQG4gmxqviAvql1B4mShL3x/hnOcx4EuhWrO
	 SCJuI6tDEklU3/aXJAeKTn27VkVJhC0VolhwoOp0ynKCnoTsRRm+q4GIORAVEm3npgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H7esLkkz;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CB8606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H7esLkkz
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86288992de5so184272a34.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 13:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796763832; x=1797368632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=H7esLkkzLa+ufmF8xSUHmXd8X/+S0zvjhEbs/RsflkDFJby6PVmNy1WKEl9rAL4G8q
         BATgzGfIk/6X5Bt6zh8ItNB5CP62GWDq4b/Fw5Mfx0J2q1oEAMDFiikJ+QdpU6AKqYuj
         mWT5SANuVzIxtm5uw/fRLT4QXufXS0fMuC0jA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763832; x=1797368632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CmrPZKhPA3bsXxW4/WuQH8rwTAzPRA5D9dK/K/6c7Bk=;
        b=U2+Ktv6f61sDEHma1VCjqMDIXD93RoVvD2xl6P4d0BYjKpKSOub4AIRASOpBNLlejR
         G4VWhFxjipp7JGvbkWRT6kJRhBy526TOBsCYHhCjk5LYwy4eKDxe4RSsgow8m5Y7ecDf
         DS+HSwZd/opF6mX7lWzsQSLNKUtWg5zDhxxeCxP0CAviIf9ZzxamRnRRoxejlxOrs5ya
         klBIqlhKdXecnd9MggMdoh/hkjz3GSChM7PfYID66/whmyVqhPVlwAEMZt/UCB2kwGrm
         X2ceQuVtQ8Lf6AQeCr7TRHMN+2+Yc0vlw1xrdQ9jgAjlRr/tRCHbg3LvSjZR/SzaszG4
         M/bw==
X-Gm-Message-State: APuU4Z+GMq7j+tmhfzDLyjQU3FEVDa82YPSh6Yz35/SFqEPG+qpV3/2I
	QvSD/iI5tsjlAdlhg1vYYpQei7z16Rs0jwqSuyfdOnzZ+IuKb/olCvjniCYbBTh9lZQ=
X-Gm-Gg: AZFdTZd9s/CLvO7sq0FJx2LGDhSVx2M8Gmqj4wbQwCujoIjf384Bz73mxC8uuTX44qr
	Iapmp0JOXOV7jET0qHCANE7zir9uJYOy4EK6345wikzGv7GaLktnjcxX79Qq8t6RLpYyCTmJF7T
	dOlN/whF6/vGHfy4Id50IDRGyA1d5trM3/W/NoSno33HvTVthvsJM9QE4Omhx5Ildn4nf+Gt5qh
	okcDArBxBiGaGyaiKfAYtedr2Pt2IExiN6w7NXMP4A3kn1dkDLe2GE7U8pyaz933OUYMHiIPN3S
	Dd9t7Sti0CVqmsMnG4fLFYYSwTV1Xf6o13KHtitDq7oyqVh0HH2jPlhDKghlOcviYyz0I2A0Rvk
	G4FwPzYPeQHbs9xzKCDJjkv+F61CLi86lHbjxSIrJBOaI3hVbQEHHFny5uT83sSzGcDF95zMDPC
	HJEIbYnQJTJeOLLm1g5cBzXcz+6nA4AuZVCUqjMU7Qo65seTXnFE74ONaytmLEFYPso6wCqY+4o
	drCAYpQ42QouAa/iFpHakLWv0kKKVae/hXE09t7rDTKTIAOOp1UDAFBjeE+WJZe8s+NPDtwSZFP
	gy9PCRETcbYYAB/xKg8ZcedE2BQlZuaLEAs3Qw==
X-Received: by 2002:a05:6830:71a8:b0:863:43a6:244d with SMTP id 46e09a7af769-8643c40cff0mr254737a34.5.1796763832398;
        Tue, 08 Dec 2026 13:03:52 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cb3sm216811a34.11.2026.12.08.13.03.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:03:51 -0800 (PST)
Message-ID: <f64f4417-c930-46c0-b41b-54bd41971962@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:03:50 -0700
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
Subject: Re: [PATCH] usbip: vudc: check ep0->req_queue before
 list_last_entry() in get_gadget_descs()
To: Ziheng Wei <zihengw03@163.com>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <20261204031417.1758713-1-zihengw03@163.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204031417.1758713-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 20:14, Ziheng Wei wrote:
> get_gadget_descs() drops udc->lock to invoke udc->driver->setup(),
> reacquires the lock, and unconditionally calls list_last_entry() on
> &ep0->req_queue. If setup() did not queue a request or the queue was
> emptied while the lock was released, list_last_entry() computes an
> invalid struct vrequest pointer from the list head, leading to memory
> corruption in list_del() and usb_gadget_giveback_request().
> 
> Check list_empty(&ep0->req_queue) after reacquiring udc->lock and return
> -EPROTO if no request is queued.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.

What happens without this fix? How did you reproduce this? Also
compile testing isn't testing. :(

Sorry - I won't take this patch.

thanks,
-- Shuah
