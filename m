Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714975;
	b=ng9ldqgHpZobIVCoX1EkeApzT/BmJU0AVWuDj+nj1qV5kmaaeNqc4aAKm9ZOAxEyQbvZ
	 bJyVjBBYxKobGn0T4jS33sJ4KyvmIhgv6Cf7a+44sjcbO5YCq5H/3vyN5V/Se2KMJFRhM
	 bKte5BkE3qEiy//l0rznKoKal4mbmGVB0EgDMNjiDj6lddSOQ9tc1ym27j6WHpeU9I141
	 0NFUBsIOicAx7suvLAbCid4xjfhsJEkeY8IOdHlix0Cq95IqyjT1mDEzceJpfEsBlXkUy
	 q8ZH1bhWLkH51aPNVTlFcKDMeBAjFSZGeJaF22jO0JSzwcGM2ZfL3Fo54hkyOIl7NSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714975;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YebExCMqoSb/jdCuTtkqpCmhJzveQuWg8EfsKHCnf/Q=;
	b=Hv3CdZF+6yLuqnbBx+Q0wAziIT4Ih9fWlO4HpbkFRMpkGSTj+BdPPeEgeVIebhQwNSlz
	 ua6NGwaAoroJExELenJ/ioHjFlEEIE/pOnKL1hqPJ+mejJwlArS5AKaSabJYGXESDJ19c
	 o5/+xZBchA2CvDNSRzsqR1C5kFBvFddghKVf6hRzYZyiEyVMJrLK514wGWzGf44pdwKkb
	 SCguBnApVi81tcYPY7iuZfVkgQwZpTxDZQsen1kIj7N1Ga1UEfQIOgkSAj8/ohgn0ClQU
	 qdUHgwvL1AmuX+O9C+G2dBDa9MTiHy9k/Z87/qQBhbg4rFfmzRj4HznqKp3zvgeGlQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YQVJ7fe8;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E92606A32D;
	Tue,  8 Dec 2026 07:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YQVJ7fe8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796714975; x=1828250975;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YebExCMqoSb/jdCuTtkqpCmhJzveQuWg8EfsKHCnf/Q=;
  b=YQVJ7fe8vpIT9ckQDDniyMV7Di0MboY3o3lKqLekXKWSD6WH5VvzBQRB
   dgc9jO3w1mnaqAdzrV7dxGdbC1AIp4ugSrxOZpbIrMvDpCOSAzeZarwi7
   8SF6npN596cH3WyVAl1jdNNQkAXiqThkcY5DsNCDaoZUeyG/+TfJdJKTP
   +zyvRPkVARLzIRlk45n2PoiKxQT0l75umDbPO5+1IGWxzxJVrND6cgAzK
   hKVloWaosfFbdZczFr1zFR3QHtx9JulXCmCJLDTnrJ2GKCRPGVckKmrQF
   ZrgrcF6Vqv3F/4XohV2WD+GMDc+6cQ09x8gmp7fkw0lE9i7XS2IvvAbFT
   w==;
X-CSE-ConnectionGUID: RZFJG5FeQOeeF5gOi81e9g==
X-CSE-MsgGUID: HWoMurtURxeff1TO+J0+Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5503577"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5503577"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:29:34 -0800
X-CSE-ConnectionGUID: LEsqkFGrSauvEkCr486kXA==
X-CSE-MsgGUID: JquSJkZiRr2DeMAl7QF4RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14707381"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 07 Dec 2026 23:29:32 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 3814299; Tue, 08 Dec 2026 08:29:31 +0100 (CET)
Date: Tue, 8 Dec 2026 08:29:31 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Sanath S <sanath.s@amd.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] thunderbolt: Always generate the USB4 host router UUID
Message-ID: <20261208072931.GD3985361@black.igk.intel.com>
References: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>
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
In-Reply-To: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>

Hi Mario,

On Mon, Dec 07, 2026 at 09:01:52AM -0600, Mario Limonciello wrote:
> The software connection manager derives the UUID of a USB4 host router
> from its UID. The USB4 spec however requires the Domain UUID used in
> inter-domain communication to be generated according to ISO/IEC 9834-8,
> and the host router UID is not guaranteed to be unique.
> 
> If the IDs are not unique then when two of these hosts are connected
> together each side sees its own UUID in the inter-domain UUID response,
> treats the link as a loop and never bonds the lanes, which caps the
> host-to-host link at a single lane.
> 
> Generate a random UUID for USB4 host routers not managed by ICM instead.
> ICM-managed routers and device routers keep their existing UUID so it
> stays stable and matches what ICM reports.
> 
> As a side effect the host router unique_id in sysfs and the MAC address
> generated by thunderbolt-net now change every time the domain is probed.
> Update the ABI documentation accordingly.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
> Changes in v3:
> - Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
> - Shorten comment, commit message and ABI text
> - Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com
> 
> Changes in v2:
> - Only randomize the UUID of USB4 host routers. ICM-managed and other
>   non-USB4 host routers keep their existing UUID (Sashiko)
> - Document in the sysfs ABI that the USB4 host router unique_id is
>   random and changes every time the domain is probed (Sashiko)
> - Note in the commit message that the thunderbolt-net MAC address of
>   USB4 hosts now changes on every probe
> - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
> ---
>  Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
>  drivers/thunderbolt/switch.c                    | 13 +++++++++----
>  2 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> index 4c954cb6b5e41..fdbe903ac9c4b 100644
> --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
> +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
> @@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
>  		newer hardware) or based on UID from the device DROM.
>  		Can be used to uniquely identify particular device.
>  
> +		For USB4 host routers not managed by ICM this is a random
> +		Domain UUID that changes every time the domain is probed.
> +
>  What:		/sys/bus/thunderbolt/devices/.../nvm_version
>  Date:		Sep 2017
>  KernelVersion:	4.13
> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index 8899fea713ac2..ccc263016164c 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c
> @@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
>  		return 0;
>  
>  	if (tb_switch_is_usb4(sw)) {
> -		ret = usb4_switch_read_uid(sw, &sw->uid);
> -		if (ret)
> -			return ret;
> -		uid = true;
> +		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
> +			/* The USB4 spec requires a random Domain UUID */

No need to resend for this, I can change it while applying but the spec
does not really require it to be random. It only says it need to be unique
unless I'm missing something?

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
