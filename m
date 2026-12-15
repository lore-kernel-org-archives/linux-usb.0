Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332650;
	b=EYJMOJrJBgSkamaoA/Q9wGbmikaj24WRzv+QTYc5QeaV2COE2PHwZMklAguyTVeu6ILd
	 BG/DwIY7tRHwGCkI0KJij429gBRczzOtq46RW5ClC8AVuEfokEIU54CLx2n8tnrqkFq4K
	 BC/TWIlKv+neHso5l8GexzzckEvZJnuRKb0W6PHz78imJ4nGSA9HDCCt7ZQnio5a2i7wU
	 qG3Ggmy3ch1TxORkjJIS4My2ZE8mBroIvHe59KextJeijQuAg8DuZ4W0wNrphLhToo+q7
	 5AYJDObbZDm6W0+E63EFpDni/dUx4L41l+g2QpmQtHbP+SrRRLakVfKyRf8hQdr5d3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332650;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=eNi2C/zj+7cvDLcaiOt83wmIhc+P7KH71fpWxJ4ACT4=;
	b=XYD5cShkJ9N8tDXOiV6pIFkjWTGwINcccnBGjnQGLp1mEdeBqbw9IXCR1rAY0w8vU2nW
	 Ke5o8Vx7pd+cBcAf0RDh/nco1ZQHIgnGVMQMXA6Nrb/H59maK7537rvyktcdiDTxWNYpY
	 ipyPzGqKIQx4tr3qXONZsPci5usS71f8X4wUtJtJPbGNMsXOgwJMIm5ZOSTkBvAaa+Vwk
	 bJ7iOIeMMMRLsnwvS3fgO958oq/xBBhl4ErZQyTRYt9KMrxsGLde7H4M7co0iFJKt/IhH
	 p9J2WIL4y1/mhvmAMZXe6eUnZzPkvuJB3XTkT687IllqPlebYQ1dNXOWL/xYTDS3t/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Df85eALA;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D4C606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Df85eALA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797332650; x=1828868650;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=eNi2C/zj+7cvDLcaiOt83wmIhc+P7KH71fpWxJ4ACT4=;
  b=Df85eALAVfmOTPFCeW6Blfc3loVZHArBXZHrmxTD1mKPSH+sSka2OL8q
   yYTz/wZ8j0lP8jSQwrjPAm34xOg8s9zdd7rWlgM1nP66YHrBEYObx6ym6
   adIVh/fYxYTRqi0A9OB4K2jFuatnYQ7bicqGoQmHVG30AHZ7PXfBvSapB
   4Hd2Haus+9oKFB4E0ReWWRi0rlP4edF5JHajpheOvEa2JC1DZ3NHGoEU3
   dsHS4QD89OlHDfIeNfyEfhXp/lO1ZCn3lUnt3S5Luse8N2z1LoLd6E3U9
   YOEU3bgx5o4taFlz7vsFuJf8bRsRahv2opPftdJdR/oCCpScnBzY2DxSo
   Q==;
X-CSE-ConnectionGUID: cG2l06CuS7ePbXrrIgFKiw==
X-CSE-MsgGUID: UrgV1W9kR86awxVgbzKjtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6311252"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6311252"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:04:09 -0800
X-CSE-ConnectionGUID: m51rwWVHRSuwmMimbsjS/g==
X-CSE-MsgGUID: PJoPmnyWSXiHnXZjsVfuog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18967692"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 03:04:07 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 81BDE9B; Tue, 15 Dec 2026 12:04:06 +0100 (CET)
Date: Tue, 15 Dec 2026 12:04:06 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: thunderbolt: host-to-host link does not come back after replug
 on JHL9580; delaying the retimer scan avoids it
Message-ID: <20261215110406.GE210128@black.igk.intel.com>
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>

Hi,

On Tue, Dec 15, 2026 at 06:31:27PM +0900, 全開スロットル wrote:
> Hi,
> 
> On two identical machines connected host-to-host through their JHL9580 ports,
> unplugging a cable and plugging it back in often leaves the port dead until
> reboot. Waiting before tb_retimer_scan() in the XDomain path of tb_scan_port()
> avoided it in all our tests.
> 
> Setup
> -----
> - 2 x MINISFORUM MS-S1 MAX (AMD Ryzen AI Max+ 395)
> - Rear USB4 v2 ports on a discrete Intel JHL9580 [8086:5781] (rev 84),
>   NVM 61.83; BIOS 1.09 and 1.12, both on defaults
> - No retimer devices ever appear in sysfs for these ports (no 0-0:x.y), while
>   they do for the front AMD ports. tb_retimer_scan() still runs on the rear
>   ports and issues its sideband transactions.
> - Ubuntu 26.04.1, kernel 7.3.0-1004-oem (Ubuntu linux-oem-7.3 7.3.0-1004.4)
> - Two 80 Gb/s Thunderbolt 5 cables, rear port to rear port, 80 Gb/s links,
>   thunderbolt_net
> - The code in question looks the same in current master (tb_scan_port()).
>   We have not tested a mainline build.
> 
> Symptom
> -------
> After replug, usb4_portN/link stays "none" on both ends. Plugging the cable in
> again produces no further hotplug events. LANE_ADP_CS_1 adapter state reads 1
> (CONNECTING), or 7 (UNPLUGGED) after another replug; ADP_CS_4 reads 0x8a000000,
> the same as an empty port. Only a reboot recovered it. These did not: unbind and
> bind of the NHI, downstream port reset (PORT_CS_19.DPR), and router
> offline/online over the sideband (-ETIMEDOUT). The last two were done with local
> debug attributes.
> 
> What happens (stock driver, dynamic debug on)
> ---------------------------------------------
> 07:45:24.067065 acking hot plug event on 0:1
> 07:45:24.067860 0:1: hotplug: scanning
> 07:45:24.067977 0:1: is connected, link is up (state: 2)
> 07:45:24.068852 0:1: reading NVM authentication status of retimers
> 07:45:24.214869 acking hot unplug event on 0:1
> 07:45:24.669863 0:1: disabling sideband transactions
> 07:45:25.171160 0:1: hotplug: no switch found
> 07:45:25.171489 0:1: xdomain unplugged
> (no further events)
> 
> The unplug arrives about 150 ms after the plug, while tb_retimer_scan() is
> using the sideband, and the following plug event never comes.
> 
> With a 1000 ms delay before tb_retimer_scan()
> ---------------------------------------------
> 07:52:14.248412 acking hot plug event on 0:1
> 07:52:14.249559 0:1: host scan: delay 1000 ms, skip retimer 0
> 07:52:14.413749 acking hot unplug event on 0:1
> 07:52:14.575484 acking hot plug event on 0:1      <- now it arrives
> 07:52:15.298435 0:1: reading NVM authentication status of retimers
> ...
> 07:52:15.605604 0:1: host scan: delay 1000 ms, skip retimer 0
> 07:52:18.177582 0-1: new host found, vendor=0x1d6b device=0x4
> 
> Our hypothesis: the link drops and re-trains by itself about 150-330 ms after
> the cable goes in, and sideband accesses during that window prevent the second
> plug event. We have not proven this.
> 
> Results (one unplug/replug per trial)
> -------------------------------------
> Port      Delay    Trials   Stayed dead   Cable out for (approx.)
> JHL9580   none     6        6             6-45 s
> JHL9580   300 ms   10       0             about 5 s (one cable/port only)
> JHL9580   1000 ms  30       0             9-37 s (both ports)
> AMD USB4  none     8        0             about 5 s (front ports)
> JHL9580   none, stock driver, pcie_aspm.policy=performance
>                    3        3             about 7.5-8.7 s
> JHL9580   none, stock driver, freshly reinstalled Ubuntu on one box
>                    1        1             about 6 s
> 
> "none": 2 trials with the unmodified distro driver, 4 with modified builds with
> the same scan path. One of them used a 6 s unplug, the same timing as the 300 ms
> and AMD rows, and the port stayed dead.
> 
> The last two rows were run later, with the unmodified distro driver on both
> machines. pcie_aspm.policy=performance (confirmed in
> /sys/module/pcie_aspm/parameters/policy) did not change the result. In each
> trial the unplug event came about 0.14-0.17 s after the plug event, as in the
> log above. The "none" rows add up to 6 + 3 + 1 = 10 trials, all dead.
> 
> Possibly unrelated: we have also seen "timeout resetting host router" on these
> JHL9580 ports, at some boots with a cable connected and after rebinding the NHI.
> 
> So we see it only on the JHL9580 side. We cannot tell whether the root cause is
> the retimers, the controller firmware, the board, or the driver's timing, and we
> have not tested other JHL9580 boards.

I did not check too deeply but maybe this happens because your TB domain
enters runtime suspend in the middle and it simply does not wake up from
that?

If you just block runtime suspend via
/sys/bus/thunderbolt/devices/HOST/power/control (set it to 'on'), does it
wake up all the time?
