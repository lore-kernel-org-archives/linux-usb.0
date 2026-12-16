Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405725;
	b=B0zLZ2hkBNSHZ3zNFpN4Qaz5xwJzJuVhbtkBGUGQ972w0l7VBT7XO8ILl/PU/EP0m23S
	 vhlI0Xpc1OWMUNAMs8bLPhMG+JciW7mC3j6ci1M13tw/S9G5ngwLlYqw4bEoeEdfDjJ9s
	 WAIFN8QzPTAPcdPt4g3yOG7/sRCIrVsWbO5zi3hmemNHtGz4Q6C5nZFuqElJnz0F53wQh
	 e3CJOBHdpT3kAC1krMk421BM9g7R3gAqcW1kF9SPVppCKVK4VwLqrLBiSK2tPveif7zEe
	 xdA3gdlUC4fcdRx6R/YOvutHHNALLJ/AgtvITd00Fc3RX88nqHbTlkD5cDG/s/nnOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Q24XDQ6PZ+91Tk/9JMgqO7KAhFRHnHiXPhQxvV9H/A0=;
	b=Ic1BM73tYJwGyNIp+VPQCDi+rD+H1XNubAWKXxXXHvBl/MAFAIWdOZXep/qWZfEPvWTf
	 5uqUWyrW7PY9qZjqVWSDKTZK50Ds8LFVEHal9d4JDyldtF2LQoHqtQZGVaXxb80AhiIwB
	 pHPMY3v9oGXWYs4QvIlAj+M43CmVxMltWhecOVU9RwwCTv6PPSfDhDta90H5gMctZ64g6
	 hdgY/DT/h4rW5E0VLDDKAxyLZ0fghRUK0aqAxQoFGvJX7+qgFd2ODU2BzX9tk4q0FLBDK
	 3/exhhtknFH4OjsaMHEpvP+UcQAnOrsFt3WEK6L/Rd4fyQYtsVv0r8aOQWI91xKY8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hc0hGi33;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2628606A322
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 07:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2628606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hc0hGi33
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797405726; x=1828941726;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Q24XDQ6PZ+91Tk/9JMgqO7KAhFRHnHiXPhQxvV9H/A0=;
  b=hc0hGi33ReYCX+oz0pukjjo3cC9m7xfyuJmtc4MID59jXVV+mX9+0Iej
   +HrIAB3Z6Cd2QMf7yRB9ZIlhjdHRcdQyOSZmut7+hZZfo/DsR1evr9LZm
   2CTN4AbtJlLJozJwhXsuIyAY+hRUhZ/EUCf9Ja9t0IFC/rUz4ch3it/dS
   AoExCaqR+KXfnBN0aniWIx1VyQHOsLUq2GkDyIy64QWG8O+RiFtL5Y/Dv
   x/dzIoGkKQshg/ZVx+lFQImGli8JbjMNOk/AcW6C9iCZj1QLHUO8gaO+u
   N86KQVtzn463sQv4dWNVSABj3tXgZQ2lRf90IqvW9crTG2JwsxLv7JOao
   g==;
X-CSE-ConnectionGUID: uRUc9e1eSXWHau6LsyDUfA==
X-CSE-MsgGUID: Lemay7+uSrW8FBaJKpI6Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6482085"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6482085"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:22:05 -0800
X-CSE-ConnectionGUID: lomOSVTtQ6GNtl9rj9U47Q==
X-CSE-MsgGUID: egklTrtYTWK85jN8876cXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18898689"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 23:22:03 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id DB38599; Wed, 16 Dec 2026 08:22:01 +0100 (CET)
Date: Wed, 16 Dec 2026 08:22:01 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: thunderbolt: host-to-host link does not come back after replug
 on JHL9580; delaying the retimer scan avoids it
Message-ID: <20261216072201.GJ210128@black.igk.intel.com>
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
 <20261215110406.GE210128@black.igk.intel.com>
 <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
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
In-Reply-To: <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>

Hi,

On Wed, Dec 16, 2026 at 07:29:27AM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> Thank you for the suggestion. We tried it.
> 
> > I did not check too deeply but maybe this happens because your TB domain
> > enters runtime suspend in the middle and it simply does not wake up from
> > that?
> >
> > If you just block runtime suspend via
> > /sys/bus/thunderbolt/devices/HOST/power/control (set it to 'on'), does it
> > wake up all the time?
> 
> No. It did not wake up in any of 3 trials.
> 
> Setup: the same two machines, stock distro driver (7.3.0-1004-oem), no extra
> kernel parameters. After each boot we wrote "on" to
> 
>   /sys/bus/thunderbolt/devices/0-0/power/control   (host router)
>   /sys/bus/pci/devices/0000:67:00.0/power/control  (NHI)
> 
> and logged their runtime_status every 0.5 s. Then we unplugged one rear
> cable at one end, waited about 6-10 s (by hand) and plugged it back in. Both
> machines were rebooted between the trials.
> 
> Result: in all 3 trials the port did not come back. usb4_portN/link stayed
> "none" on both ends, no new hotplug event arrived after the replug (the only
> message was "host disconnected"), and we watched it for several minutes in
> each trial. The host router and the NHI were "on/active" the whole time, so
> in these runs neither of them was runtime-suspended. Trial 3 on one machine:
> 
>   00:18:37.726673 msn01 kernel: thunderbolt 0-1: host disconnected
>   00:18:38.144 p1=none p3=usb4 host=on/active nhi=on/active
>   (no further change in the following minutes)
> 
> We did not set power/control on the individual usb4_portN devices or on the
> upstream PCIe bridges in this test. We can try that next if you think it is
> worth it. We could not enable dynamic debug for thunderbolt in this run
> (writing to the dynamic_debug control file returned "Operation not
> permitted"), so the log is less detailed than in our first report.
> 
> The link state and kernel logs of both machines for the 3 trials are here:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/runtime-pm-20261216

Okay can you do the following?

1. Enable dynamic debug "thunderbolt.dyndbg=+p"
2. Boot the system, nothing connected
3. Plug in the dock
4. Verify it is enumerated (tblist or dmesg/sysfs)
5. Unplug the doc
6. Plug it back

I assume this is the flow that triggers the repro?

Then provide full dmesg.
