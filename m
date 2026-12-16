Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423691;
	b=0o1LRuJ/EZStGmezUYvN0iRQlwFjbkQIawBV8a++sLRAV41reHhoH/1dnet+fJyq/4/8
	 d9d8b10jEmCQBvUqEcEkDBgZ8Quy0el2a3WKWhPCf7fr5N7iB/VT6kgVROK4q57j1BNtV
	 v/1uBUT9U0+2uqOq+/elbVXcMOgYnaVKdo9xj7fJPKtNdlBAOR03oJqzRbdKp2ZDcwq77
	 0xGV6BAXtNrRKsQSDfFBQX+YNEiHTEcmkWGcBc33GPBayTmRn2NUQaWNqud8uXj00DL6W
	 EgoanLE6T373TsC73pFlYSowvJOMm+3XVaoSvBRxwSMx++UxMdIQUohyuXJkT/lPaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
	b=YjsMHbchIA382j2CQbE8VSdbExK7++3q9FJD3jFPm5+c877yiJzlCw9ivOu8Dl2l+xsn
	 Lt7Yd0CdxvIt+r5wztJgsjL87pQsz+z1BF+o2U+lTtuRprVzdRoGVsziuBBcA+p5aOv9q
	 ywzLBzh24Vqi+2Zj5r3zz2jDJNFXhtyhRFZEiE+tR5G6bkhXYRPAU5y9q6Qhn8bUeSDRt
	 l4RBVvmVUTLIAMMAqiFGX+n5P9t1hq7NZp0O9NXnZDsD9C4NWdA1osKUYNkOewMiwYDbH
	 rz+ebsHchRt7I2AdBwHPrjt1MFZZVqgQyhH44PawVuNUilKZcv3aX3yjSyoOQRai/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RMUBZ6u3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93370606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93370606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RMUBZ6u3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so17245505e9.2
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797423689; x=1798028489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
        b=RMUBZ6u3S+DBgtU4a2S9UzfOfKirWLrOd6qf9AXdQtU/d8ey2ynO0//Xp/TVkbNDWV
         gsTwsNc0EbrQPgzq2gSrXEpRpVhZbP+SByd5lMNIc8FpOv6GFOao5owh6bGD/zlB6f20
         fJdL0W0WSzv45hDMV4gwV//e/Lokf4PhEpFPOnP6EJP+0ZqVCX+v4BJDfGDLHRNhpeqk
         7F+/l0uwHyXeh/ytARg8NrwG5kM3G5D9iJe2GHwKEnZ6AHWR98F6hd5WFeBQJ6xszYfj
         acoQJgkTS4t+AjIPHZqm6H/vsn/sEEmvNXDSfmBos4hzkxFGjahgxEhItfj6HWxlXjMD
         ZWvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423689; x=1798028489;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSnsfZWJZ8E3mWq2p52rSAy+Xy9AvDMAbNHeJ/4kmdc=;
        b=cOfMkrOWrLQ4x+gAMcWh0r+dwA8il53hYGtuXiR5MWlQPhGWRybSDFJQu9NAGnPDLQ
         0ou3OcHHlKk6hmPA9CnK+YyG8S2LfNz7X++N4eAtvHoI1bYr8W606BQvXtfLxNn6pMMB
         sk/8em0xKaJRUfMMcnGEF5xOMIbwYpOKG/bgSie12Cke3aHU2MOUrn1pHaf2Q35N+TGd
         KsNk23xIn8pkfykI6tAn+ru6gzhK4O+3/BLS+zUHtZWkjRCjg24RpawTicdm7AiftWy2
         1tRiBOdsucs7SvD4TYBn5jZPgIVtvEHXgZy17JxRIJK5FW6sOknUZmsjTIYXqVv4W2jV
         orBQ==
X-Forwarded-Encrypted: i=1; AL+hErHaUym5nhx0FCQ94Eh8nZm6lTaZRhothyUjLq/UWp75cdnO6QY6F3DSIe4I0JAKxC3CAdSkE3qkIDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtCSI0q8BscfbeBlXRyFquBBMvnhT0kXFg0cAdFcKJDtUeenry
	KiQZ6mOkfk1lGLbTP9B3lguvvwNkcbm8wyhkUyzFsf8zYT4ZMJDqenzw+CsJsQyLD9o=
X-Gm-Gg: AZFdTZdtk8ZsKBmtVE8YqzFnh4wSd4A1ciLPZMRnthNbnBY3RBUMFfN4QH1DYfM3MEr
	MfIfgshOpB1Tu/D2xFi5YJ+lxIR/OdkK3AKg8r8WpoLBj9IYJx3Xro2yhoSCRhAfmPxsowC81Rh
	wFDb0s5JBcAfNSnCyS6I9667IHYeUXin2Fnarm+9fxTTlZgoYoUpot7NgUYoEARdwcOqA2Y33N7
	7wxcwIOPBvLV4JHGFuQ9qQXHocb/8wLLZZKi7H/TSTGAcS1av8vI1ZtxBaIW63e+hOo6EOjNAGQ
	FYBOexwFNU5mQh4K6rbGbuwMrs5G4TTRadEYCVe5hFW+SvdhfgSGarsoebHBcO7grQ/Pv9Z2Eyg
	byORiKVSVjurznFJpjj175YE6civrLy+SctFI41tY4z4TIeR2KX1vJopc4jQruzartf5ISwsRvX
	8MMlpBOezQ1lgxrZGlkg4FInXNUzBirwU3Ny98He/e75JClfdPGN/n7L+XXXBvSrSybSIcChecZ
	jODjsMefb/nMv3TlHIvkDCryCdNtviyKCaeIUVD5c8EHVXrYwzx6hmP+Yxoa9pxQDqhoVs5RSH0
	ewRJrOaY4kzZgBfH+uNcaQM/PYWIYldz5ZiQIdTDMc5HZg79G5oxfZhE4bmsgEsw6iOgzw8FYHz
	4sBCVm98jtaBt86A=
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd936bde9bmr39179825e9.20.1797423689050;
        Wed, 16 Dec 2026 04:21:29 -0800 (PST)
Received: from ?IPV6:2001:a61:13ef:1201:eee5:bb2c:efb1:eb8? ([2001:a61:13ef:1201:eee5:bb2c:efb1:eb8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm5573893f8f.10.2026.12.16.04.21.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:27 -0800 (PST)
Message-ID: <b9d4aaf4-571d-4344-ba9d-b6fc327eaf72@suse.com>
Date: Wed, 16 Dec 2026 13:21:26 +0100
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
Subject: Re: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on
 open
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 18:00, Crescent Hsieh wrote:

> +	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
> +				port->port_number, &msr_state,
> +				sizeof(msr_state));
> +	if (err)
> +		msr_state = 0;
> +	else
> +		msr_state &= ~UART_MSR_ANY_DELTA;
>   
> -	return err;
> +	spin_lock_irqsave(&mxport->spinlock, flags);
> +	mxport->msr_state = msr_state;

Do you really want to overwrite an old state with the reaction
to an IO error?

	Regards
		Oliver

