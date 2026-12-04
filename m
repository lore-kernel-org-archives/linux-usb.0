Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388638;
	b=EQjuHq2We3r4UZdFNxvBjuJj4SrUWRYZ22rcbsGsWVVldFiI9cvsEGK+y0jlnnhlT4RX
	 HJO/R4Ntnnucc1AhbXEpcyzAN+lX2lu1Nn0XX7z4v+wIBPgf8ceIIwAXCvDsZlHE9Thdv
	 vHkzVGCaIfwaC+j1o2hfkW+rxzMRZR47WgWHzBPJBFqn2DVkKi/KERWYOrk889nKr2A+w
	 hkDlLIiHq3KcKU/UwjijTDs4zQA7MVeooQmGXyfWW0T99lan8MNqXVLRZD9QEPIztOO6j
	 d1L99QmvWzpQheyl+QX39leZUS6LbGm1EwV+xQMHDIcfqTiF5lzz38PqBjpYnytzNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0MiXUqIcWXvMtauVh4R1Cv11MyHTvhUbLRFygT2WnJk=;
	b=lRZ7c2CDUxLotlUDRhv7fb1lfvqGmpHsszjj83dayQmkwJ7trRwfADA91veIrP1IghTP
	 xtb4EdmGpiY1xfjYnf8Wdzq8KU3QCX/VTkYvilLe9Jh7olinJ/Mn8mITHROl/irhxfdjF
	 +xAwVB/dYiXN2YPe2b+hJIRX5JQyaaWzqDYRnGDxjIn45ayuPLrfyZfwp2Q9kemI1ZYs1
	 CIzhu3bvVODPUW6PntDbGTO+kcB9k7PoikMd0b7TCEF9N9Mh92t1au11TSSlnmZ+ZqLvN
	 8et+Ma2iErqeqf7+VMp/4DBVyFAKefW5I/H3fz2f/RBDxf6gZmEXB8dt96cxwzlDeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGjwUYQ8;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E581606A32C;
	Fri,  4 Dec 2026 12:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E581606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGjwUYQ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388638; x=1827924638;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0MiXUqIcWXvMtauVh4R1Cv11MyHTvhUbLRFygT2WnJk=;
  b=kGjwUYQ8txi8DV9N0soqEDmg8r6G8U0KzI+OLTkIZRLH7n2D34vQIgSx
   FpXdmSJW0RWTakT1A2iar4nFYpEcq7bTHRpEF4MdUFckPoV6zfyDk5krs
   kYUO3AqP5dJG9hxMnAJmhkpWXMVkGnxFR+HQorRdM5DKDMDlOIqGsywvu
   7qZzKyUfxGbwLiisa5a/nkUEqr7U6laegrcQJGjBTNpXRzTAQ54zfuwlj
   WcmOzKBgqp7bCZBcy1X8/BmLUjmPmrj8cGWnfZJau1ZokSPkuz1fFhyzK
   tHwg/iky5SOVnJtylwh6LNDz/ida8GFrBAxI6WAzMs5RhQEBBRT+CGgZH
   w==;
X-CSE-ConnectionGUID: T8VhIjKMTb6VvhO/BvcauA==
X-CSE-MsgGUID: 4Flm04FVTZS7S3TvvpmUCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5387257"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5387257"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:50:37 -0800
X-CSE-ConnectionGUID: b9Sm9rdZR9Chw+0kV+T6bw==
X-CSE-MsgGUID: FPBF7y5rRm+/Un2PoBA+AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14550521"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa001.fm.intel.com with ESMTP; 04 Dec 2026 04:50:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id C0A4C98; Fri, 04 Dec 2026 13:50:34 +0100 (CET)
Date: Fri, 4 Dec 2026 13:50:34 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	ChiYuan Huang <cy_huang@richtek.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: rt1719: unregister the port on probe error
Message-ID: <axK3Gt95DyNDro-a@black.igk.intel.com>
References: <20261202173427.3634324-1-congnt264@gmail.com>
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
In-Reply-To: <20261202173427.3634324-1-congnt264@gmail.com>

On Thu, Dec 03, 2026 at 12:34:27AM +0700, Cong Nguyen wrote:
> If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
> error path puts the role switch but never unregisters the typec port,
> or a partner that rt1719_init_attach_state() may have registered.
> 
> Unregister the partner and the port in the error path.
> 
> Cc: stable@vger.kernel.org
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> Changes in v2:
> - Add Cc: stable (Heikki Krogerus).
> 
>  drivers/usb/typec/rt1719.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
> index 354ecb25e976..6e1049167188 100644
> --- a/drivers/usb/typec/rt1719.c
> +++ b/drivers/usb/typec/rt1719.c
> @@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
>  	ret = rt1719_init_attach_state(data);
>  	if (ret) {
>  		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
> -		goto err_role_put;
> +		goto err_unreg_port;
>  	}
>  
>  	ret = rt1719_irq_init(data);
>  	if (ret) {
>  		dev_err(&i2c->dev, "Failed to init irq\n");
> -		goto err_role_put;
> +		goto err_unreg_port;
>  	}
>  
>  	fwnode_handle_put(fwnode);
> @@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
>  
>  	return 0;
>  
> +err_unreg_port:
> +	typec_unregister_partner(data->partner);
> +	typec_unregister_port(data->port);
>  err_role_put:
>  	usb_role_switch_put(data->role_sw);
>  err_fwnode_put:
> -- 
> 2.25.1

-- 
heikki
