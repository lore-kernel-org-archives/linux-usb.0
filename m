Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600407;
	b=k3BYK+FpPGQac/Z78Taq2t7zHc2DSoMRoAKf0/z2GIniH+yefwg3PgoZA8E0VGV/cO8d
	 4uQ5piIqmcL5mkBYffRbKWIkwSkd+PWWAoNTdHjEcB+bODU/7y384rsJUa4MLZk1jpl7r
	 ugDVdnrls5QK1y8ydll5bvUInxkluV6uTVKmkkDrxiMuNuYo3NSr4EPSRhamFZTZUjmfF
	 lH5Ag6uTHBgqqrjTw2WRtOKHbIT/+qVnc5pWTmok+RALRB19Gsn5k2fIIYS99ETltA01F
	 8J/5D64Z/rJaqzMOIa/ViN3DTf2cVsICgAg3M7gSuyzYN++eGkeyvKWLg94jJWw7mzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=K7yGcJ8PEyYerRYX6dIn7guARPj33Vt7huenffj2ELE=;
	b=Y+4cUnwsV/OHvIWFWm2PyQIiA8nieWbXbrvWGRR5yQr8F7B4lowXYYx/GrGpLSVLKvVF
	 E0AMyph1cdHcVot8x4R0kqpoG/nMM0b23Ar8iYzNWUWeuDIQ7xrMSg2oUUWNbkIV6ZLUh
	 QcoKlo+0EQuxnE3l9ZmCJJrX1H0GwirqJTgurLI2VWSwf5mUNXEBePi2gIt7OC0WRUxcP
	 0vL226yF4M/Ltk6PPaayOyEEH3mdMnLMkG9TAEcxrQTiTLDGMJac0nCA1XwlHAzovMcfw
	 BBOxu90gcJPGjHLFmAgi8AFu67DjgchIrP0u8HA6DJxA8MiNhuK6GJ7qdHSp5aGAZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YX5ozTzf;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B5606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YX5ozTzf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797600407; x=1829136407;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=K7yGcJ8PEyYerRYX6dIn7guARPj33Vt7huenffj2ELE=;
  b=YX5ozTzfQmeRXjvPy5KP1ugW7tQLzhSbHTzWehrpFkzD4Jns/d7L6Q6C
   JAQTxobgW7rp07s0PN785itzgO7o/UO239nttdJ2kC7EYHbdm8774I7xb
   +4vRdMZm4nI3T90NVwKsHljXHH1MSKZY5z5BMzVEYo+a5aavTmiGTTt5K
   m4+HH62RZqR1rAsPb4ar/jKEctTETHJVb8AL+WOZhcNb6PVyhHhnIW5j6
   plhlIEWY/S+P3iqx3Swj8uv3r98bzJk3dAEWSz+AlYORz9vw4otsTlW/9
   1RVWUPKdegpgYyTgqFd3fIzizAqDOC3dvmu8gNuIlfmrDQFiUPoTc9hCS
   g==;
X-CSE-ConnectionGUID: 6Rch0hvHQwiZmtrdV9M2ug==
X-CSE-MsgGUID: JOyTli02T92jvVtE4DTbOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6764455"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6764455"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:26:46 -0800
X-CSE-ConnectionGUID: F5397s/rQ+i5iS8TXBzIWA==
X-CSE-MsgGUID: /gFMt4fXQuGUFDOZqPLXHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17906781"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 05:26:44 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 4AF5899; Fri, 18 Dec 2026 14:26:43 +0100 (CET)
Date: Fri, 18 Dec 2026 14:26:43 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261218132643.GB167635@black.igk.intel.com>
References: <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com>
 <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com>
 <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan>
 <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com>
 <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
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
In-Reply-To: <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>

Hi,

On Fri, Dec 18, 2026 at 08:58:58PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> Thanks for the patch. Your hack applies to 7.3.0-1004-oem with one change:
> tb_retimer_nvm_authenticate_status() has no status_len argument in this
> tree, so I kept the same logic (return -ETIMEDOUT from the status read,
> retimer_is_last, retimer_is_cable and retimer_add and bail out of
> tb_retimer_scan()). Everything else is as in your diff.
> Setup: one machine only (loopback), rear port 0:1 to rear port 0:3 with one
> 80 Gb/s cable, booted with nothing connected, tbtrace enabled, then plugged.
> First plug after boot: the link came up and stayed up (both ports Gen 4,
> x2, CL0, PORT_CS_1 pending = 0). "disabling sideband transactions"
> appeared about 200 ms after the retimer read started and "no switch
> found" at about 300 ms, but the XDomain was found about 1.5 s later.
> No unplug event this time. I cannot say whether this is the patch or
> whether loopback simply does not trigger the drop; the stock-driver
> control is below.

Okay, I suggest also to try the mainline kernel just in case (although I
suspect it changes nothing).

> Unplug one end, plug it again 6.6 s later: failed.
> 0     Hot Plug Event (both ports)
> ~1    reading NVM authentication status of retimers
> ~92    Hot Plug Event (unplug) on 0:1, ~95 on 0:3
> ~500    0:1: "no switch found"
> 0:3: "link is not up (state: 1), retrying..." x7
> ~1230    0:3: "is unplugged (state: 7)"
> Afterwards both ports stay at link=none, adapter state 1 (Training).
> So the unexplained unplug also happens without a second host.
> Registers read about 40 s after the failure (the same values about a minute
> later):
> tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1  -> 0x80120408  Pending=1, Target 2,
> retimer index 1, No Response 0
> tbdump -r 0 -a 3 -N 1 -vv PORT_CS_1  -> 0x03220008  Pending=0, No Response=1
> tbdump -r 0 -a 1|3 -N 1 -vv LANE_ADP_CS_1 -> 0x4822001e,
> Adapter State 1 (Training), Gen 4, x2
> So the pending bit on adapter 1 still does not clear.

What if you do:

  # tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=1
  # sleep 1
  # tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=0

does it revive?

> Control with the stock driver, same machine, same loopback (booted with
> nothing connected):
> first plug: came up, same as with your patch (so the loopback does not
> show the drop on the first plug either way).
> replug after ~9 s: failed the same way. Unplug event ~107 ms after the
> plug, "disabling sideband transactions" at ~604 ms, "no switch found" at
> ~1.10 s, both ports link=none, adapter state 1. PORT_CS_1 on adapter 1 is
> 0x81220408 (Pending=1, retimer index 2) and stays that way.
> So with the patch the scan gives up earlier (~500 ms instead of ~1.1 s) but
> the port does not recover in either case; one run each, so this is not
> statistics.
> Attached (gzip; MAC addresses, UUIDs, serial numbers, router UIDs and host
> names redacted, UFW lines removed; times are seconds since boot):
> dmesg-patched-first-plug.txt.gz     your patch, first plug (came up)
> dmesg-patched-replug-fail.txt.gz    your patch, replug (failed), full boot log
> trace-patched-replug-fail.txt.gz    tbtrace dump -vv of that replug
> dmesg-stock-first-plug.txt.gz       stock driver, first plug (came up)
> dmesg-stock-replug-fail.txt.gz      stock driver, replug (failed)
> trace-stock-replug-fail.txt.gz      tbtrace dump -vv of that replug

I don't see these, did you forgot to attach?

> The replug dmesg files were taken after the replug and also contain the
> earlier first plug of the same boot. The trace of the first plug is
> not attached because I
> drained its beginning by mistake (the replug traces are complete; tracing was
> disabled before dumping).
> PD firmware: we do not know how to read or update it on this board. We will
> ask the board vendor and report back. If you know a way to read its version
> from Linux (UCSI or similar), please tell us.

You may be able to check it from the BIOS. Sometimes it's part of the BIOS
image itself so upgrading the BIOS may also upgrade the PD. Other times it
may be separate.
