Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385923;
	b=2RrJ3EeVvzMY+o/HZcdz/V1stD9ZBKDgAv3g0ZSNpQ6+U75+O7ciIrJNov6LzNpxf9Xz
	 VJ60X7xoqUX9+1PHvCpgI2GexSqoJ+SSybwFprL6sTmMTfeqFpEQBGTxatAschzD5H61g
	 O6HRTzSgzkaelI8I+EFi8woKiMNaj8jywzn8drFPmYdEy/1N/cXPIWerXxvyY5hMFosva
	 jVjOtTA4b06AvCs1E9nullPoZkKFMf6OQ3KNBvDumbXy3/uLGxtyWX4uFRSjdJUWnffPv
	 BEVYwanAi/qf75PZIzd5TfeJYzDb2g0Cstlz/Use96ZcNYBqm9l90SZGEfEkThgxcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385923;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Gmrx7vvtJk0jmwtb8gWhn3NECbcT1ZJn9qqrbPS9IzQ=;
	b=Q7LEdAaBUdr15vEwAbz7VYKQShpd6/igI/5wP4zlBMqrZCLA5gmuvJa5vTepMlgkjUIb
	 vZb3i7+e9MzwjxgtuKUkYUPEZy8SkMQtX8VOe0WbsvkunItVOwKngjCV7IQqgKFimFXWE
	 MVGq/4Kgld3jgqqX+8Qg6+fwATOLjrVLLZaJaGGU2KosZ8NGb+pDd++3HOxFn25t9nIHy
	 iQWpp52DqGBB5Lma/rlP/DssXJ94IpLXic6qlsULOiThzuUuPMcKsgt+pS8M0vCtETSms
	 dnVZDNzprKqOxjTBHf8HRfzonDmAtMpEwui4uL5eQMkP8aYQo9uLZ0ztklulBUJszkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DiP6O/bf";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296A7606A330;
	Fri,  4 Dec 2026 12:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296A7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DiP6O/bf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796385924; x=1827921924;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Gmrx7vvtJk0jmwtb8gWhn3NECbcT1ZJn9qqrbPS9IzQ=;
  b=DiP6O/bfTl+046LbiHybEhMCqo6ESHKToqqeh4knyl/t6zpt1oBGkarZ
   0A2USwloH+NVZRZsW1MiL20VVz1QcdMSaGIr0K9NkP5GSBfrin1FeTn7s
   cRzCpcrCpVFHFXeeuTfSIM88ozKOOjsO5GOFcpjj10NF4OIuDOtmn/JGv
   1urJnqOQ7DOaPVIBTo8lOr2Z1tF+LZNeESYoh57rQMu9RF2Jp2dVm4yZS
   J1C+l9VgA/3gHjiqw+wmWCiJuxnlb/OMgoKicPr0df7+oMDCe1woEYlry
   aia0Ti/4nWPp94xWcFZLB83HnroEQ3R0wmuQZH9wDk8yyccp0bDZCTH8U
   g==;
X-CSE-ConnectionGUID: yNd00aIuS+2eS1tfnPVq8w==
X-CSE-MsgGUID: FnTR+RMFRHK4UJ4UADNwwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5383758"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5383758"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:05:23 -0800
X-CSE-ConnectionGUID: OUuiJpjFTvejKmEPQoWhHQ==
X-CSE-MsgGUID: uvV0rIA0TWiOvCCCnex0Bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13971668"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 04 Dec 2026 04:05:21 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 9446498; Fri, 04 Dec 2026 13:05:19 +0100 (CET)
Date: Fri, 4 Dec 2026 13:05:19 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
	j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
Message-ID: <axKsf5RiFT5nsi48@black.igk.intel.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
 <20261130154304.90482-3-iasnezhkov@gmail.com>
 <axKRdxbxbLXY5ytH@black.igk.intel.com>
 <179638309350.28131.17575846917506392240@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179638309350.28131.17575846917506392240@gmail.com>

On Fri, Dec 04, 2026 at 08:18:13PM +0900, Ilia Snezhkov wrote:
> Hi Heikki,
> 
> On Fri, Dec 04, 2026 at 11:09:59AM +0100, Heikki Krogerus wrote:
> > Sorry, I failed to notice this before, but with guard(mutex) you can
> > avoid adding the label.
> 
> Thanks for the review. While preparing v4, I noticed that Keisuke
> Tsukuda's earlier series fixing the same race was already applied to
> usb-testing as:
> 
>   2480026d552e ("usb: dwc3: apple: unregister role switch before taking lock")
>   3fa9acc765d2 ("usb: roles: wait for callbacks on unregister")
> 
> I am dropping this duplicate series. If you would still like a
> follow-up patch on top of usb-testing converting
> usb_role_switch_{set,get}_role() to guard(mutex) and documenting the
> lock-ordering contract on usb_role_switch_unregister(), I am happy to
> send one.

Ah, no worries, it's not a biggie.

-- 
heikki
