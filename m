Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338300;
	b=Pcvn9OqiHVFw4qsPCNyd45x7EKJQGbd+f4R1s/PLjCTjZwfguamwCCSqqQERtLjhESp4
	 pKTk1W9uV7MilqZ1mQscrZkdNQpFVCE1xy5V3y1XjvFOFywuonM6fAqSpDA+5uKIRCiJ9
	 2hr+Aqv3caGKdkI/FAGUIFc0pK/J/c/ScyJ8suUI35VkyfMar+pv8+XEBcEeBXUflDlKB
	 9WbXuersrgTXkwwRYUXw8n36oNlgbZiQfZwrqj3g6HanG5+Xzb4Yp0VbwCjT45hTLYryA
	 CYR1y7gFOoYokEeI9oKXfAXhxufj9YmYFW+BqF213yMmDQ+KhlvjCZR4XWllo1Uz4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6fc7e+QFvj9xtP1CmK6T44XSVRj/c+FQ0qVVLvA8t2w=;
	b=AieFVIXyY72VVMCQC4ie4nmRxtLuMuEJ3vKluzRsPmbPQhhtrFTFR+hj8g4Vqr5+ZpPa
	 tN5Kk/gWEPKA4/JaQQ9QNe2z3gt6OpYjkd6VwpnEaVyuaOR+1q7dB8RYWMMdFFlTFevP6
	 STI8Ef0zTSj6eyPWfk1iQgvq27oMSpE89Ozi7tpsrR1eFaQwnpL4Shy1d+qlUVqZ/8dcz
	 0tTHni7OukD0DTtVsyHka71xadV6RZ5QtCxqiVGBmi6dOV8a+JckurtN6rj5qEY9Uq5FU
	 JZ456hcx9DhhEQOu8xtJcVGyZ9jMnpLJQqa/9BmyzT1F0xSPF/083U3DH30QbE1TKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YNb1USR8;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A4F606A337;
	Tue, 15 Dec 2026 12:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A4F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YNb1USR8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338301; x=1828874301;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=6fc7e+QFvj9xtP1CmK6T44XSVRj/c+FQ0qVVLvA8t2w=;
  b=YNb1USR85GxbD/RTEAsjL2WkUCB3ZTE9w+eA2tyqphuzlXTydW4GkyGO
   Addnso/fyvZKusKFixled3ttUmPm678t72WRTJL+yjPpMBPYULVDXGT68
   pl+jqO6j6k7yrvpzjzniTh4UN2TpMr49q3GBePhv3k+A3LRB0+jPJ26ar
   OyJWTYFHoAvao1PD2ug58UQfPQl/zOJS8PvAxBLv04FYWoNkG+LmXlPaz
   EEXiE+wiN6HNwLDCZHPkCDSYE9MLbOEec2ygtBdcuSFt30WCNdpLQtC/b
   K9AMo1GBHNpfb+Z8VWYREaWJQmWRwU717DEaFSYtBlpJrL8XTJnCELk5r
   g==;
X-CSE-ConnectionGUID: Qjn4f4dLTuuomV/+dpdfNA==
X-CSE-MsgGUID: Oq3fqO/+TFChmnpDA/Eibg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6246535"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6246535"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:38:20 -0800
X-CSE-ConnectionGUID: T3mUt55cQb6E/5aI5e+DjA==
X-CSE-MsgGUID: 7vaRacJiT3i49pDAtIVi0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18994268"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 04:38:19 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id BE4C29B; Tue, 15 Dec 2026 13:38:17 +0100 (CET)
Date: Tue, 15 Dec 2026 13:38:17 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Domen =?utf-8?B?S2/FvmFy?= <domen@dev.si>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	mpearson-lenovo@squebb.ca
Subject: Re: [BUG] usb: typec: ucsi: Lenovo Yoga Slim 7 14APU8 rejects
 SET_PDR with bit 25 set
Message-ID: <ayE0uVzYxSI1eJpG@black.igk.intel.com>
References: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
 <CAMvcdZRNqT8LfxVFAybqy9P0X=j5XmscD2rA+OQcDWvSpf0EQA@mail.gmail.com>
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
In-Reply-To: <CAMvcdZRNqT8LfxVFAybqy9P0X=j5XmscD2rA+OQcDWvSpf0EQA@mail.gmail.com>

Hi,

Please avoid top-posting on the mailing list.

On Sat, Dec 12, 2026 at 05:55:30AM -0800, Domen Kožar wrote:
> Hi,
> 
> One additional finding. I repeated SET_PDR 0x0301000b while the laptop
> was already a PD sink, receiving external power, with the battery full
> and display active.
> 
> The command still returned EINVAL with the same UCSI error 4.
> 
> UCSI 1.2 section 4.5.10 specifies that the command should succeed when
> the requested power direction is already in effect.
> 
> This makes the rejection reproducible without waiting for an
> intermittent charging failure or requiring an actual power-role
> reversal.

It would be good to report this to Lenovo. The PPM (i.e. the firmware)
can fail the command when the bit 25 is set, but the error code 4 is
wrong. It means "Invalid command specific parameter", which is not the
case here. The bit 25, or more accurately, bit 2 of the Power
Direction Role field, has always been there.

You proposed that we add a fallback mechanism. I'm assuming that you
mean that if the command fails with the bit 25 set, the function
attempts the command without bit 25, right?

That sounds good to me. Will you prepare the patch?

Thanks,

-- 
heikki
