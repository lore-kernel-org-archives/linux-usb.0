Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.26.158.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499855;
	b=ifyRdr+I8iLcFbXTBEennlGXMI5Sqw5kcreZ6MckNZfpV2DIyOcjd/5TGiCkXpWuXb1z
	 ghc8wOtZHh3Q67mlmMk84hsCbD7nfBX8ZH5WrUTyRahVjFtZ5qsPPVFyw0QE4LdfTA6lj
	 pazMfbefhISzFktVf7vcItPmmELVWhKRB962iCHVXtsopEkqExuLkjmJNPE+7+lreELu2
	 eAM3wGNS6z+kDyYvSDV0pEJQ++tSxDIC/+dmtNJT0hbICvCOHD6TjA40p8h6hpzcYsFmM
	 GKUKqXhXAaj9ESlR5CeZINeZOFua57RWMo7UkIjuhoeDno8MLEKCqcmkRwxQ+gK6f2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499855;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=c+i8WlOdmV0zeVT87UdsVcokn0Pm3lajBOcqUKPZG+w=;
	b=pIX6WA0RlOLQAx4JbDic4Rf11xZapRBoUA675q5m5hD4S4Ah9nu2uV5jfZ0JqlIV4Vax
	 OIRv/lmGTD5X2q9DNYFV4GQx3SI2ri0gtII3Umj4j7Sf6E4iJKwkjNeLmAz/q0R6dG+dR
	 VFmBMTQzfdeKKETC/9WZ8vDFCb8+PEkxQILHbWyTlk1cW2KRS/bFAx5DIbe9BvTA+46rd
	 96wU7NOzBNUITLmzCL4RwnJCkXZizi7zXz6llEGuJsIJrfAnbDyHOZWwDGaAdYCJjoUcO
	 OTiyd7iKwSM0wIlUfmtZEfZMFSrGKwXrxNP+9zZqjhG2C3STFmFMjodL4w+Jcywgh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delta4.net;
	spf=pass smtp.mailfrom=delta4.net;
	dkim=pass header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=Daxgtzr1;
	arc=none smtp.remote-ip=193.26.158.167
Received: from mail.delta4.net (mail.delta4.net [193.26.158.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEC4606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delta4.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delta4.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delta4.net header.i=@delta4.net header.a=rsa-sha256 header.s=dkim header.b=Daxgtzr1
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4339460B04;
	Thu, 17 Dec 2026 10:30:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delta4.net; s=dkim;
	t=1797499851; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=c+i8WlOdmV0zeVT87UdsVcokn0Pm3lajBOcqUKPZG+w=;
	b=Daxgtzr1KzQS1FiCJjIDJJ8BumB2zXuIylel46YMRiH4AEk2qL9XY3uPQbjxyQRvueSCSd
	u7EXzsFopeNy26ESzBeeGpPLa6rL779rPeRlUrRd0OLSdgDsYgT5NbgeSL6+vt3bxgGD9T
	MRSg3BpfwQYK6XnyagVc9bsOE3PV7vfgd/cbstt61ZV9dHCEAqGK4OFjSfE5JvYgKJq5lf
	vFTihQQMhCDuTyNnYGB4xtwemVlpn8maMukRdUqIZkkSlaStgHpuy9O8/1LH47WLDmcVsS
	dI9whaGo8bBRqdhuwW9tl5hI19VGWZcfi9skYnu3U7GYwSr81jq0F3wex8s5GQ==
Message-ID: <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
Date: Thu, 17 Dec 2026 10:30:48 +0100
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
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
 <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
Content-Language: en-US
From: Philipp Plocke <philipp.plocke@delta4.net>
Autocrypt: addr=philipp.plocke@delta4.net; keydata=
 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
 u3N7n07B
In-Reply-To: <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Mathias,

 > If you have time it would be interesting to see what happens if we
 > force the writeb()

Both variants warm-reboot on poweroff.

I applied your two changes on top of your earlier patch, plus two
dev_info() lines that print USBLEGSUP and USBLEGCTLSTS again after
the handoff block (diagnostics only):

v1: condition replaced by
     if ((val & XHCI_HC_BIOS_OWNED) || !(val & XHCI_HC_OS_OWNED)) {
v2: v1 plus the writel(ctlsts, ...) right after the USBLEGCTLSTS
     dev_info()

Results, two poweroff runs per variant:
- v1: 2 of 2 warm reboots, the next boot starts about 30 s after
   poweroff
- v2: 2 of 2 warm reboots, same timing
- reboot: normal with both

Register values, the same on every boot (01:00.0 / 06:00.3+06:00.4):

                   USBLEGSUP              USBLEGCTLSTS
   before handoff  00000801 / 00000401    c0000000
   v1 after        01000801 / 01000401    e0000000
   v2 after        01000801 / 01000401    20000000

So OS owned gets set on all three controllers in both variants, and
afterwards bit 29 (SMI on OS ownership change) is set. Clearing bits
30/31 beforehand (v2) makes no difference.

Together with the earlier result (write skipped, clean poweroff),
setting OS owned on these controllers is what triggers the warm
reboot on this machine.

Thanks,
Philipp
