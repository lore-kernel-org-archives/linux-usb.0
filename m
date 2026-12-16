Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453614;
	b=EP1d6wbl2R38GWGS0jOXc7U+LkNAEsdvkZO38b+m+qIozUJKlKlw1VZ1VAo8HEQ3cMxx
	 0Q1gG40AB/hMXPGGYSzdI30id1/ebVHcKZgm7whHw5GuleHf3Q5BFFWueFFIzO9Swz/QH
	 wLQyTRlsucxwpE3xCY6twiRiV43WGgbRygMZMdLnzUSdc5AL6fKddXZlM5IDpzVk0Pzsc
	 1bNcy+w9eVW0HpEffKloC/jKxNmLWooNwaZwdC7fmfbPo0OKI7oLHe4hV0RVQoc1Hkc+M
	 froqIChWlhBYk9elQhEuUwv7din9nTmHc/p4rMLr8RZwg/hs7LtpXRc1dpV+J2Z2fSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453614;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=1UfFsEnsJDhiAyuAzAAQQ4NCKCb82iG6k4DfibAZEtc=;
	b=EdyNNa1xDEA8VP5NHcS+1Enxp8Tyr1haQoQ5rSL+VijHZlMAS488NSn/C28+ZJ1/IOrm
	 BUdwyhttl7D5rkmqfFyP8V1wMw8OFwd4WR6ea71DGCNUXsg6yslyeVXlthcUERn8hL5w9
	 e5YtSma9B5KA+UtzqWnrYUXaGpGPPqeOBUsnTU5/JjmukDtBx5ST/iAA0R14pvAlCrYRk
	 IufKmsEaP8xaFLubA7Md+DPiKLiAwsSGMHeUBJKyavDQI7p8Yl6TxRv7SXPPluwV91kze
	 ZVDHHh2WxU7yYaMGpu4MYzAUD8AjR973T8pGmy/YZ3pwNGAlSLdiJlIS8lfI5DfaxUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=FAD07XtH;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0020460A2604
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 20:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0020460A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=FAD07XtH
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2DF860C85;
	Wed, 16 Dec 2026 21:40:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797453604; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=1UfFsEnsJDhiAyuAzAAQQ4NCKCb82iG6k4DfibAZEtc=;
	b=FAD07XtH/nDycyv8pVt3BSyxdFET0v/ixUJmr0RSm5xY0Xj7dYod2CFE9QWXg4TYdn5lIU
	uWjVIEdK1Qba5qNEgCvxHZOcyfjGQssFDaNJ7YOYZ0RRrNeFFrZh2vcdKA2bG4VQ3KsgH2
	zCn2H9xR9Vfo1xsLACt51HUrzLHquEVVAhgZUhpHUQJFIc9EiG0eJ43dg5+auLGACgILZE
	2weWQskmZw3mhWawt48FlnXgOLSi1sj/EsNuqDbdSpKRf8Wht3ptgLAnRo2twsTpSPw7Fm
	cUotKqDWuOIXJFmJDA9laY8sAld/wOuH9xvH/ovNiRyiFoNVZFd6RvKz8iPsxA==
Message-ID: <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
Date: Wed, 16 Dec 2026 21:40:00 +0100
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Mathias Nyman <mathias.nyman@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
 <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
 <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
In-Reply-To: <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Mathias,

 > I'd like to see first if the code below could solve the issue before 
adding

 > that revert

I tested your patch on top of v7.4-rc6 on the affected machine (the

patch was applied after undoing the format=flowed space-stuffing of

the mail; the resulting pci-quirks.c matches the postimage blob

5fc7a4007a5b from your patch).

Boot-time output, same register values on every test boot:

[ 0.417114] pci 0000:01:00.0: USBLEGSUP 00000801

[ 0.417116] pci 0000:01:00.0: USBLEGCTLSTS c0000000

[ 0.417336] pci 0000:06:00.3: USBLEGSUP 00000401

[ 0.417339] pci 0000:06:00.3: USBLEGCTLSTS c0000000

[ 0.417404] pci 0000:06:00.4: USBLEGSUP 00000401

[ 0.417406] pci 0000:06:00.4: USBLEGCTLSTS c0000000

So on all three controllers neither BIOS nor OS owned is set, no SMI

enable bits are set, but bits 30 and 31 (SMI on PCI command / SMI on

BAR events) are pending. If I read your patch correctly, it therefore

skips the OS owned write on all three controllers, which on this

machine makes it behave like the revert. The byte-wide write itself

was not exercised here.

Results:

- poweroff: four runs, the machine stayed off every time, for more

than five minutes each, until I woke it via WOL

- reboot: normal, all three controllers bind to xhci_hcd and the USB

devices enumerate

Tested-by: Philipp Plocke <philipp.plocke@delta4.net>

Thanks,

Philipp


