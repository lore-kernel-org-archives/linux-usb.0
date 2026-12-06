Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537119;
	b=vBuQMQlSxo7J39muN/uooBkzLqMpfmHsdOgOwSVwg+8kSj5F7k8/6HU+GM/MdchFtH81
	 QDFhjp9BsDCgwqxzUxGSi+ifk5GbkrdJt+xLG68d25B2jRC/WxJ2JtVtT/WdKJdrJIBNj
	 ohRBOsFPWTCKtg93k13Pe5wEPElbtPVz/ilOSw3Y/BJJjoUFDYpDfw39tDMkowPfXcnxe
	 bW0hGdwVQjgB5X8idcRMsO/8Iwdak9/ayLN2msFJFIoCynMqO3oDYv/BMybQ2WmalsnL+
	 bQr+xDKj1LT0r+hQX/WbT+FC+op/g1izuTmiVOU0xdWgCFNJJ5QaaD+xUiwJOfAq0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537119;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NMXK6bS9VEX1VwfASGDSgrTS9Lm/3jIJBZ1K5RZVyYo=;
	b=y68gsbi8KXBMK/3aBTMTz9X0SvOKO7fmOJcrUyfR5bRbWmJqWSa0IErGSwXFFkiqpLcQ
	 pPWxRnRag/Ss3xqrS2TwgmjWnFE/CHCTgqCCF+xZmZiyP4uAke1zKDlNYbDbtTNwOsuLF
	 PnT9UQWRFKVHUsggDUG3UrnU9UiliMxd1TVYN0q7XpHA8fNI4BM8Df6wYYGJZYLYxaups
	 dcWii+YGOkIcwENZwM+JGHSgu1+2t4uUt3KFFhMXIugUvHoczomP2P7rabDMO/Z9L8vrB
	 KA2xIvpzQp9M8WRkwjLj0tfJ7RbNTYrxd6ASWj8LKdlLS/cOT1i2XGUY57zg5AC0ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=za73MR2L;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e6xEFoxR;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC0E606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 06:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=za73MR2L;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e6xEFoxR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796537111;
	bh=M2MyTElOboQfpBgCIMb+yxJo0GHUz5UC0VtJGqoK2vg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=za73MR2L+34RbCCIO6AAelam9bYdj6k594Cjxza2oRhSJTy+Dy8KZGwiKkOb3j6Tz
	 Nm93oFky9vt5/PYWbvcFku8nG68QAtsvZf7IhQL84VuLi3mFhvUNfxaTrlsLtKPe+Y
	 /cmIPR3wB1DuhbVNS+bkh7GYCKmj2/DcRL4uPVkG48ZHu7SQo2zDfDWi+D5nrYmzI1
	 +QSoc1SBxhmrFgYJXSBlzQvau8z77iFbreQszmbjLaqueE3J3BfAfKquqBbHVe0Ov4
	 sBB9CajZQIW7ck1xTv5aKUETN1uOHyN9tdh+PLW2rbtbXj1eOu5s37F75Vhnj0nUAS
	 DH3bhS2q9vxMw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 2C3964A2BF; Sun,  6 Dec 2026 06:05:11 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796537110;
	bh=M2MyTElOboQfpBgCIMb+yxJo0GHUz5UC0VtJGqoK2vg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e6xEFoxRcduilOeTWeO62FqFZrHmtCyRlw9apy8PRfnekfSreAZHH0jYbfPFmfcki
	 6+tMp5aHNyMP5VA4OJq1zRpA5HWeB/b2KpjHH6qmQpkLlRq8g8SjykIqYLJwIrYcGi
	 YwA70VxUj2Eab/A8PkYWFMMOh3Jd+bfqP7SIkhtOPCa6fYkrpKphJ7Y/So6lwfylTr
	 vS60RTG+7Dh3uVXMY2vB66Ur1JMTF7+cJayx9iTIyN5to6pl27E2KWHKFY/lN/X/mg
	 sJWOpZb/1kcrcK9gK7XCw78MIIeJnzNrAxhD15/mnnOCKOPyeXP6BW0E7MMa//ZjOe
	 E6u4RXsNM2amQ==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id C32B948996;
	Sun,  6 Dec 2026 06:05:10 +0000 (UTC)
Message-ID: <e2d750e8-4e46-4718-a45a-b0e9580eda6a@birger-koblitz.de>
Date: Sun, 6 Dec 2026 07:04:55 +0100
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
Subject: Re: [PATCH net-next 1/3] net: usb: ax88179: Add PTP data structures
 and definitions
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-1-8148c402beaf@birger-koblitz.de>
 <sashiko-outbox-240775@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-240775@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 10:30 am, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: usb: ax88179: 32-bit shift overflow in AX179A_RX_PD_PTP
>    BIT(56)
> --
> 
> commit b639231242b9a5584ff7eca0b050d1ec24065223
> Author: Birger Koblitz <mail@birger-koblitz.de>
> 
> net: usb: ax88179: Add PTP data structures and definitions
> 
> This commit adds a PTP pointer to ax88179_data, defines PTP-related registers
> and RX descriptor flags, and introduces 32-bit USB register write support.
> 
>> diff --git a/drivers/net/usb/ax88179_lib.h b/drivers/net/usb/ax88179_lib.h
>> index 401c0bed3d28b..0a73111c0211b 100644
>> --- a/drivers/net/usb/ax88179_lib.h
>> +++ b/drivers/net/usb/ax88179_lib.h
> 
> [ ... ]
> 
>> @@ -261,11 +263,13 @@
>>   #define AX179A_RX_PD_L3_IP		0x20
>>   #define AX179A_RX_PD_L3_IP6		0x40
>>   
>> +#define AX179A_RX_PD_HDR_CRC_ERR	BIT(7)
>>   #define AX179A_RX_PD_VLAN		BIT(10)
>>   #define AX179A_RX_PD_RX_OK		BIT(11)
>>   #define AX179A_RX_PD_DROP		BIT(31)
>>   #define AX179A_RX_PD_LEN		GENMASK(30, 16)
>>   #define AX179A_RX_PD_VLAN_SHIFT		0x20
>> +#define AX179A_RX_PD_PTP		BIT(56)
> 
> [Severity: Medium]
> Should AX179A_RX_PD_PTP use BIT_ULL(56) or BIT_U64(56) instead of BIT(56)?
> 
> BIT() shifts an unsigned long, so on 32-bit architectures BIT(56) overflows
> a 32-bit shift count, triggering a -Wshift-count-overflow compiler warning
> (or build failure with CONFIG_WERROR) and failing to match bit 56 of the
> 64-bit RX packet descriptor.
> 

Will fix by using BIT_U64(56)
