Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506887;
	b=AaBUrtkOehwy9n/YhsKsMDWZsf3w7bc2Ce2kj0uRepEr3mcZd5hTXvVmUwcowjxzcx+b
	 GSMAHpnnoK+aCQ34ppmcWEBVLhk1C56YEFSzzIlIu7uwhrUlv0UJsjX7DDZJmBRra1GEu
	 rdP71N8QEy88JdTj7UuGlf0I9vBy7NgIGnX1Ni+xf4z5HKB5wwI3Ets78nwsqHy/Na640
	 NauyKI3MOlZpN1dbxk5MZ/OqYeBdGO+5E4WqUD+dyETMAdn2AJ0u0YsPbUly8+9DOg6fL
	 xcsIMOpESWtya4cS0K6buWuCtSstyJ56olGynUFGCesTOmQbaYxrcovV3mbeOG4AYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=i+P7RmOU5Hmvpya44dWF9iT6gamJFwz2g0q2MuAbNCY=;
	b=yVOJ8dlpEwub9OhX8/vj8lEOLv38pRR7YICOpJSHBQFpz2nAKKgFWR7+IR3XWITouO1Q
	 lDY0XBnyEyfwM3qMUuzG61mogS4ZU04BpfPfSsGuU5BlDz2ft1ppX75diSF7ZjiawKu9g
	 pCUbvcfqs4M/5Y2kB4h6+6m9Yw9jAsNrAberfq67Clu+SYF9CrTARpOLtPZwXhBEhI3XU
	 NActMBzSVsdKitwe3LtJ+WD5QYsecezWFf4/73f+yLzvWcRyoaBUmBaWQnlxMpojCRXJm
	 iZuV3Kks0zbXusQNZgy5ieebNUUej3daASSKqDf9wKvN5YA15JX74urtQVnsh3y3QZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZmefEX0;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7F0606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eZmefEX0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797506886; x=1829042886;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=i+P7RmOU5Hmvpya44dWF9iT6gamJFwz2g0q2MuAbNCY=;
  b=eZmefEX03777Pjol6XQpb8qwydJ+sBvdXu7wOtYDzYIfQy9Xf4r3ZBMr
   VkPICGGHLPBoSABPkbLUyJDVS5ygdhqm0emTAfKpt5dbxh2eaQ4EpT13h
   lhHpgDXE8MndizNRNW8mi3w+pag7BauXl4eVUm/h1xA2m2Ks+5EbzMASJ
   eELgMALHzCK0w9/c/yFfoRkaeeCpmMeE7WoB7uA7imjq9A4I/aHSHDH8d
   6BDIy4pIvsXp4JO0KG/MWSqb6R30DqGqr2GMgiTUP7hDj8oSXR1qgJBaV
   jFjy/lnvx5j2jqWGU0m/Xif4KoxvGBBUDaihw1pgR2UulPnaHBkh0vAwJ
   A==;
X-CSE-ConnectionGUID: mcoQNycLRY2Kks7z5Y3dRw==
X-CSE-MsgGUID: lm0Ue4mvSsG0GN9ygUTKZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6633037"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6633037"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:28:05 -0800
X-CSE-ConnectionGUID: P4b2FnC8QzCsToOCK43q/w==
X-CSE-MsgGUID: 23cZDAMdT46sOWOTRBpzwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17888012"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 17 Dec 2026 03:28:04 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 25CE199; Thu, 17 Dec 2026 12:28:03 +0100 (CET)
Date: Thu, 17 Dec 2026 12:28:03 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: thunderbolt: host-to-host link does not come back after replug
 on JHL9580; delaying the retimer scan avoids it
Message-ID: <20261217112803.GN210128@black.igk.intel.com>
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
 <20261215110406.GE210128@black.igk.intel.com>
 <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
 <20261216072201.GJ210128@black.igk.intel.com>
 <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com>
 <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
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
In-Reply-To: <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>

Hi,

On Thu, Dec 17, 2026 at 07:43:06AM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> We ran the "boot with nothing connected, then plug" case again with one
> change: a 1000 ms delay before tb_retimer_scan() in the XDomain path, on
> both machines. Two machines, 80 Gb/s cable, rear port to rear port.
> 
> The first plug worked (80 Gb/s, XDomain found). unit1:
> 
> 00:07:12.376543 hot plug event on 0:1
> 00:07:12.377671 host scan: delay 1000 ms
> 00:07:12.939435 hot unplug event on 0:1     <- during the delay
> 00:07:13.103418 hot plug event on 0:1
> 00:07:13.430402 reading NVM authentication status of retimers
> 00:07:13.734449 hotplug: no switch found
> 00:07:13.735169 host scan: delay 1000 ms
> 00:07:14.773401 reading NVM authentication status of retimers
> 00:07:16.310595 0-1: new host found
> 
> unit2 shows the same sequence.
> 
> So the link drops once about 560 ms after the plug even though the driver
> has not started the retimer scan yet, and comes back 160 ms later. With
> the stock driver, the unplug came 85-150 ms after "reading NVM
> authentication status of retimers" and the link never came back. This
> looks to us like the sideband access colliding with the link while it is
> still settling, but you know this much better than we do.

If you simply comment out tb_retimer_scan() and drop the delay, I would
expect the same link drop happens?
