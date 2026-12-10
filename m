Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884461;
	b=NNWF4xFksBomoC/1Nl+6POGP1LnSDn+ubZ5kl8nx0qg9DjKPCpRtQKVbx32AD3GA7My9
	 Lhgkn+HIgcdtRIs9DcZWVZiib9UzkNip8dnET/mE8XONBE55YKkfcSCf2mH6cWnWzq13D
	 d0hkabKKG6JjwAmxbbfvevdLJNShhxcgxfg+ZOz9RmD0rNPzyIt+q6KGPQb/pBvctQqkw
	 N3PTtqteHwiVPpzwO3MEJz35LJZ+c+ynSFcxajSBvYj6vdMm1CF4TthyRsU+lzk3mg4g4
	 f1OOWWq6UevmufmFHj3+C9zNorDZqfoPXZwLtsy3+JYZjjhpgz7Klu/6xb1b93Jhr9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884461;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=08bUtpjWuBtB+rBCo5UaL+4453tRxbhTYVAvsRkq3uw=;
	b=T3ElemStRLJrNf+OrmtuS3/3+z5jRmsaCbKIl/KKG3NU/UomghZ/kNCMRh2wzel887wR
	 TDLCo7CCRSPSshJQS9tT6smsdOuTtvYm7X39zLoqh8pn0EU8nvGWfnIjOHoY5uD28rNQb
	 BsmXJf76ICn0FyjxK4wB/+wedm4mvW8s7EfoKi5gOGsy0T1efE2owQ5ryQ1RRRh1KUR6B
	 GspbKLXMi2ABZigqGN+Vd5BKvaINiiEFO1seHJ7eHVImdy5XTOSDNHiz7ZZZTHuIpq48/
	 7jNTy0YYWHdGi0zAkVLwWn9n5x8P1c1uTyWOhUeBYT9o/bqFMnBXP2lbHQtmjpMePdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzeDfanf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1801F606A33E;
	Thu, 10 Dec 2026 06:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzeDfanf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1767E1F00A10;
	Thu, 10 Dec 2026 06:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884460;
	bh=08bUtpjWuBtB+rBCo5UaL+4453tRxbhTYVAvsRkq3uw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FzeDfanfylD+1mY8np0DRodhHv+G5LuyjA/REGKDFUnn1kWBo0iyPRAMLDztDFBS0
	 wyjsuniyWGDQGQ5XpdcjdzaWBQvVK1aJEDkfJRkQXdQKullhBTBFkEw/SoGe6+b4Z6
	 6DvikR6rrhd0N9DSgpJEHVFzkkVeZ/t1+TdKPFONXUIsYF7BFDpTMvwiPQ9B6HH/mE
	 ppAAq+5iA/XbcrvtOlxOh4Y7Y55z7YvaWQRzEwX0G+8y2/bqmHS7Bc6S7VnRjN6zDT
	 RR3F3XMIpdKG4I1Z5Aj00n+hV6IFAAYRcO63P4yWrTl5RedrQCSFbYMYqDR/x3Fto5
	 lPhXBpnjRKLJA==
Message-ID: <13bd803a-2462-433f-a656-192405c15c97@kernel.org>
Date: Thu, 10 Dec 2026 07:34:16 +0100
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
Subject: Re: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
To: Minda Chen <minda.chen@starfivetech.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Rob Herring <robh+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
 <20261209-sceptical-nano-mink-25ade0@quoll>
 <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
 <ZQ0PR01MB11118CBC3610AE34D016A61BE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <ZQ0PR01MB1111A55145931094B4E7E0BDE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <ZQ0PR01MB1111A55145931094B4E7E0BDE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 03:45, Minda Chen wrote:
>>>>>>  allOf:
>>>>>>    - $ref: snps,dwc3-common.yaml#
>>>>>> +  - if:
>>>>>> +      required:
>>>>>> +        - reg-names
>>>>>> +      properties:
>>>>>> +        reg-names:
>>>>>> +          contains:
>>>>>> +            const: adapter
>>>>>> +    then:
>>>>>> +      properties:
>>>>>> +        dr_mode:
>>>>>> +          const: peripheral
>>>>>
>>>>> Entire allOf should be placed at the bottom, before
>>> unevaluated/additionalProps.
>>>>>
>>>>> OTOH, why does this device have different IO space depending what
>>>>> is plugged on the board?
>>>>>
>>>>> Best regards,
>>>>> Krzysztof
>>>>>
>>>> This device treated as and virtual USB device and plugged to
>>>> server(x86 chip) over with PCIe interface,
>>>
>>> No I am confused. This means you described x86 DT.
>>>
>>>
>> No. The simple graph is like this.
>>
>> |-------------------- |       |------------------------------------------|
>> | x86 server    |       | Riscv jhb100 soc(StarFive)    |
>> | chip (usb host) |<=====>|(usb device)    (USB drd port) | <==> (usb device)
>> |----------------------|
>> |----------------------| |-------------------------------------------|
>>
> Sorry
> 
> | x86 server    |       | Riscv jhb100 soc (StarFive)    |
> | chip (usb host) |<=====>|(usb device)    (USB drd port) | <==> (usb device)

Then what is has anything to do with my question?

Best regards,
Krzysztof
