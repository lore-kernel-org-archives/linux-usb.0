Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323714;
	b=rjUdnWxefhtLrqZ+4F2hq3/tT2idW7Rbg0OSsM1nTiSBuYiI7UZymH9M/lSj6ShULz4d
	 RfnLxQW1T5rwsE53qf5EXUgN4ZnNl6+CfYJR3RjEk/bvhh3drqODd6Xku+tctueXHDbrB
	 A0UqpZ4OGEwpb+xOeiGCbfPMsGqKiTlD9SKpn/wZUR6V5VLp5GdVxi3kZSUV5Wuhe7La7
	 JXgGewIzgTWUw6gwz48HE4syFyZAXSBP6SeJEbFJU492OfBX0F3L5pzHnut2XVkvFK+jS
	 mlJ1DWLe3bezW6Ka1LAM8OCPf3WeddVbT+XZcsIUVOGclUmW7/kWw+pCAZa2bLfq+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323714;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eQnwy3d+zumntUmJtQ1S2ozjiR6zbHZAblMEYuxGUvY=;
	b=0weADA4sV7dXiZPe2nvdolqH7rGhzM9rU4v3wtA0gpNqgYRd1QCuuTMxi7xxSFFcxuF/
	 T40KClbcQuiChhcWelVqkYe3EZLm1Lg+PtC4rJs1kawVv6j2lza/HCopaLW82neYFFVnd
	 RM49HTdcdr74/72g+5uXXrKDdOWr3x2wkUeNGfJINEy+mzRmMCyogL5xnD7Vf0cN3xaXZ
	 f8bnvCmS5gbv6UsuG6r191XpoOpMP2rceshPahPt2zOFWh8OOIVMtrJdMGNbWIkEW525p
	 p7Rlqi430/Md1+L4upJJM53RACDz8QbzGVvzlAjM//Z6pn9Vk/XbJ/hQK6371rxncHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtNw78Xx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576DF606A329
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtNw78Xx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797323713; x=1828859713;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eQnwy3d+zumntUmJtQ1S2ozjiR6zbHZAblMEYuxGUvY=;
  b=QtNw78XxiymKQQ7VyoUWHvVtXDw4Bm0+HZFhbpbz/lOgh0CyE5GaWSvq
   Ywu4F7xQNbgjzuJrfG6yiqXnu3l/xs/Ab3Hr86wEL5bCPxAsDh/yni/om
   ce7fnddWkT1pJQjgtZSCNNR7W2VVISNVmmVnzbIEB2o5KBXqVbttx9axB
   ZgdJJ34wqO06rwjRY7toIY0btfo4Oja7z4TsuG0QDHgdqo9wuA6nU2v/H
   T2u+i+FyWSuQXYxkIvyQzMPNwW154aBzW4Jqut3XWCg0bvB5vR3nIhBUp
   oPd9Y+O4OFqXLnfldZbXxdg6wt1hy9zE1iD4K6OMbRhIYUO4BSbUJwD/Y
   w==;
X-CSE-ConnectionGUID: Nmr9x0lDRv2E3uFYMXMccQ==
X-CSE-MsgGUID: 1uGSqhHmTmWqJElO51L6Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6306427"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6306427"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:35:13 -0800
X-CSE-ConnectionGUID: 9RAff9zWTW2QcIXEQU/rnw==
X-CSE-MsgGUID: ziVtLYubSLGPdPOar0znag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16692408"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 00:35:12 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id D2D889B; Tue, 15 Dec 2026 09:35:10 +0100 (CET)
Date: Tue, 15 Dec 2026 09:35:10 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: "laurenclynch@thundermail.com" <laurenclynch@thundermail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: thunderbolt: kworker stuck in D state after s2idle resume with
 USB4 hub replugged during suspend
Message-ID: <20261215083510.GA210128@black.igk.intel.com>
References: <206cf018-49ed-434c-9428-1016e1e50ac7@thundermail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <206cf018-49ed-434c-9428-1016e1e50ac7@thundermail.com>

Hi,

On Sat, Dec 12, 2026 at 12:09:21AM -0800, laurenclynch@thundermail.com wrote:
> Hi,
> 
> On a Framework Laptop 13 (AMD Ryzen AI 300 / Strix Point) the Thunderbolt
> driver
> gets stuck after an s2idle resume when a USB4 hub was plugged in while the
> laptop
> was suspended. Only a reboot recovers. Details below; filtered kernel log
> attached.
> 
> Hardware / software
> - Framework Laptop 13, AMD Ryzen AI 9 HX 370, BIOS 04.02, EC lilac-4.0.2
> - USB4 host router 0000:c3:00.6 (domain1)
> - Dock: CalDigit Element 5 Hub (USB4 gen 4, vendor 0x3d device 0x28), NVM
> 71.71
>   (it had just been updated from 64.01 on another computer)
> - Kernel 7.3.8-1-cachyos (CachyOS build of 7.3.8)
> 
> Steps
> 1. Hub connected and working.
> 2. Hub unplugged (moved to another PC for a firmware update).
> 3. Laptop suspends to s2idle with nothing on the USB4 port.
> 4. Hub plugged back in while suspended; this wakes the laptop.
> 
> Result
> - On resume: "thunderbolt 1-2: PM: parent 1-0 should not be sleeping".
> - The hub only enumerates as USB 2 (billboard devices); no USB3, PCIe or DP
>   tunnels.
> - /sys/bus/thunderbolt/devices/1-0/power/runtime_status stays "suspended"
> while
>   1-2 is "active".
> - Reading /sys/bus/thunderbolt/devices/1-2/nvm_version blocks forever.
> - Writing "on" to /sys/bus/thunderbolt/devices/1-0/power/control blocks
> forever.
> - Tasks stuck in D state: [kworker/u96:4+thunderbolt1], [kworker/u97:3+pm],
>   and the tee writing power/control.
> 
> Kernel log excerpt
>   21:08:02 thunderbolt 1-2: new device found, vendor=0x3d device=0x28
>   21:10:47 thunderbolt 1-2: device disconnected
>   21:20:49 PM: suspend entry (s2idle)
>   21:20:49 PM: suspend exit
>   21:20:49 PM: suspend entry (s2idle)
>   21:43:45 thunderbolt 1-2: PM: parent 1-0 should not be sleeping
>   21:43:45 thunderbolt 1-2: new device found, vendor=0x3d device=0x28
>   21:43:45 thunderbolt 1-0: Enabling runtime PM for inactive device with
> active children
>   21:43:45 PM: suspend exit
>   21:43:47 usb 7-1.5: Product: Element 5 Hub Billboard
>   21:43:47 ucsi_acpi USBC000:00: unknown error 256
> 
> Expected
> The host router should be runtime-resumed before the new device is added,
> and
> the hub should come up with USB3/PCIe/DP tunnels as on a cold plug.
> 
> Attached: bug2-kernel-filtered.log (boot header plus all thunderbolt, PM,
> USB,
> UCSI and related PCI lines for that boot; hostnames, MAC addresses, UUIDs
> and
> device serials replaced with placeholders). I can provide the full log, or
> retest with thunderbolt dyndbg enabled, if useful.

Yes, it would be good if you can provide a full dmesg with dyndbg enabled.
