Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783415;
	b=czI8UuOchdaXLP1N1OmA81jtvTXrUcCZivASy4LKZtudyaBHmfcEmM8LG0XowsBrRaoa
	 k4Nau4WSzdIPI+MtleWCNHaHGmvkIyNxYS4bwAslBtPWiDW2zo9SFIuUoMnnxVcBE6q7k
	 1QeurGgGe+fypwxCrXwZYYLXQJrAsG+dtHmsPfVe1WEZZdX4bGLyXsAhOxqiTlTwASY34
	 opsExVyPSulYlEhxYB1dt2SkfZkFV2juKv/oki1wJF+G4kZYj12mthBnHLr1GfHCTh2MV
	 pI34vmGWIe+T75kAon1pPi4BAhjDmovXsGzwUuKyL/z2SOmzYs/pEc+txcWvj5zVaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783415;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=3p24HBbbVdKZqEaksN143ZioRqU5lWXVzpKkzfIYZPQ=;
	b=nAismc2q1vznNoomnGOIbgHHyvWnEJpQaDEgdzxME63idosaNx0KRbvD0LwmA8XaW1FW
	 /B3Ahm9xrH8Cm66PoxtQ/q6T8JeW1Rlz7H5bD13LUuVPi5PwIi7FGRv7ygfs8SasbdtnM
	 HtXwxceG8ymmGO6werFQYwyVep6oWmRdDvlI420+Ybs4f1Vkbb2us8W+SKN5J8F7C9BZH
	 xfvfzm8AuKoGFNkGnhhdUee7VHSSX2gDG+f1QIrSoSR3dKc7MwMb+4mJ8yOuTJJn2Olh/
	 YLc4a/wIpaZ+GMSCPGjNHm0yVIPHlzFtzeddzuIiRabksCJaYLuh9rdMS58K0H63WTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=LQlsNzED;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=Xrq1sKbB;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A79F606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 16:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A79F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=LQlsNzED;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=Xrq1sKbB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797784314; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=3p24HBbbVdKZqEaksN143ZioRqU5lWXVzpKkzfIYZPQ=; b=LQlsNzEDbshzlmmMBzTl8AUgLe
	o5OGKzWhw7Y3jm/oLp8PQbn08ltfOM42Sq8sfL0VgxEbuQux2AtwdM9COgxSdoaBCpAcf1t7GFYMB
	hXNwDilTRzUBhegRbbTwCXOtdO/CsNPli6lVLnrjIA2+YIqIINKzali9FQMmpRvU0YI71J/HRggnz
	uSD7wO6NRdIGESEbVBzbxNls7zfrYwU8NVa8GG7MnxeFmlez/917svZnISFyXq6FbIPvluTnkg9wO
	4j24bsYoCw2tTsn3YbIPaN89t3diFS0VHnv75OXnCxVGUHz/ZYjZ+blmsNoHTp//h4pV7oEnHskbQ
	azRUi+YQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797783414; h=from : subject
 : to : message-id : date;
 bh=3p24HBbbVdKZqEaksN143ZioRqU5lWXVzpKkzfIYZPQ=;
 b=Xrq1sKbBluvdBNlC4PHMHBthBPEVNKdJiyfj5QBJbML5thETssQQHkXLbW+WccAEeUg52
 +TEw3bIfdAi0zCBtqG4aS2cSmEadEDfOCU7Zve3MoWgjlv1LYgxh07USxvhNR+NIwwv01N7
 TDDP3W1lQ6gYV9Pk7yGPy74if/dSyMAI+AuDXRywzWRXrt8KpXLJg6RrL25SZZ4Att4w29H
 xCo/OspbqZMwe5RPRgxRA70o5UHnPcB+dRVpXV295Mpp6sj2Lp3S0ZrYv+UH6ltfyXwWE0e
 HGq0N0uswl3MekN/OlJNZPeTiUroImN6qyBQfuR0fyB/vZK0jbOen1MEIKzQ==
Received: from [10.45.79.71] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfJaS-bD9nX9-UM; Sun, 20 Dec 2026 16:16:40 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfJaS-4o5NDgruqEQ-siL7; Sun, 20 Dec 2026 16:16:40 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id d4e07160;
 Sun, 20 Dec 2026 16:16:36 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Mario Limonciello <superm1@kernel.org>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org, Michal Pecio
 <michal.pecio@gmail.com>
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org, philipp.plocke@delta4.net
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
Date: Mon, 21 Dec 2026 01:16:36 +0900
Message-ID: <87mrq0orkr.fsf@dilluti0n.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Smtpcorp-Track: yVpZthTf41qk.SdLOUuLCVcAv.AGvEnQVIai5
Feedback-ID: 840244m:840244atORciv:840244sV2hG-vkci
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Mario Limonciello <superm1@kernel.org> writes:

> On 12/11/26 13:46, Augusto Caringi wrote:
>> We are seeing a related but different symptom caused by the same commit
>> (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
>> after the bootloader hands off to the kernel, rather than a warm reboot
>> on poweroff.
>> [...]
>
> Can you see if this helps?

I hadn't noticed there was already a patch. On top of v6.12.122 (which
still has 1ea683080998) it resolves the boot hang [1] here -- 10 of 10
boots OK.

[1] https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/

>
> If it doesn't we might just want to revert and revisit this.
> From 2863238f73e54dd1ef72616994ee46f2803cc2f9 Mon Sep 17 00:00:00 2001
> From: Mario Limonciello <mario.limonciello@amd.com>
> Date: Fri, 11 Dec 2026 14:11:22 -0600
> Subject: [PATCH] usb: pci-quirks: mask xHCI SMIs before asserting OS ownership
>
> Since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
> ownership"), quirk_usb_handoff_xhci() sets the HC OS Owned semaphore
> even when HC BIOS Owned is clear. An ASUS B350-PLUS then freezes after
> the bootloader with no kernel output, and an ASUS B550-PLUS resets
> instead of powering off. Reverting that commit fixes both.
>
> When the BIOS has set SMI on OS Ownership Enable in USBLEGCTLSTS, the
> controller raises an SMI whenever OS Owned changes (xHCI spec 1.2,
> sections 4.22.1 and 7.1.2). The spec's BIOS state machine defines a
> response only while BIOS Owned is set: the BIOS clears it, which the OS
> handshake waits for.

That bit is set on the APU xHCI here, with BIOS Owned clear. Values
before and after the handoff, obtained with [2]:

[    0.356857] pci 0000:01:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
[    0.356865] pci 0000:01:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
[    0.357178] pci 0000:06:00.3: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0002000
[    0.357185] pci 0000:06:00.3: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000

>
> The SMIs are masked after the OS Owned write. With BIOS Owned clear,
> that write raises an SMI at firmware that has nothing to hand over.
>
> A handler that never returns would fit the B350 freeze, and one that
> leaves the controller unfit for S5 the B550 reset. The SMI is not yet
> confirmed as the trigger on that hardware.
>
> When BIOS Owned is clear, mask the SMIs and clear the pending events
> before setting OS Owned. With BIOS Owned set the order is unchanged, so
> the BIOS still gets its SMI and releases the controller. OS Owned is
> still asserted in both cases. The masking moves into a helper.
>
> This does not clear OS Owned at shutdown.
>
> Fixes: 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net
> Link: https://lore.kernel.org/r/20261211194613.1558106-1-acaringi@redhat.com
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Tested-by: Hee-Suk Kim <hskim@dilluti0n.com>

> ---
>  drivers/usb/host/pci-quirks.c | 32 +++++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
> index 6a40d3ab43b59..fe3f0f1c53a85 100644
> --- a/drivers/usb/host/pci-quirks.c
> +++ b/drivers/usb/host/pci-quirks.c
> [...]

[2] Add debug print on top of v6.12.122 plus the revert

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index ba158d63b..bd2d5a318 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1187,6 +1187,8 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 		goto iounmap;
 	}
 	val = readl(base + ext_cap_offset);
+	dev_info(&pdev->dev, "dbg handoff start: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
+		 val, readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET));
 
 	/* Auto handoff never worked for these devices. Force it and continue */
 	if ((pdev->vendor == PCI_VENDOR_ID_TI && pdev->device == 0x8241) ||
@@ -1220,6 +1222,8 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 	val |= XHCI_LEGACY_SMI_EVENTS;
 	/* Disable any BIOS SMIs and clear all SMI events*/
 	writel(val, base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+	dev_info(&pdev->dev, "dbg handoff done: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
+		 readl(base + ext_cap_offset), readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET));
 
 hc_init:
 	if (pdev->vendor == PCI_VENDOR_ID_INTEL)


Thanks,
hsk
