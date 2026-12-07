Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627124;
	b=gsJJC0yoNeKgXTQFTHlu6a6/nSZhm/mOHS6aHqdwQzZTHZNH1I0TYne/mvkVgpnR0MXn
	 h4CSh1FowtgQYtnpxWCQFp9xhR0buBzoIerMnX+0gNgFWvwZsyaujvl++OYqMZgzH15yM
	 mkJ1suetiuX8c3x/cF8cKf6Ig2MNwP47MhzehVP90scJASMB0q1/4lDO0ww+qPK1zVJ5Q
	 RTpqsSZ15bqiTY+wEem50GGGbZ2P0lISbSLstrGQcyWkal28qwbsNwsUifOb0jCSJR3/i
	 34GEqcwi/mV1jm7tbiQeucBHv+0Ky+Hj7uTmMix6nMRA4GZ+b+lrHtENHt4844SNA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aywwRkODY0EIV2xxnyz7NyxUQV8CeRDS2v5QQL6KcIQ=;
	b=kB4rYerHgoRP4+GpIrE9IxoMGBOlf41Lyr1DI9ySlDZTB0bse1Z/QKrmflZLO660pJHh
	 FGwFbDWGESakmSzWp4Vj7TmTjYUxidBF4MiMwZ1UWnB8KW24FhNlE0it/sUXdZk4DJ9KX
	 8wjaX3ZqAohIfGOcBTX9GjA5s9uRiSlM/xP+WCrsopJvwsavn7r58EZwGBRSN8Lr6VQI+
	 JlYbFexU1us9AXU110X3AdfVBF9ZThFeozE+kBp1XHQ/Mp8NzR+hN15aqfdzkJcYMwhvN
	 zKZ+1utjhCnAWGA3mv2oM5oIDuZL7oX5kjlKoUf+HYbxA2Nuq/YkHIeXYr9/TYDvZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RXJQKNGf;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBC4606A31D;
	Mon,  7 Dec 2026 07:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RXJQKNGf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796627123; x=1828163123;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aywwRkODY0EIV2xxnyz7NyxUQV8CeRDS2v5QQL6KcIQ=;
  b=RXJQKNGfb/Jixo7NWHTZqAulES8ZQ+l982oF74AFe5f13hCv29zt7mw6
   5wBudj6UyYro/exE1g+kivWTNzykrhrFRVfmTqH/eFdXlKUAu1KkBqBZn
   b7VBjheJs8/bdIvFxTuyWndqCQk23MT1KsfhBttTtjzmVGzrjwUs6aT9Q
   Fk0nJE6OySozMUvDA1KFRtHoNCLRR4+rBXl3gqHdkXpzbwcjAylIuPxlX
   9JVto0BLaT4fQIZyfjMXG7YwROltUPNte+I4D/Uh9ZhySrCDr2RtNj/Mc
   ybJhKC5741CXbZTOvCpl39dGZFMU8XpaJhPsJy3NoqURR6PsIFq7v1HbH
   w==;
X-CSE-ConnectionGUID: lehKmyUVSLmEemz4iMy4Mg==
X-CSE-MsgGUID: 7u53vjHMQqqGt2MHqbWKcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5429022"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5429022"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:05:23 -0800
X-CSE-ConnectionGUID: cxHm6dl4Q1O8t8OXvwQjEQ==
X-CSE-MsgGUID: m/yKSQzcSaSaCCMo+0ClcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14434907"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 06 Dec 2026 23:05:20 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id B1C3198; Mon, 07 Dec 2026 08:05:19 +0100 (CET)
Date: Mon, 7 Dec 2026 08:05:19 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Felipe Cruz <felipecruz@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andreas Noever <andreas.noever@gmail.com>, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: thunderbolt-net: no traffic with an M5 Mac, per-frame CRC32C is
 little-endian
Message-ID: <20261207070519.GL953667@black.igk.intel.com>
References: <20261204165248.479627-1-felipecruz@gmail.com>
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
In-Reply-To: <20261204165248.479627-1-felipecruz@gmail.com>

Hi,

On Fri, Dec 04, 2026 at 05:52:48PM +0100, Felipe Cruz wrote:
> Before I send patches I would like to check my understanding of a
> ThunderboltIP interoperability problem, and ask how you would like it
> handled.
> 
> Setup:
> 
>   Linux:  AMD Rembrandt USB4 host, NHI 1022:162e, kernel 7.2 (also
>           built against net-next)
>   Mac:    MacBook Pro M5 (Mac17,2), macOS 27.0.1, XDomain vendor 0x0a27
>           device 0x000a, link 2 x 20 Gb/s
> 
> Symptom: the XDomain handshake and ThunderboltIP login complete and
> thunderbolt0 comes up, but no data gets through in either direction.
> Every frame from the Mac completes with RING_DESC_CRC_ERROR, and the
> Mac silently drops every frame Linux sends.

Just tried on my side, Intel host <-> M1 mac and packets go through just
fine. I would expect the same with any Mx silicon, and AMD works fine
agains Intel as far as I can tell. And the driver specifically was
developped against the Apple OS stack at the time.

I would start by taking latest mainline kernel, dropping all additional
kernel command line parameters (typically these are the ones that bite, for
instance pcie_aspm=off is the one that seems to cause lots and lots of
issues so make sure you don't have that), no patches on top. If you have
possibility to connect to another Linux box that would be good, if not can
you connect the host to macOs and provide full dmesg?

Also please check that you don't have any "firewall" enabled on macOS side.
