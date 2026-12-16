Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436052;
	b=fSuHvk5EvZ3W/XRJBXLiVI7S50/qQc3bG+DyNegY7gQK5WCgSvigB2C2dVZiCk7Jpafm
	 xz03aKS0FwAM7s4Z00KTs86P5u1Jdi+lyZXVoTcbEtY7pM8HSPvvMrdTY46r4Hd0xQoVT
	 u8yiVy1zUengw55eUKcE1ANlq5Kp8tPMjj2mH0w38zx74krcxRImSGS6geD18o+MsuEDs
	 su0dCFInBACRtckfXj2VJfPvGyBR72QR8jFmPF2x7xfXGMmXsOU+HeTn2Z5Q7XrzPceVp
	 AbTBsAgeCVV8D7xeULQv3J9S342dfJ2O0hQP81FbhGTlvugFZZeqv59piXTqUjRA7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436052;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PdneDmqEERowXfbDuxskoIpuXF5IlHt30e986BeWHHg=;
	b=Ygl6+P6ABbRy4tk6B/zausLH/4C9bALe2KjY/CU31jaqWYx8UIdeNIKA92sTPnqSBavm
	 W3wnpryrlFXIVEFay89UlrOmRSbhTotlBg3ck5oQf9ce7VrrxcyQ7v5tJrWXp1ox32eUT
	 vJVuYy+j3EsYgKPx93hxfRQi9Kuo4MiQqqi34t+Hu4HY0JgsuKyWlNKIq7nRm7N6FYCxH
	 35PxmVWaLr+NnT76CmE7uhZhVZJxI1Gt8rGz4zxSGcgVra84d/eluhDQBEAdiaXBpme1g
	 +u9MNgjxphXndf0ovjPr8SNef/wp2/uLM5bKJlC0nEAuy8K5mc1QR6mweRg+j9OiXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LqbtzXPT;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E50606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 15:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LqbtzXPT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797436051; x=1828972051;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=PdneDmqEERowXfbDuxskoIpuXF5IlHt30e986BeWHHg=;
  b=LqbtzXPTk9AtTL9LKuoylwSyIEOdGU3TGmDcDXtIWbjKr8BXkaKpaVB8
   6QC5mD5qNcG9OFR45/SpJoBa+zyNtzkprPM0uQVbNMK6wW0qDQ+9ckWEf
   rsP78+RmCq4LDusFZB+bTg++/7svT5eQ2YIyFNoARszLa5S+rdAwrTwi+
   BP9Ys50ZjqOoof2dNlwodmk1xS4GZyEL+4esoMqiqZqRVdNudsakPD4iQ
   Fdrdj+VFncdIni7qK7bpFA9ScMfyvTmbnoF2tHaE4e5NXQf5iyjJTDYvK
   XhWFHIb+8eDMenfw4XajKHtooS51UVRo5cRdh7WxBXaep4WYAq9xDyiLp
   w==;
X-CSE-ConnectionGUID: Yu4Ll0JfSxWgVF7wZc4ayA==
X-CSE-MsgGUID: BJsycHtaTEC4bklmbb9SAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569815"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569815"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:47:30 -0800
X-CSE-ConnectionGUID: BD67/76IR3iYKmA/qseYKQ==
X-CSE-MsgGUID: EFib3EVPQ1K3DLK5afOtKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8902914"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO [10.245.245.11]) ([10.245.245.11])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:47:28 -0800
Message-ID: <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
Date: Wed, 16 Dec 2026 17:47:15 +0200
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
To: Philipp Plocke <philipp.plocke@delta4.net>,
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
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 12:02, Philipp Plocke wrote:
> Hi Mario,
> 
>  > Can you also do it for the items in /proc/acpi/wakeup and see if
>  > that improves?
>  > If it does; can you try "just" /proc/acpi/wakeup changes and see
>  > what happens?
> 
> I tested the /proc/acpi/wakeup changes alone: on plain v7.4-rc6 I
> disabled all five entries that were enabled there (GP17, XHC0, XHC1,
> PTXH, RLAN) and checked that none stayed enabled. Nothing else was
> changed. poweroff still reset and booted again, reset reason
> 0x00200800, same as before.
> 
> I did not repeat it combined with the sysfs settings, since those
> alone did not help either. Happy to do that if it is still useful.
> 
>  > Yeah; if you can please try the revert on latest 7.4-rc I think
>  > that will be the nail in the coffin that this is totally a
>  > regression from that commit.
> 
> I built v7.4-rc6 with 555040535119 ("usb: pci-quirks: always assert
> xHCI OS ownership") reverted. Two poweroff runs: the machine stayed
> off both times (watched for more than five minutes each). Reboot
> works, and all three xHCI controllers and the USB devices enumerate
> normally afterwards.
> 
> So the revert fixes it here. Feel free to add for the revert:
> 
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> 

Thanks, I saw Mario sent the revert.

I'd like to see first if the code below could solve the issue before adding
that revert

Idea is to:

- Don't write anything to the register if OS already owns xHC, avoid the
   unnecessary write from triggering anything

- If neither BIOS nor OS owns xHC then only write OS ownership if all SMIs
   are disabled, and no SMI are pending (no BIOS owner to handle the SMIs)

- only write the byte that set OS ownership, avoid dword write as BIOS
   is supported to clear the BIOS semaphore in a different byte
   (race risk, or write might trigger something)
   xhci spec recommends byte access to this register

It still only masks and clear SMIs after the handover, if this patch doesn't
work then it could be worth clearing them before as well. like in Mario's
patch

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..5fc7a4007a5b 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1168,7 +1168,7 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
  	void __iomem *base;
  	int ext_cap_offset;
  	void __iomem *op_reg_base;
-	u32 val;
+	u32 val, ctlsts;
  	int timeout;
  	int len = pci_resource_len(pdev, 0);
  
@@ -1194,6 +1194,7 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
  		goto iounmap;
  	}
  	val = readl(base + ext_cap_offset);
+	dev_info(&pdev->dev, "USBLEGSUP %08x\n", val);
  
  	/* Auto handoff never worked for these devices. Force it and continue */
  	if ((pdev->vendor == PCI_VENDOR_ID_TI &&
@@ -1202,12 +1203,26 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
  			 && pdev->device == 0x0014)) {
  		val = (val | XHCI_HC_OS_OWNED) & ~XHCI_HC_BIOS_OWNED;
  		writel(val, base + ext_cap_offset);
-	} else {
+	}
+
+	ctlsts = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+	dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", ctlsts);
+
+	/*
+	 * Perform the standard handoff if BIOS owns the HC. If neither BIOS
+	 * nor OS owns it, only assert OS ownership if no SMIs are enabled or
+	 * pending, as the ownership change could trigger one.
+	 * Leave OS ownership set to keep the BIOS at bay during subsequent
+	 * suspends.
+	 */
+	if ((val & XHCI_HC_BIOS_OWNED) ||
+	    (!(val & XHCI_HC_OS_OWNED) && !(ctlsts & ~XHCI_LEGACY_DISABLE_SMI))) {
  		/*
-		 * Perform the standard handoff and leave OS ownership set to
-		 * keep the BIOS at bay during subsequent suspends.
+		 * HC OS Owned is bit 0 of USBLEGSUP byte 3. Write only that
+		 * byte, writing the whole register could write back a stale
+		 * HC BIOS Owned bit if BIOS cleared it after it was read.
  		 */
-		writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		writeb(XHCI_HC_OS_OWNED >> 24, base + ext_cap_offset + 3);
  
  		/* Wait for 1 second with 10 microsecond polling interval */
  		timeout = handshake(base + ext_cap_offset, XHCI_HC_BIOS_OWNED,
@@ -1225,15 +1240,16 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
  			       ~XHCI_HC_BIOS_OWNED,
  			       base + ext_cap_offset);
  		}
+		/* BIOS may have changed USBLEGCTLSTS during the handoff */
+		ctlsts = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
  	}
  
-	val = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
  	/* Mask off (turn off) any enabled SMIs */
-	val &= XHCI_LEGACY_DISABLE_SMI;
+	ctlsts &= XHCI_LEGACY_DISABLE_SMI;
  	/* Mask all SMI events bits, RW1C */
-	val |= XHCI_LEGACY_SMI_EVENTS;
+	ctlsts |= XHCI_LEGACY_SMI_EVENTS;
  	/* Disable any BIOS SMIs and clear all SMI events*/
-	writel(val, base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+	writel(ctlsts, base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
  
  hc_init:
  	if (pdev->vendor == PCI_VENDOR_ID_INTEL)

Thanks
Mathias
