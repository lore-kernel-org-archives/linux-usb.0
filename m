Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855428;
	b=rsETV9ttCjbPODvUr1J9N0902urvHlFyQqJqABTkInG0cBjoFaUNLbBRu8q0iHhuQSak
	 3ySoyPuqyR+4cgRz1HKwRvzhugS5szr7Gvu6ZvFAiZ4n4wGELcfRn7QkcbNC7FQeNmRp9
	 gM1PTWzeDBnTnm72R+fLxlPZe1nCgMPwZDA2WwQqAeHJ68X+oyfjLnYfTgVQLJQUzrwTh
	 DqT66hrur1VnLgPvS2MC9HT0m0NX9V8cmJc5+8kQKNznucfeyBeOBPbuH+aKiXTGyiYfP
	 I9i3zqRFmFkzrCu7UsvjF3YruQIPMjS5p7zvFDK6jYGXn1Svfv99BdqeUgyxahOkc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+GR3fnWlyQ0WRlUlKlfAe9ryaz8uhPnTh2QxH9b8e4w=;
	b=H53LAe1xKye7692n6cdory4312MX2rzGZYfswFN34ASVc1GmiBrdqmzERM8T+pGXBm4R
	 Bp+6cVlWXLdPZFiw015pZVuMciHKjY5qpAO65QG3UCOwfvbPq3X0bnKSeyq6UXNw2Peon
	 SmwJQlfllhlXO/zxA+YgUZa4ung4Idg+PSCJxe/IRYA/vBNSDNt1HYlmnaBxc9aeoS61S
	 uqZpOAs3d3zeQ7Ryzw/fWQabfxmfJmRI9h7H7NiPkP5sKmpV0z3PpcyqL8qiCKiIpBd5a
	 tET6C9E8iljfGTzYqLPDWfSSfgiUVUYC9RGG6eKxHflUEB3wIthy22xeJKZ03GsGh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VV8OipBo;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381BA606A31A;
	Mon, 21 Dec 2026 12:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VV8OipBo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797855428; x=1829391428;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=T5/fSp1sLZgaeFwC1wZSXVi6jTZ6/cWrNu3Pb9f27lw=;
  b=VV8OipBokeCPvGrMt8jWzFmpCur/4b8gQTW1pCpa0cwSqLPZOkQf4bRH
   AIgIX+51zeN0OVlBFVco8l5Sw/Z27+7CzRgMF8apHlUKLdijHRj36vfgp
   v2n6vUrL11WmU7fPP1lDukyx0aQwXWsDv2RF/eoAC5tILizEIlPBjzm8Q
   zdnn7kaxtLRdMRXQVGakzZKv1Za33cxcF/qlp1lJNLtHl7Mj800lixTAV
   JtioSh9esTyEBNkM1p6PrWl6oWQDS0fhYpwzVwOhNoXAhKcjoGCiHRvj0
   VLlJ+XIXAUxgChr+2R5dhLvkUeUBuxZjq1PtjQg/mapdZblAfZljKo5VO
   Q==;
X-CSE-ConnectionGUID: 1d8ETYFGR42e3/qjfkaEXg==
X-CSE-MsgGUID: zj7RxdNQQYKCps8Huo9KyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="214457"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="214457"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:17:07 -0800
X-CSE-ConnectionGUID: qZuotluST2SoZb0W2fqFkw==
X-CSE-MsgGUID: 0wMf0GZOTBG7MPp6IvrWKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20371150"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 04:17:06 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id DEBD59B; Mon, 21 Dec 2026 13:17:04 +0100 (CET)
Date: Mon, 21 Dec 2026 13:17:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: ucsi: gaokun: Forward HPD low on a
 switch to USB only
Message-ID: <aykYwM56KLuVtcww@black.igk.intel.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
 <179720998845.513.9107295685391571966.gaokun-hpd-v3-2@gmail.com>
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
In-Reply-To: <179720998845.513.9107295685391571966.gaokun-hpd-v3-2@gmail.com>

On Mon, Dec 14, 2026 at 09:59:50AM +0900, Lee Youngjoon wrote:
> The EC can describe a USB-only port with a valid CC orientation. If
> such an update carries HPD low immediately after a DP high, the SVID
> has already changed to USB_SID_PD, but the port is still attached.
> Neither the DP nor the physical detach path informs the HPD bridge.
> 
> Replaying 09 19 followed by 05 09 as the two EC bytes for one port
> leaves the bridge connected. Both reports have been seen separately
> on hardware. The transition between them was simulated.
> 
> Forward an explicit low in USB-only mode with a valid orientation
> if the bridge last saw high. Remember that low until the next DP high
> or detach so a subsequent DP low cannot repeat the disconnect. Keep
> forwarding the first DP low on a new attachment and repeated DP highs,
> including HPD IRQs.
> 
> Leave a USB report with HPD high and an attached port with no mux
> alone. Neither provides the explicit disconnect used here.
> 
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> This is the preventive follow-up to patch 1. The EC report alone
> does not tell us how long USB-only mode will last. A return to
> DP high after a USB-only low therefore reports a new connection.
> 
> The test sequence 09 19 -> 05 09 -> 09 09 -> 09 19 models DP high,
> USB-only low, DP low and DP high. The expected bridge notifications
> are high, low, high. The mux and PAN acknowledgement still run
> for each update. No USB 3 speed or PHY recovery claim is made.
> 
> OpenAI Codex assisted with code, testing, log analysis and writing.
> 
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 41 +++++++++++++++------
>  1 file changed, 30 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 1fe3a18a5311ead711853531c7d0a38d5ef4b070..56f6e73510fa631194897673521d7f9c00ca0c7b 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -104,6 +104,7 @@ struct gaokun_ucsi_port {
>  	u8 hpd_state;
>  	u8 hpd_irq;
>  	bool hpd_connected;
> +	bool hpd_low_in_usb;
>  };
>  
>  struct gaokun_ucsi {
> @@ -305,6 +306,33 @@ static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  	return idx + 1;
>  }
>  
> +static void gaokun_ucsi_notify_hpd(struct gaokun_ucsi_port *port)
> +{
> +	bool detached, usb_only;
> +
> +	detached = port->ccx == USBC_CCX_NONE && port->mux == USBC_MUX_NONE;
> +	usb_only = port->mux == USBC_MUX_USB_2L &&
> +		   (port->ccx == USBC_CCX_NORMAL || port->ccx == USBC_CCX_REVERSE);
> +
> +	/* A new partner must still get its first DP report, even if low. */
> +	if (detached)
> +		port->hpd_low_in_usb = false;
> +
> +	if (port->svid == USB_TYPEC_DP_SID) {
> +		/* A DP low may follow the same disconnect reported in USB mode. */
> +		if (!port->hpd_state && port->hpd_low_in_usb)
> +			return;
> +	} else if ((!detached && !usb_only) || port->hpd_state || !port->hpd_connected) {
> +		return;
> +	}
> +
> +	port->hpd_connected = port->hpd_state;
> +	port->hpd_low_in_usb = usb_only;
> +	drm_aux_hpd_bridge_notify(&port->bridge->dev,
> +				  port->hpd_state ? connector_status_connected :
> +				  connector_status_disconnected);
> +}
> +
>  static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  {
>  	struct gaokun_ucsi *uec = port->ucsi;
> @@ -327,17 +355,8 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  	if (ret)
>  		dev_err(uec->dev, "failed to set mux %d\n", ret);
>  
> -	/* A physical detach can clear the DP SVID together with HPD. */
> -	if (port->bridge &&
> -	    (port->svid == USB_TYPEC_DP_SID ||
> -	     (port->hpd_connected && port->ccx == USBC_CCX_NONE &&
> -	      port->mux == USBC_MUX_NONE && !port->hpd_state))) {
> -		port->hpd_connected = port->hpd_state;
> -		drm_aux_hpd_bridge_notify(&port->bridge->dev,
> -					  port->hpd_state ?
> -					  connector_status_connected :
> -					  connector_status_disconnected);
> -	}
> +	if (port->bridge)
> +		gaokun_ucsi_notify_hpd(port);
>  
>  	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
>  }

-- 
heikki
