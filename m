Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891284;
	b=gGAJ9GqFtnu4nY7IEqr0yskpRTCEej4r9nCH+cSd1PCkmvMYuHLubkd4DH/9uSqEzAz6
	 x/M37wfHqREvkXZtRlZu4r1xpDrBMGJMZCUK2azkZ+KvPfAugNQgg+ZISNCl3kVDVmUVe
	 A+NrafK3WhmYHh7bC6IWzTjvPhO/D2qz0e4edydHtAChskGQuD1/qOi0ejbxIpMvfvM9b
	 uOtX6bT6sHM8oULklFMH+BXl7xyB5Oi5TuUheyqbKF9MXlyLDrvRlhNoDIidN7/w9n9s+
	 x4vuNmdvmTfPlwzcSs2vifdEc1axrm6ldiFeIRwm1XnzMG+MMA4NyvsM/qXcQVDskig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891284;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7SLjpcETWprEPrnlZI97xk7BIZVlOLvPOlZvCXVdau8=;
	b=QubSCU9XNci7k+cwEQRo+eDRx1bOtNb14JbFe2GJvlZOucSdr38EUOtvNzcppUYTRQyB
	 zbcgV5k4dXUhqblT4/MlNWGzYog3QnhdMej0yDe9hE5l3Ex8pCgun5M9CRA30IqLWkDHp
	 qY0VLmbNDifDfr1miVEXpChtShsIC/TMJqT+QNNo4RxJSDY3mSbG+nf/B/b5PKIpsIsDH
	 h8R79kf4qQDrnbx2Go2oFuhPmUQzP4OcW96KdUQhr6spcFqabYRkWpeTBQXu0H3fSDuQ1
	 d9DN0iEKx4g7BNDQAgw8+qfIsdBaWBq5taQ68tN3m7nha/7AAYuYouAEWZDhtsfOeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=wQuFS2Go;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=IqnzBcj9;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C11C606A31C;
	Sat, 28 Nov 2026 18:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C11C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=wQuFS2Go;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=IqnzBcj9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795891276;
	bh=XU5qbBl58qaqxwK5GiB8Ijz5RbW0xulcr6DqCYinjos=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=wQuFS2GoYitWg0RBFGkC6OIQREvn83ybdoQmUaqN4yVMOw3alnS0d4+Y11cF0vnfs
	 KwpEpFOQuV9ra2zhk99CaON/kG2izkbsT6cGLC64KuceQNdK5w14SJ8s13KimeC6ET
	 2WJjqptUfRmbHn9IwiOwqLmKgENqIqwwFlzvG0+4p7XUChS6hk0Akeo7ziUyWh1eQT
	 z/ytU6xoD3MC6dt3n6J4+3/UE3DfXEOrnNfLwZNPqL1ZSZ7ENGiIruQJJ3A7KeDDlw
	 /q3xzPeFBj/ZjNCW7fSBb8zK87ykYB/AlsifTwPytRmJL3CYUVa5zpwSQGZo8Vnii8
	 tV+BjULx/WcBA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 6B8A749B56; Sat, 28 Nov 2026 18:41:16 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795891274;
	bh=XU5qbBl58qaqxwK5GiB8Ijz5RbW0xulcr6DqCYinjos=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IqnzBcj9w/sUd4wjoxCB5sOCl6U2NOkV1dwebhq0GvMOAeyt99V5F5dWJmQ4TYtFt
	 g00Sl1R6a0/5jT8tDfvLQ/pgvQ1dYES2GijEt2J0F9D97Op7BhuzpGArjL1JadNG71
	 25+LYU63t5K1Ii/YyoyfUGZ6bqqusQe5XiSaqk9ANfca9HwvvL/JYNmOu21vFCwmlD
	 Z4r1Nu3nk283hZStha0L1fsPkQ7ZYqBL/jnaIeJwD9zAHIEyxkd8AWy3UgPYO0Qkg7
	 iRXLP41dcydCx0jE7y+BeDbTVZHT4ANVNSvoHLI9cqKFMLWhrxH3JC5YCPMiRNPJ0t
	 arykHXiRfIOnQ==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 39F6549B51;
	Sat, 28 Nov 2026 18:41:14 +0000 (UTC)
Message-ID: <d7473321-1a7d-4af7-a01c-fd5b8efb5308@birger-koblitz.de>
Date: Sat, 28 Nov 2026 19:41:13 +0100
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
Subject: Re: [PATCH net-next 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 Benjamin Larsson <benjamin.larsson@genexis.eu>
References: <20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de>
 <20261127-fcs-v1-1-0c4ede015bf5@birger-koblitz.de>
 <974f65ed-3738-4a79-a35b-3e19532dd055@lunn.ch>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <974f65ed-3738-4a79-a35b-3e19532dd055@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Andrew,

On 28/11/2026 6:54 pm, Andrew Lunn wrote:
> On Fri, Nov 27, 2026 at 07:36:26AM +0100, Birger Koblitz wrote:
>> Make reception of FCS on AX88179A configuration-dependent.
>>
>> In contrast to what the name suggests, AX_RX_CTL_DROPCRCERR
>> actually instructs the MAC to leave the FCS attached to the end of the
>> Ethernet frame when sent by the USB-adapter to the host.
> 
> Do you have any idea where the name comes from? Does it makes sense to
> change it to something which indicates what it actually does?
The name of the bit comes directly out of the proprietary driver
from ASIX which has register names and names for the relevant bits.
I was quite confused by the name because I had always assumed the
opposite effect. Additionally, the fact that for the AX88279 it is a 
required setting in order to receive complete frames for all frame sizes 
modulo the padding did not help my understanding. Since it is in what 
ASIX publishes, it is probably best to keep that name, even though it is 
confusing. I hope the documentation in the commits will be sufficient to 
make things clear to the readers. Access to a datasheet might be even 
more enlightening, but public datasheets seem to have fallen out of 
fashion...

Birger
