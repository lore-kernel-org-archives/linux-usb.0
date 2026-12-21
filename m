Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866683;
	b=X2XWYEmBuHYcldNB5/IaFQ+KM+B63Xm8KQTXLjJ8hOWTHSF1z9sZgafsaHuLmrCzk3VN
	 IXNx8Ig9AVaO1mEiqCbfyA5teGTJZlb7cxfSXc9IgEJreDElGDYJL9XR6mFGBbtUKT/K0
	 ObvCdPjTqHy1tX13QoUJ4uZBoC66HazlgLmh8eR4e5BP2nS+l7+kEthXCjm3WvUTJSgW2
	 s5jiK4xqeFNIYEtR9sJajj47l92867IyMcuCnycrnL6orvPZZWZBNBrQoCMvimip+wELA
	 l9yKC6kdENkIZ0A03gVnswHFe2lrdpsSKCbY9kbgNIinHcVOkEqgB0RWFGKBMgdvX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=7R4KIpUd6f8xxG+1+YdYUB2JwGFYBcaHyd6idanJfOk=;
	b=FH0ZxB2p6k0Rmsu9zvGCvtAtXe7tH879TdHayiCBohiGSQdKambSEVmEUY5exyGwHPci
	 Gsj2WPIcOzzgWxBcTyBqgpGJifaAduMC9Lv47gZo6XqIDYAU8e9CtNG6dRR2OYx78lK8o
	 AUbHhah4pgMlCRYRiHNWSFR1JdwTjQLF3BnJ89/bB9zavCjjB+eYFM1Rr93ZW+uGx1JgW
	 czziNp1LjUhedzf0isnj8RlqBRsGkaoLA45dZh4BE4aP6WT1a9mzB34jAOzy813mmDChC
	 77ZutldzfIGQTWOeaAJ//IPtGimEuKuHUJfzwB/hr1T/AOzSRUTn+IqQM+NO5ro7zTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ivVr6mIq;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B21606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ivVr6mIq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797866683; x=1829402683;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=7R4KIpUd6f8xxG+1+YdYUB2JwGFYBcaHyd6idanJfOk=;
  b=ivVr6mIqcqAaYy77AJLfFu7zF0BejLwreMiyG/HtSzA7jqMvW7GuXslk
   DFcNqmLELxefKysDWepekaGKQObj+Q/wBgv4OL/mh3x8lhNRsDqxpRj2E
   lq2VkZzIfP4n7TXwWTXvWF0djIK8X4gSNQs+vzPoJqYZAqDGzalfxNGT2
   CiJE5JUnK9l/VBpo+0l7KXqv+BhJ3v1VdVPoV1MC2ClFnq94NFBsNjYfU
   MCM3Qj/A8jPw1QoRBMV9hAF44lRC8UZsZn2Hl5aV6T4/p9FMzldMEBChV
   QfMokzXKso6mPb6lfDVig5XNzRtyhsm2DFnv1HutYcUpLH59Q3AQ0JIhd
   g==;
X-CSE-ConnectionGUID: 1Uf0PouKSba8BiRENwt1dg==
X-CSE-MsgGUID: SVV5sbMWTTCcZmYuDmAoSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6821303"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6821303"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 07:24:42 -0800
X-CSE-ConnectionGUID: hw+EZIc6Sr6qA5hhheFY5g==
X-CSE-MsgGUID: sI9KQQccSZWYryREWGnQBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18486190"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 21 Dec 2026 07:24:40 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 6961F99; Mon, 21 Dec 2026 16:24:39 +0100 (CET)
Date: Mon, 21 Dec 2026 16:24:39 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261221152439.GE167635@black.igk.intel.com>
References: <20261217135535.GA2780@qnap.lan>
 <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com>
 <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com>
 <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com>
 <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com>
 <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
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
In-Reply-To: <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>

Hi,

On Mon, Dec 21, 2026 at 11:56:19PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > Do you have TB/USB4 device that you could connect instead of host? If yes
> > could you try with that and see if there is similar unplug and take the
> > logs and traces?
> 
> Yes, a USB4 SSD enclosure (ASMedia, 174c:2463). Same machine, rear port 0:1,
> v7.4, booted with nothing connected.
> 
> We did not see a similar unplug, neither on the first plug nor on a replug
> (one run each). The retimer reads completed in about 0.2 s and nothing got
> stuck. The link to this device is 20 Gb/s x 2.
> 
> - First plug, device not authorized: it was unplugged 10 s after the plug and
>   came back as USB 2.0.

Did you unplug it? So this:

[  198.014836] thunderbolt 0000:67:00.0: acking hot unplug event on 0:1
[  198.014959] thunderbolt 0000:67:00.0: 0:1: switch unplugged
[  198.015356] thunderbolt 0-1: device disconnected

Or this came was unexpected too?

PCIe tunnel is optional so once you plug device it should stay there even
if there is nothing tunneled.

If you did not unplug it then can you try this again (no PCIe tunnel) and
see if it reproduces?

There is also difference since your hosts are both v2 and the device is v1
so when you connect two hosts the link should be Gen4.
