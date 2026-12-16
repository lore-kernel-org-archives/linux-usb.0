Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413542;
	b=knrz4mzhcgepksPF3/ZpW9wo4orY9mmKDq+cSq+PdQEYaXndofJYaU3NyuqO9RbqI8kj
	 k6w4IGzQJkxX+tV4fCtRRcp+esw/X3GnRrL4TbEdlk8wwFOLkxrC8fPgoSN1hLJyfRa7r
	 q7++joB2MszlYRIH4D7jjdyOwuoa7jn7Fm6BO0b7mDoYg5oosdXvomfQeuR/vPzB4/w2w
	 Ez9AiHS9NZqIfvklfLKKkn6po7k9UHPIzzmlvAr3NeWoMJRVbbVMyg5JPkjP7fgk78JsA
	 NddiuVb5dSMzWNZfDLk2QdLge9NRe5qJ5SC17DvCAdMoxD6uXSsDpbHRWmWsyeKDgaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413542;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oK6zdrBwl4dtBfJXR0UW5oHt20Rh6gt9Y0LQ4YhZHhQ=;
	b=NBgVpPDacWsUayWKZ+bd5eYzpTO/vB+B4K0Dfw4d2BKm+Rpt+C/Pw48BVS+fiOM3C/Xp
	 mG3uhHt8LG8R3Mv/inBfh7vJq3dpDASN1cWUVL1yR657mVUiNtfrgKz2X1aBltcz3hM7V
	 dMj/U8pRSCorswTg6PhWlv6561q2Bd1LI3GQn8g8lhRAHC2EdY70LkxawhgpevCISxgkN
	 j+ECvuWdq2bfnz3cFSwSDoBQRoMHkImkE4NYqzgPO0coMtI2f+1Va9wM45GkSd3IOZjn2
	 Fs1sapJYof+W0YBRknkLvqxN6OOlscRVNa5exHzi/7QWQAMdP1LrvlSQl3JWDUVVMCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bTakDU/R";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264D2606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTakDU/R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413542; x=1828949542;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oK6zdrBwl4dtBfJXR0UW5oHt20Rh6gt9Y0LQ4YhZHhQ=;
  b=bTakDU/RpKd7hItEv8WJFS9zSACc59dR56al6Uh+icVAWaZlRYkp4WXo
   sYuM3U6iMpYiBi1VtWzaTLNndbVhGJAYH9Gph177RId/BpI4mnHihyM/c
   sU4rSOfpzmQPkLW2dBv0Xx5GjxtogcWCJeH3X6xWlHHRt2tUPnQY2XE2T
   JKjq1hjJu+KHXRSoXBNG9FWmhOb/NW4jKtFi6TWgN3S8zRBCFOAemcVy3
   dpaqHiXVKMcAPRRajr1zkTcQpjLRh0tmsHHji6eSXmkuaS9Vx8B7rT7zA
   NtJQ8JawEFXoUkXcIu1LnfsrUVzImez6Ka4+ikj047FE2Lr/9OlOsc6Um
   w==;
X-CSE-ConnectionGUID: kejggK7pTTCP/mmctVFThQ==
X-CSE-MsgGUID: Xmx6KfisQtqiGyH+uhI8mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6504313"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6504313"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:32:21 -0800
X-CSE-ConnectionGUID: 0dDQV/3yQ0KJ7g9DiLnQwg==
X-CSE-MsgGUID: zzWdVkUzQQm66EcAB9kBBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17456708"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 16 Dec 2026 01:32:21 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 4C1E999; Wed, 16 Dec 2026 10:32:19 +0100 (CET)
Date: Wed, 16 Dec 2026 10:32:19 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	=?iso-8859-1?Q?Ram=F3n_Jes=FAs_Miranda_Hern=E1ndez?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 2/2] usb: typec: mux: ps883x: Fix unbalanced regulator
 disable on cleanup
Message-ID: <ayJaoyTG3Bf8lq81@black.igk.intel.com>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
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
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>

On Sun, Dec 13, 2026 at 05:06:00PM +0100, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> off when not in use"), the retimer is put in reset and its supplies are
> disabled at the end of probe, and again whenever it is not in use. The
> probe error path and ps883x_retimer_remove(), however, still disable the
> supplies unconditionally.
> 
> If probe fails after the retimer was powered off, or the driver is
> unbound while the retimer is powered off, the supplies are disabled a
> second time. The regulator core detects this and warns:
> 
>   unbalanced disables for ...
> 
> Use ps883x_reset() in the probe error path, which already does nothing
> if the retimer is in reset. In remove(), keep the existing order of
> asserting reset before disabling the clock, and only disable the
> supplies if the retimer is not already powered off.
> 
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/mux/ps883x.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
> index 5c5ab3b26b80c..94e57eb4b208f 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -532,8 +532,7 @@ static int ps883x_retimer_probe(struct i2c_client *client)
>  err_clk_disable:
>  	clk_disable_unprepare(retimer->xo_clk);
>  err_vregs_disable:
> -	gpiod_set_value(retimer->reset_gpio, 1);
> -	ps883x_disable_vregs(retimer);
> +	ps883x_reset(retimer);
>  err_mux_put:
>  	typec_mux_put(retimer->typec_mux);
>  err_switch_put:
> @@ -553,7 +552,9 @@ static void ps883x_retimer_remove(struct i2c_client *client)
>  
>  	clk_disable_unprepare(retimer->xo_clk);
>  
> -	ps883x_disable_vregs(retimer);
> +	/* Already disabled by ps883x_reset() if the retimer is powered off */
> +	if (!retimer->in_reset)
> +		ps883x_disable_vregs(retimer);
>  
>  	typec_mux_put(retimer->typec_mux);
>  	typec_switch_put(retimer->typec_switch);
> 
> -- 
> 2.53.0
> 

-- 
heikki
