Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004713;
	b=P0g11S3HKDcWa1J4vPZ5yK4/p1g6slfOobMb64crc2WG8MYjTWLv6Xwa0t/bdWr38zvl
	 +KhJlDMESTcdMX40c/gNEnOUBMBMuKHGWS+fLDG1uAvfC65uwdt87NGONIHFU7XN0uTT3
	 ACrUvZKlXWLTQaRfFdl2rhJ4ZELjT1PoHJep9SN8YuIGt+QcW+Iu3SudrZU+Kte3xf6R/
	 VvxOVamoSL2nSUVe1hE7O3WNTP7UvHkvlh943TBzWlAQ+kitX29Bp9Jh8Dtz6G0tXWiKi
	 vN8hJY6wztbDmZbvhvtouWlORPjvL5RT8EHE17gQlwE3B3iel7+J64tXIQ0/pCL53UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004713;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eARkMsI/pCoLiaK0uvgbqCV3dlV3WMjJRQY7+xJcolE=;
	b=LOYVIzBQzJ9uCrWsm3vvh3UjJBfDk1v5tXeXXVDQe3H/TrlnFhjxV8MkyPCbbgjyXyNU
	 pkus4kae+LNWuUMXLH7c/Vk3DAyeZ4GNnHxhpJbcxwUyVmIwFv28ITSBcBIQ+/chLMJ4b
	 5kTTWD69c/odw7D0zwNuivS4k9i30qsbBkzfuoNJF+7E441UgGQRZRU0krRE8hm6zGlpI
	 j9AcJeDOZzdMBTJ6+528mv+k9ftw6Lscp5DLcF8er0/5E5wMqcwmVTWIGBYqzoyVqQ89T
	 UlQ5IIoJ7FbFhnycPIDdLvciMknPHTSXucPwpdwzp40aHrbGliJfbyvX+kakeh2gw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=koFzo6r5;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB89C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB89C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=koFzo6r5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004713; x=1828540713;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eARkMsI/pCoLiaK0uvgbqCV3dlV3WMjJRQY7+xJcolE=;
  b=koFzo6r5KkRF2hQnPNHm38yx8uoC8PEJMlfk7shRrlixA09uVdMtoSqB
   PvaWh93enhd7s9ouP48H9mE5cZrWHcNtqTfSHFMeHGN1b0CNq7PQK7uhi
   WNzFmZ2Fb62bdDfxT+eCM3S3Hnu7l3SxZwrosM5+hwZ61KzsPfX61mAuq
   PpcKanjEZ4LjZSJzrlii5ZmM26VJ8yvcUABnIddH9w/4PNsXGFMoalRbz
   m0CaDWz3mppNCInprvvc/upxaA0L7f7hVRpkycxLCfwrHk/wGOmE1Tj+i
   ybeAEVJPirgpX6HSTKwoVY8Ubo0rgNes0rkX2FAAIbXieGnDXAYhOiWlt
   A==;
X-CSE-ConnectionGUID: MqG2Y1c0R/q3XsNAkDO0Jw==
X-CSE-MsgGUID: LZa1enYVQlOw4nk9ivCRQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6052729"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6052729"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:58:32 -0800
X-CSE-ConnectionGUID: 26XeZo0oSgSAO6pZyrGqFg==
X-CSE-MsgGUID: Id/davisQOGoIfxj3YbJZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15675743"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.213]) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:58:31 -0800
Message-ID: <d493bc82-77a8-4448-8be0-066c86ba7481@linux.intel.com>
Date: Fri, 11 Dec 2026 17:58:27 +0200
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
Subject: Re: [PATCH v3 2/2] xhci: increase xhci_handshake() poll interval to
 reduce timeout overrun
To: Henry Tseng <henrytseng@qnap.com>, Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Michal Pecio <michal.pecio@gmail.com>, linux-usb@vger.kernel.org
References: <20261211102753.21473-1-henrytseng@qnap.com>
 <20261211102753.21473-3-henrytseng@qnap.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261211102753.21473-3-henrytseng@qnap.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 12:27, Henry Tseng wrote:
> xhci_handshake() polls the register with readl_poll_timeout_atomic()
> and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
> to use readl_poll_timeout_atomic()") moved it to this helper, which at
> the time computed its deadline with ktime_get(). Commit 7349a69cf312
> ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
> replaced that deadline with one counted from the delays, which does not
> include the time spent in readl().
> 
> On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
> handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:
> 
>    [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
>    [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110
> 
> Increase the delay to 10 us, so that it is larger than the time the
> read takes. With this change the same handshake returned -ETIMEDOUT
> 6.05 s later:
> 
>    [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
>    [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110
> 
> Suggested-by: Michal Pecio <michal.pecio@gmail.com>
> Signed-off-by: Henry Tseng <henrytseng@qnap.com>

I'll cherry-pick this 2/2 patch and to get it into v7.5-rc1

Thanks
Mathias

