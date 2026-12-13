Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204117;
	b=p0DSq+tAE1Bm5OjrjoA9AqudV42nVjoax5VhzUsbyFWsOIi6h+OymsDS6jxrj4pwRGyk
	 3tAgSidcSz0nmtfYw70fm4HmHwLr5Xr3WBUsP6YUOV70OqAreKFpJwNPwDRyX5yXZq2CX
	 KaWGTt4DJXFi0Du7V2xWRgw2zvARCWGNJhXRC71ODUCMuD2X9WpewVxFygJrVvmy41feg
	 MdM7MWJs7LtQAihpaK3Han0QfLu/bRzfoCcAS98CwK9qNVn+gYD62W91c9elDYxGNqaR2
	 XjkxH/1P7MLEZ4fuZkxcgv60GnCBAZEpwWdN4CO3x0SwAHQmAdE/pUXNZvY60dhosSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204117;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=FjG2U6AWwzoVLojCKPxrZ3tG4Uqq97Jh7gen1AeA4SY=;
	b=PAZlK8HKFmVeLGK+OSuh7c9L1bBUr2s0f+pHiqKWRfoo5/t1xanaymZ39VmYEXJNMrdf
	 5dZo9HG6Jo2esOnJLVq4sGP5uOXgB6NAyYcc1V7vEAHBQsQXqi01PRkSleHBxWQ5MIdgI
	 wwuVhKPv8O3h55HxrLrAipOG+tdghTe5HcgJlwwzW7fZtemndO4NXjBXgffF1zzUVLEhD
	 9FqM/OQPVyrB/cpN/pEHMv5FxxhdGGaKkP9N3B1UF2ABgxGYJRAb5WLl1Wtsx1MUGrR22
	 mHcJrfn68HuXPdt3B7xRXUATjkIL9Bm8YbDRALJ6zyboHokXDKSk/ji1GXujP7Nm1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Hgj691LM;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E278606A31D;
	Sun, 13 Dec 2026 23:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E278606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Hgj691LM
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jnfTX6195zKnDD;
	Mon, 14 Dec 2026 00:21:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797204112;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FjG2U6AWwzoVLojCKPxrZ3tG4Uqq97Jh7gen1AeA4SY=;
	b=Hgj691LM8XVdD6lZe8IenyHu6BxDjZMxbiUagve6aQIz24cx0zGDEvMs25JPyuBJbiDUkA
	lcPttj/iry0Z7bZ67zsp48xksjc90HE2UtkV2zaXvOe6ePWoqvFnxE9HU0YcT7FcukkZOK
	uEH6pIq18K6xH4LXRE0fXq+7OoaEQ48DCNd/j5+m4X/QgB+tSX2oidUIQXb4K/qb7YXv3d
	XVcHzcqqO19CynE6hE/b2u3KGeVArQZo7ugV2uTteLq6v8Ii/83lBwMtqzoiaDt74vO3l5
	zHWM/F4drMWZKdS+SSfrYnlFJnIzMtDT03cCe6TAT2fayIJtuwh9rb5u1u3SrQ==
Message-ID: <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
Date: Sun, 13 Dec 2026 15:22:16 +0100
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
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 99i3mo9ey1jmffbo7of93jf5dg4o55im
X-MBO-RS-ID: 596dbae6ac7a8dbaac8

On 12/13/26 12:14 PM, Geert Uytterhoeven wrote:

Hello Geert,

>> +  clocks:
>> +    maxItems: 1
> 
> According to the documentation, there are four clock inputs: two bus
> clocks (which are always-on, so can be ignored?), the programmable
> USB suspend clock, and the external reference clock input.
> 
> Missing clock-names: "usbssp" and "usbrefclk"?

Documentation/devicetree/bindings/usb/snps,dwc3.yaml suggests 
[bus_early, ref, suspend] , but SCMI does not provide any of those 
clocks, it provides the abstract SCMI clock 336..339, one for each 
controller instance.

With the remap driver now in place, I think I can send a follow up 
update to this binding document which models four clocks ?

>> +  power-domains:
>> +    maxItems: 1
> 
> There are actually 4 power domains (one for each interface?).
> 
> Missing power-domain-names.

Does this make sense even for bindings which model one power domain ?

>> +  resets:
>> +    maxItems: 1
> 
> There are actually 4 resets (one for each interface?).
> 
> Missing reset-names.

Does this make sense even for bindings which model one reset ?

>> +examples:
>> +  - |
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +
>> +    usb@c8800000 {
>> +        compatible = "renesas,r8a78000-dwc3", "renesas,rcar-gen5-dwc3";
>> +        reg = <0xc8800000 0x100000>, <0xc9c54000 0x2000>;
>> +        reg-names = "dwc3", "glue";
>> +        clocks = <&scmi_clk 336>;
>> +        interrupts = <GIC_SPI 795 IRQ_TYPE_LEVEL_HIGH>;
>> +        phys = <&usb30_phy>, <&mp_phy 2>;
>> +        phy-names = "usb2-phy", "usb3-phy";
>> +        power-domains = <&scmi_devpd 16>;
>> +        resets = <&scmi_reset 336>;
> 
> The SCMI clocks, power-domains, and resets do not match the hardware.
> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_USB
> clock :-(

Maybe the USBSSPCLK_HSCN_USB can be handled in the remap driver ?

-- 
Best regards,
Marek Vasut
