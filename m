Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047854;
	b=YhxEmokfq5qtic8YnoQxw7XtqV3FsBKd0MXhlM923kUGyNqy9BIk9cq/quQAnSLF3Vsy
	 XnLCkiac+ua8RUBso3UJWMBoxn4i91jXQAu9oywKLcyQVZz4Gczj+uPyJTiXGo2tPSNAC
	 dHnipxBqeSYJ788bXN2Yn6xR9E/GE3vo/b/1z1POd9iw1ukerZ7k4Rb8za5nvwyuK2YkP
	 whVPB9Gf2xiTk0La7gj5wUMFlXm5zI+01eRX+citrqDe4/Yd0WSrYuYUmjRqb1rBtLhe3
	 WFfmBBa10rmaUUoINepw9Q4RIcCx58RveS0dJe3tOBFqgejJjG5+w4MWwSq1NtwZjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tcEFHdytSEoUPBqLbhtRQTgRYtpvbpA/g3e2TvFcX1U=;
	b=3LCQ3lMNuKQWyn1F8Xv44EiP4rdFXsrPuqGY8PxTxhvKIh7az/VGFzonBvP4ac2a0Qx5
	 2icS/Gb3fVq+aualmnM8L5Rg8ZmWF+vQMJe4ahUCT/kq/s8zF2+k0Icn/XRYWF1VI55sV
	 iV2mJV8OhoARCz2QQ24+rQZAsqwCw4sJ7rJW/mH3sIvJ1lqt7f5ZC8ZjGxXouOQQp/XJa
	 zArBNThEnlLYP30a4isBz1FIpsseExf/poh3qG7rTg1mZ86r004coUN/PiQ9zL/pr8MIB
	 IUB2XWAg9y4FAPlv8+2DMUNZ+Auly+l+9ZXJPhYNLiTutO1I8zQC0Zcd2Z9QmnheC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SxSBiZgu;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9713E606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9713E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SxSBiZgu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796047854; x=1827583854;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tcEFHdytSEoUPBqLbhtRQTgRYtpvbpA/g3e2TvFcX1U=;
  b=SxSBiZguCerFcxv0Dj+oNzg2OOcUabDIi6NnFeJ9H6KVDtAhB/Kt2+dO
   aVWp4xBnn5lVlJOW6pOU917VLA4G1h+8mZh7JUttsz1CGWX06iCkH9w7i
   2/Zu3xa13p/7S7U61VXkLsns8QY6v2ZQEv30q+BdExThBfUN4q+yX1fq2
   s3B1I9xKFVyOvLqZQG1AWDf0OpYamXQ9XKbHnCrgxp/zFSN+0SC5nJ1RW
   liBYEhzxIaHpoSGW+yv4EByrmYu3yOgMuic3gcoriKeTQRjTV3DhXDlm8
   ETyhxSoxoBz1ODSHzEWXUKnm6RNXSpf5kfk508fKk34zfMv5DpSMvZuJp
   Q==;
X-CSE-ConnectionGUID: 3hXhuX9/RgqlBXAdd3WyQg==
X-CSE-MsgGUID: ppSbkHrgRtOpBZerUVvCVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4770839"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4770839"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:10:53 -0800
X-CSE-ConnectionGUID: gkU0vSxHR/yhPjEF2oN0OQ==
X-CSE-MsgGUID: 8OTAvGRBS0SlrMSd7Dm+lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14945582"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 30 Nov 2026 06:10:51 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 766E099; Mon, 30 Nov 2026 15:10:50 +0100 (CET)
Date: Mon, 30 Nov 2026 15:10:50 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: linux-usb@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>, Lukas Wunner <lukas@wunner.de>,
	Andreas Noever <andreas.noever@gmail.com>,
	Gil Fine <gil.fine@linux.intel.com>,
	Rene Sapiens <rene.sapiens@linux.intel.com>,
	Pooja Katiyar <pooja.katiyar@intel.com>
Subject: Re: [PATCH 00/18] thunderbolt: Add support for shared buffering
Message-ID: <20261130141050.GL953667@black.igk.intel.com>
References: <20261119171232.1616316-1-mika.westerberg@linux.intel.com>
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
In-Reply-To: <20261119171232.1616316-1-mika.westerberg@linux.intel.com>

On Thu, Nov 19, 2026 at 06:12:14PM +0100, Mika Westerberg wrote:
> Gil Fine (2):
>   thunderbolt: Add support for shared flow control
>   thunderbolt: Use restricted shared flow control for DMA tunnels on intra-domain links
> 
> Mika Westerberg (Intel) (16):
>   thunderbolt: Avoid leaking of DMA tunnel after XDomain removal
>   thunderbolt: Tear down DMA tunnels on every XDomain removal
>   thunderbolt: Delay re-pairing DP IN/OUT if DPRX negotiation fails
>   thunderbolt: Call DP tunnel activation callback with tb->lock held
>   thunderbolt: Re-apply Alpine/Titan Ridge flow on resume
>   thunderbolt: Return -ESHUTDOWN when control channel is not running
>   thunderbolt: Add usb4_port_hotplug_disable()
>   thunderbolt: Move tb_plug_events_active() before tb_switch_reset_host()
>   thunderbolt: Add tb_port_state_is_up()
>   thunderbolt: Split host router port reset into a separate function
>   thunderbolt: Reset topology after suspend-to-disk
>   thunderbolt: Drop tunnel discovery without HopID allocation
>   thunderbolt: Always take domain lock when tb_tunnel_put() is called
>   thunderbolt: Assign domain to the routers in KUnit tests
>   thunderbolt: Rework tunnel credit allocation
>   thunderbolt: Add KUnit tests for shared buffering

Applied to thunderbolt.git/next.
