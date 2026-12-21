Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859051;
	b=Cs+YUD2W3EpI29I3sEY3lN7eflXmv3OZM2yYu/I5vj2M8s9HkLy6xrwJykv3bSnZrxBF
	 vGrApQhhEeVY9SJ1d5Cpr06QFZQgJJLaL0b1dl4QQ8NNr9jucOUVZz4js0CFIgCte/vvw
	 9usvrIymbOYHf6+opZhtQoX5+fIqneoJ1fmWLWvwIiVY+q4bG01izfsztcRwZKPPk9a5K
	 n0NZlej7jJ15m7p8M75L4S0bHBcTH4tsUo33RLsGsXPiuvMD7cfOjofeS6JnrTAE/HIkX
	 F5A5Zl4scPMbrnRbd+5CxGFOqMCcC8nMbmSTlt9pU4NAc0/ZUfDpNqcO4/7UMEjrQXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859051;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eAtPjup6ODKVsYCh87SBwuTs6BNdZo6yIWUk2G/z8Uk=;
	b=kdG3uUcPYF3chnOb/5VH7XVQN0G9I4hdhy7fxgz53V9IXVnkYly8cSnC1EnurVc3jYNF
	 LBgI6eWhXZVwk56PK7tcttBdfbwE84F4+wGkJPI5tq+2JAoq+hKk1cqGa5so6kJkshUKT
	 EVJO3NUnpyFk6wTCbAKdUBXrygzNJOm8HQW6LGxCyiCfog4y3LRFWcCWJIcR09KvSvavE
	 ofO8MjkhRfqo2jgKJ9eZR+H3QGhJXr/+vxp1osb4qPb9pNCsB7ycW0WOo8L/lkQ3IyuY3
	 c8PKr+fXtB+zj3Ep2IFE+DLNAB6IheceKydiwyhH2x1rCpbJDCE1X37OZQJwC4uXl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SBKHKaun;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A307D606A31A;
	Mon, 21 Dec 2026 13:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A307D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SBKHKaun
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797859051; x=1829395051;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=msgR55AZZFWBqrbGRjZjdvDXksKWGLxI/olxlqdzDp8=;
  b=SBKHKaunas69Qvvh2pAVDeqdENyvEZ/zSPxu1im1MljlGW95Uzxptbw3
   RLArupSYBUL/h2YtlmgIeb+EstMynCCbrPvTG/KaMheuDxgpCLevclVoq
   k2FVqzTTCkrNi+isUj0Q/Xo+VZu6JAJcFagE7hsaIi1W957FAbqGScDXW
   tjoy3nlttOKlwC9FYB+e/4vUQ1AanNmc7YDkKqp95aWg7DmJt99CYXjI6
   dos4giCN8zRsh4By99ruiCrMggOBnAVpEDoaXF92PEhP5MwEbw9P8gy3F
   iN0+kR4AI3qXwlOu77P9aV0RVXqEHPE9oeKir68tWoxe4bi52xoiqvvsL
   g==;
X-CSE-ConnectionGUID: 82FHjZgERba1LDhXY+H71w==
X-CSE-MsgGUID: SZICBRBXTn+63YYyoWrdIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="958363"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="958363"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:17:30 -0800
X-CSE-ConnectionGUID: Z1qU9W+sSOOleAI/35qWiQ==
X-CSE-MsgGUID: 4Jgeu9dXQSKqk0g42gdqdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18811431"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 21 Dec 2026 05:17:28 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 07DB799; Mon, 21 Dec 2026 14:17:27 +0100 (CET)
Date: Mon, 21 Dec 2026 14:17:27 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Mingxuan Guo <gmx472@qq.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [RFC PATCH] usb: typec: ucsi: Reconcile partner state with
 CONNECTED
Message-ID: <aykm57Xg35gnhf2z@black.igk.intel.com>
References: <tencent_B99B5439BBCD2BA5DC4A3D23FDB420D09C07@qq.com>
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
In-Reply-To: <tencent_B99B5439BBCD2BA5DC4A3D23FDB420D09C07@qq.com>

On Wed, Dec 16, 2026 at 11:36:56PM +0800, Mingxuan Guo wrote:
> After resume, a Xiaomi Pad 6 Pro (SM8475) was charging but
> /sys/class/typec/port0-partner was missing.
> GET_CONNECTOR_STATUS reported CONNECTED with a change mask of
> 0x0a44. CONNECT_CHANGE (bit 14) was clear.
> 
> Without that bit, ucsi_handle_connector_change() skips partner
> registration. The delayed connection check cannot recover this
> case either because ucsi_partner_task() skips ports with no partner.
> 
> Run the existing connect or disconnect path when CONNECTED disagrees
> with the presence of con->partner. Keep handling explicit connection
> changes even when the two already agree.
> 
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>
> ---
> I plugged in the charger during a suspend/resume cycle on a
> 7.4-rc7-based kernel using ucsi_glink. In our downstream tree,
> connector work runs on a freezable workqueue. The trace shows
> the worker reading port status after resume.
> 
>     GET_CONNECTOR_STATUS -> OK (err=0)
>     port0 status: change=0a44, opmode=3, connected=1, sourcing=0
> 
> I replayed 16 combinations of partner presence, CONNECTED and change
> mask against the 7.4-rc7 worker with mocked dependencies. With just
> this patch, state mismatches fell from four to zero. I haven't
> retested physical cable insertion or removal with this patch alone.
> 
> One consequence showed up when I made partner registration fail.
> An unrelated status notification triggered another attempt. Is
> that retry desirable, or should we distinguish a missed attach
> from a failed registration?

My guess is that your glue driver does not call ucsi_resume() in this
case. Pleas correct me if I'm wrong.

Thanks,

>  drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index c605501..a9e8715 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1492,7 +1492,13 @@ static void ucsi_handle_connector_change(struct work_struct *work)
>  			complete(&con->complete);
>  	}
>  
> -	if (change & UCSI_CONSTAT_CONNECT_CHANGE) {
> +	/*
> +	 * The PPM may report a connected port without setting
> +	 * CONNECT_CHANGE. Reconcile the partner state with the
> +	 * current connection status in that case.
> +	 */
> +	if ((change & UCSI_CONSTAT_CONNECT_CHANGE) ||
> +	    !!con->partner != UCSI_CONSTAT(con, CONNECTED)) {
>  		typec_set_pwr_role(con->port, role);
>  		ucsi_port_psy_changed(con);
>  		ucsi_partner_change(con);
> 

-- 
heikki
