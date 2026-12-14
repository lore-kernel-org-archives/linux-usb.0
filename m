Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268128;
	b=0PTNrwoNhOptdohMzx1KOADCdL+SuNO6LM/YIkhtPovoYhgdyjmV4mKvdifZ61JFdPWz
	 Bqat2Y9yaSvTH0W+FLkRMzZ/zWohWQgzTb4NdHSwETbOLuZfsR7qC+jV8ezGbcIuhRLKM
	 0gDNfiKE9kf6pFNNV6sh8TpacMmfeQBOpQExRTlqmooEyHpJZXKZdLAr9OPsBs1isJUHD
	 OiqmcMrg6UFYJ0iS/LGUoUR2KrbvizKpA5WGAoL4xkNlbnMJE0P/6kGA8+Nj5ZWkDfYEe
	 tB7cIAyK2zJPmmJi3bGJh6Azf+1EioSKgAYeypGCZ9vHb6nSUgtFsD0L1GGOpayo8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268128;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TyitzZTxV28zN34ncPJpH/NIvZCuNqrRrguTUaFDGd0=;
	b=0iZy3II0f9XDLAzshopjV9i7AhnkIQ8rw6V56TP4KOnMwTUhn+Y7LOKg7Mh3/xwAiWo+
	 a9d53aW5BfUK89fi6Z7kJNMf0iQuStc6hz6GfhA4z1Xw1Y/PRyt5iCsDMPIWOmSv+GPVF
	 YLRA/SLY7UEsxT4sFF2c64J0mBGYdc8+16sgH90sU82Gudw3OMMRSzvKG/sMKAhJgw2OQ
	 5rr+iZnueQGGIY+QqaieolHxTDInNrVnQQPzbQasaDQ/AN+Jo79GSKqjxuOndZQdposxG
	 2v6n2WJqR5ocb++QWG0c36rPwvjmPGB5h8vxkrSLZdzfpE5DDXhxQbP7zf8r50D7E+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="iUpzdf/4";
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=aylV+G9H;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7710606A329;
	Mon, 14 Dec 2026 17:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7710606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iUpzdf/4;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=aylV+G9H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268119;
	bh=xSVCH8q3bYwB+Yw6YEkOeYsz+w+EQYZDq0GLD9Jutug=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=iUpzdf/41+FVEvpI0PkUxaDFL2ZlLFe3554lcnV3Ul3Ar1zA2nyCncOSvlipEvI8+
	 XE/wmxFEIcfQbry65T+D0MKTr+BRG6AMFgcj35XlNC4kqPAgbDhlA4fdUQ9XKNBIyr
	 9RB8CebtH3dUqhbnX4ya/jRzOnuMIBM9SgRGOx7IMbJHRvShXh9qkB0A90SxwtTObH
	 ExcIh03bDvdfgqf8j8sVb2ViGylRmBHyWeMFgoJdeiDMGzMtbBiR8kkGal0vXSdfkA
	 ffCsAzmlDu+XwiB5G6JIpkKVPPwT13cx9c2+pjPjS0m5PzTNn+D4NdfvsaaFvrFJUw
	 AZ5PIsXd5CuIg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D94864A182; Mon, 14 Dec 2026 17:08:39 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268118;
	bh=xSVCH8q3bYwB+Yw6YEkOeYsz+w+EQYZDq0GLD9Jutug=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aylV+G9HN9gfVundAlzcpiYxou3aDTq6h3O8UR+T/GTEmV14odcwIWWegPWOniXoN
	 w1/a3tYagPt2PVjhO/iuo4wS0kd4V9kXCd7QEi8RPA//tUYI3OEB90IK9aYSixtQlX
	 3AFG87CvkODOp06qeeJXwowHgy+/7Yw4UWAkoZWzbdLPMOVgK5sBnEY4bHAPM0E8l7
	 p+baySZmGJIwDpA5sKqTQL7GtZ0ycC1DN8nxHXOWrzmEi4goVaZS+8uqlXnQBjFXzj
	 CigM9w/tvLxc/4CNBKFQNUGzIhmU+L8RarwD9tHV2YD8g3lFn97ZKJ6yGy8lcuoSPj
	 Lr1oEs4Cqn+aA==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 937564A16A;
	Mon, 14 Dec 2026 17:08:38 +0000 (UTC)
Message-ID: <09dc97db-c5f8-4890-ab0a-ecf6152b4fb0@birger-koblitz.de>
Date: Mon, 14 Dec 2026 18:08:20 +0100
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
Subject: Re: [PATCH net-next v2 0/3] net: usb: ax88179: Add support for PTP
To: Willem de Bruijn <willemb@google.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, Manuel Ebner <manuelebnerli@mailbox.org>
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
 <willemb.3179fd2de9f7@google.com>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <willemb.3179fd2de9f7@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 13/12/2026 5:15 am, Willem de Bruijn wrote:
> Birger Koblitz wrote:
>> The latest versions of the AX88179A (AX88179A_HW_EC_VERSION >= 3),
>> the AX88772D, which shares the same MAC as the AX88179A and merely
>> has a different 100MBit PHY and all versions of the AX88279 support PTP.
>>
>> This adds a complete implementation of PTP for these devices. It was
>> tested on the AX88179A/B, the AX88279 and the AX88772E as a latest
>> version of the AX88772D. It was cross-verified with an older version
>> of the AX88179A.
>>
>> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
>> ---
>> Changes in v2:
>> - Move all length manipulations of the ptp_info SKB queue with TX
>>    timestamps into producer context to prevent races, age out stale
>>    SKBs and cap maximum queue length
>> - Use index i to access ptp_info buffer instead of reading 0 element
>> - Fix error paths and resource cleanup in register()/unregister()
>>    of PTP data structures
>> - Kill work before suspend and make sure URBs are also killed,
>>    re-enable work only when link is up
>> - Use SPEED_* instead of ETHER_LINK_* on AX88179A timing
>>    calculations
>> - Fix endian converion of 32 bit writes for the PBUS
>> - Use BIT_U64 for AX179A_RX_PD_PTP
>> - Fix off-by-one nanosecond carry in ax88179a_ptp_adjtime()
>> - Link to v1: https://lore.kernel.org/r/20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de
>>
>> ---
>> Birger Koblitz (3):
>>        net: usb: ax88179: Add PTP data structures and definitions
>>        net: usb: ax88179: Add PTP Implementation
>>        net: usb: ax88179: Enable PTP
>>
>>   drivers/net/usb/Kconfig            |   1 +
>>   drivers/net/usb/Makefile           |   2 +-
>>   drivers/net/usb/ax88179_lib.c      |  20 +-
>>   drivers/net/usb/ax88179_lib.h      |  10 +-
>>   drivers/net/usb/ax88179a_devices.c | 173 +++++++-
>>   drivers/net/usb/ax88179a_ptp.c     | 883 +++++++++++++++++++++++++++++++++++++
>>   drivers/net/usb/ax88179a_ptp.h     | 244 ++++++++++
>>   7 files changed, 1318 insertions(+), 15 deletions(-)
>> ---
>> base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
>> change-id: 20261129-ptp-5cc2670802f5
>>
>> Best regards,
>> -- 
>> Birger Koblitz <mail@birger-koblitz.de>
>>
> 
> Patch 3/3 fails build_allmodconfig_warn with two new sparse errors in
> drivers/net/usb/ax88179a_devices.c (lines 1188 and 1202, restricted
> __le64 * vs unsigned long long * comparison), which also blocked further
> nipa checks. Please fix those sparse errors in v3.
> 
Will be fixed in v3.

> pw-bot: cr

