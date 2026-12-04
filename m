Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372859;
	b=ZQj0mYLUuyho5rnn7P/eXhe/Ruo5L2wk4oCTfd9ONiguxQx2ejDbBkXw9bJhiKPViYHU
	 ba1KmK1L/M2OMisBCQSZeJNgcc9urgnJMrQm/Cj4tg1NPgihM29sIOo/ignvMAMGbbATe
	 QY9qBaay/tYtrKYlfZ8nxktBTuP8w4qpc3AnYRdUqOcvi/xw7Amk7BN0Hw72UrexFI32y
	 fmCNoRTdmzpCponaW2jksRQE3L2sxsxOHnnDRuNvdoAPNxup5J+brxwgzVuUDaHU9Pkr2
	 JVIicf0IYEApqW15jhVXQf+mslXShuZuWAjwb1420gp645rRHVBczPgbQYtihA3cDiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KF7yN1X59UR+ipMuLAXjakcah28MptkCUBgnoNYxsOA=;
	b=xbkDCdT6AUg4ZmDPDtaQhT2WWbPc1WoMnEkLKj2vK7MtP19MIewicg33Hyb4L3jW2/TV
	 AK7BJWp+n6f3vOR12DaUrXvR6G7hiAzip3HeZz8Q8No8nyHFWE3E37KEyBu6QUCKhmoiH
	 jaqrgctrjSrT8Cm8Yz+kR5LskLNLgbZFHRDvxSYNbhu1hclm+XSJ4TWkqmWawisPqK1qG
	 ziXQmNJnvR8rP4mEWjWl3sZ6IKy+XImmHvqke6aPQgra7V3gMezYjS8rs8Q/GxcJUPqI6
	 PAl0WaDL8ICMHlBxQptB+/cgal3Y8R8gmTZP8jkNNVyFr39N1kYKrveHOi4N2rB110A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Xyoe/Lpq";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBD1606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 08:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xyoe/Lpq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796372858; x=1827908858;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KF7yN1X59UR+ipMuLAXjakcah28MptkCUBgnoNYxsOA=;
  b=Xyoe/Lpq2iLQI+L2QlLJE1NJyq3QyCByfUl78BORsQiKWwrroTGCnaH6
   Fh4BmVSEuIyQ2c7IM9fS/ZSAarum28IvNbUrV0UkyyfwdXDzwvn8pEmBZ
   O85doXtKmi3RD7ZGIF+kpgfv6V0HiGD3/QgyIK8Cehobgj+KOwV2dQlsT
   5lvL2H4BJHVxl2Ox4Gi3uWiUBs8Cxnq87pL3UEq7d9Z2AInNy280eDA4l
   YUEREdhDhLRwqYTO5u5H0tL+gMrUTB6L+e4I8p9DnkWY7+JLtZsVmgz6c
   oA/EMReYtyFs4ZofMiG245Ls5/xVzu29qQSyeHL3U7L/rhtMChbA2JhAj
   A==;
X-CSE-ConnectionGUID: f/xQl2E5TWWY1DVqOery9Q==
X-CSE-MsgGUID: 0SQCdyf4R12hNcDfBgn+bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5273733"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5273733"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 00:27:37 -0800
X-CSE-ConnectionGUID: FCVJFvNvTqa7tam1f5sqSA==
X-CSE-MsgGUID: 3BXj0flOTgO0sdN8Rv71Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14409807"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa009.jf.intel.com with ESMTP; 04 Dec 2026 00:27:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id AF60898; Fri, 04 Dec 2026 09:27:34 +0100 (CET)
Date: Fri, 4 Dec 2026 09:27:34 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: linux-usb@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>, Lukas Wunner <lukas@wunner.de>,
	Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>
Subject: Re: [PATCH 0/9] thunderbolt: Introduce USB4STREAM coupling
Message-ID: <20261204082734.GD953667@black.igk.intel.com>
References: <20261125152623.456054-1-mika.westerberg@linux.intel.com>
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
In-Reply-To: <20261125152623.456054-1-mika.westerberg@linux.intel.com>

Hi,

On Wed, Nov 25, 2026 at 04:26:13PM +0100, Mika Westerberg wrote:
> Hi all,
> 
> This series makes it possible to "couple" streams through host or device
> router lane adapters. For example we can have topology like this:
> 
>   host1 <-USB4/TB cable-> host2 <-USB4/TB cable-> host3
> 
> You can already forward stream from host1 to host3 through host2 using dd
> or similar but we can also make direct tunnel through the host2 host
> router. This does not consume CPU cycles of the host2. Same can be done if
> there is a device router where the hosts are connected. It will take the
> shortest path.
> 
> The first patches are fixes that the rest of the series needs. The usage
> steps are in the last patch.
> 
> This applies on top of my "shared buffer" series here:
> 
>   https://lore.kernel.org/linux-usb/20261119171232.1616316-1-mika.westerberg@linux.intel.com/
> 
> Mika Westerberg (Intel) (9):
>   thunderbolt: Add and remove XDomain services outside of the state work
>   thunderbolt: Unregister XDomains when the domain is removed
>   thunderbolt: stream: Keep better track of the HopIDs
>   thunderbolt: stream: Validate the ConfigFS group name more strictly
>   thunderbolt: Allow DMA tunnel also between two lane adapters
>   thunderbolt: Add KUnit tests for lane to lane DMA tunnels
>   thunderbolt: Add tb_xdomains_enable_paths() and tb_xdomains_disable_paths()
>   thunderbolt: stream: Introduce USB4STREAM coupling
>   Documentation: thunderbolt: Document USB4STREAM coupling

Applied to thunderbolt.git/next.
