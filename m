Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181252;
	b=As2ID00k1UtzTjGXn4VsoQw8dvM2U8yRIZqBhGjFQquxqZuloavxY5DJVvl5FyGUQuLT
	 7dlRxMLDXPFyuPig+1DJhgwIiPhOZmRhsygihOSp7/E+siKh6X8WXJSyx7ajnCo7K2OeT
	 V0UZtxZc6BiXYAO/UFnEpSDMJGI6PBE2kmBG9uvUQQJqh8NMGDaY1DF1G5Gm7no+WvHGU
	 E3hK78lzVpTm1vVUe/xzjaLLJg2jSCMG8xYWIca4DGJPBqnpFCoK3S3xhG7s2/vFfH13H
	 /mhHEmodm+XQ2v6J/xS0nkVr5VrA7QaEniYSy5sff1bVTL3CGfvybjPB4CPs2XexzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181252;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JxUfPdLZg1+V+Tsj1VAC1agltb+T40E6QxTA/8W06cA=;
	b=GJzaB8wDDg2PCaF5URLNvnzW3r3uvnYdyWTtgImkKQi5K9/HRGmsuyNEMtUQm2ikplYN
	 Zbf+XA1SCDHJ1SNiAZ7sICOUytsei0wnkCJBJj56KAczyX3OCubk46QFRVwdFo+yP0aW9
	 aJSEmT5mJR8tzAn1e3qUM/RBWAo44Ssetmd/MburuMvf7RoTc0/BS4MkTGQKKPvh2uW1q
	 i8vZemFFk8CBxGPavh52FkxYBtzwb3fwG8r3/UjeZtTY+mc8Z/8W0/bXQVvU84IwkCgTw
	 Ap0IQ4X2keB1oKCf8pOKizIrppebVEnEUOfmCCSrHL39tKDymo5KnU+vHJvrjCumkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNtAw+Pe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ADD606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNtAw+Pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D681F01562;
	Sun, 13 Dec 2026 17:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181251;
	bh=JxUfPdLZg1+V+Tsj1VAC1agltb+T40E6QxTA/8W06cA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DNtAw+PeS7sCwDIAwUJmtxmpgxdyUZvquj7NLKaUeVOmTqFxzADZZ5IUWIl+xgCVx
	 7EtBuOsceJwSXAqUK2sBV9JSnutAQcznz92MSNMrA1KlBelzc13D6FINexrUfojPnM
	 P4QzMCx2hjzu3BJRKT1DM43V3kfS/tMJLX4elSDzsn0MFJecOwmSvWEo15dgSCGYK0
	 wiDhOawLa603lMfHS74pURAU0fFT43is/aNC4fQ8uN0/O6PPqisHS952ogNS813F6V
	 5eV5EJWJ5Z+gdPSlZ/bi8OROuMZOpmSrnOjBcE9HVAwKjStjPA4pUsLAMDcgCZ8M0u
	 9Otr7FSLB/hBw==
Message-ID: <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
Date: Sun, 13 Dec 2026 11:00:50 -0600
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
Content-Language: en-US
To: Philipp Plocke <philipp.plocke@delta4.net>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:23, Philipp Plocke wrote:
> Hi Mario,
> 
>  > Can you try turning off 'wakeup' in sysfs on all your XHCI
>  > controllers? Does this help?
> 
> No, unfortunately not.
> 
> I had already tried this on 11 Dec (run "B" in the table of my mail
> from that day): with power/wakeup=disabled on all three xHCI
> controllers (/sys/bus/pci/devices/<bdf>/power/wakeup for 01:00.0,
> 06:00.3 and 06:00.4) on v7.4-rc6, the machine still resets and boots
> again, reset reason 0x00200800.

Can you also do it for the items in /proc/acpi/wakeup and see if that 
improves?

If it does; can you try "just" /proc/acpi/wakeup changes and see what 
happens?

> 
> Today I retested on v7.4-rc6 and additionally disabled wakeup on all
> USB root hubs and devices (/sys/bus/usb/devices/*/power/wakeup; on
> this machine these are disabled by default anyway). Two runs, both
> reset and boot again with the same reset reason.
> 
> So far only unbinding 0000:01:00.0 before poweroff avoids the reset,
> and reverting the 6.12.y backport 1ea683080998 on top of 6.12.120
> fixed it.
> 
> Happy to test a revert on top of v7.4-rc6 or further debug patches.
> 
Yeah; if you can please try the revert on latest 7.4-rc I think that 
will be the nail in the coffin that this is totally a regression from 
that commit.

The problem is I don't think any of us understand /why/ it's causing a 
wakeup from S5.  If we don't have an answer in the next day or two we 
probably should revert.
