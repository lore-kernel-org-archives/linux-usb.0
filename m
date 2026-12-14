Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236849;
	b=UwztDgWzEB7HxKhCX3/DoPUKev3o6Iv+TLMiZmmbhrSIQAcjWgtQfgDu/AJkabsUX2P9
	 oRa6LkdcIF7MzHDWN2qKqtarIguP24acOl5HdLneneLHtiemi00Fp0ehzV51xaPJkTDBv
	 GKgumUmZUFatBYTiHh05rfsFY/EJJc6i73BmgdyLlhBbozfBxqXvZTKVMz7m1LIpaEewF
	 wd/xmnOa6u2Jvar+mUevqupO4boHdOvs+mJTZFlIBpCDYbilen5ACjkQ9Yi0N+JXPo/pQ
	 hrHXIG3o1oWjJX8980msiAKNYf+x19Z5IDqUmyU7mSNV0TPk3zXWnSPTgR+M7WzQimA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8VeB0HyypGSRB9dv1kj5Z3SJdOJJqrZFCcK4owlS/OA=;
	b=XspfLq24GYvvoUwkA2gjNOMFtBqrdtr7FwkFen5bmCyYlydCbNBe+IgMq2bDnCOb3p8s
	 H+K0+grgcNBtJeXY9Rld+/mYEJGJy6rO4YHOeD5yHaS6JQC98MiZnuxL04GUbCSIKf4ep
	 faYnWx+VRNFWSD6wrpOKu85Ahf+7veXwmg4391GdNaF4K8JgoE8KCw6I9OWDqfYC61ckO
	 kiikuwt6Oq08Jl9zxP7l5k584TLOhGixr1St9xP6cjjfVtXaycUQlDabkqpgm+6MuTiIp
	 5aJ/aVUdz1tWWoAFl8xY2jzAjh0NAeiLYBY1Os0tKJK8s9M2/xIoDMIqO3L7vI419Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BFivZjRr;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8A8606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BFivZjRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236848; x=1828772848;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8VeB0HyypGSRB9dv1kj5Z3SJdOJJqrZFCcK4owlS/OA=;
  b=BFivZjRriU24zW/feSx+b/aMnta14iHGTvtcJvvSelenWVW+zPyv2BP9
   zX8dCjFP/wOrezAabCaabxGuxAFvZ5SEoWaDKNba3q/IjQlRC12AQmhfQ
   0q5+8gS8n9U31hHWLGTQwCRrdAB9iRTjV/0+abH/j2NURDwUBGWprG9w2
   dbLukSoVfgJw2AKZNtB3U7e4pEM2zP7WECaP3J2GgXnIid5OOtBAjUIgZ
   10MRvNC6j1bqe6ubSizZswGyeLPkTmO47lKvnDBtjLPLBEJ0ZGrw+rEvF
   iCzpiZxLKm8JJGGtognYfF2I+JP6xvdpGSJ2S5h1pRHjZtjCNFkC79nKj
   Q==;
X-CSE-ConnectionGUID: fdl33doCRFS0NsbfUIv1zg==
X-CSE-MsgGUID: sN1GNNo0TcC1yMiG8beaQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6250697"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6250697"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:27:17 -0800
X-CSE-ConnectionGUID: d4OLxgeJQsKxi2Iau4fkQA==
X-CSE-MsgGUID: Asfckv2jS3myuCgYQC1uEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16590310"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 00:27:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id C688A99; Mon, 14 Dec 2026 09:27:13 +0100 (CET)
Date: Mon, 14 Dec 2026 09:27:13 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Matt Davis <mattedavis@google.com>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	=?utf-8?Q?=C5=81ukasz?= Bartosik <ukaszb@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is
 registered
Message-ID: <ax-oYc8C69tR5Igp@black.igk.intel.com>
References: <20261203224544.3225503-1-mattedavis@google.com>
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
In-Reply-To: <20261203224544.3225503-1-mattedavis@google.com>

On Thu, Dec 03, 2026 at 02:45:44PM -0800, Matt Davis wrote:
> When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
> driver sets drvdata or finishes cros_ec_register(). Defer probe until
> the parent EC device is registered instead of failing with -ENODEV.
> 
> Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and ACPI definitions")
> Signed-off-by: Matt Davis <mattedavis@google.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/ucsi/cros_ec_ucsi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/cros_ec_ucsi.c b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> index 1a052524ed83..1e7bd832ad39 100644
> --- a/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> +++ b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> @@ -277,8 +277,8 @@ static int cros_ucsi_probe(struct platform_device *pdev)
>  	else
>  		udata->ec = ((struct cros_ec_dev *)dev_get_drvdata(dev->parent))->ec_dev;
>  
> -	if (!udata->ec)
> -		return dev_err_probe(dev, -ENODEV, "couldn't find parent EC device\n");
> +	if (!udata->ec || !cros_ec_device_registered(udata->ec))
> +		return dev_err_probe(dev, -EPROBE_DEFER, "couldn't find parent EC device\n");
>  
>  	platform_set_drvdata(pdev, udata);
>  
> -- 
> 2.56.1.915.g69d5ec7298-goog

-- 
heikki
