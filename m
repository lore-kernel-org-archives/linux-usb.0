Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729172;
	b=Ajj213Jt6D2qbrkoK0LuxvvC8bV6VRNGaouWpyZSp/u9PAZJduPgMlwMLUM6j4MBKxQE
	 v2uJUv698ULvX82cCdFZEN4TtSAekATRkSNr7PKZYzHPMZy9/hOqqAeQkMRZcmgorcBuR
	 AfxeSATTSHR2jP18S/bwqXFl+Us4Df2rw4kbW5JItknOZwYMokyALVi8EUd7u6KF+XtjW
	 nyhIzapmzUajkc18O1KaEX+LvJ0PW3WkpYH4EXlLF9/oL0kRp8DjF06NHVcxDgcaSh8LF
	 1tlupjDFvaVDj3bj9Od9+3xzAOERQTsvkWzekn0wnw8jRIZBKksy1+9Zbd6WQlpfyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729172;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=2ihhF0wxhp3Imiq6z/YPgS07v2qQSqGr4e0ViRxmX2M=;
	b=dahJsI45BeeVHI3d7seVbJfDl54VyQKaZz/9BvCPaxIAhTZwL3EjQeShUaUjsQAIo5DZ
	 /b4MYD3fGzP+T7JGzYidaWJxNfHxuDmg4gXdB0L5dISdc38GFrO+EJiiQ8PJ9LmHsiYhJ
	 ORyqYB7MrnrrmN2H/LhVNKSVrEQDiKutRkRxgiC8jemAjkU/MHvPSreIjzntdVLc8pqg3
	 NrQZGji1ShDd7um85G1FzlCqzKi1tF2v4CsVuOA6Ii2EN4b8dKGmAyFbh+8PgaeskLwcA
	 yxNmDRcWvoN9EVR0qn5fWlDWh9Sz8A5o31NmewUNINGNzKNGjvcmeHpg8S2N9Srr3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PD07iIK8;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1254F606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1254F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PD07iIK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796729171; x=1828265171;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=2ihhF0wxhp3Imiq6z/YPgS07v2qQSqGr4e0ViRxmX2M=;
  b=PD07iIK8eJygYUrqJ2B43V9/c3l/ZSnJbYxBYAfxCC664wbJXxZKDDdZ
   zhwS+tFJu5hUB6Dvv/9vYAPuQFknDLuwyBmowSBlGJO41cUvJ+BwVgoYa
   8WXr2rgrLcDECreJwJoVk1B/7g4Q44JJVdcVNBL9R5QgsTWtzXBGMHXcZ
   6zFCEXpkAbifVIV0SdrvTFA+IHVb//Y+6YjsJ0lqHUCEhK+Gdf/d12BHp
   OLx68uXnewFlpCLLBbu11UZWahELguy/zJO9flIIC/QBSKY8W1q9ucTCy
   X+wnq+A0NAxY8PfUy08UblBarE3Oj7yL06HMLmgz4BK4APu2YwZ5NkN1J
   w==;
X-CSE-ConnectionGUID: WyJo7Fl7QbCCcsGXT9tSdg==
X-CSE-MsgGUID: Wcj7jlr3R5u36U0Y96oi2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5650876"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5650876"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:26:10 -0800
X-CSE-ConnectionGUID: 0rmXCmRQQZWDo9mWQGSFsA==
X-CSE-MsgGUID: hAKo+PnVSMCE0/jZ7HuCbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15349921"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 03:26:08 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 44EC999; Tue, 08 Dec 2026 12:26:07 +0100 (CET)
Date: Tue, 8 Dec 2026 12:26:07 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Szuying Chen <Chloe_Chen@asmedia.com.tw>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Message-ID: <20261208112607.GF3985361@black.igk.intel.com>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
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
In-Reply-To: <AhtXzdDHSnm27aSW957XQA@gmx.de>

Hi,

On Tue, Dec 08, 2026 at 09:57:56AM +0100, Achim Löbbert wrote:
> Hi,
> 
> On Tuesday, 8. December 2026 03:09:53 CET Jiayi Li wrote:
> > Hi,
> > 
> > 在 2026/12/7 20:13, Achim Löbbert 写道:
> > > May I ask: how was the ASM4242 firmware update supplied in your case?
> > > - was it part of a BIOS update?
> > > - or was it part of a driver update? If so, for which component (chipset,
> > > USB, or anything else)?
> > 
> > I checked with the OEM. They got the ASM4242 firmware from their
> > distributor as a standalone image (NVM 200012.250811) and flashed it
> > directly using a hardware programmer.
> > 
> > Best regards,
> > Jiayi
> 
> many thanks for the info and for checking with the OEM.

Adding ASMedia representative (Szuying Chen) in case there is an update
available for OEMs (and then it would allow us to keep the existing
behaviour of reacting only on the DP IN plug events).
