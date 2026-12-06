Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.253.228.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576739;
	b=hDnvUFylo64Qa7Q5DTuvKe0WKVIiZwQSs604bTsE1p89ig56zXp0/wt8pMNL41XHwy1z
	 AQz2eeF7DMZfgEsb6UeQAPappaQCnZP674boWTHwhP4YjsHpiBTGbHleVXYIIMGY7EtRt
	 qKqWojN79JHixRcZiqnR8qn4iSKHomlDWDprTP3XawlbbFTMSJzJM9kKmoOUyfpSVP590
	 GHqkE/5oUjdFVeOhhy24PYmMy6+eBFdljG+Spdk8juz7dbBxwfXSu1H9pm/fG83uoZae/
	 n/gDLo8hy/Xri9wSDFbc4XIr7LZ53n9AqOYjl8EG1lOBhJ4UFoD1I5926yJODVeShEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-purgate-server:X-purgate-type:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=kgAiiV9huLF2DolFB0RuoE1jNVOAhOdw23q+r/1A9EU=;
	b=gA8oQ+RfNpJpitJ9qM2XEeEoFk2OkuHsWryYM1GoU7DzccgSg6HJ9d4wTU5BKCnAOlmc
	 ywf7+N2X1jY+cpbh8mU4c/E95Dv5nChK9u2hemgNCuWEYL+p6WumliiC2hTbkCWH3ihDy
	 416TXgrWmtqnuFAQC4ZiDkin80DAmQlbzlqO/NlB6/BYV9bIdbLQ6fKKsC/dNvUHhRp8g
	 yeZGEozmlQNOvRWHwKy4bpUJtTqPkJLZtHhH7hRiHXGBgnakF4Dlj8CN8Ns6WsxpkymD4
	 3NQyj4aph0LmQxPBVq9UO1u1UE9iKp62GFR0YlfiP+2P/9SPqBht5yqIgestUNmGCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arcor.de;
	spf=pass smtp.mailfrom=arcor.de;
	dkim=pass header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=q8s42Zpd;
	arc=none smtp.remote-ip=145.253.228.165
Received: from mr5.vodafonemail.de (mr5.vodafonemail.de [145.253.228.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2621606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 17:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2621606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arcor.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arcor.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=q8s42Zpd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arcor.de;
	s=vfde-mb-mr2-23sep; t=1796576730;
	bh=kgAiiV9huLF2DolFB0RuoE1jNVOAhOdw23q+r/1A9EU=;
	h=Message-ID:Date:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:From;
	b=q8s42ZpdPkTAkVu4fhVt13LWdxXfR3CU4AE0d8zpJTL7FRH0BwRLpC0kbHJnDkM6G
	 BJVxvSypBshxjEwLZu8lcQbYftconmfkbWqv5V3xRXkQDLQJbd2b5g3o4fo+TsNaf/
	 GOkq9oLkZ+7JD4iVR2tm+LwG117ys9ThtknmC2xo=
Received: from smtp.vodafone.de (unknown [10.5.0.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mr5.vodafonemail.de (Postfix) with ESMTPS id 4jjBSV0TG0z3sTf5
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 17:05:30 +0000 (UTC)
Received: from [192.168.178.20] (ip-178-026-190-087.vkd85.pools.vodafone-ip.de [178.26.190.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.vodafone.de (Postfix) with ESMTPSA id 4jjBST6B9yz904x
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 17:05:26 +0000 (UTC)
Message-ID: <d9e4e013-fa0d-40cc-ada4-f0ae293a51e7@arcor.de>
Date: Sun, 6 Dec 2026 18:05:26 +0100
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
Content-Language: de-DE
To: linux-usb@vger.kernel.org
From: MG <noems@arcor.de>
Subject: [REGRESSION] USB: Avision FB2280E (0638:2a1f) hangs during power-on
 initialization on kernel 7.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-server: smtpa03
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 1148
X-purgate-ID: 155817::1796576729-4D7993FC-A1992223/0/0

Hi,

I would like to report a USB regression introduced between kernel 6.8 
and kernel 7.0.

Device: Avision FB2280E flatbed scanner (idVendor=0638, idProduct=2a1f)
Distribution: KDE neon (Ubuntu 24.04 base)
Working kernel: 6.8.0-155-generic
Broken kernels: 7.0.0-43-generic, 7.0.0-44-generic

Problem description:
When powering on the Avision FB2280E scanner while the USB cable is 
already plugged in, the scanner firmware hangs during its internal 
power-on initialization (rotating bar on the segment display) and never 
becomes ready. After ~64 seconds it disconnects and reconnects repeatedly.

dmesg shows:
   usb 3-4.2: device descriptor read/64, error -71

SANE (avision backend) subsequently fails to open the device with 
"Invalid argument" (-EINVAL).

Workaround:
- Unplugging the USB cable before powering on the scanner and plugging 
it in only after initialization finishes works normally.
- Booting back into kernel 6.8.0-155-generic completely resolves the 
issue (power-on with USB attached works without any errors).

Let me know if you need full dmesg or usbmon logs.

Best regards

Matthias

