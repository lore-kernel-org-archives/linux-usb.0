Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973083;
	b=TzOcn01oigNjfcd4nOWbnDkYhBTrGINyrMk1o7xqbG65H5kGJ7v2o2uRXYSQAOB1LD+8
	 5NwUu7u8NCERUYgdQ3247BfCxGTjEETbPKNmYXOtPVed9MB7QMce+iUjV0RE69aui46Jv
	 f7tIXI1DJy+E460IH2H8GrJySVhnyvbAFHiznOBDDCsfNAPTk1EVhJbkKuk3qGnK1Vl/I
	 xvtDNfi1YhTJYjosbVg93SoId18nyhVMtofarvt3PpfGnd7hUEKTOCvbKGFgL7q02cjdh
	 qEK9gsnfPuE8jEu6qMKlWy1ObPbb0YBhgTTpedUZKXH9OnhpLiaRF4oyzEuyxzCZqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973083;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iUu2UvNy2qZLti0RzeJSyRF2lqSD/qa1bqO5FG9kl40=;
	b=PJc65Xh53OxfEVS9uaFhRjm/jTJX4aKn6uLmoFrLLNjbMCBxO77IZk5LqCtZEBCnY+hO
	 3sLvh255rhT8rA28xkYtfaCLP0v3bCtQYp20rnjng3DDfj2KQGbSFzxjQUzlOMs8S0z/I
	 Ur+gBQ1fkpursIVDobf66139od4cBVuZvSv7lZosvt+FstvCSIF4W4DbH2CUd9SqOgMGj
	 0l7JTJRXYQrSFie6vfSIncut8JMHll0wB6cgm+u/YanMoOqdr/X5QTrnkTxeykobJRThB
	 4hQvtRDSu6jN9RcuPjOnY/Me66WjZemsStOhaPVLP3bd85xer4x/pKRnvREinxjz0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=YBSXNKPb;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=kL5thslI;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D57606A323;
	Sun, 29 Nov 2026 17:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D57606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=YBSXNKPb;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=kL5thslI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795973081;
	bh=DSMZOObxZivjQavPxIF3XrcVdstlQ1gn9WEV78Uac6w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=YBSXNKPbtJVeGdMohNf1LXKsPlN4XWZqXhZQXo2bEl8ZZ1U6nPU/pL58lBEA7MCwb
	 u9pX02fiyKUiBxbGEV9dR05abgxI0Bmr9sHHGzjXKRuAJrTHs7/ZvrooD7t55RdEBH
	 7HpEFOC/P3oBJABK4ekM5EsQC3tjy2PGi7Hzq66cOpoufvnjfxv0f0mi2NNzAZ0IB1
	 8arxuFVVZo0bdTjrBtsYOPjJ4ngy0C22y3HjyEpB6nvqwViBUUdJiFpvn+urzyedw3
	 iq7kOlgnjitvnExJCLltjjwFev+NBJqUV+cVtxWJ85lVD1KVM9hohzNDOexeGprFTg
	 2RPjbxl1aDO4Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 01D1149B6E; Sun, 29 Nov 2026 17:24:41 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795973080;
	bh=DSMZOObxZivjQavPxIF3XrcVdstlQ1gn9WEV78Uac6w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kL5thslIrTJ0GY7R5EMSOfFN0MoXjRu65Q2qMs/sO0SpMmI5Wm/pDA8BDGb98XbXv
	 uyhJMTRlaAYaB9/D3Oa8vAnnzVzZhCR5Y7SE+k01fq4XMffBmvxtPjyR2xo2fGaGuG
	 allSivoeS2sWj94rhMtwFvXe41CXM5sJsRCd3+zIzJKZXPgLZ5G/IBPYGgK7hSecCJ
	 WmUPP7Zv4B6ks/U5DwGFiPz6W+0MO7J5J217WdZMp9bxScQdPfBT6xP9NZyejHQwE0
	 0qO0gyg7MnmkcQ9NzDUQPXIA/N7E26WINiMWxkF9hbetLr2loKsPXBWS1encHbBeWD
	 beJIWBEgrWN8Q==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 001E649B46;
	Sun, 29 Nov 2026 17:24:39 +0000 (UTC)
Message-ID: <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
Date: Sun, 29 Nov 2026 18:24:39 +0100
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
Subject: Re: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
 <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks Andrew for reviewing this!

On 29/11/2026 4:48 pm, Andrew Lunn wrote:
>>   
>> +static bool ptp_enable;
>> +module_param(ptp_enable, bool, 0);
>> +MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
>> +
> 
> Module parameters are not liked. Is this needed? Why not always enable
> it?
I was not aware of that. I will enable PTP by default. That it disables 
NETIF_F_SG and NETIF_F_TSO is probably a small price for users of the 
AX88179A for the extra PTP functionality, and on the AX88279 no impact 
on the rest of the features whatsoever. PTP also does not cost any 
resources when not in use.

> 
>> @@ -182,6 +190,7 @@ static int ax88179a_suspend(struct usb_interface *intf, pm_message_t message)
>>   	}
>>   
>>   	ax88179_set_pm_mode(dev, false);
>> +
>>   	return 0;
> 
> Stray white space change.
Oops, will fix.

Birger

