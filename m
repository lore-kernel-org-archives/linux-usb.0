Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855377;
	b=CJ34QJ7T9k1dhZXNn5k6MO7NEVm7jayoIhESBi0Y8X2WvUf7qIn2myIK5RX4n78fNJHi
	 Kn3jvR5WRWp7mUd8PfBxrw4f3+5sALxVV0rUCs12yt6BgwWDDLqf892B43rbZAsP05soc
	 ujnv1gQkPHrptbvvWgvkx/vlL63Nv/qbRmkfAGEOS0gf4GlAUi/kuzvMCdeeEXp+eMFJF
	 hITG1pBlMkvkOLX9CdO7YBbOSexrCBZMnA2c892OrhGR1/fVHlJG+EuVV5hruhiHg6R9r
	 BMr8XXakUMOMHoKoqo+taTxTcJcnXy7QvYhqJMCyfoolmx/zjDdi+0dtzPlPIeJjrUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5+G3aMAMF+gZkgJ3bTMJwO5IjLwIV4LrStEjH4Os72U=;
	b=dX26duiRujVbkoYiqGpPqoztamis0RmnEkORmrisFum2GrykEHw+a8m+q1KBHcNzJRyj
	 pq+wsWXnFtQaFXqu53yiPyGaYFknTwzifQjb55pqCPjjghYoODBydszHq8pywqdBQXx8k
	 EOjeEQyACd6CmxE4aZLaRAjWX9tO9eub1MU/9lBt5Iiw18XIFwNUbEu9PrQ8HqV9MX+Vu
	 LVd8CkNYfipNgrSrJlIy3ZmW7bzbu/7hR2+JbQD2FfWps9H2qbiv4bxiudP7/4OOqsgnN
	 Ywbnp7WAOD82JazQ8gXKstxNkFAiGUpNeyRVk9T3d3Y4EnK8CbtyaGfV4kMZ+TR+B/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPplKuJk;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F7D606A31A;
	Mon, 21 Dec 2026 12:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JPplKuJk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797855377; x=1829391377;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MkE/AzwZaQP7c7E3Re1gz5SXTHyaU+Ei7uZlt6aFgg0=;
  b=JPplKuJkYND0D5J/+3C7S6j8fqdlvj+U5bGqhZxpESOXnm9NKPoM3sPa
   plgjAmuSZZqR/mCKBZ4NQ+EGG3SDaXxkONG3lbJ5uRbs4SJsNK0rTqgqe
   xbnxoX09gI907IElt2u4HVycBm5OxuKTTS7bZwtCB0zCqXnBDLVF41mK+
   J7xoCQuEqu8Fxb+b/XRUKd6B4dIoSLKjI54j14RKfyUh4XrTHj5nVWppE
   qHSBm5hVR/z/Vhl1pXz1gotAKxhsdhy6W3KanI4oO4bA9Hj7nHB9Cxvh9
   LM9jKmskFWN6Omx23N2OGTphjMllQgLmbswUshLrmpSUi3Am8qyhg8UY0
   Q==;
X-CSE-ConnectionGUID: ZMtTLYKRR2etalyIVb1XZg==
X-CSE-MsgGUID: I0fxOBgTRTK9y0gHH7+RGg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="214422"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="214422"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:16:16 -0800
X-CSE-ConnectionGUID: Ukq5JxYzR3ySprTsKH2y/w==
X-CSE-MsgGUID: 7NAUgEegTDqSDAFkG0ojqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20422401"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 04:16:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 84D3E9B; Mon, 21 Dec 2026 13:16:13 +0100 (CET)
Date: Mon, 21 Dec 2026 13:16:13 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: ucsi: gaokun: Forward HPD low on
 physical detach
Message-ID: <aykYjdPm7GUN2jLg@black.igk.intel.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
 <179720998845.513.5825495359366609789.gaokun-hpd-v3-1@gmail.com>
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
In-Reply-To: <179720998845.513.5825495359366609789.gaokun-hpd-v3-1@gmail.com>

On Mon, Dec 14, 2026 at 09:59:49AM +0900, Lee Youngjoon wrote:
> Unplugging a USB-C to DisplayPort cable on the Huawei MateBook E Go
> can leave DRM reporting a connected display with its old EDID even
> after the Type-C partner has gone away.
> 
> The embedded controller can report no CC orientation, no mux and HPD
> low in a single update. gaokun_ucsi_port_update() then clears the SVID
> before gaokun_ucsi_handle_usb_mode() checks it. The DP-only check
> therefore drops the disconnect notification.
> 
> Remember the last HPD level reported to each bridge. If it was high,
> also report low when the same port reports a physical detach with no
> CC orientation and no mux. This avoids a second disconnect if the
> bridge already received HPD low while DP was still selected.
> 
> Fixes: 1c2b66a7d725 ("usb: ucsi: huawei_gaokun: support mode switching")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> No code change since v2. This is the independently applicable fix.
> 
> On the MateBook E Go, unplugging the USB-C end gave 02 00 in the
> right port's 0xd3 data. Without the fix, DRM still reported a
> connected display with a 256-byte EDID about 42 seconds later.
> With the fix, the bridge saw one low, the EDID cleared and the
> link clock stopped in both plug orientations. The fixed kernel
> also included a separate orientation change.
> 
> OpenAI Codex assisted with code, testing, log analysis and writing.
> 
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 6a9d50c1c11fbb16d1e36f063d2e5857f043140f..1fe3a18a5311ead711853531c7d0a38d5ef4b070 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -103,6 +103,7 @@ struct gaokun_ucsi_port {
>  	u16 svid;
>  	u8 hpd_state;
>  	u8 hpd_irq;
> +	bool hpd_connected;
>  };
>  
>  struct gaokun_ucsi {
> @@ -326,12 +327,17 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  	if (ret)
>  		dev_err(uec->dev, "failed to set mux %d\n", ret);
>  
> -	/* UCSI callback .connector_status() have set orientation */
> -	if (port->bridge && port->svid == USB_TYPEC_DP_SID)
> +	/* A physical detach can clear the DP SVID together with HPD. */
> +	if (port->bridge &&
> +	    (port->svid == USB_TYPEC_DP_SID ||
> +	     (port->hpd_connected && port->ccx == USBC_CCX_NONE &&
> +	      port->mux == USBC_MUX_NONE && !port->hpd_state))) {
> +		port->hpd_connected = port->hpd_state;
>  		drm_aux_hpd_bridge_notify(&port->bridge->dev,
>  					  port->hpd_state ?
>  					  connector_status_connected :
>  					  connector_status_disconnected);
> +	}
>  
>  	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
>  }

-- 
heikki
