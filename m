Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730799;
	b=NvHvuyLCGYRk2oicZBxEwckSggRS98MDxf4jQ3AGd+VtfOF/tz/OIV3PUj3K9VxjcCsi
	 u2aOc6P0HjZf9EIkBNwB3DWNFNSV2BwwovpzPGQhu6kKP5cpvA5taGin4OpDqimaOLz1a
	 7+h3kqizPdDhGEVyhLLpnMwkHYjQt8pPIXSwMVsAvWN4oSU2wJJu2+XPbu9w0CVJoTrVH
	 LrXCHTSQvkaPWGHneFMmnXEv/GqXriYGqhhSuFZ+3YT9vUcHfEOgTBLd4Rl2h2tgAiUqq
	 i9OxTLnTyAK92pt0f6yf0KaLm8L2Jl8PRkgyL7uuMRNeId76ZIP1SrGzPo34kzHAm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EHM1zFoRd0GzIB3MZcxw2ZwtAElSzCfZg0w6/TOpzMc=;
	b=qr5XQdhZkSTlc+4C+eFW79PVCYpqePN/4Jx/ZY/tZQoiJjynSok2R+orh12np8CJNVWR
	 vS7fl+7B3fdU1FEY/eHE+vfIZJ16OdD1rL+r45DThYVsdxdGeUd+4UBXYJLaXxWMYs+SO
	 SKr1Iqbx0x7DJ8ZZPTruOQJI6fK9HPMx/t39vQlLYkrSwyzo6EGkn2c+G5OgPX7dENFxV
	 xhR7jbV+6ISMRP8L/TIS+nP7rCowGg+l+5FyrNzrlf/FhhR/HihdBpNuE7s7RF5fHu2PB
	 bfOiirgQhBfLgcCHVGQ8sn4fLPJc7Tk/wEBLN5LCDb61S0fm2wI3eWynRv9z8v6wjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlV7nK0Q;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10270606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10270606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlV7nK0Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796730799; x=1828266799;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=fC0moYQY2g6ZmgL9rvA9/jfmSKUlU7nN6n9qnBq8sdM=;
  b=YlV7nK0Q1njkW7LVQ7YHackFRYFiiRHk3kgTyfy0bOWpCwtotygnOP1v
   2N/19RLWFkRqn2JQ8rSzrB/3+RJZ4eFT6K9MAVLJHjt0uoRX0iFwURaaq
   WwSm8V7Ud6ThGay0mI5S9DTH7fMiPRWGVPYoptTDvUMJDxcwmhfp0qV5Q
   P++JSqGUBj04F9EG6/nRbyLcv4b3CUyD37/K2UmARHwk3wOSVknsNV/WQ
   L28tI3C1heS9+6yIvjdyG8aSQPgsDpk+JEEhg+TmfGVMcQjS7WovFHQVr
   SMJIA2a3AdGAffFKOxgw79S0KOdT5oxDTQcvpMFiA2D946n17vGN13rrL
   A==;
X-CSE-ConnectionGUID: 17fCyvVvTjGqU/3O8TFueQ==
X-CSE-MsgGUID: 92O+UYASRv+Fczy/0JciDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="243305"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="243305"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:53:18 -0800
X-CSE-ConnectionGUID: d2SFaSxOTdy6yAwgL+/Dmg==
X-CSE-MsgGUID: hmmhe5nuRUGmQKJl3SQ9PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15263075"
Received: from nneronin-mobl1.ger.corp.intel.com (HELO [10.94.250.215]) ([10.94.250.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:53:17 -0800
Message-ID: <2b930f8b-461d-4c0d-9c02-d626f8e00beb@linux.intel.com>
Date: Tue, 8 Dec 2026 13:52:58 +0200
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] usb: xhci: command queueing cleanups
To: Oliver Neukum <oneukum@suse.com>, mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
 <8a699e57-f1ce-4de3-9813-66f4848231f3@suse.com>
 <9cfb3c17-1ab1-4950-b405-b6674e40a702@linux.intel.com>
 <5f23730b-ae19-424a-9721-999f2b5ab50f@suse.com>
Content-Language: en-US
From: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
In-Reply-To: <5f23730b-ae19-424a-9721-999f2b5ab50f@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 07/12/2026 14.53, Oliver Neukum wrote:
> On 03.12.26 13:03, Neronin, Niklas wrote:
>>
>>
>> On 02/12/2026 11.45, Oliver Neukum wrote:
> 
>>> UAS uses this in the block error handling path. What happens if
>>> we reset a device with streams still active?
>>>
>> It is handled, the reset frees them.
>>
>> uas_free_streams() ignores the return value. After a failed free,
>> 'ep->streams' stays set and the xhci endpoint keeps EP_HAS_STREAMS.
>> Every path that follows tears the endpoints down anyway:
>>
>> Reset:
>>   usb_reset_and_verify_device()
>>    hub_port_reset()
>>     xhci_discover_or_reset_device()
> Yes, but this calls into xhci_disable_slot(), which calls
> into xhci_alloc_command() with GFP_KERNEL.
> That we must not do, as we can be in the block error
> path. It would seem to me that a gfp_t for memory
> allocations must be passed with xhci_disable_slot(),
> if it can be triggered on this code path.
> 
usb_reset_and_verify_device() is called between memalloc_noio_save()
and memalloc_noio_restore(). As I understand it, that makes every
allocation implicitly NOIO, including the GFP_KERNEL ones in
xhci_disable_slot() and xhci_alloc_dev().

I saw your patch changing the xhci_alloc_dev() command allocation to
GFP_NOIO. Would the surrounding memalloc_noio_save() scope already have
avoided this issue?

Thanks,
Niklas
