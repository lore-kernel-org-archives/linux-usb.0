Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824499;
	b=uZ2hijMp4UhzqbYTupC835smTNMVFkHCF/qaE85++e0PKAlZ/GwXEVrQIEg14lKk5vfM
	 r3PF9wa3uljFPEKDz0WhsMgqk3jIU05YJd1d0SCm5uG4I59PEfqJub3+kHhJ1xu3dgj/o
	 kYzTvHfIpYcfQwFkMT29V8uocFplK/P2ZLqycfDRMSwPTzkg/kznilOXno77p5hl09xRL
	 ULArPbfXGWhMnksHBgjKo0a95+Q2cUppi0ImQdhHkLeXDC13u6Ou235g3vPi9YDWraOhX
	 upYAVHAjg3HhMpM4O3lcfg7CjbPi4zNmvUfsUzaLjO0s9QC7/lRT/+MhcCzz8XbGrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824499;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zc2Yng0nHxsMZThhrhDkuB5m6mf7Az2I6aqZduYd4KM=;
	b=J655IfbgMmwlw5TlGwGxvYkzSucNou/Mj4KkEQ6oycgWUcjfGOmfCzWT//qjMmZvt6s7
	 7ziPw8Nm5F+VmlQSIUUUsnCFjCGsoQUXPN5SMcFrXcJBKm/JQfW8dLW1Fr5dnUZWL5Bd/
	 XMpJDTRCm3t1LkYC4KfH9F0Rf3AVJOQYrgAgbHUEiSG9gnJn32b5oYCsFMc7+rj+D5I/D
	 2qPdOPtMf3ZLDeJLPPG0d8XD5IGe3tbk1pAKF0CymKIi3UM8XpE4jYshYMmH/QikNQBOc
	 7RRxnMT9P2KFtgC69IL8p4eg9TKaov7o6Qeh7EY519nT4ldZ/n392AHx+mKzyohrIyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF8uiOmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3EA606A31D;
	Wed,  9 Dec 2026 13:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF8uiOmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015431F00936;
	Wed,  9 Dec 2026 13:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824499;
	bh=Zc2Yng0nHxsMZThhrhDkuB5m6mf7Az2I6aqZduYd4KM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jF8uiOmFnW5ftWTgcod7h+yUYdw0R/pq2TJWnP7CcoCb87W34uRKe1UrcOTRxRZHd
	 TlWngxV6vCJ93PYiaX4e/BT8SBFGqPZc+D/tYhxW/jBSS2tCXXBBT/DsVrJdvtxTqm
	 ucsBDv938IImNT+Efec4G03/o78bBJ7doNpZgNi/yxPM6Ih3d63OXq8B9CRwyNWv1K
	 F5Auz2RIJHVtP/mjDiEWGsCXDB7urbf3WQVruzu3KzXgSOrnENm9G1VHuihmFY048e
	 LOif25ZEcQQuSlKP/r+wlqJvQ559yia9+jp7a5NxXYy5k/dwvD1OPL5/pvBfNFdwo2
	 m44+wgxCqrbzA==
Message-ID: <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
Date: Wed, 9 Dec 2026 14:54:54 +0100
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
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 09/12/2026 11:57, Minda Chen wrote:
> 
> 
>>> diff --git
>>> a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
>>> b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
>>> index fbabe99e9d5c..d9c492271271 100644
>>> --- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
>>> +++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
>>> @@ -10,17 +10,40 @@ maintainers:
>>>    - Minda Chen <minda.chen@starfivetech.com>
>>>
>>>  description:
>>> -  The USB DRD controller on JHB100 BMC SoC.
>>> +  The USB DRD controllers and the USB device-only controllers on the
>>> +  JHB100 BMC SoC. The device-only controllers are not connected to a
>>> + USB  PHY. Each one is connected through a PHY adapter to an xHCI
>>> + port that  is exported to the server host.
>>>
>>>  allOf:
>>>    - $ref: snps,dwc3-common.yaml#
>>> +  - if:
>>> +      required:
>>> +        - reg-names
>>> +      properties:
>>> +        reg-names:
>>> +          contains:
>>> +            const: adapter
>>> +    then:
>>> +      properties:
>>> +        dr_mode:
>>> +          const: peripheral
>>
>> Entire allOf should be placed at the bottom, before unevaluated/additionalProps.
>>
>> OTOH, why does this device have different IO space depending what is plugged
>> on the board?
>>
>> Best regards,
>> Krzysztof
>>
> This device treated as and virtual USB device and plugged to server(x86 chip) over with PCIe interface,

No I am confused. This means you described x86 DT.


> different with origin USB with physical port. 
> The adapter io region is Starfive self developed digital module.
> 


Best regards,
Krzysztof
