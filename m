Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236696;
	b=cUbRSI6MsInfN7DUEwlDedbzwu6d/XIujz7bYABiCrpHL6nbUKTgK/jzxh0sw0rR44/w
	 unHSJF5NSzioCH5wo5xl5ihzixLuK6HdwTLOg+g692neIs5rkpAkCe8DdZbl2z9Th2IMX
	 MEBydKCYnOEQhi7NMcIeERSI5L6sAqo7m/QbfCwec1+9ujpBdEWOlhJqSk/JR+69MMPWt
	 h1ze+0sbSB74u/yI01TKunZXxoO45Pqny+Z94jBNViLQfaj+gx2mlSD3+ugdKVS01h7ur
	 fHh3kb1K94kbe1ulo0WaELewJHr6A59Iq0wuDAtoNoPFm/herV2AVw/lzBKrWX+WG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KElGRA2KwDsXmcfMMJpztQLIsw6fCdFZeUaDZ839W3Q=;
	b=uj+mpoJGaYBMfZKQ8jHtayd1dCIa7lbizNkfbAyewFfnSrLfzrK6HL0UZlA7zE47n1gu
	 Pm3qGtg6aVVh3F5oUSR14tA9VcG9e21gx0eLZOezot++3aaQq7tQ0ynTrYqyp6q4ggZA9
	 71NGe6Eb5rSH+f7XxgNnnjxutZYZKFXUFR1tCQdL/Zt4ijTmEb0TtO/IYf9NV9qzN03lG
	 G01+cZuH1DjsVwDKRHy11PmR/xhNzNpcV0TtytaDPE6mvukTrhSMkJE2ng2dAHlT2dD0s
	 AVkn72NHkbxztsjW409DXaHMIUVhfLRVdGLRVZ3TJiCMliBHggozqye9T3XxNwR7vuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gh+E4ynE;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4151D606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4151D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gh+E4ynE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236696; x=1828772696;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=T+E5k8kEZWKeqjgLfl1X+ushOf4tvGEYVQQS1aqgO8M=;
  b=Gh+E4ynEnBxX7iePx3ERJ2JUsm7OfeWQgzrelnJ1JZF8FnFEiq4DjO7E
   c96WGIDYS/goOKZEOKiMpRiXwFI5QKgztEsM8KnBS+41jZ1/6UrhkBtyv
   UuSnWomFuTHhmIma9Hp64Y6i2W5gwl6v5btqnYKE+UXSnm7JKAWrC5iKm
   RHyIA88OLS14qiuTeHm+qZPCdir7+Ya4cKlpAcwnN4ViF6JZzI6Nx6uFx
   1OuTBTqKBX2jzzrZ8LUBdXijFaAAhyHIMt11MPsQzprncAAXqegcFBlir
   KW5FyYcVb1e+5CAC9eQd2NWRH3JpRd+L/IFjcwpXsoXTLCbx9YcGDOtCG
   A==;
X-CSE-ConnectionGUID: ExzzlppaRWipwkFJslZkxA==
X-CSE-MsgGUID: m4++OSGGRnu98CGaDT74Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="125423"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="125423"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:24:56 -0800
X-CSE-ConnectionGUID: LV1E6ElLQl2EfMua0G4Krg==
X-CSE-MsgGUID: UU5WajVDTrSRYnc82+SUjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16516480"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 14 Dec 2026 00:24:54 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id DCBCA99; Mon, 14 Dec 2026 09:24:52 +0100 (CET)
Date: Mon, 14 Dec 2026 09:24:52 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Kyle Tso <kyletso@google.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Amit Sunil Dhamne <amitsd@google.com>,
	Guenter Roeck <linux@roeck-us.net>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v1] usb: typec: tcpm: Clear pps_data in tcpm_reset_port()
Message-ID: <ax-n1O3GWQGYAWAL@black.igk.intel.com>
References: <20261203140023.2275666-1-kyletso@google.com>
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
In-Reply-To: <20261203140023.2275666-1-kyletso@google.com>

On Thu, Dec 03, 2026 at 02:00:23PM +0000, Kyle Tso wrote:
> tcpm_reset_port() currently clears only port->pps_data.supported on
> port detach or reset, leaving port->pps_data.active and the remaining
> fields (min_volt, max_volt, max_curr, and req_*) stale from a prior
> PPS session.
> 
> Because the TCPM power_supply getters check port->pps_data.active, the
> voltage and current limit properties continue reporting the previous
> PPS adapter's bounds even after detach. When a new source is attached
> and charging is enabled in SNK_DISCOVERY, POWER_SUPPLY_PROP_ONLINE
> also falsely reports TCPM_PSY_PPS_ONLINE instead of
> TCPM_PSY_FIXED_ONLINE (along with the stale PPS limits instead of the
> 5V Type-C limits) until a new PD contract is accepted or
> SNK_HARD_RESET_SINK_OFF runs (if reached).
> 
> Clear the entire port->pps_data structure in tcpm_reset_port(),
> matching SNK_HARD_RESET_SINK_OFF, before notifying port->psy.
> 
> Fixes: 2eadc33f40d4 ("typec: tcpm: Add core support for sink side PPS")
> Cc: stable@vger.kernel.org
> Reviewed-by: Amit Sunil Dhamne <amitsd@google.com>
> Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
> Signed-off-by: Kyle Tso <kyletso@google.com>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/tcpm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index ca38e05f831a..72b08d69ff80 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -5178,7 +5178,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
>  	tcpm_typec_disconnect(port);
>  	port->attached = false;
>  	port->pd_capable = false;
> -	port->pps_data.supported = false;
> +	memset(&port->pps_data, 0, sizeof(port->pps_data));
>  	tcpm_set_partner_usb_comm_capable(port, false);
>  
>  	/*
> 
> base-commit: 9357829ac604c28510b71b154cb6630af81226ff
> -- 
> 2.56.1.911.g883d8bcb20-goog

-- 
heikki
