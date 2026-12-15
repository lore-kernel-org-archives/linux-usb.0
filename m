Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396544;
	b=LVNm1tRHNBiF2inXR0uHi20SV+O2Tau1qunYhHagVnqKDkLcLSTWanDKeKTnQVOKhpfB
	 +/4l/h2ENqYPiGCGP65nmYhvwDReA6WTfQAZCOdhnrgNxhH8NbE0AkqtuX2Om1VkYS1V1
	 g1HwbIi5s9v23EU+YoRCnAU/oTK8c3RLthBzROzhzOdWWdnUb854yLJMsDRzcjtKRYVsB
	 BR5uR9MbQcbQsDj7cko2+F5kTmgJn4fFShVngjAS302682BDfq7pN8HtOsqHD4wc8ZuJf
	 WBI+JJ21ymIa6QDSy/HDN2bHkcjexL5YhOiBfGjbmC/mxpuTxn/Qr1FGSkEh8Y/tJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396544;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=Y/7ocHTvasp/2dz+074EB2Ryi0ZA4vp/hTK3/FEN5jk=;
	b=Ico20mt9zlBKewwS0+axXa3JCgoXhvlYeicYYuZ9QL+KF0wWfChKTRuD2e+MF5ittBLI
	 eaFJJsJbheJKsVtjd16FQxLEuyY47q6B0bQWFjcvWoZh9BYeMtyo8+YrsXF8lSthC09fo
	 G3m+T7czG9OFDWMU3GYwWdqzABQ7k9OfwBdcS7c24RdoW2jJ9scd7M5o1mRYO2LPwyU/F
	 JEz70nOndf+8D/tGlQ/FXtPJ/n6f8bzQ/AZMnk45JJrRkenRKyHOuTA2TsZlj28o5MC5S
	 ZkOoQcuXFPv4uyphacXCq5dC+8ogzYuBDDNL7LOZkTx+R6DMX3eE7J8/LPplyP9vmdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ydw13e3q;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97022606A32E;
	Wed, 16 Dec 2026 04:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97022606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ydw13e3q
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jq1f420K7z8vZY;
	Wed, 16 Dec 2026 05:49:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797396540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y/7ocHTvasp/2dz+074EB2Ryi0ZA4vp/hTK3/FEN5jk=;
	b=ydw13e3qaqvCOxlkw1eGO3ldDsuJs8vj0y9Tm3LUwV7iunjCKstVvVb4V+MiBXkOv5TVAt
	u26URyIwtcWXCALsy2mSYisIsNomNLNZWR1XfaeVj/WNeKHG/dISqhjxHq/zbb1a0gTg/u
	xYc+d0kwdowSWxsQPAVfCioRpC5r0kZgnO95mhxcZpxoNLHy2Q1pa0fhg9QUOCQOQaHM+T
	3ajieBGeO704QeCTsrY7vqjq42sDWbJ/GD/j/fpKgR6gSNg/+hEu0wk98N1kl1zpqSzLRr
	TO8y6pMdPVF7EdJfD7zjGuNC2K1oruXMZhqGUg8aM9BpJZ/zh2Yr7jzvyOXsIg==
Message-ID: <19421525-4faa-4809-b488-680f57a16b16@mailbox.org>
Date: Tue, 15 Dec 2026 17:02:29 +0100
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
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-usb@vger.kernel.org
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
 <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
 <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
 <adfb3cee-aaa0-4ba7-9c74-09e5e9b17bab@app.fastmail.com>
 <630bf24c-dcb4-4899-ac8b-fea9b255d28a@mailbox.org>
 <394c0e3b-a3d5-41ff-85b3-9cc42b10f23f@app.fastmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <394c0e3b-a3d5-41ff-85b3-9cc42b10f23f@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 42bb01587f6e9287ec8
X-MBO-RS-META: bp1mj7sznfmqtjy5jocmmuax5cuww5n9

On 12/15/26 9:25 AM, Geert Uytterhoeven wrote:

Hello Geert,

>> It seems we might have a problem with the remap driver though. In case
>> of the remap driver, the module clock gating is handled in the power
>> domain, while in the aforementioned example case, the module clock
>> gating is handled in the clocks. The dwc3 driver requires the module
>> clock to be ungated early in probe, which it achieves by enabling the
>> clocks in its probe function ; but with clocks ungated via power domain,
>> I think the driver needs to be patched to force-enable the power domain
>> early on too ? Is there some mechanism to achieve this (we cannot enable
>> and use runtime PM since not all of the components used in runtime
>> resume are initialized yet) ?
> 
> If a driver needs to work on a variety of platforms, and power
> management is abstracted using Runtime PM on at least one of these
> platforms, it must start the device using pm_runtime_resume_and_get()
> before accessing any hardware components.  Manual clock control only
> won't do.
I sent [PATCH] usb: dwc3: dwc3-generic-plat: Assure PD enabled during 
probe , which should address that for the generic glue.
