Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296276;
	b=JTPukr6xtUl6sat97l/Ar1Mha09GXy/WNfLd4OvyE6Rhe0+AmeHi1XahFDi0OSp5ivx8
	 l/S1Y7n7qXsyX+IaVab15EJiVZ7GdM1AvDqs+Q/wsLKmZhgpCTmizmXpE82V6lEUlF8jO
	 hU0jPVrdoeHsrLDSP+SwPDaeCBg5Yyx2DYzBkhnMXz8vY7YpUtpqeQhf03xQsmZUj4EjU
	 SHUuyMeGWk4DXfPYpXVvR77J4SqLbttPoTjapRoG+zbWNM22eZd96f1g2LijpajKaQBjq
	 5vX4hLf8CeL5mLfrbISBcNHkgJz/sXUs5k5XIc30k8gT7YmTSqSRmYjp7snE5FNbnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296276;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=v24nezzcq42klsm7xjPPfeyfqSGpTGrk+rw1g6FMMZ0=;
	b=CjXeq7XKi2m34qA0hnIN4JgL+0j1mSEnxTI6qq8FviijxyPgSgPwjz4Y1npQKxYCgifV
	 148a88fIIWcLYb/w7dzW8g/Syj0uEps4DJGa2Fqj69Cd6q7HG8rZbd66RU8USOOHSmpXY
	 SujbBb/R8ReP/OQi4Pb3V4lMUePvWfgBPKupqYU5ip29EzLzsUEEGdNwse06h7BTJhBk3
	 BafcMPIkeDE/gcDsA+FausQ/xbwYQEYbBY1B1ZzrB0IzFw7c2+h+Fw+pkXfb/oPREHRbP
	 cdQPaEwr+6Un5Qg7pMeRM2EK/BgmqIPCNBB27ptiv5OOPiixMZes+1nc7XuWIxPd/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=U6FfdmBY;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D3F606A31D;
	Tue, 15 Dec 2026 00:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=U6FfdmBY
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jpJYk2SvwzMllw;
	Tue, 15 Dec 2026 01:57:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797296266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v24nezzcq42klsm7xjPPfeyfqSGpTGrk+rw1g6FMMZ0=;
	b=U6FfdmBYPhDoGs0c44bMDBH5KLe033WpJiqW8UuRsTiQ1mlP2rB2LhWAMN6N6DrVN1nbcc
	qh5oGZgiyIVmvrD6pv7ZoDWhcYY7mMDE2qfKnfpS/Z71bygCGx3zhmx6U6zCWghkpASkRf
	HtiH/TeG7uPCTZVPmiju67zXw1y5dLpPsnuQWh8Vy5epO7oCKnfepmUHNxWV9ucJEheO47
	WhDE6WMQu8XdQuz2GXi7tAAN66NMmytql6YlZ54Z6NSeY9/Jdkjm6Iuts/M0joGOTRaL0F
	4Zc+o2EFVSWr07F88KpMss1jbfeQT9L3mTTuD1ZiEDCSIX1aP8nJsfXDTmImfw==
Message-ID: <630bf24c-dcb4-4899-ac8b-fea9b255d28a@mailbox.org>
Date: Tue, 15 Dec 2026 01:57:02 +0100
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
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-usb@vger.kernel.org
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
 <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
 <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
 <adfb3cee-aaa0-4ba7-9c74-09e5e9b17bab@app.fastmail.com>
Content-Language: en-US
In-Reply-To: <adfb3cee-aaa0-4ba7-9c74-09e5e9b17bab@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 252ec934662d955bd46
X-MBO-RS-META: 4qsnhx4qzi1xfod7ow1is5hkgkyd383t

On 12/14/26 9:25 AM, Geert Uytterhoeven wrote:

Hello Geert,

> On Sun, Dec 13, 2026, at 15:22, Marek Vasut wrote:
>> On 12/13/26 12:14 PM, Geert Uytterhoeven wrote:
>>>> +  clocks:
>>>> +    maxItems: 1
>>>
>>> According to the documentation, there are four clock inputs: two bus
>>> clocks (which are always-on, so can be ignored?), the programmable
>>> USB suspend clock, and the external reference clock input.
>>>
>>> Missing clock-names: "usbssp" and "usbrefclk"?
>>
>> Documentation/devicetree/bindings/usb/snps,dwc3.yaml suggests
>> [bus_early, ref, suspend] , but SCMI does not provide any of those
> 
> DWC3 on R-Car X5H has separate AXI and APB bus clocks.
> OK, so "ref" and "suspend" for the other two.
> 
>> clocks, it provides the abstract SCMI clock 336..339, one for each
>> controller instance.
> 
> SCMI is not hardware description, and those abstract clocks don't even
> map to the real bus and suspend clocks inside the firmware, so Linux
> will happily disable the suspend clock as it seems unused...

I know, and ... that leads me to a follow up question, do we want to 
retain the plain SCMI support (with single clock) or support only the 
remap (with four clocks)? I think the later is better?

>> With the remap driver now in place, I think I can send a follow up
>> update to this binding document which models four clocks ?
> 
> Yes please!
> 
>>>> +  power-domains:
>>>> +    maxItems: 1
>>>
>>> There are actually 4 power domains (one for each interface?).
>>>
>>> Missing power-domain-names.
>>
>> Does this make sense even for bindings which model one power domain ?
> 
> No.
> 
> Oh, IC... there are four instances, not one instance with four interfaces?

That is correct, there are literally four independent controllers in the 
SoC . See R19UH0244EJ0072 Rev.0.72 , 94.1.2 Block Diagram , page 3024 ; 
and Table 94.4 USB Base Address , page 3026 .

>>>> +  resets:
>>>> +    maxItems: 1
>>>
>>> There are actually 4 resets (one for each interface?).
>>>
>>> Missing reset-names.
>>
>> Does this make sense even for bindings which model one reset ?
> 
> No.
> 
> Oh,IC...  there are four instances, not one instance with four interfaces?

Correct.

>>>> +examples:
>>>> +  - |
>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>> +
>>>> +    usb@c8800000 {
>>>> +        compatible = "renesas,r8a78000-dwc3", "renesas,rcar-gen5-dwc3";
>>>> +        reg = <0xc8800000 0x100000>, <0xc9c54000 0x2000>;
>>>> +        reg-names = "dwc3", "glue";
>>>> +        clocks = <&scmi_clk 336>;
>>>> +        interrupts = <GIC_SPI 795 IRQ_TYPE_LEVEL_HIGH>;
>>>> +        phys = <&usb30_phy>, <&mp_phy 2>;
>>>> +        phy-names = "usb2-phy", "usb3-phy";
>>>> +        power-domains = <&scmi_devpd 16>;
>>>> +        resets = <&scmi_reset 336>;
>>>
>>> The SCMI clocks, power-domains, and resets do not match the hardware.
>>> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_USB
>>> clock :-(
>>
>> Maybe the USBSSPCLK_HSCN_USB can be handled in the remap driver ?
> 
> Yes it can, just like on MP-PHY (see "[PATCH 10/19] clk: renesas:
> r8a78000: Add MP-PHY clocks" sent by PM).

It seems we might have a problem with the remap driver though. In case 
of the remap driver, the module clock gating is handled in the power 
domain, while in the aforementioned example case, the module clock 
gating is handled in the clocks. The dwc3 driver requires the module 
clock to be ungated early in probe, which it achieves by enabling the 
clocks in its probe function ; but with clocks ungated via power domain, 
I think the driver needs to be patched to force-enable the power domain 
early on too ? Is there some mechanism to achieve this (we cannot enable 
and use runtime PM since not all of the components used in runtime 
resume are initialized yet) ?

Thank you for your help !

[...]

-- 
Best regards,
Marek Vasut
