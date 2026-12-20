Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786962;
	b=dXXelGtR/cSXMpSJrSYs3fvo/juzNHBts0P87nLspsg0ScxlyBsN0r/jDNvOGG1RRega
	 rNGPjjuUEZ4OuZXo6L0mL0KDxltHKU4peCzqshrujRQ6AG2XTKXndzR9Gv1GoHaYdYorU
	 YRJRUuGPjSQJKaBIh+yY4CQDPBpKz7Y4YBw7vy+2cOj+92HG4qjH5pEJhr0Zo6xTgEyic
	 ISA5+4Izz/M9OuMvlIhb1BWwRsZYgwt5j6Jlzwfxtn/LCM2xNRzttWGxZpSRYXfweAcHF
	 YdwczopkkGufNiUH+lNZPbqsD/K8pgZNTJRqi2VV+2VuTdqOcFigMM/GFcd+0/EtApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786962;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mOvAv2u0LkYc8+vi7iVxrnO79dJqfwogzdckiOteHDs=;
	b=xhlcSadICEy2Gl3yIw0ooX7VoOh4z7R5IWzrevZSIpRO4KTBVm62khdHJA9deK0bv2xs
	 slsSI674cuimvC0zSvjEP0mwfEKitxHVEw6Z0iLk2T61k2OSWJ1uZldy1umD9GLOE3D9i
	 h3hBPYcMHzAOj4p+YHgpHjoF7iEsaaS3Zx1kJODSH7D5eatzXpxvGMEZEKMT07tY7czVV
	 dxuvXTTeBu/0mX/szl450WPdy1OCCbYYZ+kRQJBdk22bR6ynzFtwvOrXCbkPR8K7g5Blb
	 eE0iBFV2ap/hlJ6BTRMDxoJB/Hdtt53+PyosO85BzbzfS8DkDg4Dlx415/Vd60VjbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyFwa+KR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9E1606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 17:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyFwa+KR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCF81F000DA;
	Sun, 20 Dec 2026 17:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786962;
	bh=mOvAv2u0LkYc8+vi7iVxrnO79dJqfwogzdckiOteHDs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nyFwa+KR98Eiibq9soSKEBYj28Ytb1i+mVMaZM0geP124gfY61rt9QHbHP2KQz+pG
	 p6AKusiaIadegfQFd9p5KgVYpsvwOeoQc9B7eR2uwHV/ipOxLdj2mr3LwH0g+dE9EM
	 P5vKY27T1MN+2/6CNHN4nIErZV2Q5rjtXUwuw/nd2iBrSrYWr6xjPuPk2156GBYLZz
	 +kFsAMU/1uXKGKh+EqC5s3qOWPbQFGsZ0Jx9mKAdTsRidEIUWYi+nPOC1vZS0B+yd0
	 0TH+jAqu+lW/21Hrb2UgazDg4F3fcL+yQkA5WlxTt/ebWz5zR1YkXpipsCbkmNuV+0
	 rAwHKf80kCblQ==
Message-ID: <70684c8a-f671-4088-b92f-cdaf54cf1468@kernel.org>
Date: Sun, 20 Dec 2026 11:15:55 -0600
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
To: Hee-Suk Kim <hskim@dilluti0n.com>, Augusto Caringi <acaringi@redhat.com>,
 linux-usb@vger.kernel.org, Michal Pecio <michal.pecio@gmail.com>
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org, philipp.plocke@delta4.net
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <87mrq0orkr.fsf@dilluti0n.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <87mrq0orkr.fsf@dilluti0n.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 10:16, Hee-Suk Kim wrote:
> Mario Limonciello <superm1@kernel.org> writes:
> 
>> On 12/11/26 13:46, Augusto Caringi wrote:
>>> We are seeing a related but different symptom caused by the same commit
>>> (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
>>> after the bootloader hands off to the kernel, rather than a warm reboot
>>> on poweroff.
>>> [...]
>>
>> Can you see if this helps?
> 
> I hadn't noticed there was already a patch. On top of v6.12.122 (which
> still has 1ea683080998) it resolves the boot hang [1] here -- 10 of 10
> boots OK.
> 
> [1] https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/
> 
>>
>> If it doesn't we might just want to revert and revisit this.
>>  From 2863238f73e54dd1ef72616994ee46f2803cc2f9 Mon Sep 17 00:00:00 2001
>> From: Mario Limonciello <mario.limonciello@amd.com>
>> Date: Fri, 11 Dec 2026 14:11:22 -0600
>> Subject: [PATCH] usb: pci-quirks: mask xHCI SMIs before asserting OS ownership
>>
>> Since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
>> ownership"), quirk_usb_handoff_xhci() sets the HC OS Owned semaphore
>> even when HC BIOS Owned is clear. An ASUS B350-PLUS then freezes after
>> the bootloader with no kernel output, and an ASUS B550-PLUS resets
>> instead of powering off. Reverting that commit fixes both.
>>
>> When the BIOS has set SMI on OS Ownership Enable in USBLEGCTLSTS, the
>> controller raises an SMI whenever OS Owned changes (xHCI spec 1.2,
>> sections 4.22.1 and 7.1.2). The spec's BIOS state machine defines a
>> response only while BIOS Owned is set: the BIOS clears it, which the OS
>> handshake waits for.
> 
> That bit is set on the APU xHCI here, with BIOS Owned clear. Values
> before and after the handoff, obtained with [2]:
> 
> [    0.356857] pci 0000:01:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
> [    0.356865] pci 0000:01:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
> [    0.357178] pci 0000:06:00.3: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0002000
> [    0.357185] pci 0000:06:00.3: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
> 
>>
>> The SMIs are masked after the OS Owned write. With BIOS Owned clear,
>> that write raises an SMI at firmware that has nothing to hand over.
>>
>> A handler that never returns would fit the B350 freeze, and one that
>> leaves the controller unfit for S5 the B550 reset. The SMI is not yet
>> confirmed as the trigger on that hardware.
>>
>> When BIOS Owned is clear, mask the SMIs and clear the pending events
>> before setting OS Owned. With BIOS Owned set the order is unchanged, so
>> the BIOS still gets its SMI and releases the controller. OS Owned is
>> still asserted in both cases. The masking moves into a helper.
>>
>> This does not clear OS Owned at shutdown.
>>
>> Fixes: 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
>> Cc: stable@vger.kernel.org
>> Link: https://lore.kernel.org/r/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net
>> Link: https://lore.kernel.org/r/20261211194613.1558106-1-acaringi@redhat.com
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> 
> Tested-by: Hee-Suk Kim <hskim@dilluti0n.com>
> 
>> ---
>>   drivers/usb/host/pci-quirks.c | 32 +++++++++++++++++++++++++-------
>>   1 file changed, 25 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
>> index 6a40d3ab43b59..fe3f0f1c53a85 100644
>> --- a/drivers/usb/host/pci-quirks.c
>> +++ b/drivers/usb/host/pci-quirks.c
>> [...]
> 
> [2] Add debug print on top of v6.12.122 plus the revert
> 
> diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
> index ba158d63b..bd2d5a318 100644
> --- a/drivers/usb/host/pci-quirks.c
> +++ b/drivers/usb/host/pci-quirks.c
> @@ -1187,6 +1187,8 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
>   		goto iounmap;
>   	}
>   	val = readl(base + ext_cap_offset);
> +	dev_info(&pdev->dev, "dbg handoff start: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
> +		 val, readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET));
>   
>   	/* Auto handoff never worked for these devices. Force it and continue */
>   	if ((pdev->vendor == PCI_VENDOR_ID_TI && pdev->device == 0x8241) ||
> @@ -1220,6 +1222,8 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
>   	val |= XHCI_LEGACY_SMI_EVENTS;
>   	/* Disable any BIOS SMIs and clear all SMI events*/
>   	writel(val, base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
> +	dev_info(&pdev->dev, "dbg handoff done: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
> +		 readl(base + ext_cap_offset), readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET));
>   
>   hc_init:
>   	if (pdev->vendor == PCI_VENDOR_ID_INTEL)
> 
> 
> Thanks,
> hsk

I guess based on this finding really what we need when we take this back 
is these 4 things:

1. Bring back 555040535119
2. Fold in my change to disable SMIs while negotiating.
3. Some sort of change to adjust PCI behavior at shutdown (runtime PM 
ref counting or S4 at S5 series)
4. A ton of testing for all involved parties that reported regressions 
along this series and that the original patch helped.
