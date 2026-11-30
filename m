Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050521;
	b=OJY5m8QWgXTnF5uCCOvjJGpwMa3SXXv1iwuAeqDiKG7bpGLbuKDbsCTxgPl69zT2AYIo
	 cmHmJDSTX9KxrE9EaCQoXW88MGVfh+NNWFQDoyk5H9I/h19EMiZFNlVh7VAzXwOoydar1
	 glpgIXWtZQr6DTQ7FNwCMHsNhn3f/3PG6LzV5SExwC/iSjNTlKvR522645HYA+DNgiOTE
	 qKXEQ25ZaIhLaSz9TgL38TSJum5pDltXkQr2DJyf+BD9yEGn0glVbSxI8JuMUzLdYdObS
	 fMHAEWstGxYqObinu59m4Be5Y26tFeKTA4k4Q+xBb/1Qgv0K74l6GIpecUhtXe4g5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CLSSqcUbImVvwEzxCvdTWUiUeNDvil7+dOSBUe6XdmY=;
	b=5m0efqmPSrKcwSnh4qoHmtvMTMNMK2lvcJ31jz6qB0rZvs19T8IQEqg0KNfr7w5c+X4r
	 6eZOTUOCSOa/7sh/7+zTz87ccasG2uCjgrX9lbdZ1IxSU0sKuYcMcqhSAuZWLYT8kEHwu
	 dnXib2/wRHf7sjVMC4v6b5k7gFvGcK8W4ZllesPlLVLf4MTosEoongdScySqhZH46PcEf
	 lirKTimz8ZZ3ZvtKt+HMEyaZQR9dy718bBJnxpmth+QfGjbaACbPjoYHBSUq8nEjiCvkG
	 66aAX7JeEfLL+kC8WRkEy9T9AeCSW0Y2YBwtH2w42tUHax53QIl/Kg3456Zzlpl8B/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E77kYmTc;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D60D606A32C;
	Mon, 30 Nov 2026 14:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D60D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E77kYmTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796050519; x=1827586519;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CLSSqcUbImVvwEzxCvdTWUiUeNDvil7+dOSBUe6XdmY=;
  b=E77kYmTci2hZh2cUo6dAb6QpFYbQ5MaJYetWf6KTcKX+3LjeJfvck7Il
   aqKz6R4PzoWeJCs31dijeWnCQs/pdlR56wZdUzXX1K8Dzj/ot/bDIbfJn
   slUxPwgDxqWXto/boqzn7WURPlK2t1hhqWWB0w04/kULJmvNAjbCyTLE2
   apkjHQNOFyjcB5SFB/6fwMnfXyazjwc2xABKGo5xeqN8YwLbMHnnADzgZ
   RgtMLHJgBn65hsMumHZqR3eDevzvZ95sz1qkEBbQSRMLXMt3eX8FuEerr
   CO47qD4+GhYbqhKRhHorltFcXiV1K+1w2y6eECnELfduca/W5vS00Q+I3
   A==;
X-CSE-ConnectionGUID: 1bHy7j3ZRfChMtG8nDq6CQ==
X-CSE-MsgGUID: jAQYk9tJQMuDKajVlt4gkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4880785"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4880785"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:55:18 -0800
X-CSE-ConnectionGUID: oMhDxMvwTFO6uoHFa3NUnQ==
X-CSE-MsgGUID: QPMZba7uReGRs8KVaKvsEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12803844"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 06:55:18 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id AA81198; Mon, 30 Nov 2026 15:55:16 +0100 (CET)
Date: Mon, 30 Nov 2026 15:55:16 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	ChiYuan Huang <cy_huang@richtek.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: rt1719: unregister the partner on remove
Message-ID: <aw2OVNTrYtIq9a63@black.igk.intel.com>
References: <20261130120521.2140921-1-congnt264@gmail.com>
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
In-Reply-To: <20261130120521.2140921-1-congnt264@gmail.com>

On Mon, Nov 30, 2026 at 07:05:21PM +0700, Cong Nguyen wrote:
> typec_unregister_port() does not unregister a partner registered by the
> driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
> live after remove() returns, and its handler can register a new partner
> on the unregistered port.
> 
> Disable the IRQ and unregister the partner in remove().
> 
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

This is also a fix, so please CC stable:
https://docs.kernel.org/process/5.Posting.html#sending-the-patch

Thanks,

> ---
>  drivers/usb/typec/rt1719.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
> index 354ecb25e976..18693cdc55d3 100644
> --- a/drivers/usb/typec/rt1719.c
> +++ b/drivers/usb/typec/rt1719.c
> @@ -929,6 +929,10 @@ static void rt1719_remove(struct i2c_client *i2c)
>  {
>  	struct rt1719_data *data = i2c_get_clientdata(i2c);
>  
> +	/* The devm-managed IRQ is only freed after remove() returns */
> +	disable_irq(i2c->irq);
> +
> +	typec_unregister_partner(data->partner);
>  	typec_unregister_port(data->port);
>  	usb_role_switch_put(data->role_sw);
>  }
> -- 
> 2.25.1
> 

-- 
heikki
