Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423211;
	b=r9VP0fI0F3wlTzO05RyggkyKAiVqRFB1Vj8ZrYe6GoKYT3o37BlC3VLMnCwZ+nhapYUj
	 lKgEmm9sADEFV8LANyk+ohOMXcVDQCvuWQgVLMRUnVbslDDkyjsFqf1afdp6BdRiYHhSW
	 Y2yYbmZzwkwEEIVyC8xNZKAKE8yIkkSfSATc8re951rquPoRvy6RpN4yk0KF6WfFfru9H
	 7IhGwBTCkmFSQVfLzoFS8fZ/+jmZjOIkjSPwIsq0/auMYCDTretJxcMUfF4dsjqTIS0TO
	 BRMrK9TZsLPg0I7TbFWmI5TJ/0KHor33nbAbWAx+VF3BBpsJF6FOa+2EBSll+H9YTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=v65nCCbIwXye1WlS5ImRpk72iqOlAPFqNPwxkp/C+pg=;
	b=bRj/J/BqcHj1m7zr52eDACJzUUkhf9nMoV1OQB0cHXMVgpYgx6FIZQUvr2KvkhA11Qe8
	 cRBQ76GXnpmJwFLhwj0U+Lmd7Uy/Swyw+U6OZ6HSyOYlNKHK8vKGMea2saZ2wOgNTchqf
	 X4zFVoYYAfRKuPHD5mNLp3+14NT6awD3USCKz/ibr2Xwr4NtiAcUCNTBFhFDxXVJbtWZb
	 5kUGPcuShNcyGfQQ8MN49yTAPcqJzIEm08t8Pvuh6C3vmm35JqBiHMyBLWelBn1WYddKi
	 ban0b3iOF+gvndWU5Azp2dmbV4GY5i+s/chJB0C08/f/Gu8MaG1QViUJgIbZ9An2Z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzqMoXnq;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5005606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 12:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5005606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzqMoXnq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423211; x=1828959211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=v65nCCbIwXye1WlS5ImRpk72iqOlAPFqNPwxkp/C+pg=;
  b=IzqMoXnqjcgxX+zHflHcAs0tfOUoRhwZoquN2tEjcpsF21zZrES2aoQD
   ZQw67ttdAirycIxI7MnSfkoYSUhx3dCN2GratLJaBwgjm4pJ/axJLwSUh
   /FIZzgVvUGtuIC02vA4mp+q4Zb/YQ3hH7xtGcKE2J3Gke3W9rz6DqSX94
   aU/3QtdlUlZlZZX4fk6ZNyycvhO22A+kqMRv6ZmxuRFgUVEKK575LYxde
   gkBFWlDS5winpAGiMjgjkgfMSG/0bNe6e2my7lqUEv370Bht2lMaUGYXg
   CZkMl78OPOW2RYt1surz4Or7Ur8CZ3KPVEYw5KitWBah69HKebMT9Dho0
   Q==;
X-CSE-ConnectionGUID: UJgtqyKwRk6UyoUHOzExxg==
X-CSE-MsgGUID: XYJeYq/SQ7yUOKdpRAmLrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6463608"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6463608"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:13:30 -0800
X-CSE-ConnectionGUID: kYUkJXAySPi2FWXFPEW5uw==
X-CSE-MsgGUID: znT6d4V7TqyM2Rf71Xum1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17099847"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 16 Dec 2026 04:13:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 127B199; Wed, 16 Dec 2026 13:13:28 +0100 (CET)
Date: Wed, 16 Dec 2026 13:13:28 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: thunderbolt: host-to-host link does not come back after replug
 on JHL9580; delaying the retimer scan avoids it
Message-ID: <20261216121328.GL210128@black.igk.intel.com>
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
 <20261215110406.GE210128@black.igk.intel.com>
 <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
 <20261216072201.GJ210128@black.igk.intel.com>
 <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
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
In-Reply-To: <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>

Hi,

On Wed, Dec 16, 2026 at 08:42:04PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > Okay can you do the following?
> >
> > 1. Enable dynamic debug "thunderbolt.dyndbg=+p"
> > 2. Boot the system, nothing connected
> > 3. Plug in the dock
> > 4. Verify it is enumerated (tblist or dmesg/sysfs)
> > 5. Unplug the doc
> > 6. Plug it back
> >
> > I assume this is the flow that triggers the repro?
> 
> One difference: there is no dock in our repro (we do not have a Thunderbolt
> dock). It is host-to-host, two identical MS-S1 MAX machines and one cable
> between their rear JHL9580 ports. I followed your steps with the second
> machine in place of the dock, on both machines at the same time.

Right, I missed that you connect hosts.

> It did not get past step 4. The very first plug after boot failed:
> 
>   20:14:28.135641 acking hot plug event on 0:1
>   20:14:28.136468 0:1: hotplug: scanning
>   20:14:28.136611 0:1: is connected, link is up (state: 2)
>   20:14:28.167290 0:1: reading NVM authentication status of retimers
>   20:14:28.252678 acking hot unplug event on 0:1
>   20:14:28.739571 0:1: disabling sideband transactions
>   20:14:29.240834 0:1: hotplug: no switch found
>   20:14:29.241166 0:1: xdomain unplugged

Yea I checked the dmesg you shared and the link goes down in the middle.
There could be various reasons for this. I doubt retimer scanning is
the culprit because this works just fine here. I just tried. My NVM is
slightly older but should not matter.

Can you do a couple more experiments?

*) Connect cable between BR two downstream ports and see if that stays up.
   It should pop up two XDomains.

*) Try another cable to connect the hosts.
