Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418430;
	b=N1aVGQqyjn83UTq175X8BPmDJXFxipm+lpxvBw3UdzGnddbYglW8ZMdlreDGwK6RxSDc
	 DE7EYE6jgVk2xV5E4k67GBHXVq1Mibxp9h03IOuP9kUbyRJ39jK2e3lP0N9Tbd3ArxgTu
	 Bqg5sK3nPxQ81DL1Hvg6tmGvLkg3iDSWppdhZnNu0K5j0gCLOtj+cPSa9THzoAVgrFARg
	 UMa2BnjiuhoQqrPa/5rXao8mRd6KQS30tcQ1BG9L3q38uy9d/hO2RRJzt3+JpnZxpcOmY
	 GxYVnuMA3B/fpjvGExUV/DqX+RWcUY+imc9EwdlDv6Zk2pHiQDSqm5hWtz0OG7lj8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418430;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4hGzzFAbEfvIATL1FcusMR1H6hBCQnv3kGKaTHaKk4A=;
	b=eUcmI8ROj0xL62BaoS5qaQZnV+vNm5IrTmJtK8m4UkE4SAFGHS2MwODqZwH9QXlli+T3
	 mS5mg9ufyX9LC1HJXdSU51Sf09wxfmD3i9pQSa6wpNZ2A97dHBzr3r1F2JIqlPqnzJTq+
	 RR94UkIdJbllRgbxxFUj/5ZU92ci7ECyE/8eF/2nb7scFMAkUXsRzYTAexLZwgEGNKfWJ
	 DFGfiewmmHp1n9EKd3YpgktT8ny/tn38KT0+hfHPjIwnI8io7plbVTY4yQHUVYKxz2S4Q
	 8YJXmiHWnWwFjEqMwgJD5Og8IDGml5sIT5/u6QIsOUJVocJwDhYA5Q4R4NC9GeRXuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g87rGv4P;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FCF606A33C
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FCF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g87rGv4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797418430; x=1828954430;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4hGzzFAbEfvIATL1FcusMR1H6hBCQnv3kGKaTHaKk4A=;
  b=g87rGv4P4Uwj77g3Fy1kSrSKw4Ni/+Bz4szt4NEemw8VBtdS2+4yvYwQ
   /M/WlTJdwr4ij5+9BjZrImqZowQt4IgyqXJor1Fh4uBjCdTRGt73I/++J
   2w1x33AVQ0SNhuA271FFjut/Gcwbfii198a+qt8zNlPfNTm0zHI30fdo+
   9iWE6HXGC9uyG7Okm5YI+Kv+y3ZIjFM2eTOvfbMPUbYwxhKE2V0jgqIiM
   VHGe7pyaORDP4D77RI3mZzo9PVDOI6zFS0IcGqX6cHVYR/vh+xIRB0Nxq
   3Jd0Ze/EwV3sbpBUlzOcJ2+ZTC6ZeEAEVxjtGkHhsGCg8MFhh4TZZfvra
   w==;
X-CSE-ConnectionGUID: QWReDGvbQFWltfuAPJbsXw==
X-CSE-MsgGUID: D9rAXawBThC5gt6LoTVWEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6417326"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6417326"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:53:49 -0800
X-CSE-ConnectionGUID: lAIH5pWMQBWbLrV7OouhQA==
X-CSE-MsgGUID: YRQhR4TWQy6F4N4dLExQZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17106159"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 16 Dec 2026 02:53:48 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 3B76B9B; Wed, 16 Dec 2026 11:53:46 +0100 (CET)
Date: Wed, 16 Dec 2026 11:53:46 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"open list:THUNDERBOLT DRIVER" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] thunderbolt: ctl: drop RX frames larger than the frame
 buffer
Message-ID: <20261216105346.GK210128@black.igk.intel.com>
References: <20261216093125.163401-2-fourier.thomas@gmail.com>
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
In-Reply-To: <20261216093125.163401-2-fourier.thomas@gmail.com>

Hi,

On Wed, Dec 16, 2026 at 10:31:22AM +0100, Thomas Fourier wrote:
> tb_ctl_rx_callback() trusts frame->size, and uses that reported length.
> A buggy or malicious NHI can report a size greater than TB_FRAME_SIZE
> making tb_crc() and the checksum check read past the buffer, and
> be32_to_cpu_array() byte-swap (write) past the end of the dma_pool
> buffer.

We trust the hardware soldered on the motherboard. Otherwise a malicious
NHI can do far worse things than just send invalid frame size ;-)
