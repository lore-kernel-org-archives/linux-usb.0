Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108309;
	b=vGIz3KS7T6FzCPNkGYAKkmbGMX3PHBMbdbVioIyTOMgUdglFwP7aTYX+0DRMlP+f5f1A
	 bEVdrKnt6iNE5OtHHHWF+yuw3jxQyCCCMvB3YgOCCyljr1hUUEtiXmhpv5tLbL5owv+xr
	 WGI5zme/xCstKGQlyZMcaXRGmTxmeBIiiK9+Hc0+jFSvqNxbCaW8TdxeGCv6XnQ1e4Hp9
	 BgUZDTPFogvNemGWOh/BhzUBgf9zM2khatZzqtFH+kwsUUb3SjKH1eb+/7XuSHcAoHxuu
	 YHbWu2Rsrjt8jry3wGXSgqORdKybi/oRnbVw61n7Qou5TTwwEQyo3XxwFvLxgN0U8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hLlY8caYXfOFD60tgcYFQK3AanZMKsvNdNFomO0xj4k=;
	b=qvtlsPihymLblBCDg3LbBVKnC4xJIOsaWI5ESeqZ5x2arUyaORdzbjODmXyQn1Tg62O1
	 UsmMwDRQJ0oSK1UcKh3JZVfLiW5LaodYZRSR0LxMWi/7kOUcmIq7nwDSvvbJumF/5jIf2
	 8LOf/8yyJAKOIlTHYuMB5g9YVBha6vQVuyQR56C13nujIIkpxLEjZHdTzq9L7bv5gNnnG
	 XK29PeyNohVBVBq2hZ5tqfJh3zxX7tCEof2dElUqK4rW/AZ71/K6TixuX2rE7vGpEMj/C
	 Lxu3seqwN8S8sfLEXUa1byrD3ipGqVxIoSkwxivMQ+ob6J/AG0K0wtY5uthD5fRxacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDbdCqBJ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7027B606A331
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7027B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDbdCqBJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796108310; x=1827644310;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=hLlY8caYXfOFD60tgcYFQK3AanZMKsvNdNFomO0xj4k=;
  b=TDbdCqBJkZUx+d00T9vW8DIvfNonsEQ/JsVVmCB2NTi5THoMwKJfpHuA
   x9ftq0WzgqYHA2wVFdppy7EKEvctrKGi1kGTUBRYVI35AzG0cUJDF3AB/
   3SIRdlVvvqQAPorTSNAe28C1X1VzwYVD8m4en2GOArqJYtht3cQIowJva
   LNj0Kob44WAr+w3RUx4GQj1IKYBLwq37JFZtgFFHxRF7fVIaLulcK4oEu
   CUAfDVaey79KZbMfdSsskcq/qQ5pALgDvWVjaG9DIVIJPiGiOrU3GRIgb
   /W8Eb1xWBtqGvV3o5ATeN1DUq44s7YeqHJOKG8bowDOlvQYjoWdsmGaoG
   g==;
X-CSE-ConnectionGUID: 3Q+30BQcSzehR6nGN4LsmQ==
X-CSE-MsgGUID: QGYHmJKXQGWM7LlQlk7GNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4976561"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4976561"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:58:29 -0800
X-CSE-ConnectionGUID: 2jZ8oCGcSiabUfQIyDg7tA==
X-CSE-MsgGUID: cupojM7wRRy85nrI31jNMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13379160"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa002.fm.intel.com with ESMTP; 30 Nov 2026 22:58:28 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5A63698; Tue, 01 Dec 2026 07:58:26 +0100 (CET)
Date: Tue, 1 Dec 2026 07:58:26 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Piotr Szmitkowski <pszmitkowski@gmail.com>
Cc: linux-usb@vger.kernel.org, Andreas Noever <andreas.noever@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>
Subject: Re: thunderbolt: eGPU enclosure (HP Omen Accelerator GA1-10)
 disconnects ~1s after authorization on Alder Lake-P TB4 (Newline OPS), works
 on Windows
Message-ID: <20261201065826.GP953667@black.igk.intel.com>
References: <23EBA1B2-A14E-4EE8-8CB1-FDEA2147AC86@gmail.com>
 <20261130054343.GE953667@black.igk.intel.com>
 <F273B90D-D44E-4390-B135-6FE37A927918@gmail.com>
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
In-Reply-To: <F273B90D-D44E-4390-B135-6FE37A927918@gmail.com>

Hi,

On Mon, Nov 30, 2026 at 10:16:35PM +0100, Piotr Szmitkowski wrote:
> By all means,
> 
> https://tb-collector.1500100.xyz/r/20261130-183248-b857bcf4/archive.tar.gz
> 
> I’ve conducted several runs, using live cd of Fedora and Cachy, you can find them all here:
> https://tb-collector.1500100.xyz
> 
> Let me know if I can improve report to help.

Yes, can you add "thunderbolt.dyndbg=+p" in the kernel command line. And
actually do just this:

0. Make sure bolt does not authorize PCIe tunnel
1. Boot the system up, nothing connected.
2. Enable tbtrace (from tbtools here [1])

  # tbtrace enable

3. Connect the device, it should not have PCIe tunnel authorized
4. Wait for the issue to repro.
5. Stop trace

  # tbtrace disable

6. Take full dmesg and send to me and also the trace output:

  # tbtrace dump -vv > trace.out

[1] https://github.com/intel/tbtools
