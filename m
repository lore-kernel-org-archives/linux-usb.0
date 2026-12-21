Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862028;
	b=OVFIKV0PBchGwfX2W7P+h0JHJ+mPBAZhJFlf4NZyeXLfSJZ9Cvky8uMvh2XlBJk6mtUr
	 1r/CIw1udQusP23gE7D1SVQMjYvDqGNa3rJ9AtikDZEhXsTw49kBDFGPwhQJy33E0ywf4
	 rMuHh3N2HDVKkfLOPNpiHL+1L83p33mmVo1NHT70qJBMr2hMeHAZG016ouIdWYoWYfCO7
	 kub4mJlTNl1lTv/jaVIftFlLK6XefzLWHiEe37hZPH1FdXXNiaWWWvK6hQ9QholOxNtb4
	 mrlt3CDJUGEA9dNfpuov5D8TLtUhaQ1y4Arp4LE6eLGnJcqG2+evyvyhB+tT61N6uKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=i2KDO3MXqiabZoFzfzAgn3E+KxQbygbrUSVLbalasU4=;
	b=HtQpttMaLS39JudmEsc2mheOBTrm+JVv1UOXzeOykRzMGLSQmmXbhLq/wbPwpztPbeg6
	 VAW1kEVhMFvRRlRj44/R2W7xmhtdZdKUsZMMPVaSLKQUJaL195lkYIJ1ZSD8rPRojliZc
	 2mGnzU4Eufo9g53mTMZLzBnT108ENVgHX2wLIkE5sSXTap+gfV0xw2Dfiglvh/4a6A7Gr
	 Wdt/nIuP1YUNrzNKh3+2At/5UR3i8wQdJrR+Hkxvu3n2aYTWio/FgCbibDoo57+0+sL4O
	 pOTANcr5a2/cXi5bes17It9E4s8i50Ya2/S9Ug4hxRegk3WtgEBmgtPspMO/5bOfsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeolKGES;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525A3606A33B;
	Mon, 21 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525A3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeolKGES
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862028; x=1829398028;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i2KDO3MXqiabZoFzfzAgn3E+KxQbygbrUSVLbalasU4=;
  b=CeolKGESN4vhe/8lDolOsfJmHEZz8ELB/e/fipikIjJu8HsWsTM/iYC7
   tr0Tk2Jg8Zyikgj6pIuyHipYJys/z1IdKHkS6DjTHfCpHo5svtcGfTp8x
   2OVRr/G8Hoggu3M+ogr28suMYbjex/UGXCN0isd0XlceGPGOuIkC3VW9u
   3muhQ6inqfg/PlePl1o93uhdTDMLlQFxHvxkPonw7jyL9k1n/bsK/fVQu
   fwAeAKpTh14gGi58mL7DnaD3WRWYRukR3armM1VzyOSkRcy9mD6FhZVJm
   M9rXYRpI+iDCuLn5k9DwWpOc7OqzUiM6Lcl5aeglZ8qOeymuoNmFbXvzh
   A==;
X-CSE-ConnectionGUID: djAph9iFQJWghI3naleobw==
X-CSE-MsgGUID: JbUDEqZESOCxpSJhwqeoNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6883877"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6883877"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:07:07 -0800
X-CSE-ConnectionGUID: vT58NTsCQ9+3TfUOKPlkUA==
X-CSE-MsgGUID: BbZwhPrhQrCZm2QV0C3llQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19009714"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 06:07:06 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id B4CB399; Mon, 21 Dec 2026 15:07:04 +0100 (CET)
Date: Mon, 21 Dec 2026 15:07:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: matti.paksula@gmail.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: Limit ucsi_run_command() return
 value to buffer size
Message-ID: <aykyiKewe5EaTpsn@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com>
 <ax_IN3a8rwffYnWP@black.igk.intel.com>
 <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com>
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
In-Reply-To: <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com>

On Thu, Dec 17, 2026 at 09:36:27AM -0800, matti.paksula@gmail.com wrote:
> From: Matti Paksula <matti.paksula@gmail.com>
> 
> On a ThinkPad X1 Carbon Gen 14, the PPM reports 24 bytes in response to
> UCSI_GET_PDOS even though ucsi_get_pdos() asks for four PDOs into a
> 16-byte buffer. Because ->read_message_in() only reads size bytes,
> ucsi_run_command() ends up returning a length larger than the data
> actually read into the caller's buffer.
> 
> ucsi_get_pdos() then counts six PDOs from the first request. If the
> second request returns two more, con->num_pdos becomes 8 on the 7-entry
> con->src_pdos array and the power supply driver reads past the end:
> 
>   UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:122:23
>   index 7 is out of range for type 'u32 [7]'
> 
> ucsi_register_altmodes() trusts the return value the same way over its
> 2-entry alt array.
> 
> Limit the length returned by ucsi_run_command() to size when a buffer
> was passed, and log a debug message when the CCI length is larger. Use
> dev_dbg() rather than a warning because a longer reply is not always a
> firmware bug: UCSI_GET_ERROR_STATUS returns 16 bytes while
> ucsi_read_error() intentionally reads only the first 2.
> 
> Fixes: 1f4642b72be7 ("usb: typec: ucsi: Retrieve all the PDOs instead
> of just the first 4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
> ---
> Changes in v2:
> Use dev_dbg() in ucsi_run_command() when a reply is larger than the
> buffer (since UCSI_GET_ERROR_STATUS legitimately returns 16 bytes into a
> 2-byte buffer), drop the unrelated psy.c check, name ucsi_run_command()
> in the subject, and rewrite the commit message more plainly without the
> incorrect EPR > 7 claim.
> 
>  drivers/usb/typec/ucsi/ucsi.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)

This does not apply on top of Greg's usb-next. Please rebase and
resend.

Thanks,

-- 
heikki
