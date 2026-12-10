Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887736;
	b=Cz7DJWK0MqANRRcvlsh7dhDCeBalXJcDZAckRRlIk95lFz44SyOfifyGgGENFUjqeIaU
	 4MQe5tuES4nkgrJqINg0syOvkOHQxPKc0iQF84dyTNwGhzTMMYYrv+SUR5nOjzU9srmgc
	 aYhy8zXGnQbJvxCdUiWjPhd5hMjCbUtNKhvSIdC4WD3yz7xL9rf8nMAgoGe6Vb1MSB3oy
	 Sll56Y38n+NrE4z1KWFFUHErzo6hbGeNPD2yu8KcseUwr8YLuBMtPmT1GGFiVCw+dEzPv
	 vAJGYjqRkJq5cD1VE0Bkmc9FodLvQDTzJHZlcu53XhQgypUKbWcLxK0/ftQFFh4Vcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=cSc3o1++Ry44+Wq908ndKNDeRDDCEqP10ebN0NgCDTw=;
	b=tw69v77TWDxnslKRRb9kAWTIhnz6Tz33zWpVphdsrQ8AynlhwMchbtfWEbJChIdTzHfP
	 4hcjbjCJGs7FVGHMorog/ORz+84VWmonPyJ8k6Io0DNHBOSfx5ZV2yjB3k9MHxPKLfcvL
	 W1SggzNIDLEftnCzyoPRXcXL+LBpJpsyONJf8SdIbXMd8YhsAkYgbUcqdDJFz8OC1psbc
	 8upvQwA8hZb+YbsamgtO7ZoliwXRhmFxhBsp0gSs4yk4WZO9yA35OVD4nDjhkdB1UAXpg
	 KEyDt/K6zeQKSpnEhfc7nMnQewMZfjSgAJG9pRSViaPBFsGTXbd3GArrhlj3yIRT6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJB2AK67;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF37606A325;
	Thu, 10 Dec 2026 07:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF37606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJB2AK67
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796887737; x=1828423737;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=cSc3o1++Ry44+Wq908ndKNDeRDDCEqP10ebN0NgCDTw=;
  b=ZJB2AK674l1Q2hrUtNL+IT+/mVo+wBQEZcoDuuSKH6OJTBHDdXoImbSx
   Z7eosDUmceB2W9M6AWEKaBSBTFmDcMOtkYDcmXmHUYlaAY4A1UB9DlUXY
   JgDX2SzwXHKPOq/u+9fvTMv5Pzz5QxHNKWoG8BBnssA/30X3Hy1/3jqzx
   6ceggJ61GXqJrDUWCGuGwJTJ2aweb56eI3hmj2WSQ7PAArtY5rSun69jx
   Q3EvuvIOiYLuMX1q++XxPmYzStBLiCR4yCM5DSWNdvAFmpDSOhMBwhJoU
   abEZUUsg1DD2pDPDuE2Jqa2gfuPG8fLjJ4rlfeZle8XqieZJuG3NUKd3b
   g==;
X-CSE-ConnectionGUID: aaZer0osQB++dOMI/5J2kQ==
X-CSE-MsgGUID: JzqycrLISdO6+GQTqojNMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5770556"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5770556"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:28:55 -0800
X-CSE-ConnectionGUID: 6dL+ZjfhQKShTV6km+qb8g==
X-CSE-MsgGUID: 5Y/g6ktmTC+jkh32HJSxnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15304949"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 23:28:51 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id BF71F99; Thu, 10 Dec 2026 08:28:49 +0100 (CET)
Date: Thu, 10 Dec 2026 08:28:49 +0100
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
Message-ID: <20261210072849.GO210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
 <20261209083054.GJ210128@black.igk.intel.com>
 <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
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
In-Reply-To: <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>

On Thu, Dec 10, 2026 at 07:21:31AM +0000, Chunfeng Yun (云春峰) wrote:
> On 三, 2026-12-09 at 09:30 +0100, mika.westerberg@linux.intel.com wrote:
> > On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> > > Hi,
> > > 
> > > On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > > > 
> > > > > 
> > > > > --- a/drivers/thunderbolt/switch.c
> > > > > +++ b/drivers/thunderbolt/switch.c
> > > > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type
> > > > > = {
> > > > >  	.pm = &tb_switch_pm_ops,
> > > > >  };
> > > > >  
> > > > > +/**
> > > > > + * tb_to_switch() - Return a router pointer from a device
> > > > > + * @dev: Device to check
> > > > > + *
> > > > > + * Return: Pointer to &struct tb_switch if @dev is a router,
> > > > > %NULL
> > > > > otherwise.
> > > > > + */
> > > > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > > > 
> > > > This should be without const because we return non-const pointer.
> > > 
> > > There is build warning when remove const:
> > > 
> > > switch.c: In function 'tb_switch_uevent':
> > > switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> > > discards 'const' qualifier from pointer target type [-Wdiscarded-
> > > qualifiers]
> > >  2331 |         struct tb_switch *sw = tb_to_switch(dev);
> > >       |                                             ^~~
> > > 
> > > will leave it unchanged.
> > 
> > Or I would prefer to do the change and then in this single place use
> > container_of_const()?
> Seems itself also causes build warning:
> 
> drivers/thunderbolt/switch.c: In function 'tb_to_switch':
> include/linux/container_of.h:36:42: warning: return discards 'const'
> qualifier from pointer target type [-Wdiscarded-qualifiers]
>    36 |                 const typeof(*(ptr)) *: ((const type
> *)container_of(ptr, type, member)),\
>       |                                        
> ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> drivers/thunderbolt/switch.c:2416:24: note: in expansion of macro
> 'container_of_const'
>  2416 |                 return container_of_const(dev, struct
> tb_switch, dev);
>       |                        ^~~~~~~~~~~~~~~~~~

I mean do the container_of_const() in tb_switch_uevent(), don't call
tb_to_switch_there() then make tb_to_switch() take non-const pointer. Make
sense?
