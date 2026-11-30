Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050132;
	b=Cra5H5z+cd1mPpp9FmAqB+U9L5gi/ZDXbivZfR1Q+Mqfx1pXk3qYIOPYpxCDAzJGOFdc
	 aZTmE3AG8ZyFXfiQUCk+GyMbzhApBwphbcuid1T6gmuC03k4n1weACtdJw5jdweCtj/Hh
	 hPy6Ju9aBwh+J8/Vt8uJ63UDCI+eP4TCa4sOmgx0R72IFDD3oeh0/32Ho7oCddBULSSwF
	 D5rZGjW2ieQ3lJMEm2uSUssjOzJ2ijQ2xItjg+ajfWo4bLN/8R3sM2kFmzUaqlyDuKO5u
	 cSbQdhXbTcF1vEkm+ltg4O5PiyLlycotDlQ1LfVQ7U7ml7CbizZRK9fTXam0uGw9CSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nJPZSI7Y+UfYvzoUAqmS1fO7GJtZttEKmeRAXehAULU=;
	b=ss0x/uFVl/eS0aiBP0tMAb1rMB8Gw9X/fiEHMfnhmqeiaUI8ez+j5DFQc9NMQP38+3Sa
	 ctY90oFYaE6DJ47+SoFMrog+M+1gO1jiBqmK6M/KLEayF6wTI1Wqs8m5QqACZ3whkIKHA
	 mKL05/GytjfYmnrjicrWZj9mWTrL06hnXWxkpEkeku8GBzDWSTB7NIR4yVulMvoPhraKo
	 gJo0Ewz1NmtkbwmgwNlj1YYL6zqHdSlA5uaV3mIEBCzC26B4ABc7F8yq9R9nFIof5ogO9
	 9wPlrJxK7n+t3d0H5hwsMjFkgz2CGhZX1UVLAnNNy8n/hJj9VinwOuKVq9+Zbhms/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HtSy2i3G;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E2606A31C;
	Mon, 30 Nov 2026 14:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958E2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HtSy2i3G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796050132; x=1827586132;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nJPZSI7Y+UfYvzoUAqmS1fO7GJtZttEKmeRAXehAULU=;
  b=HtSy2i3GNnvu+LkEt0m3VDxwfEvyKRLS6LPCZHPGu9lsX5mZA4t9eDki
   avvbpTnSZJS8v0OHaXHoBOrFhfIk8aXSmH75fq5Ub7tnaz7NNRnO64xPH
   PUua7Z/yyjmdJHqUvcQ+ms1z2iTs8bB0iR6s714HysYnj48jE56MBrGbk
   RICDMgasnKZTOMGqSfGQFutDAhjBDF+622RhRPiIILksWY1P9fLuV1Usu
   eV221aum8RYFXw5gA3uJSpDvzQysI/2Xu+HW55dRBi1zbTdNcD6BKbdBO
   usiiBfGHYbXvLvA1UraWbXXQ3351xuCY08+4+JkRIAm2Cda10nDogcNXp
   g==;
X-CSE-ConnectionGUID: AOAezeK/QJqKrwKC4A7m6Q==
X-CSE-MsgGUID: qoUM9/HGQTGaRdLNt5iMQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4771785"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4771785"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:48:51 -0800
X-CSE-ConnectionGUID: wt1P4OZSTPiBWdZ7/LmDmA==
X-CSE-MsgGUID: GW6W0cK3R2ibqJ7mRlsz0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13089604"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 30 Nov 2026 06:48:50 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id B400D98; Mon, 30 Nov 2026 15:48:48 +0100 (CET)
Date: Mon, 30 Nov 2026 15:48:48 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	ChiYuan Huang <cy_huang@richtek.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: rt1719: unregister the port on probe error
Message-ID: <aw2M0CuT7RIzZpqE@black.igk.intel.com>
References: <20261130120511.2139502-1-congnt264@gmail.com>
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
In-Reply-To: <20261130120511.2139502-1-congnt264@gmail.com>

On Mon, Nov 30, 2026 at 07:05:11PM +0700, Cong Nguyen wrote:
> If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
> error path puts the role switch but never unregisters the typec port,
> or a partner that rt1719_init_attach_state() may have registered.
> 
> Unregister the partner and the port in the error path.
> 
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")

Please CC stable.

Thanks,

> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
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
> 

-- 
heikki
