Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740938;
	b=O9KQMqLs0NrS+glHaMkGWe3pRIlARCSWL0/lcg1fPqFuAWqsoTzjdthyGXdOyZlJ/jos
	 0A4BiQHgZqdpr8wNBEFqDJbBf848aCRztV7lGbnRklAMUrvgUOW54FT47Td//nVCk8FYz
	 1pMEhLFcyBseq16MxJDwePHZ/6h9pffl1LkA3QKufWyy9/EkoPNOIBzQ7baYx42Hdfgn5
	 1Ufwa0QFZpqKPiJPvVbiBP63QoqxzkiJDFGjxVWhYYz1yef60b6k7Yp+gVaPiuk+OQFGQ
	 H2SD/msJOxebxY9bROKPLmXCH9PYM2oUsM4vABGVHT98c3/vHq5IjwZJgnIvd56C18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bLjeQ1aS4+jBEP2r4rOOq7KSdtWVI8jhxAt8FiBpbGM=;
	b=lKFCBJVx7xL+AwQd2dCx10RbVC/I5D7VrSWwbRPisT4Rvnx3Fd0ezz02te8Z5aRpJCxU
	 GuaU5fYai8ZOBYtk1GRG+2J/c9akmOISap0cWL/EJa9j6hmdJuAHTz08HAVqEgxFRiPQK
	 wh3qYzYGweWw9rY/w5OAnCN0+W4lHEf4fEV+to1zJHN+XWTH6vbmh9IIIGHX5RoSGKNG7
	 4GCIQkD72U2AfVK7oUZzeiaTp+UIWaj0nG3uuN5a7bpW4fiwvlUrLdoneupdfY/XQfWjY
	 /52fwvABfDmBS5pYL0OkIEiQUZ1XE90J6b3KclcHTc1DqvEPacdvN3OBjKtFPqrbfaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djGNz+Jm;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90970606A31D;
	Tue,  8 Dec 2026 14:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90970606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djGNz+Jm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796740938; x=1828276938;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bLjeQ1aS4+jBEP2r4rOOq7KSdtWVI8jhxAt8FiBpbGM=;
  b=djGNz+JmI5dgpEU2a4lGQcmPpVF2QBKvT55pCozct2pVpeq/Mmz6pBHm
   hwBN8cL19VdC1oJLn/ysnz1lEkMZL3q3sjxvlJ0aJjvM/V+V36dlIcuWh
   1lTmO9NodKHMdh4MFlBkJrp5tf3qOMxShlxIDZZWVsjnOSFyg3erMjOgU
   COM9KY6E1fQDSrtWZzOlTHfN3gPoEp8YCjyOuM447/b2UAzmuiH2zp1ZQ
   7DYyI/4K22Zn835JSVps4jHn9gZdP2/4W8M66GC7mZXqkuIq/seg57piy
   Jcl+1/04tda962bXLmpeRSH6wbT2a/s2PfiMODDEc1G/0Cv5mIwrWL3nv
   A==;
X-CSE-ConnectionGUID: Tg3H1K2FRZKJIfOIB2r1kQ==
X-CSE-MsgGUID: iFpF+WN1QUSKBYMwdicWQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5664290"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5664290"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:42:17 -0800
X-CSE-ConnectionGUID: MrNMAA1rSM+YNYc+lOKcDA==
X-CSE-MsgGUID: B91vozPJTAyPIkeMbcIklg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15526705"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa001.fm.intel.com with ESMTP; 08 Dec 2026 06:42:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 34E4C99; Tue, 08 Dec 2026 15:42:14 +0100 (CET)
Date: Tue, 8 Dec 2026 15:42:14 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Sanath S <sanath.s@amd.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] thunderbolt: Always generate the USB4 host router UUID
Message-ID: <20261208144214.GI3985361@black.igk.intel.com>
References: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>
 <20261208072931.GD3985361@black.igk.intel.com>
 <d52f46c6-f078-40ef-abb1-68cebeb4ab1e@amd.com>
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
In-Reply-To: <d52f46c6-f078-40ef-abb1-68cebeb4ab1e@amd.com>

On Tue, Dec 08, 2026 at 08:30:30AM -0600, Mario Limonciello wrote:
> 
> 
> On 12/8/26 01:29, Mika Westerberg wrote:
> > Hi Mario,
> > 
> > On Mon, Dec 07, 2026 at 09:01:52AM -0600, Mario Limonciello wrote:
> > > The software connection manager derives the UUID of a USB4 host router
> > > from its UID. The USB4 spec however requires the Domain UUID used in
> > > inter-domain communication to be generated according to ISO/IEC 9834-8,
> > > and the host router UID is not guaranteed to be unique.
> > > 
> > > If the IDs are not unique then when two of these hosts are connected
> > > together each side sees its own UUID in the inter-domain UUID response,
> > > treats the link as a loop and never bonds the lanes, which caps the
> > > host-to-host link at a single lane.
> > > 
> > > Generate a random UUID for USB4 host routers not managed by ICM instead.
> > > ICM-managed routers and device routers keep their existing UUID so it
> > > stays stable and matches what ICM reports.
> > > 
> > > As a side effect the host router unique_id in sysfs and the MAC address
> > > generated by thunderbolt-net now change every time the domain is probed.
> > > Update the ABI documentation accordingly.
> > > 
> > > Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > > ---
> > > Changes in v3:
> > > - Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
> > > - Shorten comment, commit message and ABI text
> > > - Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com
> > > 
> > > Changes in v2:
> > > - Only randomize the UUID of USB4 host routers. ICM-managed and other
> > >    non-USB4 host routers keep their existing UUID (Sashiko)
> > > - Document in the sysfs ABI that the USB4 host router unique_id is
> > >    random and changes every time the domain is probed (Sashiko)
> > > - Note in the commit message that the thunderbolt-net MAC address of
> > >    USB4 hosts now changes on every probe
> > > - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
> > > ---
> > >   Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
> > >   drivers/thunderbolt/switch.c                    | 13 +++++++++----
> > >   2 files changed, 12 insertions(+), 4 deletions(-)
> > > 
> > > diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > index 4c954cb6b5e41..fdbe903ac9c4b 100644
> > > --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > @@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
> > >   		newer hardware) or based on UID from the device DROM.
> > >   		Can be used to uniquely identify particular device.
> > > +		For USB4 host routers not managed by ICM this is a random
> > > +		Domain UUID that changes every time the domain is probed.
> > > +
> > >   What:		/sys/bus/thunderbolt/devices/.../nvm_version
> > >   Date:		Sep 2017
> > >   KernelVersion:	4.13
> > > diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> > > index 8899fea713ac2..ccc263016164c 100644
> > > --- a/drivers/thunderbolt/switch.c
> > > +++ b/drivers/thunderbolt/switch.c
> > > @@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
> > >   		return 0;
> > >   	if (tb_switch_is_usb4(sw)) {
> > > -		ret = usb4_switch_read_uid(sw, &sw->uid);
> > > -		if (ret)
> > > -			return ret;
> > > -		uid = true;
> > > +		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
> > > +			/* The USB4 spec requires a random Domain UUID */
> > 
> > No need to resend for this, I can change it while applying but the spec
> > does not really require it to be random. It only says it need to be unique
> > unless I'm missing something?
> 
> Spec indicates it should be generated using ISO/IEC 9834-8:2014 spec.
> So using generate_random_uuid() is a proxy for that.

I cannot read "random" there anywhere. Anyways are you ok if I change it to:

	/*
	 * USB4 spec requires unique domain UUID so we generate random one
	 * here.
	 */

?
