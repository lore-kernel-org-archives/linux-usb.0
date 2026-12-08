Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714222;
	b=Kh71Ehq3doIohMXFmxJn3WJbLUMiI29NI+c9vdlSNwBus5vhtgn2n52BOQV4BbUqR/8E
	 o6pNX452g9ng6fVnb7zZ3TCkcKMBXGRzunFGQTmSjlklRGZ515kLyYNexM7+mwtw+Tl6X
	 ydSLpuVPmDTar9UDHL3Y7QaRuJSUJbia0hxO1iJnp21YtLBdXFqg//H1ag5wiPK9OyOQ8
	 xhNVfTFXAuaROBgDMyMfFQMzao5KDoHnj8Ka4E3nosjhs+K8FtbsBxFppADhMqWISc12Z
	 BobDEoS6iyFyxQ7RcLYDxPoVil5+iPgDFzd2mleHTp+rtoE7ZUbcIchYH8zHEwtzaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714222;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xCVAYs7vCeimaSnOFU1NmCvIfTvnOwG50m4sP9poZXU=;
	b=VqHJf841qPLpShkoTvSwhvjbzY3rMtboziXCYULOVltc7BfIUsDQL1Mn/goNWpyr4FrE
	 cYZn2cnETmX6QbxLPmKD0OjsV+8H6SYmX9yulI2gRSbiO1k1KJYMvQElC/ssJ05x8pafp
	 GHPWNyso+twpXl2ICi0EwHfXvQXs/Lqtm1vHfzVGOngnXbkLiBSlWoARNhJAAhmn1ZiiW
	 /uwzLycT+IbhOVsqTHS4EiSchTrBaF0v2EJ1rNbe+BBOs4SYROT7j69/dEKfHx5pn7NVM
	 7Lu75Osz1J2c4F9nhlMNiedHXJi2odhAfaVCtSNK961bB0cUKmyxgV0/4vb7y0ELwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSPbIZ8e;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C6A606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mSPbIZ8e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796714222; x=1828250222;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xCVAYs7vCeimaSnOFU1NmCvIfTvnOwG50m4sP9poZXU=;
  b=mSPbIZ8e7pQ5f0YbJAaDxQZ89vmJFx5EM99FqKrQg1XzM8RJ9+NIhOpX
   SFJiJGSvDJ2lH4vH37g7S5t0H+3jN6ukhG+I2fsmwdB1d5ZpxEDrV+wMj
   MBqsetHhvmrWot5oGnj/RTiZewJF3Nc3OKGhG1POVppqzSc18sxX9hzr2
   6vCpxvaB8cLOy0QRxikdQHHTatvSkNMm3KUihiOW7g+jQ2IHz2vpAG1Nx
   SAqwrf1ROm3Uj4/opg76Cdq4T/JjyJzg9sZdZNQfnaeP2m4Xc7n7bY5kY
   +yWL0weHLm5E5KM8Mpb9ITsDMATE7x9+KKFHwtWVvRJ5BtYxfvQnnQS4r
   g==;
X-CSE-ConnectionGUID: ZXxmiRXMRqSVm8vQM4hLzw==
X-CSE-MsgGUID: +S4z62rHToGRqOouMOjKkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5559386"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5559386"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:17:01 -0800
X-CSE-ConnectionGUID: ZO/tf9RkSn6myfvWrQuSAA==
X-CSE-MsgGUID: /FyZ28XlRm6JTckTNHllcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15503047"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 07 Dec 2026 23:17:00 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id F3C1899; Tue, 08 Dec 2026 08:16:58 +0100 (CET)
Date: Tue, 8 Dec 2026 08:16:58 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: linux-usb@vger.kernel.org, Yehezkel Bernat <YehezkelShB@gmail.com>,
	Lukas Wunner <lukas@wunner.de>,
	Andreas Noever <andreas.noever@gmail.com>
Subject: Re: [PATCH] thunderbolt: Do not clear HPD when tearing down
 DisplayPort tunnel
Message-ID: <20261208071658.GB3985361@black.igk.intel.com>
References: <20261203115951.1398828-1-westeri@kernel.org>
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
In-Reply-To: <20261203115951.1398828-1-westeri@kernel.org>

On Thu, Dec 03, 2026 at 12:59:51PM +0100, Mika Westerberg wrote:
> From: "Mika Westerberg (Intel)" <westeri@kernel.org>
> 
> The driver sets HPDC on the DP IN adapter before tearing down the
> DisplayPort tunnel. According to the USB4 spec the router behavior is
> undefined in that case, and it is not needed because the DP IN adapter
> drives it itself.
> 
> Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>

Applied to thunderbolt.git/next.
