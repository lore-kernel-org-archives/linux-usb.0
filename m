Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805132;
	b=IcoBHhyiiDR4yMGO1Kv8N6P4COiT6GnLzt39ea9i3o8FCmCalflrSazSyZIc9W8yfEu0
	 YiBBlfTTxxGwzo0hZA4N3lbn79H7jLxBx+9NT9iv+lvnMScwzt3TvB+0x/fPoVJRdRyIy
	 fW3Qa+t7n6EWZN7NTa3txaqhkoZGhhPCydc7e/MJ/3ayqFq1hVgBPAzH3y7pD5KrTIVpV
	 MSP36BW5FkpU24TadStV+9g+2nwlLRXmcGEgX9qawLb724+eTwW/8UMHHbpNo2/FgHITo
	 qzoYe5dMHrRcS2FvFpR07pP8nzqfp+F5P3bd75piAw7fq0tTbWsgZzcBqiV6RXf6chQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=MgwrGiwDZr8Oqz5ahyy309d+SyMOHJhn20COSPTM9Nk=;
	b=neogihQwbVljtdcRzyR4NJc1FDO7mxXp5R6ZT5vZNFQJBm7EvZG0xI6Zr2DsZcbGTUeV
	 y6jbumCE7H0xySw3yrieSpKlPXVJAjwyrZY0M78K105OEmjcmfmNxGpdyIH70DH3xoWhs
	 mha830Y1lqdtRtZg0cxcdV7/jkVrkC+1HIsLnThrXQjNKx+EZ2m+OXEoLSm6giZ7Xc4n4
	 AfizIXI8hiyW7eOyirWKdGm3Du3FTcSlVhg0quyQ5T+Ljz/eZEi5ttE+S3QUV+e2R4Wj6
	 fDhmJZ7PIwUsBlODiUnBdxuUmYdn3CWYVJAUecXiGKSyy9dHbYTA63/CI1GtNAopOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+iTnDY3;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EB0606A31D;
	Wed,  9 Dec 2026 08:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+iTnDY3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805133; x=1828341133;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=MgwrGiwDZr8Oqz5ahyy309d+SyMOHJhn20COSPTM9Nk=;
  b=J+iTnDY3aODwpear0u4oD/DTJld+2nAx6BBQu0T1B3nZ6akiHn352/UN
   qE/6akUpgzlUd+//NtUYgnfjOQ6WxPsogmF6VLfmWSuNRopJ0vSoSBgo2
   egBn/z6Wqpww9kpproa0s1AgXYnyCs0NcYhbtoloUTN44JMQnL4f983UE
   ISbAL5PtQ1FE0h9AT1yxtLn7DiqW7UJOARXddv2CC85lxVv4bhE99JkIS
   X3pQ5dvRVxsbua/XsrOSOGzTGeOgE8anE12FJ1ls1w5hGdwsfzbAUOVzd
   WoyVgBFHkmDFf7cIBCdskHdvI+s6F+McuwF7swV5ztudppboTSjBpS5F1
   w==;
X-CSE-ConnectionGUID: 4c/VB6mfQWGbUZC0ce2B1g==
X-CSE-MsgGUID: WYeaAOj4SA+9B1srZjiORA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5768681"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5768681"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:31:00 -0800
X-CSE-ConnectionGUID: fIzHXSQmTSq3ErnajWHe8w==
X-CSE-MsgGUID: gALRXPpuTFKDODcTKws10Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15542673"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 09 Dec 2026 00:30:57 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id EB4A999; Wed, 09 Dec 2026 09:30:54 +0100 (CET)
Date: Wed, 9 Dec 2026 09:30:54 +0100
From: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"westeri@kernel.org" <westeri@kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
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
Message-ID: <20261209083054.GJ210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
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
In-Reply-To: <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>

On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> 
> On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > 
> > > 
> > > --- a/drivers/thunderbolt/switch.c
> > > +++ b/drivers/thunderbolt/switch.c
> > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type = {
> > >  	.pm = &tb_switch_pm_ops,
> > >  };
> > >  
> > > +/**
> > > + * tb_to_switch() - Return a router pointer from a device
> > > + * @dev: Device to check
> > > + *
> > > + * Return: Pointer to &struct tb_switch if @dev is a router, %NULL
> > > otherwise.
> > > + */
> > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > 
> > This should be without const because we return non-const pointer.
> 
> There is build warning when remove const:
> 
> switch.c: In function 'tb_switch_uevent':
> switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> discards 'const' qualifier from pointer target type [-Wdiscarded-
> qualifiers]
>  2331 |         struct tb_switch *sw = tb_to_switch(dev);
>       |                                             ^~~
> 
> will leave it unchanged.

Or I would prefer to do the change and then in this single place use
container_of_const()?

> 
> Thanks
> > 
> > > +{
> > > +	if (tb_is_switch(dev))
> > > +		return container_of(dev, struct tb_switch, dev);
> > > +
> > 
> > 
