Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640481;
	b=wmQYkzIYlMoLe8ECNBVd0ImMroc0IkoSmvYM0XX/NptN9//pMluXEvLcmhiYFgk46vp7
	 XOVIXkaGdvx+Qs0in6NStHE3YrGyP3gBW3Jmp0bGTEtKLfe3b85K+zH+UV+EscD4Ufzut
	 Rwy2D6J3EUzKmoaBTA9guYG3fk9yP+wJHVZlE5W6Ty0BIag2ULAlK6Y2CdL0+EXV2Iwmj
	 /cwuNeY4MSrsEUgKkZVbRlhUfZmJ3a8MyCD4mhb4zjKw5iyzy2N44SbuBB1IID86dyrfL
	 YHnXzyyKehAgk2bXCicH4nNMEP+5lTi/J0Nus0ytt6gGcFec6L9qeYP1By5UOkkHN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640481;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c6KexW8bMguujlJcb6/xzTS2jjE+dBcijmYWiBAQBKs=;
	b=ZzipY3dzf5sxDEhFiD2MUpsIAlu9HjVq3aiy7UIQUxvDhLXbLFlgaPxv5KebSAqVkOq2
	 4zhzLhaVDznGzVoWd0+lImA7ReerQSUeYCsEDZOhjsFxyL1r3AdBBDTFHSWg3jqHdCY6S
	 dR/1lBYEPrBibuzEbfcYlxe69Wy6pikaqSN7yCptu6eBX6kHLD5w8MS8w9sD7EHuDqHxA
	 9LyTYQVvtBIr+92uSHnyggkdZPIvC6ZylHBVnlTfHyTQ6GaUe4h5yYwx7pf5LwmLL6N/t
	 f3tPNxykZbaVZDT9pBPdcj1/elLcn/HBDl6hnRPLtRuxH5/5xOMrgRldmxNlxH/3qxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1a0MAib;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C29606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 10:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1a0MAib
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796640480; x=1828176480;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=c6KexW8bMguujlJcb6/xzTS2jjE+dBcijmYWiBAQBKs=;
  b=c1a0MAibuEHnRMWA/iSw2KtTdfN1ZURbjTAVF+U/nv+YPaW5zYKfKYFm
   VwBkB0na9gwKve4z9rvHvcrDDOfTHGP6n7vMH/P1xBU3P85w6cZITBn+2
   g3QjoMHwcAWYqSMLqq9OHSy6Np0eFiVC+TU0iJNgpMVZvrH5qfy5EiVMd
   VYGpZMfoWKdnWuwnZaD2s8R5ciouOQBzsPQ0zZwh4/OgS1FF2ALt9y9/l
   6i/FQ8SWDJOmFuI/qs9tQc8Ue65dYvikzt4T6uYdTzuJu7y9T8mRlzWub
   hk14kiLpX5HDLlZbJe/UyVnNUIUVJM4wKpymmnpj0YP1DgoeVElAVEfWp
   w==;
X-CSE-ConnectionGUID: Rpsyn/JeQ5arUv2aIO9yLA==
X-CSE-MsgGUID: zVfh0cJESzmXofOlLpq1yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565297"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565297"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:48:00 -0800
X-CSE-ConnectionGUID: 39tVJ6HCQwqjXXjkr7lPcg==
X-CSE-MsgGUID: Bic9m2YGShu1HudB9cO2PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255962"
Received: from nneronin-mobl1.ger.corp.intel.com (HELO [10.246.22.148]) ([10.246.22.148])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:47:59 -0800
Message-ID: <092c6c86-5895-48b1-ac38-386030da22ae@linux.intel.com>
Date: Mon, 7 Dec 2026 12:47:50 +0200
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
Subject: Re: [PATCH v3 03/12] usb: xhci: rework Port Link State macros
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
 <20261203144244.1680587-4-niklas.neronin@linux.intel.com>
 <sashiko-outbox-248041@kernel.org>
Content-Language: en-US
From: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
In-Reply-To: <sashiko-outbox-248041@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 03/12/2026 16.59, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Are these two extra pls = FIELD_GET(PORT_PLS_MASK, portsc) assignments
> needed?  handle_port_status() already extracts pls right after reading
> portsc, and neither portsc nor pls is modified afterwards, so repeating
> the extraction can mislead readers into thinking portsc was re-read from
> hardware.
> 

Part 1 is focused on port register cleanup and code movement.
Part 2 contains the functional fixes and improvements, including
addressing cases like this one.

Thanks,
Niklas
