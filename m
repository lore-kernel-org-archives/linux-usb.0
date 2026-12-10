Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887919;
	b=1RwXecBJYFUxtt9atXXpXaBLwZi7DtECPgVAEVCs6a1ffgpekD1YUWZFMK0auT0D5LnL
	 L+LvzG7Vyb8epkklkUHEDGUtKK5xU/dlgl/kpZXL8sqr5SXGGSvbJERcN2udkjuUPXQhZ
	 0injLEPMjSceCtd32Tzcg9L23Lj5hjT/2CtO+dxpiKrPTCrvV/fiN6RB8z22LZQs1E3gd
	 +g3pXl+lkfdek3adEtqvYfGAmqsVIfs888esKFobBLvKRl5qci/ca+Q1mc0/+AHPYMKQe
	 ggAsYblc7SpNkVdF5SxEyKo6AeYpx0TT4uC6yztYXKPknNvYV6hhFQPyB6ZEwvDt/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=7dqM0zQCpSFN0ZmwgGZip/StXoQ8SSuyYDXTcX5NBuI=;
	b=YIrSAj1K9KEaCF5bqrxb9NMbBqCFADPS/SADFUETqFoSoW9gxIcC3EAOBF0mRpysURVy
	 M/PKZRMNKabMoQkkWY/RDyODc4Grdi6p3kbv/52qhvLp+pdO746gDnv233Th4RcP69nKj
	 gCJ46fpDveCE9stV/bYsiMiIGoOHCWWnvyjotnKQvwlWaxmtd9t4kHvpdE57d1oIPyRIR
	 6I9W+D0z1n5vhmiUx8dFF+4D/VJhKoVqz+g8c3ZoGu5tMu/xAiUlgbnp0Kd/wjuYvc5R9
	 oUbid8yZzki7LE0ER+tM7SCzqdqZvG2qZQ24qKw88i/a6smEZZmQLvmpa1e3bFsdjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+DbWxFo;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672E3606A323;
	Thu, 10 Dec 2026 07:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672E3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+DbWxFo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887919; x=1828423919;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=7dqM0zQCpSFN0ZmwgGZip/StXoQ8SSuyYDXTcX5NBuI=;
  b=M+DbWxFo46N8PbMWGFiRzxpUjmtt5mXWQpZzANxn371dzlG61JG2iNuD
   5VBE32uepoki920VZzbwuN9NEmUHwX+TncTLKW3wks+1+HPVFq4RjgPO9
   1M51Mfvvcd0vb7vuCsFh+XoGAFlz3G/ZRRuH8mkZKST8gD0itm//ZJfos
   67N/Wnqy914NMe2Bm2PQs18/NY5N8C57JRRA6n4N9AgK4wKULTPpFOaA/
   v/G5fcVZFJmQ8uu+tBNrr1WD/KQUm9DSrh9pKFzaK6iawkgB/parlK72/
   GvlSTFILdXo8fzjHNAEmOgo1Im+WvEkXyeASTU4N7MiB8vc8uYS6nTJ6y
   Q==;
X-CSE-ConnectionGUID: SrqhSxqVRcipNuUWMyeL9A==
X-CSE-MsgGUID: 7hS5XCNGSw6zgOVt6h1pjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5953176"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5953176"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:31:58 -0800
X-CSE-ConnectionGUID: nPM6CRb+Spqq1Z0kW6x0Cw==
X-CSE-MsgGUID: q7qIJzmZSKCfzJvu4ogUIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15331923"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 23:31:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 01F3A99; Thu, 10 Dec 2026 08:31:53 +0100 (CET)
Date: Thu, 10 Dec 2026 08:31:53 +0100
From: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"westeri@kernel.org" <westeri@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Message-ID: <20261210073153.GP210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
 <20261209083054.GJ210128@black.igk.intel.com>
 <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
 <20261210072849.GO210128@black.igk.intel.com>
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
In-Reply-To: <20261210072849.GO210128@black.igk.intel.com>

On Thu, Dec 10, 2026 at 08:28:49AM +0100, mika.westerberg@linux.intel.com wrote:
> On Thu, Dec 10, 2026 at 07:21:31AM +0000, Chunfeng Yun (云春峰) wrote:
> > On 三, 2026-12-09 at 09:30 +0100, mika.westerberg@linux.intel.com wrote:
> > > On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> > > > Hi,
> > > > 
> > > > On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > > > > 
> > > > > > 
> > > > > > --- a/drivers/thunderbolt/switch.c
> > > > > > +++ b/drivers/thunderbolt/switch.c
> > > > > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type
> > > > > > = {
> > > > > >  	.pm = &tb_switch_pm_ops,
> > > > > >  };
> > > > > >  
> > > > > > +/**
> > > > > > + * tb_to_switch() - Return a router pointer from a device
> > > > > > + * @dev: Device to check
> > > > > > + *
> > > > > > + * Return: Pointer to &struct tb_switch if @dev is a router,
> > > > > > %NULL
> > > > > > otherwise.
> > > > > > + */
> > > > > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > > > > 
> > > > > This should be without const because we return non-const pointer.
> > > > 
> > > > There is build warning when remove const:
> > > > 
> > > > switch.c: In function 'tb_switch_uevent':
> > > > switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> > > > discards 'const' qualifier from pointer target type [-Wdiscarded-
> > > > qualifiers]
> > > >  2331 |         struct tb_switch *sw = tb_to_switch(dev);
> > > >       |                                             ^~~
> > > > 
> > > > will leave it unchanged.
> > > 
> > > Or I would prefer to do the change and then in this single place use
> > > container_of_const()?
> > Seems itself also causes build warning:
> > 
> > drivers/thunderbolt/switch.c: In function 'tb_to_switch':
> > include/linux/container_of.h:36:42: warning: return discards 'const'
> > qualifier from pointer target type [-Wdiscarded-qualifiers]
> >    36 |                 const typeof(*(ptr)) *: ((const type
> > *)container_of(ptr, type, member)),\
> >       |                                        
> > ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> > drivers/thunderbolt/switch.c:2416:24: note: in expansion of macro
> > 'container_of_const'
> >  2416 |                 return container_of_const(dev, struct
> > tb_switch, dev);
> >       |                        ^~~~~~~~~~~~~~~~~~
> 
> I mean do the container_of_const() in tb_switch_uevent(), don't call
> tb_to_switch_there() then make tb_to_switch() take non-const pointer. Make
> sense?

I mean tb_to_switch() there..
