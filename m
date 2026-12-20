Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785466;
	b=MmyPps2Thc+mDgzkARfqrRYfhvy08bp6Q8ZkeoNSmjVAO95kSchKyIfzQxvKtDbGQmac
	 KxaeoRqC4+rIKD08c3M9JJfJfeS4xpW8lFq+utnz5EeyYL5y/D5zaexTHwgoosu5M6PEk
	 xVrN03PHiiRMNOXuUersNGNM7dV8KXhbyaTzDwQL44/XQ/MswnkgwUkHlD4kcPS0lh5vS
	 4FDfkSsQm0LBD0GDDvOyPQVGovs96N183b7dxxb3dRY2bL7oWunB1ZmOcWpwae2UJFUKX
	 fQgYSaUMQurBvcUROvgzCWiFTV6o0aMNdacI9a+n5SFhgfk6GLPxsWTPMNjqB0a4nDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785466;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EfVWmciSOVGecEZDR5hBZ9Va2yrcfbJn353UpJjkOHU=;
	b=028yMUMwZS3K4mOcH7E6fd+Qch3rv4rjxvqQz435/ywK7cPd+32hEXpeSruTffbjvBlI
	 FmpzEdhu+F4nJ01WUWwlaQUmPxDspXT1hY8iWZZbN2pp0vWY+GAd8CKgGEKkatwFIBd5o
	 KlU3MoKv+qE54+YKKW3EuBPdYhLWix2KC/K+TMzAy6W2dzdXo2+d69xCfWX2v5SPk4amf
	 zpjSEBIGJ9y64vmfWGT0waic3DqPJMIpiT3ecgDmT1A0ftyoQFNlII2yRex1mrRK2NShk
	 g/aSCX82CaO+K/BVXLIYHLk52UuJrANXaUbJkfIX1u8Gz/vPc8OlyF6hYORurCeVMKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Ikg9dVzB;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Ikg9dVzB;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0C0606A31A;
	Sun, 20 Dec 2026 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Ikg9dVzB;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Ikg9dVzB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797785457;
	bh=fr4eUufJH1tY0Dzf/vS6aA6vkvMUeQGt8ew6Ha2I3ks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ikg9dVzBjNnQ4fQ10+elpqizRY2KitBF2kHXAEWkuSkFRwMsV1+QvPDQQwjpjdjgw
	 noS7AaS+c+c+HEkSmwebF3ChYG0JmOIQuc4GYj/TZqcqpyceZNRaFieQlf05jB/MH8
	 oZ+KMd5g3vzEKp/gfW0STQjRlyWNworh7YQlQGU2QFOhCA2kBsO18Cog313MJEY5qu
	 v0/A1Bf1ALp2XiK2U0G+Hrs0zWJ/tYk6iCzRHGiY0OtLARAFZEddY+rlMO6dF6EjLT
	 Bgazrrhif63lnjQtFHtoNPLxo3tbL483JUyuF11cqp4GWvA/zMyik2lMjOReD6ff3w
	 C0Scz19befNrg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id ECEBB48FCA; Sun, 20 Dec 2026 16:50:57 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797785457;
	bh=fr4eUufJH1tY0Dzf/vS6aA6vkvMUeQGt8ew6Ha2I3ks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ikg9dVzBjNnQ4fQ10+elpqizRY2KitBF2kHXAEWkuSkFRwMsV1+QvPDQQwjpjdjgw
	 noS7AaS+c+c+HEkSmwebF3ChYG0JmOIQuc4GYj/TZqcqpyceZNRaFieQlf05jB/MH8
	 oZ+KMd5g3vzEKp/gfW0STQjRlyWNworh7YQlQGU2QFOhCA2kBsO18Cog313MJEY5qu
	 v0/A1Bf1ALp2XiK2U0G+Hrs0zWJ/tYk6iCzRHGiY0OtLARAFZEddY+rlMO6dF6EjLT
	 Bgazrrhif63lnjQtFHtoNPLxo3tbL483JUyuF11cqp4GWvA/zMyik2lMjOReD6ff3w
	 C0Scz19befNrg==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 1B64B48E25;
	Sun, 20 Dec 2026 16:50:57 +0000 (UTC)
Message-ID: <f2b15206-3e24-4337-bb96-09cc40676078@birger-koblitz.de>
Date: Sun, 20 Dec 2026 17:50:44 +0100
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
Subject: Re: [PATCH net-next v8 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, Benjamin Larsson <benjamin.larsson@genexis.eu>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
 <20261220082831.57b7f2f8@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <20261220082831.57b7f2f8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jakub,

thanks for looking into this in person!

On 20/12/2026 5:28 pm, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 13:51:55 +0100 Birger Koblitz wrote:
>> The AX88179A-Chip family supports reception of the FCS
>> at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
>> flag in the USB-adapters RX-controls. For AX88279-based adapters,
>> the flag has already been always set in order to receive
>> complete frames, however, the FCS is not necessarily usable, as it
>> is only part of the transferred up-to 8-byte padding area, and for
>> some frame-lengths only 2 of the 4 bytes of the FCS are transferred
>> to the host.
> 
> Looking quickly (trying to wrap up net-next PR for 7.5) - small races
> remain and the spinlock type/consistency is new?
Indeed, in theory, this would be it. But...

> > Earlier bot raised using ndo_set_rx_mode_async, maybe that'd be a
> worthwhile refactor avoiding all these locking problems completely?
> 
Yes, that is probably the much smarter solution, but I followed the AI 
into this rabbit hole here. I believed it was suggesting this, until it 
didn't anymore.. I will refactor it this way and resubmit for the next 
round.

> Either way, not enough confidence to make 7.5, sorry
Me neither ;-)

Birger
