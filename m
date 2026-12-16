Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423417;
	b=VsNl/IPcnhXm8/xz7GBoyS+FiUOvTaVrnDyQxco9Jcjd1PEe5OZwmFJOa+W5FSeAxiMh
	 TIa//qNzmNrqXVz4WyXuGXFyZlxGFIbNK73wKdJ0XkaA0wdBfV96420vzK+pk0s70O9Ly
	 AmKnMBhuOjwBZpz6Rxw19FgeRWUOuLJGhSoYH7Ex7IRL2JUpbQAs1+2nRmJ2dtvkWVAni
	 zGClWsfMu3y660HgYKk/s3E/SRTN5vQuiIe81PpH5NpFCc1EJ18lydxccCi5lIzzK44UK
	 szA06B+MJIiH3RS+aLnM18oYzDmr/Avy/Nc/EvsF3apUsMBio4o24mGPazFnkmstlCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8l6QnihhcFfiYk+4tScLFJCwqzQZOvWviC06DtGdC1o=;
	b=FC6rzFcYJXAon/ABHib9DOIWkdynMB+MazwsbJwMW28AneovTr0GekEbYsVLP6nIih4z
	 JP01uNKAngDvlQxbSngJuIFACXWyA94vVCnB1T6BvO6lBD9QKvx33+T1LMB5kjbIv/hBr
	 KTdFegkosftNYeKfN9OORlPnrZ7+GNu6IGashqXyQSBFEldnh6FczN4gK/72rhqshzv2m
	 OMJc9c3egyv9tBO9e9RgJoQOpEweEvFfe4M3zWMfiagqtj6RXAcBM+Q2KQ4A1rkTBo52B
	 TTEk1tNxeJN50kSPYPpsTdKKQqWhRHv+FUTKJgs71/86UWDAxubq8EYIzHibxiOh4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cj07j4Ww;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E82F606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E82F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cj07j4Ww
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423418; x=1828959418;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=8l6QnihhcFfiYk+4tScLFJCwqzQZOvWviC06DtGdC1o=;
  b=Cj07j4WwYLyH7JfzRIJfRRmMlqTC9QdH7IFiYBskHOdnLsamzcK5v1dW
   gaXV0/8zhP6BzP2OzSxVPGEHbOAabRm0WBohYqfzrEVptYvMj61JX6r46
   LONjmN5/6Tvxq7AW2gJ3zWprDnQiQT5JCAIjypLE9SMsUXMyFEC/pxX4u
   vd9gKOIeiRrHtssemqy+dVhBuy5r17Y5PF5OHai1p3KH7Bm3+DQWFPw/O
   ijVNbHofNBAyvHkLCCLKuL2b/BnkJDT5D61/VWGH4zCCI8S6D37TybWtP
   EL6PLStJhzDHmRVsRwA7AYAH+6hS9c1xRe8ons5kZA9sQxfmX6sKqw5xu
   A==;
X-CSE-ConnectionGUID: 4K/RYF8nQLaUziXlcLSPDw==
X-CSE-MsgGUID: uTaqjsBnRNyMYN7fWpgXqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440451"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6440451"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:16:58 -0800
X-CSE-ConnectionGUID: Ce60A5C9RtGm344OIiJipw==
X-CSE-MsgGUID: Nn+ABvwVQPO5rgubGGikTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17277283"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 04:16:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 039A699; Wed, 16 Dec 2026 13:16:54 +0100 (CET)
Date: Wed, 16 Dec 2026 13:16:53 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: Mika Westerberg <westeri@kernel.org>,
	Yd =?utf-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>,
	Chloe =?utf-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
	Jiayi Li <lijiayi@kylinos.cn>,
	Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Message-ID: <20261216121653.GM210128@black.igk.intel.com>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <20261211075519.GE14338@thinkpad>
 <f4bb61fbd78c4b928e5c1c2b531d3647@asmedia.com.tw>
 <beLuSUxrTM60pV6wBPEjcQ@gmx.de>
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
In-Reply-To: <beLuSUxrTM60pV6wBPEjcQ@gmx.de>

Hi,

On Mon, Dec 14, 2026 at 06:29:46PM +0100, Achim Löbbert wrote:
> Hi Yd, Mika,
> 
> On Friday, 11 December 2026 10:19:23 CET Yd Tseng(曾裕達) wrote:
> > On Friday, 11 December 2026 08:55:19 CET Mika Westerberg wrote:
> > > On Fri, Dec 11, 2026 at 07:33:12AM +0000, Yd Tseng(曾裕達) wrote:
> > 
> > > ASMedia periodically releases formal ASM4242 firmware, along with a 
> > > firmware update tool, to OEM customers based on their feedback. Once 
> > > validated by the OEM, the firmware is distributed to end users through 
> > > the OEM's own channels.
> > 
> > Okay thanks for confirming. Can you also confirm that the DP IN plug event
> > issue when host router is enumerated, is resolved in the recent firmwares
> > available to OEMS?
>  
> > (I'm hoping we don't need to add any quirk code to the kernel)
> > Hi Mika,
> > 
> > Yes, I confirmed that this issue is resolved in firmware version
> > 20260520 and later versions, a driver patch is not required.
> 
> Many thanks to Mika for reaching out to ASMedia and Yd for the confirmation!
> Good to know that this issue is resolved since firmware version 20260520.
> 
> Unfortunately, not all OEMs always distribute this firmware to end users.
> To my understanding the firmware is tailored to each OEM and maybe even to each 
> of their hardware models. Taking the firmware from another OEM is not an option 
> and might brick the board, or at least the ASM4242 USB4 fabric, correct?
> 
> In my case (Gigabyte X870 AORUS ELITE WIFI7, BIOS F13), there is no ASM4242 
> firmware update on the OEMs supporting web site. Instead, there is a hint:
> 
> "Due to different Linux support condition provided by chipset vendors, please 
> download Linux driver from chipset vendors' website or 3rd party website."
> 
> I contact the OEM and also noticed that Gigabyte has a vendor account on LVFS 
> (Linux Vendor Firmware Service),  but with no relevant updates till now.
> 
> I agree with Mika that the best solution would be the ASM4242 firmware update, 
> if available, instead of adding quirks code to the kernel. Any advice would be 
> greatly appreciated.

Did you get any reply from Gigabyte? Sometimes these take some time to land
to the OEM firmware bundles.
