Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344148;
	b=KLj+Or2DYhnEiz3UfHGREa2NDYU3hpVlUmXR+Kikh5EOySb2Pc4+z7Vvbq87Nqz71Vft
	 YFBUsVMQJv0xUyvtV4CJMd3w2wQ/OrQtkws2r1PVBwwVunXbdTBCEX+dBG+j5S3lBoz84
	 FEEr2bqACBYK/CarmV49MIlQ5dZ9AlIbBYyE2z6xoZk345CkMQTDB8HrukAAZY1ki/Npv
	 9Ixl8Md9r5ThIleEDp5/bZtm4Yzd8c9ndF4ahii6vYO2wC5ym1OikOWy9XDFajH72kIF8
	 2zPmoC6kvh33bbqQp2dk2RxsJ62XjJqb0kmVnkHjLxtODP+8KG9rSui+U/LBvfCba9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/ikR2mLzATLeVkhBTNEbIHTVPR4hmyFBxxHZRDEzZ7M=;
	b=190ae+Be/EpGmlo6Pq/k1mKJv9D4FjU88jq+O7mTuWETTvBRYt7DD0fqWja+3ULZRS72
	 TrIw+9L6WdkZvWSpX/AhXftDY6gJl6JhmUhDGLwmDBFHNKN1ap9C1Qu17CiSW1Iwk1VP9
	 F7fB4VuHrtleA6Hv9OW20TdbX+LZFEZqBaCunvejsCU7oC3Dplh4ZUtGUb7wDsDaZGGTV
	 bD/JEPlBm3g0n3tVPV2vl4R09Jz2AxWwJMBC08H3CCFq2kpRbopAJUw9/s8enyWg8IPgH
	 7WFOfexVKAX2JmLy3x5IxCEoOxbb74Vh+K4I2Um7MP3ytKolmdf4JWPq+kSAEVCXr2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmNeGKNL;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA398606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA398606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mmNeGKNL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797344147; x=1828880147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ikR2mLzATLeVkhBTNEbIHTVPR4hmyFBxxHZRDEzZ7M=;
  b=mmNeGKNLXCepItzJZC7XmKKvwee8vVoN6CoNqK7KF+769P+A/dxYTrhc
   LWkXflx4HK2CfD1CPn+EFC3BAM+IedkdYyhgE0aY901Orc9pY3LYB1qrV
   XQPKNkHJmwZFhP3Cf+OWYghmjpYWX7f21R3K/VijZpBRhRzvSd/k0ecfS
   t76PhTBL0kdH2IxlDhj0RlFKSlR4YPQxfamDtUUTEYE1FYSDHMQCEIwNQ
   cw1JeLn3qjpAuFaNlf8d/4X/xJ7wNW+OX2NUb6BYXp+lFmDNscWwqj5Jz
   rU8AZVXdIZISZSa9KJPfmZPdjKKK9zY91JgpTwiE5pyhE2ENQ1blCy+vQ
   g==;
X-CSE-ConnectionGUID: +srFGmJiR02MydX2P86X0Q==
X-CSE-MsgGUID: cfGMXQBTTgqmh7kGwALAYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6289854"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6289854"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:15:47 -0800
X-CSE-ConnectionGUID: raVmD2CaQYyqJ1U6ro0Lmw==
X-CSE-MsgGUID: Tf3nNmh7TEu6/f/G2KDs6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16855458"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 15 Dec 2026 06:15:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 41FBD9D; Tue, 15 Dec 2026 15:15:44 +0100 (CET)
Date: Tue, 15 Dec 2026 15:15:44 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mykola Dimura <mykola.dimura@gmail.com>
Cc: westeri@kernel.org, linux-usb@vger.kernel.org
Subject: Re: thunderbolt: second DP tunnel starved at boot while first
 tunnel's DPRX read is pending
Message-ID: <20261215141544.GF210128@black.igk.intel.com>
References: <CAGYMYpgLU20vVmwnWyQkYgvjL=fo+Rb8TxYJUu31FSPnhJ9DpQ@mail.gmail.com>
 <20261109110004.GO176724@black.igk.intel.com>
 <CAGYMYpiJgo6c7BgHSA2avpcLs1LP-YjQYcfLRAF=67drmyGjpA@mail.gmail.com>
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
In-Reply-To: <CAGYMYpiJgo6c7BgHSA2avpcLs1LP-YjQYcfLRAF=67drmyGjpA@mail.gmail.com>

Hi,

On Mon, Nov 09, 2026 at 08:54:53PM +0100, Mykola Dimura wrote:
> Hi,
> I see, thank you for the answer. Hopefully, the eBPF patches will be
> upstreamed at some point. In the meantime I can live with the
> workaround I have now.

In case you need. I pushed the eBPF code to my "wip" branch here:

https://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git/log/?h=wip

Note that stuff is is not something that is going to be merged to the
mainline anytime soon. It's more like development stuff that may or may not
go there eventually. Use at your own risk.

The matching userspace is:

https://github.com/intel/tbtools/tree/wip

What should help in your case is to "tbtune" command:

  # tbtune force-dp --in-route 0 --in-adapter <ADAPTER> --out-route <ROUTE> \
                    --out-adapter <ADAPTER>

this way you can select which DP IN gets tunneled to which DP OUT. You can
have multiple commands running as well. Same disclaimer for the tbtools wip
branch.

> 
> On Mon, 9 Nov 2026 at 12:00, Mika Westerberg
> <mika.westerberg@linux.intel.com> wrote:
> >
> > Hi,
> >
> > On Sat, Nov 07, 2026 at 04:11:22PM +0100, Mykola Dimura wrote:
> > > Hi,
> > >
> > > With two monitors on a Thunderbolt 4 dock, one of them comes up limited
> > > to 4K@30 after every boot (or dock re-plug). Which one gets 60 Hz is
> > > effectively random. Plugging the monitors in one at a time, in the right
> > > order, gives 4K@60 on both until the next boot. The cause is
> > > the order-dependent DP tunnel bandwidth reservation in tb_tunnel_one_dp().
> >
> > Yes, this is by design. It's now called the "legacy" mode because it works
> > exactly like the firmware CM: first monitor gets all, second gets what is
> > left. So plugging them one by one is the correct workaround. The solution
> > to this is the bandwidth allocation mode but unfortunately it's not
> > supported until Meteor Lake.
> >
> > We don't really want to add any new command line parameters. I have an
> > internal patch series that makes it possible from userspace to affect the
> > monitor selection via eBPF but that's not yet ready to be upstreamed. It
> > would help in your case though.
