Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.181.117.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646172;
	b=1cWoyyc08f2BBH2kOKFYbIeK73sQ6yGp1Bw/86kYHQiJ+aTo/VBybRFqLWUg5wDOJNMh
	 mKW69BeooIed1CviZALOHeEO9Rs5SPMj83efyNnkjgQMEZ1p/gf/1evbe2DyiAaG3eukU
	 9DJgLCBEJ9fMgefKCT6wjl9P9h07h+sB27Zp5XDVcwhIWlDtr49oz3TFaISFtjBziCz9J
	 qT8FHYEBCvL90sls2E9Ab7eV1AwBy2xH3dpOanXLY5fPGdKLNOvFhfZIDiB4LibVfKcNb
	 B0kCnulEZcXnmLMuLNLrGWwt0B8QjNQTnUE1Jg19KVFVPZ1r8C9iG3F5hQVkDOLYg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646172;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EsetResult:X-EsetId;
	bh=ao0KG9IiJ8XeyQ8FSLkdoMfMJRj3UE6+hXKhRaGe8sU=;
	b=PX6y6jjX9IfczEFKZdc2AtGiju9omHHFxajNa2VEN+RHkKd0COFPv1I8DeFDcbLx49gK
	 aFX/pyzINUI06kT3+CI+EJdLEG42GblAbKLPMICEgFCm1yOkb+KHTCoOl8rZubZZwSa9m
	 r1d1hOiC3F9K0l5JBUMDtfz03HDMVPJQCb58ldVxVyvMamDOcCy2BU6qSEL7JfJOQX3N1
	 j0+TmtLZ1cLpcCwZwR+aTY9HHJ2t/fTsmz77blXMBhUeMxB8xuOUHlK4nh9sZmorapcwp
	 wWcs2NwXKtduy+J9NocYmySGWqraScawAbfu+GzfDvNuwa+6dV/TfX8lajsBmTorrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=actia.se;
	spf=pass smtp.mailfrom=actia.se;
	arc=none smtp.remote-ip=212.181.117.226
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666F0606A31D;
	Mon,  7 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=actia.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=actia.se
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 13:22:44 +0100
Message-ID: <9734b263-1649-4d36-8910-b09085418437@actia.se>
Date: Mon, 7 Dec 2026 13:22:44 +0100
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
To: Shuah Khan <skhan@linuxfoundation.org>, Michael Grzeschik
	<grzeschik@puzzle.ch>, Valentina Manea <valentina.manea.m@gmail.com>, "Shuah
 Khan" <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: <linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261111-usbip-v1-0-da5217ac71d7@puzzle.ch>
 <131283b8-0d92-4277-9dc7-eebfe30de5ae@linuxfoundation.org>
 <d9cbecc5-3130-48f1-adfd-4483c1bb4031@actia.se>
 <5ffddf60-7549-45a8-8b7d-496967a4e91a@linuxfoundation.org>
 <f2bca889-4554-4daa-be61-635fc193a276@actia.se>
 <28270951-748d-4717-bb42-1e73e4847f71@linuxfoundation.org>
Content-Language: en-US
From: John Ernberg <john.ernberg@actia.se>
In-Reply-To: <28270951-748d-4717-bb42-1e73e4847f71@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B637660

Hi Shuah,

On 20/11/2026 21:39, Shuah Khan wrote:
> On 11/17/26 05:33, John Ernberg wrote:
>> Hi Shuah,
>>
>> On 17/11/2026 00:16, Shuah Khan wrote:
>>> On 11/13/26 04:34, John Ernberg wrote:
>>>> Hi Shuah,
>>>>
>>>> On 12/11/2026 23:46, Shuah Khan wrote:
>>>>> On 11/11/26 04:34, Michael Grzeschik wrote:
>>>>>> While using usbip on kirkwood embedded machine, I came accross
>>>>>> some stability issues. This series is addressing the reference 
>>>>>> counting
>>>>>> on and usage of the event handler itself.
>>>>>
>>>>> Tell me more about the stability issues? What doesn't work
>>>>> without these patches? Do you have reproducers for these
>>>>> problems?
>>>>>
>>>>
>>>> Since we also had the issue that 2/2 solves: The issue we have is 
>>>> that we see occasional CI failures with ghost USB devices remaining 
>>>> on the client side after our system (server side) had been 
>>>> suspended, even if the device was removed from the server.
>>>>
>>>> Applying a patch 2/2 (or our version of it sent earlier) solved the 
>>>> issue.
>>>
>>> Hi John,
>>>
>>> Can you send Tested-by for the 2/2 - did you also test patch 1/2?
>>
>> I have not tested patch 1/2 because we have not seen that problem in 
>> our use cases so far, so we do not have a measurement of "good" for 
>> that fix. Michael will have to comment on that one.
>>
>> Regarding patch 2/2, it seems Michael prefers our version [1].
>> I can provide a tested-by if you rather want to pick this one.
> 
> Can you please resend your patch? I don't see it in my Inbox.

It was re-sent about 2 weeks ago [1]. Did it make it to your inbox?

Best regards // John Ernberg

[1]: 
https://lore.kernel.org/linux-usb/20261123140902.2177108-1-john.ernberg@actia.se/
