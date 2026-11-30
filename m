Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047907;
	b=tl2Xy3p2CXP03TSMU3J9Ystq1lgeKrB0gdvLq+Tb/pN44uHRL93TXd1X6QdXtq02jT5C
	 KzrL2QehjenmnNK4gN+IHfQnrd8AQ/y3G5VZ/Ls/blQZ8QhGkT0q+YmRPt/M9SEyMlbTK
	 uZhkQdCNMsk/VtvZSjOJwNyK33cH3YcprEvrVN2E3CEjWy0uM+BT9hXDtrZ5KAf1Jjp/B
	 5lAvgq/AyW//UlHqgZKkCtbD53XDhSgLDD2C85kCLuECIkgHuKpKpCFOnVAKcvo/XElTW
	 WZnIXYIW+4LDt6wXKCJ0uwQv5ZVWpuTKrfwsI5rLKiFnVB5jC/KXCqpl/nvZdXUmhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A9M1mqTGycbZ5I/dEldTw7ku4tSxjWJ27DKChh9oBsM=;
	b=Pgfr8ax2Ys+wh273/IJw1YWAA8CGi+OSKbNzdcAP0Zbtz4OJdrS5Q/HqnuvIulpRmYk7
	 AiPql7HbnG/Oj72clOyAuSy84gIYbWk4fboFp0dWibHXZ8phRMX+gT5kXFr7BXsFaKK03
	 9CfKfXuHbK+S6+RnKYrGtYh4My8sjk5jpPslDfH6i/Sufp9akTOmhLQIUZq3a0aQLwd5N
	 DVe+kCiAQrRDzdv+JdfzXyFqRzMen6NUFD5pBEZbNEwlPPR75dNqRQmYjyj9lNzecwt2V
	 93L9kMK6P+S1DlchM/VEJfhWRli0ll22/yN8rUIgSLDCqju2PSHC/ZLhA/QmWzsM49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBC1zVPM;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452F7606A31C;
	Mon, 30 Nov 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452F7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBC1zVPM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796047907; x=1827583907;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=A9M1mqTGycbZ5I/dEldTw7ku4tSxjWJ27DKChh9oBsM=;
  b=kBC1zVPM9/Ja8V7+7qp43Ij9o/out+ECKkgAq0XUS7UtO9DEdLBmlCce
   HaoQjLZ3T0utffEVW7gmR5aesicWdAELixytpbnqK2skgUftqz49M9+mg
   +kf6BEjQwU8XuyS6+wuwFEiaASF8O56S2tuVGQGDb3GDLwm0lYLIMxLt8
   ombE2Hul7ob0BbtUp7IMxLTQGF8KjPEUAuP6hdNRtkmDksCp20/828s1S
   xt+iUBPc223eTCwV5PH1AcUzGVrHIm7ZfCD1yuYyHUd6hM+pQb/k5sb20
   llFIeqO4+0TcxhEK6dkT5lkECxg6P6TOVuk21wGsBvhgZBDKPwy/SASLi
   g==;
X-CSE-ConnectionGUID: G/BgFHd6QuyUF1teuhAalw==
X-CSE-MsgGUID: K3MXwkNCQky+2RgjXR60BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4785533"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4785533"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:11:46 -0800
X-CSE-ConnectionGUID: QPBJ0o2iRcumyDzVE7aNSw==
X-CSE-MsgGUID: WK9bKnXZS526p1VElODAJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12940762"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa007.jf.intel.com with ESMTP; 30 Nov 2026 06:11:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id DFD0999; Mon, 30 Nov 2026 15:11:43 +0100 (CET)
Date: Mon, 30 Nov 2026 15:11:43 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: romain.gantois@bootlin.com, gregkh@linuxfoundation.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: mux: tusb1046: Support no-hpd
Message-ID: <aw2EHy86Nl261uQ9@black.igk.intel.com>
References: <20261127132449.89081-1-blfizzyy@gmail.com>
 <20261127132449.89081-3-blfizzyy@gmail.com>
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
In-Reply-To: <20261127132449.89081-3-blfizzyy@gmail.com>

On Fri, Nov 27, 2026 at 06:54:49PM +0530, Ajit Singh wrote:
> When HPD_IN has no usable hardware signal, set HPDIN_OVERRIDE over
> I2C in DisplayPort Alt Mode so the device treats HPD_IN as asserted.
> Clear the override when leaving DisplayPort mode, and preserve the
> existing register value on boards without no-hpd.
> 
> Reviewed-by: Romain Gantois <romain.gantois@bootlin.com>
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/mux/tusb1046.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/usb/typec/mux/tusb1046.c b/drivers/usb/typec/mux/tusb1046.c
> index 34ef81f75693..50a856c8245d 100644
> --- a/drivers/usb/typec/mux/tusb1046.c
> +++ b/drivers/usb/typec/mux/tusb1046.c
> @@ -21,6 +21,7 @@
>  /* General register bits */
>  #define TUSB1046_GENERAL_FLIPSEL BIT(2)
>  #define TUSB1046_GENERAL_CTLSEL  GENMASK(1, 0)
> +#define TUSB1046_GENERAL_HPDIN_OVERRIDE BIT(3)
>  
>  /* Mux modes */
>  #define TUSB1046_CTLSEL_DISABLED          0x0
> @@ -32,6 +33,7 @@ struct tusb1046_priv {
>  	struct i2c_client *client;
>  	struct typec_switch_dev *sw;
>  	struct typec_mux_dev *mux;
> +	bool no_hpd;
>  
>  	/* Lock General register during accesses */
>  	struct mutex general_reg_lock;
> @@ -44,6 +46,7 @@ static int tusb1046_mux_set(struct typec_mux_dev *mux,
>  	struct i2c_client *client = priv->client;
>  	struct device *dev = &client->dev;
>  	int mode, val, ret = 0;
> +	bool dp_active = false;
>  
>  	if (state->mode >= TYPEC_STATE_MODAL &&
>  	    state->alt->svid != USB_TYPEC_DP_SID)
> @@ -67,9 +70,11 @@ static int tusb1046_mux_set(struct typec_mux_dev *mux,
>  	case TYPEC_DP_STATE_C:
>  	case TYPEC_DP_STATE_E:
>  		mode = TUSB1046_CTLSEL_4LANE_DP;
> +		dp_active = true;
>  		break;
>  	case TYPEC_DP_STATE_D:
>  		mode = TUSB1046_CTLSEL_USB3_AND_2LANE_DP;
> +		dp_active = true;
>  		break;
>  	case TYPEC_STATE_SAFE:
>  	default:
> @@ -80,6 +85,13 @@ static int tusb1046_mux_set(struct typec_mux_dev *mux,
>  	val &= ~TUSB1046_GENERAL_CTLSEL;
>  	val |= mode;
>  
> +	if (priv->no_hpd) {
> +		if (dp_active)
> +			val |= TUSB1046_GENERAL_HPDIN_OVERRIDE;
> +		else
> +			val &= ~TUSB1046_GENERAL_HPDIN_OVERRIDE;
> +	}
> +
>  	ret = i2c_smbus_write_byte_data(client, TUSB1046_REG_GENERAL, val);
>  
>  out_unlock:
> @@ -131,6 +143,7 @@ static int tusb1046_i2c_probe(struct i2c_client *client)
>  		return -ENOMEM;
>  
>  	priv->client = client;
> +	priv->no_hpd = device_property_read_bool(dev, "no-hpd");
>  
>  	mutex_init(&priv->general_reg_lock);
>  
> -- 
> 2.50.1 (Apple Git-155)
> 

-- 
heikki
