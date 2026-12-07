Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686232;
	b=bxNKaetR7tk6zsq5amqHgl3rJrR5fH/TTo20zMBExANTI0YBVM9+9KB2gtnGwwrMYDmI
	 XPGayH6oskE/XongYIRR2xjryS4oNjI0atoZYb3yIC1odG5OAxiC6s8tXcAHQVQh/csG4
	 tGZ6apctAKox0t8mTgHiAqEU/f9Vf7E2BMVL/07kTA8VMXH0s3cZ1IkUcYVMsHVIH0vgc
	 YwgPfFczsgms3ELQ03AFEeenHb/QITHCQqnnK9eLmF1LAhuPTbHuyHEsWmA4oBoZ3s7Xc
	 af9u7iYiw6XNsu0FQp4qVjQTkf1NHGAgG7X+IuLXMT9KSGmekOX6L5nRMzVy6QsUBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
	b=hBvGqlf4wUIjyvd3JMb4exjkEEXbtr6ssJpHCim1u1I82F11/x33I7U6GQwjTY3YWEhj
	 tI3ZKnePuuoDbqXYekEmg35fCbwz8iaXkVzlvxmjq8Xcqy2oYfOOR8VELQrg94kOpB/p+
	 QOOH/DYtmNCM37p+wWwLjcy8hYCS4GI4Ewti0oQU8q4nkxPkphNl/yLLT8ru9HJuiEJWz
	 4MnRvsDHGYDgj/PtmitGtxNfjOEzc6+BNqb/CkYu8Pqi293j0IM84+veds4+vnmTeSS2/
	 L8tK9vbptY41wgwp3FxTbqwM1sgLBwov9JQUDgrVWx3xbgORp7LFuRztgcMIQ6l/9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hg2titcc;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283F606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 23:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C283F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hg2titcc
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad5f20016so2429079eaf.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 15:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796686231; x=1797291031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
        b=hg2titcc0bIRSU77CLaWJQGzEmv1dSMGPPIB6cKdwDxixTpWs2C39Jsduwn2OxYmt6
         iVwZKAuxo/GXNdokPSAcYtHnEKBWpbdJqCxOiqTLjIRDaWbPVwAzbci5tOGTY9XUhOmo
         owlsf9piyP5KGuQvIPRd03sKptAL8soM7QoN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686231; x=1797291031;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s38O2WHsL8wDM5GJrF+muzIvD72KRoCKhJD3dvaCeC0=;
        b=g2u6EJ2r5IQuDoVEqrMvpP1Cy+/cYLiEuwoTBVeaLzv/MjgWDcvBnZBobeLhX35Us8
         ZQ1RPxRAXKnhgOzeIkvlTnD3egl0MukQSxIc0mE0KJu6RChxxHaDyxR470D7aZeGdAoO
         szCW9n0VF0qz3mzoVUAO8IMcsRuN4uNMuLy69e6BKPVgVvEHevSmtrEA5jdqiFXUMECh
         uK7YMnUn4D/2NoLDtn9rYjqE8nEdkQXKIDLh1rXVu1b/7XKdNWLKDOjmJIIfdVkoWqcr
         n1ia0HAHe+/h9kJh8Z/QhWZQSBl4gv64c8cncIN+CpihYui+yyAvIZzP6FSKgnhmsx4/
         ibuA==
X-Gm-Message-State: APuU4Z/Xr5txXFzhUW8gAhz2Ui9cWZBuFJVEl3JM5AIkq6ovM9rJG5US
	3gpHg1RHBuMCe49eZ1+vcxT49UFPHN0Bp8s4thUjP+vWbc3grwxOrwM1zXDpe8WboVSlDqUkRAq
	5jkVfGnA=
X-Gm-Gg: AZFdTZekhP2wWqpf/2qzPmONJPLiv36KgVzJ5IV1Np6lQJ5E/1HY2MIU9Dzobv3CMbE
	qrPzahtxddrxj68rYAA+VhmjmKE45tNT8wBB8I/nIdFtEpCJBDkxIZn8aCtTwWshZQtCyf6tZJb
	lcB9UJkGQE7WcEjUX6KmY3hP51eBRH544ppyeynsK9nZgN2XkOJ8sp3Ou+u3LdlxWo9NR/cBTpA
	QgxG3rk0IXfXPiQS9GgE9oWY1Jx0Fs42niYa+bv1MX6nNxPmCGC98l1VFAjpaKpgJXOQFV6NNU6
	GqP1KMuDQMWIBQJb4Uv+QQpFkGDmDJF3+QeIfNjSX1k1R94I9SDeMjbr0fP29Qbb5cJp5n+1gPl
	vfkYP13AdIalzMC0kSFG091SqdiFRdSPjOdA+Rr4qf+8bs6mwF3a6n4DN42Et4rma6glmKdwnxl
	5isvkTxq29mXBBvM1MWmEzuCG2Qpotja5qhLcEF+BK+1YGNT+7kk7Ehb7eP0yxGlzK/3zCDmNUs
	EkDF+muDsJEYpQcAeFGNtlflIiEXKofODdoAPK40DgjYF4NMw5ZphMrJNiqdHqiiGnawgAI7M20
	P7bkXsdzBfwOInajSr4RPX2j2Pyg1IewuGtASQ==
X-Received: by 2002:a05:6820:813:b0:719:1627:6c11 with SMTP id 006d021491bc7-71bf1acf20cmr10822587eaf.11.1796686230687;
        Mon, 07 Dec 2026 15:30:30 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm11255299eaf.5.2026.12.07.15.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:30:30 -0800 (PST)
Message-ID: <fefcc96a-2cfb-4362-8be0-4f60a6acb172@linuxfoundation.org>
Date: Mon, 7 Dec 2026 16:30:27 -0700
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
Subject: Re: [PATCH 0/2] usbip: stability changes
To: John Ernberg <john.ernberg@actia.se>,
 Michael Grzeschik <grzeschik@puzzle.ch>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261111-usbip-v1-0-da5217ac71d7@puzzle.ch>
 <131283b8-0d92-4277-9dc7-eebfe30de5ae@linuxfoundation.org>
 <d9cbecc5-3130-48f1-adfd-4483c1bb4031@actia.se>
 <5ffddf60-7549-45a8-8b7d-496967a4e91a@linuxfoundation.org>
 <f2bca889-4554-4daa-be61-635fc193a276@actia.se>
 <28270951-748d-4717-bb42-1e73e4847f71@linuxfoundation.org>
 <9734b263-1649-4d36-8910-b09085418437@actia.se>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <9734b263-1649-4d36-8910-b09085418437@actia.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 05:22, John Ernberg wrote:
> Hi Shuah,
> 
> On 20/11/2026 21:39, Shuah Khan wrote:
>> On 11/17/26 05:33, John Ernberg wrote:
>>> Hi Shuah,
>>>
>>> On 17/11/2026 00:16, Shuah Khan wrote:
>>>> On 11/13/26 04:34, John Ernberg wrote:
>>>>> Hi Shuah,
>>>>>
>>>>> On 12/11/2026 23:46, Shuah Khan wrote:
>>>>>> On 11/11/26 04:34, Michael Grzeschik wrote:
>>>>>>> While using usbip on kirkwood embedded machine, I came accross
>>>>>>> some stability issues. This series is addressing the reference counting
>>>>>>> on and usage of the event handler itself.
>>>>>>
>>>>>> Tell me more about the stability issues? What doesn't work
>>>>>> without these patches? Do you have reproducers for these
>>>>>> problems?
>>>>>>
>>>>>
>>>>> Since we also had the issue that 2/2 solves: The issue we have is that we see occasional CI failures with ghost USB devices remaining on the client side after our system (server side) had been suspended, even if the device was removed from the server.
>>>>>
>>>>> Applying a patch 2/2 (or our version of it sent earlier) solved the issue.
>>>>
>>>> Hi John,
>>>>
>>>> Can you send Tested-by for the 2/2 - did you also test patch 1/2?
>>>
>>> I have not tested patch 1/2 because we have not seen that problem in our use cases so far, so we do not have a measurement of "good" for that fix. Michael will have to comment on that one.
>>>
>>> Regarding patch 2/2, it seems Michael prefers our version [1].
>>> I can provide a tested-by if you rather want to pick this one.
>>
>> Can you please resend your patch? I don't see it in my Inbox.
> 
> It was re-sent about 2 weeks ago [1]. Did it make it to your inbox?

Hmm. I don't see it. Please resend.

thanks,
-- Shuah
