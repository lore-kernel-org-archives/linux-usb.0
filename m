Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459512;
	b=Cox1wcPVTk188d4t7RdthzTWmfSaCTnQ80FmxlZb8EGtcKRJkDjpPKWnHdaXnolpu0V+
	 wyqW3U/HYcdLAdfDESimnqmCYsnUXTL/WJIn32uTbOaDi7zg+ISur0XAxDhyrwDFAu1GI
	 LF0/OIjxmr+1xMXK0zDjtggm6/DvRty6Gb3l5Ic6930U7nAHrOaR2gAsvlBzpp/xwX1EH
	 n0o2VTCtApSrQSW/acdrUxduO/Y90n+lpqUb+w8JVvJHTQNZofD4+5E/ibOmZyrOXP7a0
	 cn28KDrADLvETIRlD/Gs4qMtlJ5m32NJuudyb6C4msCjEZV9VRtK9Mj2YLO8mQxZWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459512;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8q4Ib4NxlCuaTnvQyEEY+wLuxeKj3L1SJ3yWvK18N90=;
	b=zTMxyz+1BjukFl7RxcdL/tlFvEgOtXpT7kgDLxstMeEB1M1D2WzZ6Q35EqlOPG+0ujGU
	 EFLjoXH0mKW9+kNl11StvImKIdShwGBH3i8nlD5fjHXs7w/b4AQpu/aH4NJ0PpFglLJO/
	 QZ8bX5LLNVnvOQaTQ8PKOUEBv8QHcWQa/1Ae1EZVQhZ+CqTiLdqIYjhIDrlhpUJGM5Lmd
	 X60cQamzy2gLBf1aFhQWSZyXIRhhwxNNg0sKN/KRF68Fxa0pD5Hf4mBZi3isXmZZfGFkB
	 KeEHAF87laxL8eQBXYkrPYUXfY5+gUeaLjSdTDXDVdr0Xqq+uZaJ3BRRC/459xFMJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=auLCX9BV;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E1C606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=auLCX9BV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797459512; x=1828995512;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8q4Ib4NxlCuaTnvQyEEY+wLuxeKj3L1SJ3yWvK18N90=;
  b=auLCX9BVZuXffsUcZer/38GJcM3oyespzJMaij9uMZUII5Z9M9V+XXoE
   w7DCIQ40uyE7x8rYLgF+WjpuYFrTjVb8cv1Nwq0rQCkQqO+AoRLz+Q1NX
   o0OE7Ubk00TvG3LvJ0mjtMeoFggUMzqlH1mV+h5Ft2glSfqOhO++vwvzC
   GbaMyUNoEOrsAb4AOPLD4Wn8GcsUI+ajvxSdTjNkq6KPMLN7ctoC3/daf
   cI6UEgtXRdnu0cjgrhRTh/jCxK/hkEO2RQHzAq5ojOpKJIc10K/XHEo/+
   kqex0L85yE1hsYbNmAq157qgMS0FSOMawVdF6Eq+DKMHNWw6zts1jCa3a
   A==;
X-CSE-ConnectionGUID: i79dmeFtSeOc3aZvsIwpSg==
X-CSE-MsgGUID: L36WqAmKQmiJWl7WTspstg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6591088"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6591088"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:18:31 -0800
X-CSE-ConnectionGUID: elpPynd2SNe/3+WEYpQHeg==
X-CSE-MsgGUID: 2RWMXMrkTlek2ZgK8SBBAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17636958"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO [10.245.245.11]) ([10.245.245.11])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:18:29 -0800
Message-ID: <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
Date: Thu, 17 Dec 2026 00:18:26 +0200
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
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 22:40, Philipp Plocke wrote:
> Hi Mathias,
> 
>  > I'd like to see first if the code below could solve the issue before adding
> 
>  > that revert
> 
> I tested your patch on top of v7.4-rc6 on the affected machine (the
> 
> patch was applied after undoing the format=flowed space-stuffing of
> 
> the mail; the resulting pci-quirks.c matches the postimage blob
> 
> 5fc7a4007a5b from your patch).
> 
> Boot-time output, same register values on every test boot:
> 
> [ 0.417114] pci 0000:01:00.0: USBLEGSUP 00000801
> 
> [ 0.417116] pci 0000:01:00.0: USBLEGCTLSTS c0000000
> 
> [ 0.417336] pci 0000:06:00.3: USBLEGSUP 00000401
> 
> [ 0.417339] pci 0000:06:00.3: USBLEGCTLSTS c0000000
> 
> [ 0.417404] pci 0000:06:00.4: USBLEGSUP 00000401
> 
> [ 0.417406] pci 0000:06:00.4: USBLEGCTLSTS c0000000
> 
> So on all three controllers neither BIOS nor OS owned is set, no SMI
> 
> enable bits are set, but bits 30 and 31 (SMI on PCI command / SMI on
> 
> BAR events) are pending. If I read your patch correctly, it therefore
> 
> skips the OS owned write on all three controllers, which on this
> 
> machine makes it behave like the revert. The byte-wide write itself
> 
> was not exercised here.
> 
> Results:
> 
> - poweroff: four runs, the machine stayed off every time, for more
> 
> than five minutes each, until I woke it via WOL
> 
> - reboot: normal, all three controllers bind to xhci_hcd and the USB
> 
> devices enumerate
> 
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> 

Thanks for testing and the fast reply, much appreciated.

If you have time it would be interesting to see what happens if we force the writeb()
by replacing:

-       if ((val & XHCI_HC_BIOS_OWNED) ||
-           (!(val & XHCI_HC_OS_OWNED) && !(ctlsts & ~XHCI_LEGACY_DISABLE_SMI))) {
+       if ((val & XHCI_HC_BIOS_OWNED) || !(val & XHCI_HC_OS_OWNED)) {

If that fails, then does clearing the SMI bits before forcing writeb above help:

         dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", ctlsts);
+       writel(ctlsts, base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);

writing back the value should work in your case as there were only a couple RW1C bits set.

Thanks
Mathias

