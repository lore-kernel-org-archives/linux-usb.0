Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051148;
	b=g6G22umdA8JHnbkYV/kaWgU61or0mV6ZlKWo/zlE72Jsm9soQGT2Cit55FbW5JTEGVhA
	 D9L/ozgQ94oN3br4lz2VFkqfPbPkqZAS68nh9FsJNVemhVndv9NBYNvLnl+48n4WSXiBK
	 xNVEyuZDJ0/VQ4PUlePrUcaztCbiWjKGR+k1cwXPGGnvmXm11basKYAq5jzc5lCwmwuXZ
	 IEwrhc/DuOA1AEm7hqlHYlPH2NsRdkJoO02338vd9NDYwOU9TziMxfDpGO+pvDVuo1q1K
	 7LGA3sUQjDZTPaNt8FIr4dom+fAOUNYlqUDgSL9FbF7Rkp4y7mGSmM0DI7Ar9yCmq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uHPsReKDLtWijnhpGtH7lQlFSu/uPHVOvvbQonCrNsA=;
	b=oifQ12mvFeyGHbbjY/D5yWO9PT4EEjrxudAJh6XGxOwpbylXrvbpX/ZDusLCGnMya9Em
	 7/vetrVQq+HtCBtb57egUBhex3znAwwr5fo49BJ45Oqh8Pj4fWXlfLco42NvNvSX/k7a5
	 uAyaaxDf2/suU2pL/CbFNVXDBskI3aVb9h91qUdK2GHqogmbiP7vbUak7Z4SICIAJd1vw
	 IkArKgDxbCP3dPdO1ulRVv7EdaJS2OqwehfXbItO6ltpUP6sySNbQzODiqrvFSTkcILAV
	 FatE/cWbIPVpH6k9wDOL3A9owOSlvzKpNcCJUtkK+LhcL2ZKwmAPWOb0Zu4rSyDYY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="F/jKhS1p";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBADD606A320;
	Mon, 30 Nov 2026 15:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBADD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F/jKhS1p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796051148; x=1827587148;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uHPsReKDLtWijnhpGtH7lQlFSu/uPHVOvvbQonCrNsA=;
  b=F/jKhS1pJeYNlA3/lwkdgn9A6WMMP8grZJnluY92aJ8BoOauOwLG20Hv
   OW2GW++C6eW4Lc4gjqytU3JhOC+eTWeakaov2dxPtQjBOLPi30wFsidoW
   gb/rY4sN/XLbo2hcv2B+1bdoxizQOROEa33pCDJL3czMu5AeFy5CEtxq4
   SHQMF+4vhAW/9wkuJSg4jq9GxSJxe6pXcYgnHrRkvHPrXpsz2dk3C1Dr9
   Dvqiur2oUT9w/J8lHpb9Yzwo2M6Hw+YWsNXCSgMWwc/CBWDbQGWsHeH4A
   XLlxQizIQEKw57627sbBLar+kmdzfmMnbDWrPP6BB2jU3tAxGaBXn1Czm
   Q==;
X-CSE-ConnectionGUID: cKkjnsdSRZapNw1Id2OWFQ==
X-CSE-MsgGUID: xA1oPw0XRMCnu/A5ecQfkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4799864"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4799864"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:05:43 -0800
X-CSE-ConnectionGUID: Tyjlmx+ITzewGNAy7bcC5Q==
X-CSE-MsgGUID: k0qgnlptQiaR30ayIRmqSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12805353"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 07:05:42 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 79C9F98; Mon, 30 Nov 2026 16:05:40 +0100 (CET)
Date: Mon, 30 Nov 2026 16:05:40 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: hd3ss3220: select REGMAP_I2C
Message-ID: <aw2QxOWoWxPUANdX@black.igk.intel.com>
References: <20261130125841.77570-1-hppiscas@163.com>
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
In-Reply-To: <20261130125841.77570-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 08:58:41PM +0800, Pengpeng Hou wrote:
> hd3ss3220.c initializes an I2C regmap using devm_regmap_init_i2c(),
> but TYPEC_HD3SS3220 does not select REGMAP_I2C. The driver can
> therefore be enabled without the required register-transport
> implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")

Why no CC stable?

Thanks,

> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/usb/typec/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/usb/typec/Kconfig b/drivers/usb/typec/Kconfig
> index 2f80c27..98c7aa2 100644
> --- a/drivers/usb/typec/Kconfig
> +++ b/drivers/usb/typec/Kconfig
> @@ -81,6 +81,7 @@ config TYPEC_HD3SS3220
>  	tristate "TI HD3SS3220 Type-C DRP Port controller driver"
>  	depends on I2C
>  	depends on USB_ROLE_SWITCH
> +	select REGMAP_I2C
>  	help
>  	  Say Y or M here if your system has TI HD3SS3220 Type-C DRP Port
>  	  controller driver.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 

-- 
heikki
