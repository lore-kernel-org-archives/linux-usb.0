Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626275;
	b=hIzHBsl6KW3HtY198DFRid+79rqfwGlkU21vxrgnh1X25S8gKw9A9I5L3CSee0Fo22/i
	 tC9RlciU3ATWP/S344JuWYFRsIX7DXT0Z0JOERwGJrNfVlndXYpFtKyHYUqr+hgLqAAbZ
	 m2zuKq/AWMLMFrun5sNkDnrZLuxELxziOR4UnoQRfd/DrHkun8BvdTziMv6jG93gPorOo
	 K1smke+wTo+HKvL/ck6aMfKwvCIiQwYymEpCMBnf3F2JAJVoR/oU8k5dK7zhEHqAo8i1Z
	 HNMokaolnUYY+hdCu9KAWaFkcJXr60EPRhxeEf2LDYmq8LjUc8ze8oOB+W1z2PJDzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626275;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WS57InBeNlPrF+9sfF8tKYdw+KfEFRhTXYd958Om9Do=;
	b=GXuF2071A9JOdlwSB30OOoDoddpmTbMKt/urrX35oJE4yF42el5Hn+hDKGxVBeZr6zzM
	 VRQjD/YlglFl+qTbsl5O8laQK03OOt2x1vSZZSHzMrEzx5J3IpdRrP6T7qnGD72nHmy1M
	 cXj7N0F3yRTT8y1BINUcOLA0hB9jG2Q7WsMAzEgaoa+zhtD4/oO9iejYo1o/YiH8dR4Jg
	 tVZoPXH1RlYGMIbDFxu6rVR02s/dZ3UoR2htbtgGzB3JV0fenXqeuGLnamdV9GTHCO44U
	 MN3k52KLGFGGiBK6qg4HH5gIJ6bevPmcu5hdIqMpOO3SAS7paIZk15R+98rV4hbWrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJLjT8M0;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BE4606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJLjT8M0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626275; x=1828162275;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WS57InBeNlPrF+9sfF8tKYdw+KfEFRhTXYd958Om9Do=;
  b=fJLjT8M0wMTcQ5YE2iGEeC4MCXP2496m5iuRyBJYKaMOPbMEAkRF/KnG
   0Fj8boNHd4102nVxj8OjWhojbV1txLGvEoYQxKSzQON47FaHdBpVMt0k6
   xu73T2ujECVF/dY1v49IvztmyVxExiptyIM3Y2ZarLAHHKVkmWg2mlY7R
   fi8s2UNxn3bOwjUojPVGTNf6UWdpF1iejFUA4ahtEYMNFdKt/rFz2eH2C
   4L8WPcFYZBba3ANqja4GeiijP7ThfBD8zDvO/taevsKuHalnLWSiCdLsu
   Ag4VpwI+RLYXRSxOmJq662CgLkTvRa9lFuhhA0lsB33VY92XuE5jVsVls
   w==;
X-CSE-ConnectionGUID: caBRdQhGSPuLFdnVyQDtfg==
X-CSE-MsgGUID: M6avp3XVTAS5Z4dfgCtREg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5570072"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5570072"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:51:14 -0800
X-CSE-ConnectionGUID: SzGn6LIpTq2rbNHI2IKXYA==
X-CSE-MsgGUID: nOwUhGs3SRi+urbt8GLSnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14776248"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 06 Dec 2026 22:51:13 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id D617198; Mon, 07 Dec 2026 07:51:12 +0100 (CET)
Date: Mon, 7 Dec 2026 07:51:12 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Message-ID: <20261207065112.GK953667@black.igk.intel.com>
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de>
 <8HBCiDgeTTSZCak1oDncfQ@gmx.de>
 <20261204055505.GC953667@black.igk.intel.com>
 <UY2LbMEjT0W71pDNwH4RzQ@gmx.de>
 <20261207064500.GI953667@black.igk.intel.com>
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
In-Reply-To: <20261207064500.GI953667@black.igk.intel.com>

On Mon, Dec 07, 2026 at 07:45:00AM +0100, Mika Westerberg wrote:
> Yes, I checked your dmesg and at least from TB/USB4 perspective the tunnels
> are up and working and it can see GFX reading DPRX caps.
> 
> So I think this patch is fine to go out. We are in -rc6 so I think we can
> make this one still for v7.5, let's see. I'll send it out this week.

I CC'd you another ASM thread where the problem went away with FW upgrade.
Can you please check if you have FW upgrade available and if yes, if it
solves the issue.
