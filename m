Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921134;
	b=DKR/a8AD/sVJ3+foX5iEQFSPGY4UZAQjMPJKOGNbEsgjS2/tbTAbWN3JUepcW0+N+Pzx
	 7HFBZG6yTEcNl41sR2imp80IsfZNhTrLDwX0RdZ+cQmS4FSBmmctM7EsPPoF/QlIfgZNg
	 sttoDzmoL1gBd2XIMWyN0MkhIOQ97EFprlBGfzoUeS63beuqNZdBXVLjvdpwgfLPiuQTJ
	 VPAfLY+eJopssvE56+Q5Y7WV0Stiwf4fjDZf63RwEcuPpcy3EQcUkSB28H6Fl0adS1Cia
	 WDDK010KmZRCRR7DqewIf4GYyZclYMalXYoSBZHGpNHI8637N4W2vZwveaiB6L/4Vgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=kPsI3C5Ot/3scQ4/y5t7ilVLJ7d7dDqNrjUyF98J4JU=;
	b=EAIDwnAqHDLLAzYESmFe8XASrm9ip4turgq09N/I5AWpclQWTfw/Y6FPxfxyhi8ILoIm
	 YPiatM38XOEyCCKIaTiQPLxPOjh+RAh54I8xgF3Zalfo6puY1TYxquFp4R+2wyj4JlwMG
	 cTu/KwDwBE8ZYrwIlk1Y0lahPY7bixC2Npn5px01sKHGfrpNqjp1x7hMo5hdm+/fHTYJS
	 azjTMMb1pmrP9QJZLtNWMqq9BIKojWPEBpwDQWvrsACIAb42fUnySSFbG53GG+gVl2jkz
	 eZUOnzdhDk1O8OSm15jw6bpqGK952FP+rcSG0A8hs5rZ2ILhs4bXcO8X2nIaEUNICEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HckjvJvs;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5794D606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 06:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5794D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HckjvJvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797921134; x=1829457134;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=kPsI3C5Ot/3scQ4/y5t7ilVLJ7d7dDqNrjUyF98J4JU=;
  b=HckjvJvs3QMgbTcFGFXBUSCh8MnuyEnYD+HiRCxM0cMpY7jie6h5GJQi
   ISZjcaZbumJNH/ACA2U19ubLoBofrnNfxvpAFAS98F0RpwYj+cord/87m
   vDhn9ZwsspjqM/znXCN9o8WAgFucEldERSAdx1R8xEkCfQl3HypLTC2ww
   mF/oiONsDSZnEW/tf/w/GN7y3d8gEG3bQXVCKRTB4u7y48omJRGqcfTk9
   6ZMzzfcLuFTGzTcHRlU0xzF4TDQ7l6WzesQO83lDBFslvvrtY61h48+L7
   1jeO+kUTUTjAx6WaYI++kOX3PT5PKxv51Z47jzVVeam7aaZw3oiiMjvJz
   g==;
X-CSE-ConnectionGUID: /p9ldfgKR9uPqq4DDZvBCw==
X-CSE-MsgGUID: Cw1W57umSBaynUnRQMBR0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6622683"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6622683"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:32:13 -0800
X-CSE-ConnectionGUID: rR+X0e0zRpKkDMnWL5WJFA==
X-CSE-MsgGUID: NOihcJ4jTJOp6OMUlvYK4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19277923"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 21 Dec 2026 22:32:11 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9BD8799; Tue, 22 Dec 2026 07:32:10 +0100 (CET)
Date: Tue, 22 Dec 2026 07:32:10 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261222063210.GF167635@black.igk.intel.com>
References: <20261218082336.GA167635@black.igk.intel.com>
 <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com>
 <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com>
 <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com>
 <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com>
 <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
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
In-Reply-To: <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>

Hi,

On Tue, Dec 22, 2026 at 08:21:05AM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > Did you unplug it?
> 
> No, nobody touched it.
> 
> > If you did not unplug it then can you try this again (no PCIe tunnel) and
> > see if it reproduces?
> 
> It reproduces. Same setup (v7.4, nothing connected at boot, not authorized,
> hands off): the unplug event came 10.027 s after the plug, and in
> yesterday's log it is also 10.027 s. The trace shows no control traffic for
> the 9.4 s before it, and about 2 s later the enclosure comes back as USB 2.0.
> 
> I think this is the enclosure and not the JHL9580: in November (kernel 7.0)
> the same enclosure also dropped after 10 s on the AMD USB4 ports of these
> boxes and on another AMD machine. With the PCIe tunnel it stayed connected.
> We do not have a second USB4 device to compare.

I agree this is the enclosure issue. It may have some sort of timer that
resets the link after 10s if there is no PCIe tunnel. This is obviously
against the spec but not related to your issue.

> > There is also difference since your hosts are both v2 and the device is v1
> > so when you connect two hosts the link should be Gen4.
> 
> Good point, so we connected the two hosts with the enclosure's 40 Gb/s cable
> to get a Gen 3 link (7.3.0-1004 with the 1000 ms delay patch, one run each):
> 
> - Plugged after boot: unplug event 69-71 ms after the plug, link=none.
>   LANE_ADP_CS_1 = 0x5c14001e on both sides, so it was Gen 3.
> - Rebooted with the cable in: link up, 20 Gb/s x 2.
> - Then a replug: unplug event 85-88 ms after the plug, link=none.
> 
> So between two hosts the early unplug happens with Gen 3 too. One difference:
> with the 80 Gb/s cables a new plug event follows about 160 ms after the
> unplug, and with the delay the link then comes up. On the Gen 3 link no new
> plug event came, even though the retimer scan had not started yet, so the
> delay does not help there.

Right thanks for testing.

> Logs and trace:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/usb4-device-20261222
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/gen3-hosts-20261222
> 
> Is there anything else you would like us to capture for the host-to-host
> case?

So at this point I don't see any reasonable software way of handling this.
My suspect still is the PD and for that I can't help. I suggest working
with the vendor to get that one sorted out.
