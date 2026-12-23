Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002821;
	b=hV/Fzuy+p6Zr0MJFg1vFdULL+pyQQ+8p+BvF0cTHna6eee2iV9rSpgbXBTi/+9xWDLcj
	 lprX9hAmaUmlbaunIJbxaCin4k6+9GMhaxf2ovthK83y2PkAsFKWizIZ9FjAY+77+Bszq
	 sKk7IJKki3ioMHfuTg4FDEyKCOqJ4rEIAfe3vDoAd84rAElRrnlltIpRmUvGxZdsR2X9F
	 sUCXjvn/glhLrIWxsMsvCdaStPqN7gKcvtDzi2oQ2uVmN5CmMgTPsNrIo1oTJWGf5w3Bd
	 qc/QrOiUgfvfWAmFkThvIlJGpqO0vKy94SWqWDZ5gZpnM6u2+xF9Lr/M1whk7isPzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6CR+YTbsSYxy+huT3LcY00E6aqlKmAtVdh9lzcLjsH8=;
	b=uGSuaEXTy1IrHb0NAVPidrILz5l9tgaX1WlBCuN0zeRh+aWreZXX6EihKuwRI6s+aAlk
	 NgMgMGJWbvXFVVefW6J8sTraxBsrG0/RwDRbndAvjD5i0QM58vXNp7BaIDdQoMpG1zXdN
	 EcOJqgqR+5LTpuWN3ZgzowehJeXLUKA1LvHfByZPPgt1rKRHE9lKFY8KTSCuwm6UxbHAG
	 twoq6Rpti2B+y2es3+Pt80DWHlnqB9B3N+PuWWI8OWaleMTv/iymRe9AiA3CSLuz0vhw4
	 DYi1trtk+24jfe43g6H9dUVrJJxFNjrJ+RIEbjFJKw4bnADaqE2e8YgYHA0tPJRHRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qiljd3FK;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58F8606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qiljd3FK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798002821; x=1829538821;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=6CR+YTbsSYxy+huT3LcY00E6aqlKmAtVdh9lzcLjsH8=;
  b=Qiljd3FKT+eMC1mnQxSBHjLhqSXMBWno/xNRHn+0jtBGfq0HAA9z35GH
   c31GbSaFJScw0yXnFkEzW5KIe3q3UDqGOynRtHTdYWWp2UFZgMblClybL
   9F3HqM4hX7c/ATGhaBq6+jngYaVVyyK90ldvmfbrX2M+apKei/DfMIImu
   hJ62OLLNn11GbiEVOYxo/rPf9A97G1iRAnE1PCewM1GTj40pgobULO/Od
   xgQZtlUxzbcc5pH+Tf6ANWw1dKtE2VasrOVINGV79Pd1Okqmmx9rb1lUx
   rsWbzE0yKSGU74y91GyJDYIZRL87m+EtmXZItCwn6vJ96wEXds13X+ioj
   g==;
X-CSE-ConnectionGUID: HYzS3Fr2QRO3xK7waKPgSg==
X-CSE-MsgGUID: orWQfnevTmiu4G3wpMm7Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7001480"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7001480"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 21:13:40 -0800
X-CSE-ConnectionGUID: JHuTMglMSjeprfe3jCHDQA==
X-CSE-MsgGUID: /sdOJ6hSQOaZnJ4N/yz/MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16356612"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 21:13:39 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id DB68D99; Wed, 23 Dec 2026 06:13:37 +0100 (CET)
Date: Wed, 23 Dec 2026 06:13:37 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261223051337.GK167635@black.igk.intel.com>
References: <20261221091547.GC167635@black.igk.intel.com>
 <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com>
 <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com>
 <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com>
 <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
 <20261222072834.GI167635@black.igk.intel.com>
 <CAKj1K6GUVdzc3Eu5FXR1O0DMM0824wKoHj3FT=6-apj-GDvzOA@mail.gmail.com>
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
In-Reply-To: <CAKj1K6GUVdzc3Eu5FXR1O0DMM0824wKoHj3FT=6-apj-GDvzOA@mail.gmail.com>

Hi,

On Wed, Dec 23, 2026 at 08:05:18AM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > It is possible that the same unplug happens but it goes unnoticed because
> > at the moment Windows does not access the sideband.
> 
> That fits what we see on Linux with 80 Gb/s cables. With the retimer scan
> skipped for the host-to-host case, the early unplug still happens, a new
> plug event follows about 165 ms later and the link comes up by itself: 9 of 9
> plugs so far, about 1.5 s from the plug to "new host found" in the last two.
> 
> We also tried the skip with the 40 Gb/s cable (Gen 3) today, one run. There
> the unplug came 48-50 ms after the plug and no new plug event followed, so
> the link stayed down even though the driver did not start a retimer scan.
> The ports were not stuck, though: after changing back to the 80 Gb/s cables
> both links came up without a reboot.

I guess same if you toggle link disable (LD) bit with the Gen4 link?

> So the Gen 3 case looks like it is below the driver, which points to the PD
> as you said. For the 80 Gb/s case, would it be acceptable for Linux not to
> read the retimers of a host-to-host link on hotplug, or is that access
> needed there? If you ever want to try something in that direction, we are
> happy to test it.

I would rather get the root cause of SB getting stuck fixed. Even for
host-to-host you may want to upgrade retimer firmware or run lane margining
so SB access is needed (and there is nothing in the spec saying it should
not be done).
