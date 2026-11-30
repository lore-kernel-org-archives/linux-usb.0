Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045373;
	b=wd9UqtW3yaSzC8agfpKc8BHS0+XDa4i0z+dfG0Mr7DrJ7uv1Uq+eZU8cuRbVyPNqXWHi
	 YONVbZ+9rC1ccwcUhTDMPUD8uRrzBcp/vxwNW69pWsP9Kz5ezgvUdgbW43qVzNNv6WF/3
	 3zLlZ74o4HCl2POaqRUHvOfJU7IXZ6dqswdZyCE8QqS4BBlTJGbiAM23MNGnFuno34Yal
	 bNTTEX2TGO1FQeTcs77HiE93mcv7d4z3GqtjOtNFap+nw4Yc6FLkjUFniIFedRMVNrHdY
	 wZqS9YJd/dHn1wEFaxhpNQAajhlu/A8XZs/m8nlrZ1Ge+fokxE6kJU523TStre4+zVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045373;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wuwKyZf9RwFqliuVaeladWcS9KT8NRcppeSxPeIgI6Q=;
	b=phhSBJy5boUem7h4FQ8nWDC73D2+JxZCMsSEvJfevol81CpEIooOnWrGAtYHiu9rrVVI
	 lQdJxlcaKAKj5p2BqEKg6j8nv8AhMABjPGra4NAyG7U0iczPrQuWPL70PrM3OY1w+kpHU
	 8ORUZ2C7RgM5npwJ1Y9iS8IVm4eO57494DDF1+zwLAOf/4eI3i8r5koL98JOpP3X90Lcj
	 Je8BZmhHDtzC3lnMtWYXJOp+zU4xRN0WAuYg6c79s/iyhGrcE23sEQ8t5KUjtoNSKS7Cu
	 tkWiSQt0KIiz9lwNMXGBCkM0kvt/K5l/1RdE2mdCm1Ngfqs9P6YHBFXcqkOo72rMiOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJYInqR2;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E36606A31C;
	Mon, 30 Nov 2026 13:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E36606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJYInqR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796045372; x=1827581372;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wuwKyZf9RwFqliuVaeladWcS9KT8NRcppeSxPeIgI6Q=;
  b=WJYInqR2/y81jr08vLyRb7aW4Hn9GN2DdbhZv1Way9beAcmmlMbTCYx/
   UpSfZr/s4Rp/peiwLinIoTDlKC3RFYeOQMqHktG4nFjOd695MJlHi/0jK
   zWhXjf2K4lwnixzDy9/1LQtc54R1lyu3zGaU2tmHXbEQ50TkXKg1tuy9j
   3Z6QcKTvqcUWw7vWGwEJArAcVVBzmXu351iZ5wUMkHsrm6vX8ZN4bPDPY
   oKBDCrwNnKyK2fgP/dUpDnxgi9+oxgbN2eUMPcnIT77QaV/SghfBeVfzF
   FAmf1W6qQoY+B5VV0ecnt5mmxL4dvl3ZRhYhDt7vjFhEzDfHv6XLvAcCw
   w==;
X-CSE-ConnectionGUID: cRkXdH09R82YEP1PMnMa1g==
X-CSE-MsgGUID: +CWzw0dNSYGBR2pQxydq0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4838288"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4838288"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:29:32 -0800
X-CSE-ConnectionGUID: N8mS9Px+RFeyeOtaxtV5ZQ==
X-CSE-MsgGUID: EMdLlqzMQAyct0KiuuwAxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13246181"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 05:29:30 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3A2A899; Mon, 30 Nov 2026 14:29:29 +0100 (CET)
Date: Mon, 30 Nov 2026 14:29:29 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/2] usb: typec: ucsi: gaokun: Distinguish empty
 updates from EC errors
Message-ID: <aw16OaCGA0UL2oGC@black.igk.intel.com>
References: <CA+m4KrA14J-3ovbau1EGjvwc1R4Maya3wzqD+n-_khotDhcRFQ@mail.gmail.com>
 <CA+m4KrCZLr77+p4afs28pKy11GOVTbLmKyqHmPOpD38Lvodsmw@mail.gmail.com>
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
In-Reply-To: <CA+m4KrCZLr77+p4afs28pKy11GOVTbLmKyqHmPOpD38Lvodsmw@mail.gmail.com>

On Thu, Nov 26, 2026 at 02:31:51AM -0500, Lee Youngjoon wrote:
> A failed port-register read returns the same sentinel as an empty update
> mask. The USB notification handler then acknowledges an update even
> though it has no valid register contents. Refresh also overwrites the
> port count that bounds the array allocated at probe.
> 
> Check the initial port count against the register layout and retain that
> count for the lifetime of the device. Reject inconsistent counts and
> out-of-range mask bits before updating a port. Return a connector number
> for a valid update, zero for an empty mask, or a negative error.
> 
> Keep the empty acknowledgment for a genuine USB event. When handling a
> connector timeout, consume an update only if it belongs to that connector.
> 
> Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Please add CC stable:
https://docs.kernel.org/process/5.Posting.html#sending-the-patch

Thanks,

> ---
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 55 +++++++++++++--------
>  1 file changed, 35 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab9..d4c66de48 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -273,23 +273,29 @@ static void gaokun_ucsi_port_update(struct
> gaokun_ucsi_port *port,
>  	spin_unlock_irqrestore(&port->lock, flags);
>  }
> 
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +/* Return a one-based connector number, zero for an empty mask, or an errno. */
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {
> -	struct gaokun_ucsi_reg ureg;
> +	struct gaokun_ucsi_reg reg;
>  	int ret, idx;
> 
> -	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +	ret = gaokun_ec_ucsi_get_reg(uec->ec, &reg);
>  	if (ret)
> -		return GAOKUN_UCSI_NO_PORT_UPDATE;
> +		return ret < 0 ? ret : -EIO;
> +	if (reg.num_ports != uec->num_ports)
> +		return -EIO;
> 
> -	uec->num_ports = ureg.num_ports;
> -	idx = GET_IDX(ureg.port_updt);
> +	if (!reg.port_updt)
> +		return 0;
> +	if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
> +		return -EPROTO;
> 
> -	if (idx < 0 || idx >= ureg.num_ports)
> -		return GAOKUN_UCSI_NO_PORT_UPDATE;
> +	idx = expected >= 0 ? expected : GET_IDX(reg.port_updt);
> +	if (idx < 0 || idx >= uec->num_ports || !(reg.port_updt & BIT(idx)))
> +		return -ENODATA;
> 
> -	gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
> -	return idx;
> +	gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
> +	return idx + 1;
>  }
> 
>  static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> @@ -324,20 +330,20 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>  	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
>  }
> 
> -static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
> +static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
>  {
> -	int idx;
> +	int num;
> 
>  	if (!uec->ucsi->connector) { /* slow to register */
>  		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
>  		return;
>  	}
> 
> -	idx = gaokun_ucsi_refresh(uec);
> -	if (idx == GAOKUN_UCSI_NO_PORT_UPDATE)
> -		gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if no update */
> -	else
> -		gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
> +	num = gaokun_ucsi_refresh(uec, expected);
> +	if (!num && expected == GAOKUN_UCSI_NO_PORT_UPDATE)
> +		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	else if (num > 0)
> +		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
>  }
> 
>  /*
> @@ -366,10 +372,13 @@ static void
> gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
>  {
>  	struct gaokun_ucsi_port *port;
> 
> +	if (idx < 0 || idx >= uec->num_ports)
> +		return;
> +
>  	port = &uec->ports[idx];
>  	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
>  		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
> -		gaokun_ucsi_usb_notify_ind(uec);
> +		gaokun_ucsi_usb_notify_ind(uec, idx);
>  	}
>  }
> 
> @@ -383,7 +392,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
>  	switch (action) {
>  	case EC_EVENT_USB:
>  		gaokun_ucsi_complete_usb_ack(uec);
> -		gaokun_ucsi_usb_notify_ind(uec);
> +		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
>  		return NOTIFY_OK;
> 
>  	case EC_EVENT_UCSI:
> @@ -411,8 +420,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
>  	int i, ret, num_ports;
>  	u32 port;
> 
> -	gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +	if (ret)
> +		return ret < 0 ? ret : -EIO;
>  	num_ports = ureg.num_ports;
> +	if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) / 2)
> +		return -EINVAL;
> +	uec->num_ports = num_ports;
> +
>  	uec->ports = devm_kzalloc_objs(dev, *uec->ports, num_ports);
>  	if (!uec->ports)
>  		return -ENOMEM;

-- 
heikki
