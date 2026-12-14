Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259868;
	b=zar3//wWZCle0id3qcrZB7nfdGFu0cLzgIXJMGWIbGNZmO+Qd5a1SUoSzMAOmAAvuO7/
	 y+u/V60YMqHbe0tjJOntATPU1ZxZaz2YvPWMhylokjep+5pyiTCKkgC84lvvySvFcrgHc
	 jBvd3J+J4Yf6vxEB0ktJzkQC4AU8Tkv1dMhRuGL4LX3t96dA587H7WOIocu7McbnScAqe
	 geXsFZylKKNnVWA013A957DdC1QqOh33kwbgRGEdmgkGkE4wdiqXki6Odu3DFH8Tmt0qk
	 GsUs+gNtAw/QkUq2I/Z06f7HXAF40k3ySYsNsIhyOrIViBAAE7f7Zxg7Ogux1k0Dcmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259868;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LDfUJ2E6Zb/4uGhowVoxtcPNRQDFrdk1e5I8XKy6dz8=;
	b=DjL48wihA8afpqb6v3U8tnkq/ZQXHGWrspYoA4dtUG5uHJpQVjQvxmrFi77z2lyaKsib
	 KF0S/dEk15TDSlcx1mI8GqDH4vE6nxWbssGFf+qluyHnVWj5zriW5SyGTSzRTTYV+hrDQ
	 WzWfLIbYmgMqkFtnFNELW24fkMeFi8DHZ5tQaCHamTb7V3JRq2p7TomuQehEWMdlVT2Ab
	 m9P/Ua26ZNZtEN7Qpd0pYgC070GqQRD7C0Kkrh3QIXJBdFT8dG7wnKBzvdx0MHHWvfWmb
	 qM7HrjmlP2NKeVT2hOrbxVykHTItQkk8SBZRTzV9m5GP8cRo6hcgxeeBeF667GOQJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QBK0AnT0;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D1C606A33F;
	Mon, 14 Dec 2026 14:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D1C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QBK0AnT0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797259869; x=1828795869;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LDfUJ2E6Zb/4uGhowVoxtcPNRQDFrdk1e5I8XKy6dz8=;
  b=QBK0AnT0+VLes9f1pRPtJFffkMWk0y/nnbBupbP+CzMLkyXzFZrcHX4C
   div08sWXlZkx+fQJsIHsCiq94R+BOMTZk1rHxX3gQpXcxauCJMZDvm2+F
   NOi1J7s6YCjm88n7BtLVAcPT12HD6UV2cp/vOOKzJ/VV4krKINfz8c6hw
   t9XRezUyCtRtNw86+jG29HswTI86+6ZeU4f7yRHu7FwxWR6Rf0FYf2D2Z
   JSLcMUy43gtipm8ja2FG2G9Bzsb92q3IS8s6KQDVdqAvBGh0O4qXv4DR9
   8V7a3Y/XWhlo6dmmhIBVEUDQ4uQOUFW5Z4+qISVq0o9aQn0MA3dAvoIuE
   w==;
X-CSE-ConnectionGUID: Y2K3iPaKRiueB1soQxgwaw==
X-CSE-MsgGUID: b9eHYUZKRqiJC6J4ZkFfNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6303684"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6303684"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:51:08 -0800
X-CSE-ConnectionGUID: apOzRKCkT9GLHn6Rb5TUSA==
X-CSE-MsgGUID: /n6cnKrHSgmXMVolYCDxLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18659528"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 06:51:04 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 9FB879B; Mon, 14 Dec 2026 15:51:03 +0100 (CET)
Date: Mon, 14 Dec 2026 15:51:03 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: pip-izony <eeodqql09@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Johan Hovold <johan@kernel.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Prashant Malani <pmalani@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: Use the Swap to DFP/UFP bits for
 the data role capability
Message-ID: <ayACV2zYqKhbXtFU@black.igk.intel.com>
References: <20261212091424.300357-2-eeodqql09@gmail.com>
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
In-Reply-To: <20261212091424.300357-2-eeodqql09@gmail.com>

On Sat, Dec 12, 2026 at 04:14:25AM -0500, pip-izony wrote:
> From: Seungjin Bae <eeodqql09@gmail.com>
> 
> ucsi_register_port() derives the data role capability of a connector only
> from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
> TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
> TYPEC_PORT_UFP for an Rp only or Rd only connector.
> 
> However, the data role swap capability does not depend on the DRP mode.
> UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
> only when the operation mode is DRP or Rp only or Rd only", while the Swap
> to SRC and Swap to SNK bits are "valid only when the operation mode is
> DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
> May have the capability to perform a Data Role Swap", and that the Rp/Rd
> resistors do not change during the swap.
> 
> As a result, an Rp only connector that reports Swap to UFP, or an Rd only
> connector that reports Swap to DFP, is registered with a fixed data role.
> data_role_store() in the typec class then returns -EOPNOTSUPP before
> calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.
> 
> Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
> and for an Rd only connector that reports Swap to DFP. These bits are only
> defined since UCSI 1.1, so check the UCSI version before reading them.
> The power role capability is not changed.
> 
> Fixes: ceeb162500c3 ("usb: typec: Separate the definitions for data and power roles")
> Assisted-by: LLM
> Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  v1 -> v2:
>  - Use the UCSI_CONCAP_SWAP_TO_{DFP,UFP}_V1_1 field names, which
>    fixes the build error reported by the kernel test robot.
>  - Read the Swap to DFP/UFP bits only when ucsi->version >= UCSI_VERSION_1_1,
>    to avoid the warning on UCSI 1.0 controllers.
>  - Change the Fixes tag to the commit that introduced the cap->data logic.
> 
>  I found this by static analysis and have not observed it on hardware.
>  Section 6.5.9 of UCSI 3.2 says "If the operation mode is DRP, bit 2 will
>  denote whether connector will accept any data role swaps that may be
>  initiated by the port partner", which conflicts with Table 6-17. I have
>  reported this to the USB-IF.
> 
>  drivers/usb/typec/ucsi/ucsi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9e453d216c16..464c4dba2303 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1861,12 +1861,19 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
>  	if (ret < 0)
>  		goto out_unlock;
>  
> -	if (UCSI_CONCAP(con, OPMODE_DRP))
> +	if (UCSI_CONCAP(con, OPMODE_DRP)) {
>  		cap->data = TYPEC_PORT_DRD;
> -	else if (UCSI_CONCAP(con, OPMODE_DFP))
> +	} else if (UCSI_CONCAP(con, OPMODE_DFP)) {
>  		cap->data = TYPEC_PORT_DFP;
> -	else if (UCSI_CONCAP(con, OPMODE_UFP))
> +		if (ucsi->version >= UCSI_VERSION_1_1 &&
> +		    UCSI_CONCAP(con, SWAP_TO_UFP_V1_1))
> +			cap->data = TYPEC_PORT_DRD;
> +	} else if (UCSI_CONCAP(con, OPMODE_UFP)) {
>  		cap->data = TYPEC_PORT_UFP;
> +		if (ucsi->version >= UCSI_VERSION_1_1 &&
> +		    UCSI_CONCAP(con, SWAP_TO_DFP_V1_1))
> +			cap->data = TYPEC_PORT_DRD;
> +	}
>  
>  	if (UCSI_CONCAP(con, PROVIDER) && UCSI_CONCAP(con, CONSUMER))
>  		cap->type = TYPEC_PORT_DRP;
> -- 
> 2.43.0
> 

-- 
heikki
