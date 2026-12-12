Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097553;
	b=QRdNKMXZQruHznnCXBcCDUGA4D/pz6eJqwqIv7sdgzqRryfexQezzipmg2oetUnOvNZE
	 +2r7QBzQbBb726e9T4ErrXJvWtUS/0pUpeMDB5/3tLdcVG3YeT8glVsmAvglEENtkgUIb
	 gqSnlJxEjVZi4pEOrFHafg8tlu0ppGbl2qepSRf9r2gQ8d34DValgoMPd9rymAWLdNiKN
	 X+04jBrXYcu+nRbkHrwazRez9T2roe3CIALc1kE1PAhurF0YxS5oN0e4Z4qp9gW64AtU2
	 9VLC59LxXxOgBBQ1R6M7uIlq6rbhJ9exHtCKTxD5eLRGGLfzrqgXxk/hQO4QRJY6Jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097553;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=oDXcIxJ6P9EvO5kR3bd4ODlkKsQIzbG35h5eS6OVjXk=;
	b=PPAZrPEtdu70JKFJhlBYtUvIOyBIpLuNkX8HPfpJ9MWM3YP7MoggprjwSFbVCL6oilWv
	 erEDQI79r+1K0SXIesZGRukEOguAsntq8ofsf3laeXcLZvpIQsS+zNvlRW0RtoHrPvh1o
	 SdcKhpV8G96wDYA5Z7mLabIGNvZGOkEiUOiP7EhvRjwWyGW6SqzeFhcktBu+8DTrVgh0t
	 sJjWjlZYxOs5ozclDMRI8rWADnZem6yUzytJMs+d+yW0mLshuMMH4Yz0cyjytzDsY7frf
	 S83I0hBZIbDD52Mk/q0OA6DLq3S8sr8gzQePmf9A157rLBOhvdSUc0n7ZfxSXLUtJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Cb1iyz3z;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70408606A68B;
	Sat, 12 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70408606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Cb1iyz3z
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jmv4C72dpzKnqL;
	Sat, 12 Dec 2026 18:45:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797097548;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oDXcIxJ6P9EvO5kR3bd4ODlkKsQIzbG35h5eS6OVjXk=;
	b=Cb1iyz3znREM40ThwIDlzc24yaBtQQTX8pGyMdNMBLh5Dt0U7Fj8Bbp9DGII/P6obVl15e
	aeKuu6ri52rfHFmwwQg351V+8sRa5ZGviQfcYd2/yPXmRbCwjXJx5lvHfoe/wKUtBiVMy2
	phY2v3k7kBaEWiTwfRLjm3M7jQ6cxlJUoZKoWVXnCk/1f0oRzKZbFjrGD0RVkauSPqJkrG
	U61/lTV0StHNCUPCIsTojo4wIhaWA+1REjQE4DPTodPUjUcsCbVcjbd8KKqVy0f4egxJs3
	c+DNHl6X8K6tGWIwBizWnystMbH6gUHcZaAiXt4Hq/cguj8SoY5GYACDfXGpfw==
Message-ID: <c13df9f8-904b-4f4a-b79b-5ba002603e5b@mailbox.org>
Date: Sat, 12 Dec 2026 18:45:46 +0100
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
Subject: Re: [PATCH v8 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, "Rob Herring (Arm)" <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
References: <20261129171800.279922-1-marek.vasut+renesas@mailbox.org>
 <2026121122-morse-prominent-2b86@gregkh>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <2026121122-morse-prominent-2b86@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: d08e22bfb466687a6e4
X-MBO-RS-META: 8yy5br5f9j6ff853z1n3uif11tzximr3

On 12/11/26 3:33 PM, Greg Kroah-Hartman wrote:
> On Sun, Nov 29, 2026 at 06:17:55PM +0100, Marek Vasut wrote:
>> The Renesas R-Car Gen5 SoC contains multiple instances of DWC3 USB
>> controller with glue logic wrapper around them. Document the glue
>> logic and DWC3 controller.
>>
>> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>> ---
>> Cc: Conor Dooley <conor+dt@kernel.org>
>> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
>> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
>> Cc: Rob Herring <robh@kernel.org>
>> Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
>> Cc: devicetree@vger.kernel.org
>> Cc: linux-kernel@vger.kernel.org
>> Cc: linux-renesas-soc@vger.kernel.org
>> Cc: linux-usb@vger.kernel.org
>> ---
>> V2: Rework to use flat bindings for generic plat driver
>> V3: - Support one or two PHYs to correctly describe the hardware
>>      - Make maximum-speed optional
>> V4: - Use ref: snps,dwc3-common.yaml and drop generic dr_mode/maximum-speed/phys/phy-names
>>      - Switch to unevaluatedProperties: false
>> V5: - Limit maximum PHY count to 2
>> V6: No change
>> V7: No change
>> V8: Add RB from Rob
> 
> Does not apply to the usb-testing branch, please rebase and resend.
I have sent a v9, should apply cleanly again, thanks.
