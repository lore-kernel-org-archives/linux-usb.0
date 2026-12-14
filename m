Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237348;
	b=GK8X7ghbagjjJap4kP4omfmbjWCS4rOoIw1wzYKv9C1C9dBIw/rfnTDrIyqv/m2ESIEV
	 uXyEH95GB+5Yn3gICJHmq9WNumaalJB7NU67Yig0vEKQu0KrJXlZxHASVaNLHq7h6n0Ty
	 s3VeHbtm7qH2CgA9aS8eXYfk9vElHwgsYO3qWjCqBbdNQ8gwGcYpbl2tkrz/2HrycToh8
	 VZfOUGs6Lmba+AksASOpzWuH5NeBJQtemKsfrR4+Zl+Z9kDbQwIJTz6eGvo/iq5sY9lLm
	 gj5TngBMRkDUa5v676b0Opbs+/+0C8ZNx+jo0EV5P7hBtqcpL04ICoywIMNxWlV2MCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237348;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lRaMqfg403E9Hr5UFxXtzOvAodv3K5XBE8Kmh1KKpcs=;
	b=ezQwvKEOG6KEHkeKbjs0IljqUDErARY6J9ut+ylkR4/Vm8NzCMt88OJodvuxiY1bnM08
	 UsJJXbRPfi2Vz/LVtfjRXh6dmsMVZSt7k0+FLpG0MHjHuMrdQft1yMJfokIP7RGlbAXNU
	 N0s792CkbZ2E7lXdiK+oCJu74ppBjXrQaWaKhOMfUH8eBdQwtZD4cawO9Uu6kcT6Mbuil
	 EpjiO2GZi1XJqlJrOWCuUnvtgVdzE88j/au860oOl6hAFLQrtxnoN+wgnqHFakOGMbakV
	 kAKXtQgNqlgHQBMcFItzRFhQB6vl9K9SsS48exnmiSAah83t/ExgOMsIpSvqRpNFhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8kgdh8R;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F708606A680;
	Mon, 14 Dec 2026 08:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F708606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8kgdh8R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797237349; x=1828773349;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lRaMqfg403E9Hr5UFxXtzOvAodv3K5XBE8Kmh1KKpcs=;
  b=L8kgdh8RLnP1TQwWZWNUToNnu0dd6S4g5uhrK1znql5xYDLxmYCFYNGp
   GsySV0sDzn4t5YqadpECmGGb4m/z05KjGVoNh3dv6b+SCkTNMpSB/vq5K
   qDVagrZrb/I6m7LBGAJBTo3OL2tdYye58sENXkpZD6ZsRsuMjOFc8hrQT
   r/pzrLv6E7b6ZYK9XbL6pmweEzZ5xhl+Jo/7RCNnjlMHbfxPy6Vfodtbs
   XbTBRvi9t1V084Rngea7jh5Ao5pJTJO345i2rnBaiMZyDOplrJ1r0cuRd
   LXSfYH5txDJYf/mNsSeEp+Ad7/LgVFQU9tWJz57ht9wDgbX4FO0H5rutD
   w==;
X-CSE-ConnectionGUID: aLHw4qIkSTSm3LT4KRPCQQ==
X-CSE-MsgGUID: RYdT5iKJThGX1ZrODFj2hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6126631"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6126631"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:35:48 -0800
X-CSE-ConnectionGUID: HelCL09NQL2N2yTZid6qvQ==
X-CSE-MsgGUID: COJTvIG4RZ6yYpqOtCW+LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18546524"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 00:35:46 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id E626499; Mon, 14 Dec 2026 09:35:44 +0100 (CET)
Date: Mon, 14 Dec 2026 09:35:44 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] usb: typec: ucsi_ccg: Add CC orientation sensing
 via GPIO
Message-ID: <ax-qYJjn6lJgJDPS@black.igk.intel.com>
References: <20261124-ucsi-ccg-cc-orientation-v3-0-73cd114e5393@oss.qualcomm.com>
 <20261124-ucsi-ccg-cc-orientation-v3-4-73cd114e5393@oss.qualcomm.com>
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
In-Reply-To: <20261124-ucsi-ccg-cc-orientation-v3-4-73cd114e5393@oss.qualcomm.com>

Him

>  static irqreturn_t ccg_irq_handler(int irq, void *data)
> @@ -1506,6 +1553,34 @@ static int ucsi_ccg_probe(struct i2c_client *client)
>  	if (uc->info.mode & CCG_DEVINFO_PDPORTS_MASK)
>  		uc->port_num++;
>  
> +	device_for_each_child_node_scoped(dev, fwnode) {
> +		struct gpio_desc *desc;
> +		u32 port;
> +
> +		status = fwnode_property_read_u32(fwnode, "reg", &port);
> +		if (status < 0) {
> +			dev_err(dev, "missing reg property of %pOFn\n", fwnode);

Are you going to fix the format specifier?

Thanks,

> +			return status;
> +		}
> +
> +		if (port >= CCG_MAX_PORTS) {
> +			dev_warn(dev, "invalid connector number, ignoring\n");
> +			continue;
> +		}
> +
> +		desc = devm_gpiod_get_index_optional(dev, "orientation", port, GPIOD_IN);
> +
> +		/* If GPIO isn't found, continue */
> +		if (!desc)
> +			continue;
> +
> +		if (IS_ERR(desc))
> +			return dev_err_probe(dev, PTR_ERR(desc),
> +					      "unable to acquire orientation gpio\n");
> +
> +		uc->orientation_gpio[port] = desc;
> +	}

-- 
heikki
