Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924517;
	b=u7zEyPN5jxHLR3AfiuAdiDGVWP5JmQN+cfx+8jyjzSNSQyEW8RIvY1LCfTSGhCWNUzep
	 nxSHzGkGdJWhwHHuZIFFbgZ3mzkqel2NHv00D39VWKzaP9673m9fO7GKd++CTqMAlKnod
	 lwJ6VUbR+7MswtLY6gvUrG6ehgEu1G3/b1TsLhwf+EPRmzeN55dsNwDjVtCOwMnvw2Fui
	 tvt5cJP5jEj/mBgYYvpakvTlipS0JEvXTP3Acc39s+EBING3Ltv6F3PwKN5p/yh2IIMvY
	 vK8bBrIu9E3pXSw0yFXqgovzCYUr7uIFaAE7+y0TfITxT4kVYs5uRyvbrctmte2/aCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=AnXiEIF56GeS+8e72zFjMZHsG+ob78p+WQDd59OYl1A=;
	b=VP76Zmr55uLPM+KSvKklHvJP5e4Z9u3OHvGS9xBQHlPZbXmDoZFAHrwF+Kqf+YESunFP
	 f+zKZcepdWHIVlx8rgDXMZWxTYSWL5Re+fVaqfFJfzwRtpHjQrUMYcZe9KqDsjntXR4Hj
	 hgJKQW+IqyItkkvO2XjxSvAohgGYFcURMi+C5Y4aebUDk0JBqx7LZugqaBCXCQsfBsmEN
	 Meb1OyVTV2pJB02APwSrSj1VCKCs7IsSQNOajJveBRfFV664zlfQ4X+eRU57R6Sv18mBi
	 XJtupiMWNXDoPwwTCchwpfgefLs1/Mb3B0hMenOYcI7YaGETahUSQzHbUUna3HPe0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Zs/sMrJO";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12476606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12476606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zs/sMrJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797924517; x=1829460517;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AnXiEIF56GeS+8e72zFjMZHsG+ob78p+WQDd59OYl1A=;
  b=Zs/sMrJOqi3VpCtrQ9YF84k83VUpXqHP5zqOpuK76xA4Pg9jJ/y7hAKE
   BAioiwSA+cKiaCJJKJgd4j6Le6RuFwzBsA/cmIP4bFfxh+rgsovXqDzsq
   s2H/ggep7aFr8CRH33GteI13WHMJyrjPyLhcaKF4zHbGLFCOvBHk4m9Do
   I478JYDHd6uI0KZG714/czA46XeNiodKGWSG93vIy9Rx68BPts7eU8aHx
   NcYtBa1mLnk+nUKfY1F2xzJx/eHxUbB2BIJYzgmAa7WvuceYT1ibSCSV3
   p7ntCDTGZCvA3qXLmgYYDiRC97+N7vI8YFvO9WqWfxWCeAsKE2TYR4214
   g==;
X-CSE-ConnectionGUID: VNJKy6ETQJuuEiRl5HAjQA==
X-CSE-MsgGUID: pyuxEt8zRzuh8NJzwL/myQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6963871"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6963871"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 23:28:37 -0800
X-CSE-ConnectionGUID: LzdR/Z/kSqamcfEiRFffCQ==
X-CSE-MsgGUID: BSAdbAikS7acjFWUsltmAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="15805933"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa003.fm.intel.com with ESMTP; 21 Dec 2026 23:28:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 6579399; Tue, 22 Dec 2026 08:28:34 +0100 (CET)
Date: Tue, 22 Dec 2026 08:28:34 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261222072834.GI167635@black.igk.intel.com>
References: <20261218132643.GB167635@black.igk.intel.com>
 <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com>
 <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com>
 <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com>
 <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com>
 <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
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
In-Reply-To: <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>

Hi,

On Tue, Dec 22, 2026 at 04:24:19PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > So at this point I don't see any reasonable software way of handling this.
> > My suspect still is the PD and for that I can't help. I suggest working
> > with the vendor to get that one sorted out.
> 
> Understood. We have already asked the vendor about the PD firmware and will
> now pass on your conclusion. If they give us a new BIOS or PD firmware, we
> will test it the same way and report the result here.
> 
> One thing I should have mentioned earlier: the vendor told us that they do
> not see the problem when both machines run Windows 11. We have not verified
> this ourselves, and we do not know whether the early unplug is absent there
> or happens and recovers. We will ask them.

It is possible that the same unplug happens but it goes unnoticed because
at the moment Windows does not access the sideband.

> If the hardware folks need anything measured on these boxes for the stuck
> sideband, we are happy to run it.

Sure. Since I was able to repro this myself and provided them the steps
they should be able to repro on their side as well.
