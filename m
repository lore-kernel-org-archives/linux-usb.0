Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026962;
	b=OEpZHlVUDqD2j32YzV/5kHBYmkRxqmJMlt9tTJiPclVsD8QYlrnWp9nUAYe/8ovyfH1A
	 5DvSuxr1PBVA3XAE6XJu/zHLdvnWgeVpjAmaA/9Uxn4C+CC4tiQTRVMEXc5wjOrVwvdOP
	 D1d3RV2K10+xKe0zo0slWK9LoOUfjS4Wbvqh4bcJGOt3zPsRiFZ+SefDLsg8ixan/dO/V
	 U3HAKETCdM5VCXiAkSGN4+Y5Vit7EAcbgdV5aNWl56g34Jn91dZy0vw5JMCPw/eNeun3D
	 BfNp8qs5lYWJn8OT3QVnNX7e/V/Vk7Mqhc1nasJG5gZZErdRUeQ5OxGahWvBXI9JYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9lMVxkFzZfuMjqY4pv1V0LR9naE76ZyLoDXjhPTIt2c=;
	b=dF3J6pWNecBGeM8X8Jn4v5sQtFiUt5p2DD/sFpO9CdbolQpBl1APi+r5j3IAeL3uzHva
	 KxMZfSt9S/ThqeA6JDCEsV/am2U6KUhKdGBbg8dNl072YGZcRIx+OenaM6vrMTCfM/3Si
	 Q21bJjuFkSRGjN0H90TBLev0TRBjpSULPg84i+OfkFOZSo4oDCwkoahwTEGI73XQTptU7
	 8e0tuYhW+FRB2SrzmqnsimrZiiLR+TPbevTiQBuSjz4ASDexsDRka7jQ2zXFmt+F4XVsF
	 0LDdYYZ/It5+mcag5P9qNsOpZLwYvVcULek0Phv3L17Axa/06pVAkR5DeYASA5yHEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZeZb7Wdi;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2A3606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZeZb7Wdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798026961; x=1829562961;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=9lMVxkFzZfuMjqY4pv1V0LR9naE76ZyLoDXjhPTIt2c=;
  b=ZeZb7WdiKQPTT1wh3k/lZx0tgHOamW/cBca67ZRpuyON81GnhtL50Rph
   4byjcRGRNsGNxITNiT2LcRXWNVuTVbqsFJ6SWa5XIC/hOSUUMncr6Wyip
   /iAPsmbWqJxFfhCQ3u59mjnvcZH9YKLJcL7ekScb9FJeSgF1Cq6WORsLz
   VfMWtLKi7dyyja9+l91teSlZ3swE6kXLQMaJro7qDfC5bscz+HmB1Ne5J
   OsGdStf4seY+BBo8crfFMAh9J+nqJo2E9i8Gm9A8Vnu6MiP7d7FfBcWq3
   RR4UDrugsNc4by9UrfzFGhf8xpMPNXAWkWghYD/JxroYo/FbvrA/5Hol9
   Q==;
X-CSE-ConnectionGUID: XnLyfIvdQ0K+GDqVVYdTfQ==
X-CSE-MsgGUID: 5dFV97Y1Qrq+mi2rPi+j5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7159552"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7159552"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:56:01 -0800
X-CSE-ConnectionGUID: +iKyPa/nTs22LPUjyIHbpA==
X-CSE-MsgGUID: jYXVZXxiTZqgCDL7LriyFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19542493"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 03:56:00 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 818D199; Wed, 23 Dec 2026 12:55:58 +0100 (CET)
Date: Wed, 23 Dec 2026 12:55:58 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261223115558.GL167635@black.igk.intel.com>
References: <20261221132843.GD167635@black.igk.intel.com>
 <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com>
 <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com>
 <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
 <20261222072834.GI167635@black.igk.intel.com>
 <CAKj1K6GUVdzc3Eu5FXR1O0DMM0824wKoHj3FT=6-apj-GDvzOA@mail.gmail.com>
 <20261223051337.GK167635@black.igk.intel.com>
 <CAKj1K6HtGCTr9PA0WmHeYYsbz_rt11__yC9_XzSntc41jPy9qA@mail.gmail.com>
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
In-Reply-To: <CAKj1K6HtGCTr9PA0WmHeYYsbz_rt11__yC9_XzSntc41jPy9qA@mail.gmail.com>

Hi,

On Wed, Dec 23, 2026 at 02:40:08PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > I guess same if you toggle link disable (LD) bit with the Gen4 link?
> 
> It is different, and I think this is useful. We toggled LD (LD=1, 1 s, LD=0)
> on a healthy Gen 4 link between the two hosts, 24 times, without touching
> the cables:
> 
> - No early unplug on either machine, 24 of 24 links came back.
> - 10 of the 24 were with the normal retimer scan and no delay, as in the
>   stock driver. The retimer reads completed every time on both machines and
>   the sideband did not get stuck.
> 
> When we plug the same cables by hand between the two hosts, the early unplug
> has come every time so far.
>
> We also counted our loopback logs from Dec 19 again (stock scan). Of 16 plugs
> by hand, 11 had the early unplug and all 11 ended with a dead port; the other
> 5 had no early unplug and all 5 came up. The 4 LD toggles that gave a plug
> event had no early unplug and came up.
> 
> So the early unplug was only there after a physical plug, not when the same
> link is retrained, and the sideband only got stuck when that unplug came.
> That seems to fit your PD theory.

Yea that really points to the PD since when you just toggle the LD it does
not involve PD - the link is still in USB4 mode. When you do physical plug
it's the PD that negotiates with the partner the link mode.
