Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628400;
	b=e0tJTW1XnfXQVY9rbzeLrv19NfImhcZbSy7tNlf6HsYv3dfTABcBt0VtYESSXOOy6IsC
	 LFAJlVSbuxfMKDwrut3x4XZr0p52rFKMDCM0pcu9+Drt+1SVV6xLWVHinp0Ps/xVyQa3P
	 4pUHGIBLSR0j29NgE4OAFG4GcJJcZ5lWVR+SkECVdcR2c3vlrr6OShSWvqseUV0KDloSG
	 ADzYIEL7ZYxx/CvU22Ifa1OwdUuVqp4sFeX3AIoNAZiy+e+SPZOcgkLuhTcJsXhRWBjgo
	 mSU8FHdGGXVQW1reUgQ5/SUoH5HLPlt1c2FsbRJzSP2M1DovT9faaHLat2IIS+vY1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628400;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CYfJDrxKW3MmxfZeU+FZdD9QGh5wmBs68Vms4QFg6VQ=;
	b=A2a0YwHH6HLGJET9JsaJdD8/ony0ANNLQ9L/KgdYiFR6c/op4xA8ngo0Dc3Up+3HvK2k
	 W51vk0TPLmmEwnZ8pDPIynIGnWzS53QbMLgyPHhI1JQhJhTIqDwwGZ0tv6gKRjRTSag0V
	 BmHw/O7O6lcJo7COeFh/aVk5oYXi6VvFA7adxuRUUVopmlAAS4ExsLLxxJbwGDeY+p99n
	 t/tGGwjNdJI8JeIGMiH2wqOmK2m7fjSnbntUWk+qoJ7fcTliJZnR0r6nc7d6DHMz1Ld4X
	 4TERbjbMT7Vu5jin2qjBYiYz3sy07zXcmGxSeN004gbcxOvpjAo4BQ6TyCq5XZRH/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGR1m1gn;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6260D606A338;
	Mon,  7 Dec 2026 07:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6260D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGR1m1gn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796628401; x=1828164401;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CYfJDrxKW3MmxfZeU+FZdD9QGh5wmBs68Vms4QFg6VQ=;
  b=YGR1m1gn5RtIeFNJnahYa9BGtfInw92FYbF2CYCgAPsJz44p0Ggpu3hP
   g0ZzPEzBSOaCyZAtY5jiVSHfrsP5fLG4vOmBoX2Zwgy6IwYVInkPA8cF0
   5VPb/qHTSR57HVWDtBCMlkvLcmYecvIAmnR0+opFj2sMatxo60sWdML/D
   pOd6UR4C51u5k72rZQH1Tze5GQtMKJQm8C6NCrFbbn+ENr1nglc6KmBwQ
   DRw4Ymhlk01D20kcWRlMLcjEqhvgDrUMKC5mt0tdPSZE1SV2NQk+aqzr3
   QAeEva7rVRNbelYAGrRX/FdG10Oa5jaFk+rULP2DoDvTNEzrXwl+KWjgI
   A==;
X-CSE-ConnectionGUID: KFc4yyTER/edJN60K22jMQ==
X-CSE-MsgGUID: E6pJZlPgQmeiFBhkWeMvhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5418255"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5418255"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:26:40 -0800
X-CSE-ConnectionGUID: LCQz8iSYTZCoUGFFlLgz9A==
X-CSE-MsgGUID: kAV/6wXxT12B/QbD2d3NZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15098595"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa009.jf.intel.com with ESMTP; 06 Dec 2026 23:26:37 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id ACC9998; Mon, 07 Dec 2026 08:26:36 +0100 (CET)
Date: Mon, 7 Dec 2026 08:26:36 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Sanath S <sanath.s@amd.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] thunderbolt: Always generate the USB4 host router UUID
Message-ID: <20261207072636.GN953667@black.igk.intel.com>
References: <20261204-thunderbolt-v2-1-fc467b34c03c@amd.com>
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
In-Reply-To: <20261204-thunderbolt-v2-1-fc467b34c03c@amd.com>

Hi Mario,

On Fri, Dec 04, 2026 at 03:01:22PM -0600, Mario Limonciello wrote:
> The software connection manager derives the UUID of a USB4 host router
> from its UID with the upper two words filled with ones to match what
> ICM does. The USB4 spec however requires the Domain UUID used in
> inter-domain communication to be generated according to ISO/IEC 9834-8,
> and the host router UID is not guaranteed to be unique either.
> 
> If the IDs are not unique then when two of these hosts are connected
> together each side sees its own UUID in the inter-domain UUID response,
> treats the link as a loop and never bonds the lanes, which caps the
> host-to-host link at a single lane.
> 
> Always generate a random UUID for USB4 host routers instead. ICM never
> manages USB4 host routers so the ICM compatibility argument does not
> apply to them. Device routers and non-USB4 host routers (including
> those managed by ICM) keep their existing UUID so their unique_id stays
> stable across boots and matches what ICM reports.
> 
> As a side effect the host router unique_id in sysfs and the MAC address
> generated by thunderbolt-net (derived from the local Domain UUID) now
> change every time a USB4 domain is probed. Update the ABI documentation
> accordingly.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
> Changes in v2:
> - Only randomize the UUID of USB4 host routers. ICM-managed and other
>   non-USB4 host routers keep their existing UUID (Sashiko)
> - Document in the sysfs ABI that the USB4 host router unique_id is
>   random and changes every time the domain is probed (Sashiko)
> - Note in the commit message that the thunderbolt-net MAC address of
>   USB4 hosts now changes on every probe
> - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
> ---
>  Documentation/ABI/testing/sysfs-bus-thunderbolt |  4 ++++
>  drivers/thunderbolt/switch.c                    | 21 +++++++++++++++++----
>  2 files changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> index 4c954cb6b5e41..f0f7302613267 100644
> --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
> +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> @@ -192,6 +192,10 @@ Description:	This attribute contains unique_id string of this device.
>  		newer hardware) or based on UID from the device DROM.
>  		Can be used to uniquely identify particular device.
>  
> +		For USB4 host routers this is a randomly generated
> +		Domain UUID as required by the USB4 specification and
> +		it changes every time the domain is probed.
> +
>  What:		/sys/bus/thunderbolt/devices/.../nvm_version
>  Date:		Sep 2017
>  KernelVersion:	4.13
> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index 8899fea713ac2..a693cf123e71b 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c
> @@ -2873,10 +2873,23 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
>  		return 0;
>  
>  	if (tb_switch_is_usb4(sw)) {
> -		ret = usb4_switch_read_uid(sw, &sw->uid);
> -		if (ret)
> -			return ret;
> -		uid = true;
> +		if (!tb_route(sw)) {
> +			/*
> +			 * USB4 spec requires the Domain UUID to be
> +			 * generated according to ISO/IEC 9834-8 so never
> +			 * derive it from the host router UID.

Can you trim the rest of the LLM generated flood? ;-)

Otherwise this looks reasonable to me.

>			 * The UID is
> +			 * not guaranteed to be unique either (it can be
> +			 * left unprogrammed) and if two hosts end up with
> +			 * the same UUID the inter-domain link is mistaken
> +			 * for a loop and lanes are never bonded.
> +			 */
> +			generate_random_uuid((u8 *)uuid);
> +		} else {
> +			ret = usb4_switch_read_uid(sw, &sw->uid);
> +			if (ret)
> +				return ret;
> +			uid = true;
> +		}
>  	} else {
>  		/*
>  		 * The newer controllers include fused UUID as part of
> 
> ---
> base-commit: b8a56745a38d34f9db9723f7d0ef8ab10c0eabc5
> change-id: 20261203-thunderbolt-fb97fb283a60
> 
> Best regards,
> --  
> Mario Limonciello <mario.limonciello@amd.com>
