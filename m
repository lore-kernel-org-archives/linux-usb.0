Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260175;
	b=e/xQTWCDlXbvTXVku8pnrOu7kHJfk6VIJntHE/2BKn/bLURMeITUW7+LJc9QclbImzZz
	 G7aywHgAc9h4MU3pQFyprJ3Tdx7lqQ0Yla/SXir95JN81330r1l8YPk/v6F9FN6GF8Z8G
	 vpRFFp+1lsTM1u6R9s2RTQ6u4Q0dzaUbTYNNPI0zvNfJZU5BLmgKVgoXCNufkQT8BMrTW
	 l0Blfuj2hP/NZYYCCm8YUZ0jlM+r8l/CRIUZ/xmCmcO8Xi6Ki57JAD/BvxmXhuRkVVq4h
	 Rf6GCdB/mSrgoA3qQJDkKd6PcaACSudzS5wPE+IZoIMJ2lAHGIVQvu+SWZZ4jVxKu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260175;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PSDAmIffOR6T3e/47Ahzu/WBkldScg7kVFYSWrY2dvs=;
	b=WdwMRdj9v4fehWC0PI2ElyxSRb20hrBQKoZOVbgJU+3tFEU2tJGYN2LpB4n+wuAquw1H
	 fLM6Nd5trsE14ZX8ch88nij7I8w7IMrnu2peVA+RD6kCykpo0bd2S/O/7Kzht1uEbYF50
	 3VECGw+oLJoDD68b1iyu8J6JV6lj7AovKqzjdMo2qFAbXlniMp0Ni7q+tginabG065G+X
	 yh+iXNrizgNggijuTd5bPHpR6wfn/51oKS42/bziTfwKLpmLBQIm76SA+Hirflz4WFe0c
	 Xh5S8X2KEtCgKAduy3VOUAWdrt5TWvOvc1bW4fnct92wBuGZYmdMgpcCICaLwXlKYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTHjNCpS;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73804606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73804606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTHjNCpS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260175; x=1828796175;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PSDAmIffOR6T3e/47Ahzu/WBkldScg7kVFYSWrY2dvs=;
  b=bTHjNCpShzUhLyEeo5WeZhpdHYr36Qssd1bp7DxW8u8xmuKrjsGsifiD
   WaCoqYuF6euWzc8kvHkEb2vRnrqAaqnTu+5YjViC5vBGnZ8uFaoWN6Gvq
   +FTlpKEW9V2J1hfggoKOiX69rO2M1twyUWbag6UnmOqMyyp0AK0zjKzh6
   XHSgKMnRdWP97aBFYCi7NbCvwzfhL3F8dzt5d0slfChRu5KC2VLp9yjsJ
   ZurlmlHlVbU0oibcpU1XOuwOSJs/5PK1UQwUNhsxv0Y1ca/szbZHoaWA/
   Z/BC+eKBPBzkklvPxnnyHNkXPOT/ZhJw+U+cEZJXyP9zMTRQSwkGZbGHX
   Q==;
X-CSE-ConnectionGUID: 0idJxqIYTP6+C9wY2ysXUQ==
X-CSE-MsgGUID: aIAAEhufR/ORxlJL9HPfbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6183614"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6183614"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:56:14 -0800
X-CSE-ConnectionGUID: EAMi4olpSn2iK5PfcD436g==
X-CSE-MsgGUID: 2YjcUKsbQj24Gnrj7+8pYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8181343"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 06:56:12 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 4F8F19B; Mon, 14 Dec 2026 15:56:11 +0100 (CET)
Date: Mon, 14 Dec 2026 15:56:11 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-usb@vger.kernel.org, Josh Pozzolo <sweatshopking@gmail.com>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH] usb: typec: mux: ps883x: add VDDIO stabilizing delay on
 power-up
Message-ID: <ayADi_HmSP5BKuAR@black.igk.intel.com>
References: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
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
In-Reply-To: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>

On Sat, Dec 12, 2026 at 09:28:10PM +0100, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> off when not in use"), ps883x_configure() powers the retimer back up
> when a Type-C event arrives while it is in reset. Unlike probe, that
> path releases reset immediately after enabling the VDD IO supply,
> without the stabilizing pre-delay that probe waits before deasserting
> reset.
> 
> Factor the reset-release sequence out into ps883x_release_reset() and
> use it in both ps883x_retimer_probe() and ps883x_configure(), using
> msleep(20) rather than usleep_range(4000, 14000) since a tight wakeup
> is not needed here. The delay is only taken when bringing the retimer
> out of reset after inactivity.
> 
> Thanks to Josh Pozzolo (sweatshopking) for investigating the PS8830
> power-up timing on the Surface Pro 11 and suggesting adding the VDD IO
> stabilizing delay on the runtime power-up path.
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Suggested-by: Josh Pozzolo <sweatshopking@gmail.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

-- 
heikki
