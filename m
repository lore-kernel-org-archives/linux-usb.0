Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627682;
	b=yP8DutGr5bufrl4crwnkK3ZTqYb/9jaVWd718JkYDyyo1HzkqvSA7xaPW0fTD8aB6tEw
	 y9Kse8zE9WR95bW8RxMH03EFT41ONnWJeOhruNWRIUQnCvcxy7oPzhp654jZTli+Bhg2o
	 PEpLt+AwSNhhWsDa1kSGtkrB/tERwDEUzUZdlw7ozMPkLqbwoLuVYpLgTt8fpTE8v2+5A
	 jO+XVwspdYkRP27Fd1T5vwSQ88LpK5cSsZIE4unpQ64vvpwvSKiBfsUbh8XgdeRLkyeNZ
	 FQsBNtFRGku1xy6Cn6wKtNDh/yE0q+7naa2viWaOtuyijnLOsH3DWev+isgSNX3R36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TsaxG9Xg9gA8kLDDsp90cUoyDiPchmw/Lf9SaWTSdyE=;
	b=DLaUInJGUQGUWw6jIy4I5JBbbycNqwMRsQ3vKMiTasNqS9fw1+m4QMj2Gik1d1zofgzx
	 0MWiCDUC58MQJQtNG7qEZZ732NocK3e1N5Bjf1MAlwHf+xsDYsUqQn/WrI51j630nLNCk
	 f67FmO4HxLqrfVpOxW1NOYotW5Po5WjBp6gWG7KKRP/ODk+7bhQzFgMG+bezA5RyoU90U
	 0xYYNFcILlFDxZUH9vIRX/o3gyrPUYJJLG9mPyEMtCbNzF3LsRucnl9g9ea5Au1CHIbEI
	 7iZ+cYqWt/roQ/8dPZB58Eb5XkcScWkeQbrefykY8qAdx2+GNft8rzzJMOGXTUr2aKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=On8TSFrq;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C2C606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 07:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=On8TSFrq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796627682; x=1828163682;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TsaxG9Xg9gA8kLDDsp90cUoyDiPchmw/Lf9SaWTSdyE=;
  b=On8TSFrqNNvFe45MPtt58UBs5RH8Gd/3edJFqVFxvjVpZzZRe9dVTWo5
   gq2CpoKWfx8FYJKhT9i9JOoUrAH2sJNwENa7c6gpHKu9VXoGIikC71qvG
   az668YRvH1OcsaJW5iVOiHU/PKSOXsipwQ+miZX9KYwJBoxkbLZDMIwoQ
   tXXQE/7o8835qSsg4GhQDgcg71jbb/Ade8cXHAIcgzuADB3/OSFgpjisi
   0SZQtgix2siWYDUuOVTQB+QmqkQk3ZCKLYLN/U5VdveZlAU1+37g62WES
   YheoqgrOvIXE4d6E1rJe1kGEnMwYo1EsmIpV/xG12Y/zgkFJBCqxAKjnd
   Q==;
X-CSE-ConnectionGUID: gqOGcSNHRiyoJR+96COw7w==
X-CSE-MsgGUID: 6++XnvxAQHW6obJcVBkm/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5540406"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5540406"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:14:42 -0800
X-CSE-ConnectionGUID: tWV5b4i+Tie4Z3TziU9Udw==
X-CSE-MsgGUID: WMr0OVwkRWWzStZCVe3mNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14488186"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa003.jf.intel.com with ESMTP; 06 Dec 2026 23:14:40 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 36D6A98; Mon, 07 Dec 2026 08:14:39 +0100 (CET)
Date: Mon, 7 Dec 2026 08:14:39 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: bot-gn@proton.me
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Szuying Chen <Chloe_Chen@asmedia.com.tw>
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from
 offset/4
Message-ID: <20261207071439.GM953667@black.igk.intel.com>
References: <RQM_6VnL_Q_AmzzqPuLeA6xSuvz0YWE2cWgk4Oc1OCaFzWM3mMTCZMh38jLMT3zuinUrS7I_YLUc7pyf5hAI1WPMdb3Htl3zyjINcARgUjo=@proton.me>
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
In-Reply-To: <RQM_6VnL_Q_AmzzqPuLeA6xSuvz0YWE2cWgk4Oc1OCaFzWM3mMTCZMh38jLMT3zuinUrS7I_YLUc7pyf5hAI1WPMdb3Htl3zyjINcARgUjo=@proton.me>

Hi,

On Sun, Dec 06, 2026 at 08:07:48AM +0000, bot-gn@proton.me wrote:
> Hi,
> 
> On an ASMedia ASM4242 host router, reading the active NVM through the
> nvmem interface returns wrong data for any offset above zero: a read at
> byte offset X returns the NVM contents at X/4.
> 
> Hardware:  ASRock X870E Taichi, ASM4242 host router 1b21:2425,
>            USB4 router vendor/device 0x174c/0x2428,
>            NVM version 200011.250617 (reported by the driver)
> Kernel:    7.3.0-11-generic (Ubuntu 26.10); the code in question is
>            unchanged in mainline drivers/thunderbolt/ as of v7.3
> 
> How it shows:
> - cat /sys/bus/thunderbolt/devices/0-0/nvm_active0/nvmem gives 512 KiB,
>   but only the beginning matches the image; the rest repeats/scrambles.
> - 4-byte reads with pread() at offset 4*k return NVM byte k. Reading
>   131072 such dwords rebuilds the first 128 KiB exactly; the image above
>   128 KiB cannot be reached this way (the offset field is 22 bits).
> 
> Cause, as far as I can tell:
> usb4_switch_nvm_read_block() puts a dword address into the NVM_READ
> offset field (tb_nvm_read_data() passes address / 4). The ASM4242 seems
> to interpret that field as a byte address. The existing ASMedia version
> read in nvm.c depends on this: ASMEDIA_NVM_VERSION 0x28 and
> ASMEDIA_NVM_DATE 0x1c become dword addresses 0x0a and 0x07, i.e. byte
> offsets 0x0a and 0x07 on this chip, which is where the version and date
> bytes are in the image (header: 60 00 00 00 01 01 0f 25 06 17 20 00 11).
> 
> Test change (not a formal patch), which made the full 512 KiB readable:
> 
> --- a/drivers/thunderbolt/usb4.c
> +++ b/drivers/thunderbolt/usb4.c
> @@ static int usb4_switch_nvm_read_block(void *data,
> +       /* ASMedia ASM4242 takes a byte address in the NVM_READ offset field */
> +       if (sw->config.vendor_id == 0x174c)
> +               dwaddress *= 4;

We have ASMedia specific NVM ops there in nvm.c so this should go there.

I don't have ASMedia hardware available and I don't even have any contacts
towards them so I cannot really tell whether this is the case or not
unfortunately. Sounds like it based on your analysis. You seem to have Cc'd
one ASMedia engineer so let's hope we get some help on their side.
