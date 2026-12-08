Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743104;
	b=Xi52x6TPURbnV71rK8acIu/i3QDqKzr/mdUQ/8OzItjXAcTZCf1CMsrEVDxZyb29Ge8l
	 URRYKQuOun1JGJOepyGxvMkLgb+OcOZFbg02M+MLU9Lzd+RT39tY4tA8zhrtPvywT4rif
	 6TJQaITNg2c5MFtDKEfRxL0njuMtfBNfby340IUKHGlQtsqdAVkWBRZ+XlRcFtwJ4A9iG
	 21wSBY4AYKS9PonDLRSZrTa3UrtqmzCT8UN8oh84SGnH7NY9hf+J/UnmEePbEo5HaiRZe
	 eitErT3D7j0QB/rRqzgbFj5UoK/M9JV7ECsRM6/XLjYfMn65A88CD1qX2fUHdWV1jsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vASnmO5ARKeRMNTrQOmHOuym1oH9xUY+iV8rgTxiKxg=;
	b=Gw8CJa8M4Xy1BzlJf0PIllXAlPWOGgSwRnPIzCeEHnuUgtmSVMQ82Yxd5EanaQ1QC42a
	 xHYGsdOoTNch2unszvkCp7MoIegm/KoZBiLHSIWohQrmb5bgOtIMy4padBkau0e39PbMi
	 LENf/C8y2DU2S8ko3lSNHVfXN4l3kDOWhoqhE9UyaXIBxTONZ6cmYohbhUSwm3MeTADvq
	 7E6n8WllmiDs7Lmykmg2GUw9/lUjQO951J1VnODprHX1nRwzMtqFQsqGJeErDmFIXrtgV
	 uBqwhK2g/BW/lSgdAl4dbOBaIjeIixO3gA5Dmvs5HnmvGtt1gdn6io1+wn5fGNJqChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jo7E3829;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4E2606A31D;
	Tue,  8 Dec 2026 15:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jo7E3829
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796743105; x=1828279105;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vASnmO5ARKeRMNTrQOmHOuym1oH9xUY+iV8rgTxiKxg=;
  b=jo7E3829NcT3BKPNoPmjl3uT2CM7ZAUSEKASh+wLSYMgJmeWsjuuT728
   c6IxUoON/xNKLCuzInWNbS0G0j98joHG2tDtIeu03TltB2McZcp33EWz/
   t2CZH+LKxFmGhHMgRPxQ+H7xYnLjAkPlk7+wHCg70VxoYp60dJtH8N2UQ
   uZoJimHvTHrZf1yEdDNPrqUdDhN/47a9KO0PrOkEzhE6dOzj9Pz0aPZKd
   jCFopo9wCp1YiIY6HlW3IwwJMPLTnabheEnU+ViY83UgE2yqtyUaf+uSK
   tCJATkAhEkYOThVVN+M4kUIQZMKZF63s+dynqfn2ZvC5MFag+rvUJOkYL
   Q==;
X-CSE-ConnectionGUID: 2Oj25fXvRBSOgsZJJxFHsg==
X-CSE-MsgGUID: WTUwqBkUQeaNfsncdOiRxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5709575"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5709575"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:18:23 -0800
X-CSE-ConnectionGUID: 1H3laRfdTiCfXNFjDCiKUw==
X-CSE-MsgGUID: hNTnhvM7TG2Empv2v6i38w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16976994"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 07:18:21 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id F3E7F99; Tue, 08 Dec 2026 16:18:19 +0100 (CET)
Date: Tue, 8 Dec 2026 16:18:19 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Sanath S <sanath.s@amd.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] thunderbolt: Always generate the USB4 host router UUID
Message-ID: <20261208151819.GJ3985361@black.igk.intel.com>
References: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>
 <20261208072931.GD3985361@black.igk.intel.com>
 <d52f46c6-f078-40ef-abb1-68cebeb4ab1e@amd.com>
 <20261208144214.GI3985361@black.igk.intel.com>
 <6b707544-05d2-4fb2-b7dd-5e2ed9fb9c93@amd.com>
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
In-Reply-To: <6b707544-05d2-4fb2-b7dd-5e2ed9fb9c93@amd.com>

On Tue, Dec 08, 2026 at 09:11:28AM -0600, Mario Limonciello wrote:
> 
> 
> On 12/8/26 08:42, Mika Westerberg wrote:
> > On Tue, Dec 08, 2026 at 08:30:30AM -0600, Mario Limonciello wrote:
> > > 
> > > 
> > > On 12/8/26 01:29, Mika Westerberg wrote:
> > > > Hi Mario,
> > > > 
> > > > On Mon, Dec 07, 2026 at 09:01:52AM -0600, Mario Limonciello wrote:
> > > > > The software connection manager derives the UUID of a USB4 host router
> > > > > from its UID. The USB4 spec however requires the Domain UUID used in
> > > > > inter-domain communication to be generated according to ISO/IEC 9834-8,
> > > > > and the host router UID is not guaranteed to be unique.
> > > > > 
> > > > > If the IDs are not unique then when two of these hosts are connected
> > > > > together each side sees its own UUID in the inter-domain UUID response,
> > > > > treats the link as a loop and never bonds the lanes, which caps the
> > > > > host-to-host link at a single lane.
> > > > > 
> > > > > Generate a random UUID for USB4 host routers not managed by ICM instead.
> > > > > ICM-managed routers and device routers keep their existing UUID so it
> > > > > stays stable and matches what ICM reports.
> > > > > 
> > > > > As a side effect the host router unique_id in sysfs and the MAC address
> > > > > generated by thunderbolt-net now change every time the domain is probed.
> > > > > Update the ABI documentation accordingly.
> > > > > 
> > > > > Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> > > > > ---
> > > > > Changes in v3:
> > > > > - Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
> > > > > - Shorten comment, commit message and ABI text
> > > > > - Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com
> > > > > 
> > > > > Changes in v2:
> > > > > - Only randomize the UUID of USB4 host routers. ICM-managed and other
> > > > >     non-USB4 host routers keep their existing UUID (Sashiko)
> > > > > - Document in the sysfs ABI that the USB4 host router unique_id is
> > > > >     random and changes every time the domain is probed (Sashiko)
> > > > > - Note in the commit message that the thunderbolt-net MAC address of
> > > > >     USB4 hosts now changes on every probe
> > > > > - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
> > > > > ---
> > > > >    Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
> > > > >    drivers/thunderbolt/switch.c                    | 13 +++++++++----
> > > > >    2 files changed, 12 insertions(+), 4 deletions(-)
> > > > > 
> > > > > diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > > > index 4c954cb6b5e41..fdbe903ac9c4b 100644
> > > > > --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > > > +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> > > > > @@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
> > > > >    		newer hardware) or based on UID from the device DROM.
> > > > >    		Can be used to uniquely identify particular device.
> > > > > +		For USB4 host routers not managed by ICM this is a random
> > > > > +		Domain UUID that changes every time the domain is probed.
> > > > > +
> > > > >    What:		/sys/bus/thunderbolt/devices/.../nvm_version
> > > > >    Date:		Sep 2017
> > > > >    KernelVersion:	4.13
> > > > > diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> > > > > index 8899fea713ac2..ccc263016164c 100644
> > > > > --- a/drivers/thunderbolt/switch.c
> > > > > +++ b/drivers/thunderbolt/switch.c
> > > > > @@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
> > > > >    		return 0;
> > > > >    	if (tb_switch_is_usb4(sw)) {
> > > > > -		ret = usb4_switch_read_uid(sw, &sw->uid);
> > > > > -		if (ret)
> > > > > -			return ret;
> > > > > -		uid = true;
> > > > > +		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
> > > > > +			/* The USB4 spec requires a random Domain UUID */
> > > > 
> > > > No need to resend for this, I can change it while applying but the spec
> > > > does not really require it to be random. It only says it need to be unique
> > > > unless I'm missing something?
> > > 
> > > Spec indicates it should be generated using ISO/IEC 9834-8:2014 spec.
> > > So using generate_random_uuid() is a proxy for that.
> > 
> > I cannot read "random" there anywhere. Anyways are you ok if I change it to:
> > 
> > 	/*
> > 	 * USB4 spec requires unique domain UUID so we generate random one
> > 	 * here.
> > 	 */
> > 
> > ?
> 
> Yeah; that's good.

Great, applied to thunderbolt.git/next, thanks!
