Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413472;
	b=v7xWfKr7jFtz0PxGE5ZvBcUMix90Agzk6wPTfCKjvGqrsZOrtuwoJ40AI8i611Yy8e2r
	 6LFA6Ef7Y3DTR2iFh17b/LnUeHoiBBZOVnezGkrJ+A4ZBFU3L+NfjBWM7LHAuV5fcX/wr
	 JiHHTUUjawx8bWY1esibmRferbUZZbDt1vE6a/kQXj8CwIWoPPlO6t9+NV7Hmt+icBvgI
	 RN4d3CWou2CneBd4bawn0W6qwncpGFrb6MkU9w5zj14azrqbkZGx/GYvWPfEgZ5MlrUPy
	 k3B0dDpen5sOlTpXbnsIRmuK3kssqa4dBJ2HSX071jEjmwGuM0mYdYkjVqzER063KbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413472;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4BWQO5fxG/2bJvm8aobNjH8JKW7qV8t5Y3R+lhDiUD8=;
	b=chPeE5eDwTLCdzKev7GbmROdhKypJ89UfT5dh9n7kPQPb0U7N6MVkiQNpM0g2WXb8GjD
	 AaxGim3FceEX8lRpHAHHjuKwvVdNka1XvG5GyhqW3drC4n9xb9naks1UL1DXCk5j2rfxK
	 puMl0BwL5wHWfDcbTIbkWZj+KbSMH+SEsDBOoGjiBtLRV7yNxZXM/oLnhoC+49CbZzhMk
	 9w9oE2qev4ed+2Zduh6tKZYvxMYOPK+p/eaqm4Fyreu3QapfjnrA/mo29FelkJbu6FVuo
	 lXBHaaRm1g4SiZb8jBqQRWldno2/SR8DYWV7HTnarljDSkdW2xQCwWL717icYpBoAWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kWIBj2Li;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BBA606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kWIBj2Li
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413472; x=1828949472;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4BWQO5fxG/2bJvm8aobNjH8JKW7qV8t5Y3R+lhDiUD8=;
  b=kWIBj2LipQ/P3vVLXM8GjD3Vcs3tA/eJjpEgdUCYmK0KE7pZ4kbzJGQn
   7+BCU7AhUPm5/8+a1z5EbDSplXYmgkXXihEk2kGsmZ36+XTxQ/Xohv4jB
   qk/fKjmMMX31z9lnG9PXTrGMdpvz+xOEb8dbmqE0OnIAdS7n1vX6mzT4i
   LJHynPgz/081MU6sfEM+nMW0rRPJ5UKy78m95jJz5t7BqxlXR8YRcWeIH
   KB7IETrOKiStXibMJm+MgW/85hAdNkeumvLJ7T+rr1zCyWn9xWd5rP8Po
   PeUhmkAYskrXFzSGIW+VSWebDKBCwy4ggJD71uc0o9rweDmmA+M8atjBf
   g==;
X-CSE-ConnectionGUID: GQACa/LDQBGkl1SjI8gfAg==
X-CSE-MsgGUID: Xpqq6O40SmmS/DXlkptEHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6496626"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6496626"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:31:12 -0800
X-CSE-ConnectionGUID: 7Dt768MVQXipRwRROzu6iw==
X-CSE-MsgGUID: mRuwHPo5Tn+IG/YRCnr5LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19281509"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 16 Dec 2026 01:31:10 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id D99F599; Wed, 16 Dec 2026 10:31:08 +0100 (CET)
Date: Wed, 16 Dec 2026 10:31:08 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	=?iso-8859-1?Q?Ram=F3n_Jes=FAs_Miranda_Hern=E1ndez?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
Message-ID: <ayJaXPETQI6dwiUv@black.igk.intel.com>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>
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
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>

On Sun, Dec 13, 2026 at 05:05:59PM +0100, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> ps883x_retimer_probe() checks CONN_STATUS_0_CONNECTION_PRESENT and skips
> the reset sequence when the firmware has already configured the retimer,
> for example for a USB device the system was booted from. However, since
> commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off
> when not in use"), ps883x_reset() is called unconditionally right after
> that check, which asserts reset and disables the supplies even for a
> retimer that was deliberately left alone.
> 
> If the driver is built as a module and loaded after the root filesystem
> is mounted from a USB device on a Type-C port, this drops the link.
> 
> Only put the retimer in reset at the end of probe when it was not
> already configured. A configured retimer stays powered with in_reset
> left false (it is zero-initialized). The Type-C controller replays the
> current port state once it can acquire the retimer, so the first
> notification then either updates the configuration in place or, for a
> disconnected port, powers the retimer off as before.
> 
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Tested-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/mux/ps883x.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
> index 66072a08d3bde..5c5ab3b26b80c 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -497,10 +497,10 @@ static int ps883x_retimer_probe(struct i2c_client *client)
>  				ret = -EIO;
>  			goto err_clk_disable;
>  		}
> -	}
>  
> -	/* Keep the retimer in reset until a Type-C notification comes */
> -	ps883x_reset(retimer);
> +		/* Keep the retimer in reset until a Type-C notification comes */
> +		ps883x_reset(retimer);
> +	}
>  
>  	sw_desc.drvdata = retimer;
>  	sw_desc.fwnode = dev_fwnode(dev);
> 
> -- 
> 2.53.0
> 

-- 
heikki
