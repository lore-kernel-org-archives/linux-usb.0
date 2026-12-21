Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859632;
	b=SehZpjHqYLtMIAyT99VKhLaVm8QUTQljpiT+7h0hJPo+/io1GDRLQj6c9qCkZ73AdoFn
	 9Wlap9WhricXWDvchUt4u5NsZwbhUlNvkttkdsLicjRIKl3vXEXE/968mNy5FGUPVb/K/
	 EusBQuGWWu6efAvsWqV+nwJuydPBJnhMaXgj8OCUovkSUkDyusyYoDxfd2yyrJYWnpyMD
	 dB7Hi5ZEivSaOwZe9GKi9CmhqKsDv8Oscqhu2PAyrcw/qtmkYG2XLckAN1mdOPgfnFCYk
	 6gdIZWnDTl0Jrvv6C+XRtpHwqIb9ly5XgihBoIhqbqqCZ1G2+HYvYrKBPDNyc3DhvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859632;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=x3vGb5bLOTMOF1RYFvwfFuTOV00Y5dXAMNSMsivsAbQ=;
	b=TXoE1z7fUjd5tCyyfORygD8881GRz0ijeaz+trdFnypp1FF+6NovrdEPdprWoC4YGVn4
	 od5rw4tNflgRdjP3w8Tz79LEbOJmPvsjCodD/p6iTM8NXqJShA2xHad2Tro8wYbwS0cTu
	 JEMAIrJgxiURz0vSfQjqEpdc5rleh3pDDrkW6ewquvMINK0Eei5+zjvcUoJs9AGwKaijK
	 cNGDHdDOUH/I+SEo8Dm3URrxetZxBTIj+TdgJFDDO2HtmcGS8JkHFqPheJ+paUOFSUTr+
	 IkOhClijfRgYLcBY7LFgeo++lD8YMTAwxNzEbsineXOrc3Gl5hDdInkBgUF+nN2ldWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9WH74pn;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4DF606A333;
	Mon, 21 Dec 2026 13:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9WH74pn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797859632; x=1829395632;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=x3vGb5bLOTMOF1RYFvwfFuTOV00Y5dXAMNSMsivsAbQ=;
  b=n9WH74pnMNWJwQKdd9YpwvOf3PSqJdYcNRq9n1mY1BhfH2kfgeCF80Sl
   Ys+jzKrm32aESTT8s32bIMjth3B7Zc4XRTQz3lWsN2679Wh4kxJgGYn14
   VAP/crV8+8fe3IWuufLB5l+KA/Y1qyj4B/dcN4M3eDo/g24I3lZS3rpKZ
   0s+x4zoCy6ar730qqeuBOgqd0z4q3uovMv26RH5iaRGXtdlTB2+0EhgmW
   5/oJeDkBVLc5rKcQRfgbW0Y6Z6VMPYNdTQffgcNWsfQm0rTrz2R/Cc7yO
   5lsvihp7odK+pLv24v3iiOquMLgKUKa/FsZt36E9d2AMQr/pskLNoZl4v
   Q==;
X-CSE-ConnectionGUID: zOn7bHxNQqKJMQjFGCq0Tw==
X-CSE-MsgGUID: +bZRRyRgSwOvoUSN5hLYuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6828284"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6828284"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:27:11 -0800
X-CSE-ConnectionGUID: b81kjdM5R76YeCWNxbVWkA==
X-CSE-MsgGUID: Fy6ECZI4RB2HxZ9FleKLpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18626358"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 05:27:09 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id C26D899; Mon, 21 Dec 2026 14:27:07 +0100 (CET)
Date: Mon, 21 Dec 2026 14:27:07 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Josh Pozzolo <sweatshopking@gmail.com>, linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
Message-ID: <aykpKweg8E9AuAZw@black.igk.intel.com>
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>

On Sat, Dec 12, 2026 at 09:10:59PM +0000, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.
> 
> Write a disconnected state and wait 10 ms before the real configuration.
> 
> sweatshopking reported the problem on the same machine and proposed a
> similar fix.
> 
> Written with the help of an AI coding assistant (Claude).
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---
> 
> Notes:
>     Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
>     stabilizing delay on power-up". The tests below already had his delay:
>     it does not fix the reversed case on its own.
>     
>     Changes in v2:
>     - Rebased on top of Jens' patch.
>     - Put the retimer back in reset if clearing fails (sashiko).
>     - Added Jens' Tested-by.
>     - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjesusmiranda@gmail.com/
>     
>     Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
>     at 10 Gbps, with the delay as a module parameter:
>     - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
>       10 ms, 1/1 with 1 ms
>     - reversed, port 0: 0/1 without, 1/1 with
>     - normal orientation: works with and without
> 
>  drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)

I can't apply this. Can you please rebase.

Thanks,

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
> index 9c0a78e19546..988c7a6b259e 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
>  			    int cfg1, int cfg2, bool reset)
>  {
>  	struct device *dev = &retimer->client->dev;
> +	unsigned int reg;
>  	int ret;
>  
>  	if (reset) {
> @@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
>  		ps883x_release_reset(retimer);
>  
>  		retimer->in_reset = false;
> +
> +		/*
> +		 * Start from a disconnected state. Without it, a USB 3
> +		 * device plugged in with the reversed orientation is not
> +		 * detected.
> +		 */
> +		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
> +			ret = regmap_write(retimer->regmap, reg, 0);
> +			if (ret) {
> +				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
> +				ps883x_reset(retimer);
> +				return ret;
> +			}
> +		}
> +
> +		fsleep(10000);
>  	}
>  
>  	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
> -- 
> 2.43.0

-- 
heikki
