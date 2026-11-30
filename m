Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015936;
	b=Is1vQlo4xp1o3EkdMXqL/2fjn3OvivBvImF9+IVOYit+ilb088qO9rO4MlEhi0f55Zlg
	 F2VSI7MpID2WNR5Oz5eRywzHYfd2KPMrJqJ9868hY6xDvgMzRA2m/pcMBrnJJ/R4H5uDB
	 lfPLh+nnLEsN3ym2kN3RuKeH+/PoQKZyOW1WjRzE4mgQ72ihNDhO+yE6IOBX/y7pMqTCk
	 d316dhoKbjgr5OSO0UCtXDi/7sFRJm+xXm63FiRervIp3gM/0L4lGXexxYxMovhx6f0xq
	 9y1NhjrO94zOKcVumMyJdHXThvreWaodqUuRxN+uXoOzYSVy4gz/KkoqUrGfIaFwJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015936;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1cWiS8a+ofvBspm5MTsRZBtlHnE06r8jqcmF/a92o+Y=;
	b=pedVrdgcWIFxLP7v4/3xv+MW+cSkNRa7pF2a2ElGefYra6+79NeE4CTV6tN1Bmaoajf4
	 WtjhNZryMjogigJlT0fQ/URsNYFqtfI+Mxkhlt5YUiCdKMlUaoSDF9Q5AtGGlL1dDUBJh
	 aPqo+QAtciTpEKFuL12XAYDM/F6gAjSXYzcvpzYQ/stwVPbKEXx39aDdLZxjKcZE+HXb2
	 UGe5selnd1F6rSeKodCYr5j8DXF+hrq908CziiUU/zs9TIT9+fK7sPN1z2PKFEjOG+hzu
	 NSAxYMdHvEFs0fkImlsnlAB9h7bOGzmWH7o3pBV1iqGtSolR4V+Owd1NupZSes/wJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=seLDYZCt;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="aB/WFlv5";
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C785606A32C;
	Mon, 30 Nov 2026 05:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C785606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=seLDYZCt;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=aB/WFlv5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796015928;
	bh=OBPiT8+RqCRFmd+ZeVKdMdV6YwnXI4golnET9D66j3E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=seLDYZCtH9XthAjUII1+cQ2T+gjQsXyN9ypa2P5FxlSox25W7JrI6Hmqgy2bnu/4v
	 axBmIijfy47L+rZsfDSssphWlbjyW7G577fpN3u62A3NvrmSFa20jEe48CqvUX3Z6y
	 +oBgKDACmeKJEZlaULb1sb1wiZsowuxyn2l/FGaLGIxOr3j+GZP0SM8bBWF/Ia9ZW5
	 bHNnH4ix20c3HJVamKXN2kzTjGXAisFePINrgQ1wsIYUujArQezn92Uzx0AhAO6yrR
	 SstCuTqzAEawPjT/xJAf7e8rLfdBzSrBMl6Rd9BWs3G6H421tuDZXvIUKXW/AavjqE
	 auPj947iUK53w==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 2826749B6F; Mon, 30 Nov 2026 05:18:48 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796015927;
	bh=OBPiT8+RqCRFmd+ZeVKdMdV6YwnXI4golnET9D66j3E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aB/WFlv5SIUY1gh4blv9qwo1jGmTWoYc8pZRu9nUT5WVZJIFpLT/IoQCdXKs6mewD
	 LbzxpRLybJAiT5KrKZuH3wZoR4LmCph5EOWDXxOcXVWY7esJgV7tgL4vsNQzsdVWyb
	 HZusnm+VANvk8Ak5LpOEkwb3fI0tQK3lsdhR1xLnFH+kv3hEPnySQqm18JosHxJXUb
	 lu888XVxWF1DCz9dtojh8UyzAGmzMHxkXqVW8P5YSElxcaRbb6aucAfA/OU63w9j/z
	 NzFzrfDyD3vIayIDWrX54YfVBRKWbl2SxBiNlSsdkEpPd1cXwEtsFPyeYMkvVVAF4W
	 jIWzBZBMiC6tw==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 2769E48A08;
	Mon, 30 Nov 2026 05:18:47 +0000 (UTC)
Message-ID: <fdd8ca3e-6645-4cd0-adac-bf81186a4d05@birger-koblitz.de>
Date: Mon, 30 Nov 2026 06:18:46 +0100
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
Subject: Re: [PATCH net-next 2/3] net: usb: ax88179: Add PTP Implementation
To: Manuel Ebner <manuelebnerli@mailbox.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-2-8148c402beaf@birger-koblitz.de>
 <b566b5c43c755cb5316fcf004795ad483395011c.camel@mailbox.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <b566b5c43c755cb5316fcf004795ad483395011c.camel@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Manuel,

thanks for reviewing!
On 29/11/2026 7:31 pm, Manuel Ebner wrote:
>> +++ b/drivers/net/usb/ax88179a_ptp.c
>> @@ -0,0 +1,845 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +#include <linux/ptp_clock_kernel.h>
>> +#include <linux/net_tstamp.h>
> 
> Sort headers alphabetically.
Will do.

>> +static int ax88179a_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
>> +{
>> +	long ppb = scaled_ppm_to_ppb(scaled_ppm);
>> +	struct ax88179a_ptp *ax88179a_ptp;
>> +	struct ax88179_data *ax179_data;
>> +	bool neg_adj = false;
>> +	u32 new_addend_val;
>> +	u64 adjust_val;
>> +	int ret = 0;
>> +
>> +	ax88179a_ptp = ptp_to_dev(ptp);
>> +	ax179_data  = ax88179a_ptp->ax179_data;
> Here's a double" "^^.
Will fix.

> 
> Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> Thanks
>   Manuel
Thanks a lot!
   Birger
