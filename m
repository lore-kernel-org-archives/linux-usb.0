Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731052;
	b=mImu6k4NcbrzR9M5cngopHJv58clG9JWTpvbQS6gJMUztN3ZoybpaEn8Lj5YXnbYmozb
	 n4UNEkYFUabjGd/JwBnm3Kk/oWe7fxZK8DusbOXqwW2xIdi7bOPyTENasMGUnIZD/TBl1
	 H6m2eN8PzhDBaO3bTYpqudM9gl4Gago5vXPW0WgizKTBzKm8wUi6Q0WZxod8Y2FCCqf1/
	 Jd6Iy41x+Jh3sRq9bgHKYCCBnicY0Idv0VIk6l6F0lStHpKX4xSl1hqGzq4OWzMrtvQdN
	 S2gkbl8v28YLLHdDHlEfeQx5KVo1ycbUr7ZzoqKMDPcfJD7wAJ/M/8WHaBTyupw+JTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731052;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MHYW9gz/bLlKBHc4OyPnloPdGhbYhjQbBDrWburQ9FA=;
	b=h9NqYlVnjc3Uyqw4LIOLPiDwvtpfsvUPYDwFRCfe0tjDlCIHos6AULMlUmpGR2jPANf9
	 lzziJ1i9bz/iOhGNWN6WAERSUbiJ63XK28eXsjBxf+cXWPvkqrV2lsLYAzWWjTL74sTPw
	 OJDO3tQi2oKAEU511W1fonaIC5gXuMy+5pnfyGYyWgZe2DdqKARenk/XXWqMcG5/Pc6Nn
	 yR7teafs73awLwJVzKeulJBM8yF6H4uAWdQOVxu5CRrkupet1RHaCPw1oX+t9qM6egb/4
	 JIgqDdhDvLHqRLys/BBNtvFRM6E5q3XutfwKxALfcEUetBTfsXAjGr0BXW4H3cQZlwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcFPnjKU;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55D3606A684
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 11:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55D3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TcFPnjKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731052; x=1828267052;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=MHYW9gz/bLlKBHc4OyPnloPdGhbYhjQbBDrWburQ9FA=;
  b=TcFPnjKU4/L9OV2dO9Nbp2gj7OJNM7VUYbH/oPuvMYjKgJF5VMDCcIjU
   dJiOqwOkSLg4mmVb35cKobmCtAo82ZDeTwux2wtEj51hKnsYCX3HqTrzc
   0uAE7fbLPdFFr1pcCrAZ82xj+/36xLmSe8MywZTgmi5xA8yv1A34CYL/V
   YiJrljg+IBM6Y7nyq+A/fr2x2WNuW4Qfoglui3KDNk8ueE8lfOvUUP/gQ
   5F+lkX662HUxrnyR13lDw9hxyRirIQOA5D6tbP/J/iA90ABHUBWyjBKo+
   VUwTYRnqm0DLULkIoQb5hnpTGVj9jgQw0PxqHowfC9mHuX0meapdrAikB
   A==;
X-CSE-ConnectionGUID: U1QFPglPQ0CtGk/Fv7Qmxw==
X-CSE-MsgGUID: P/GmMNWJRmWPsOgLLcqsCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5649538"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5649538"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:57:29 -0800
X-CSE-ConnectionGUID: Bb651+RFSC66sOZ3Bgi3gQ==
X-CSE-MsgGUID: q+JUsbhHTK2+mde1dWvR1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15264060"
Received: from nneronin-mobl1.ger.corp.intel.com (HELO [10.94.250.215]) ([10.94.250.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:57:27 -0800
Message-ID: <1182d8cd-3b2d-4542-9e2b-0e7a49f019c6@linux.intel.com>
Date: Tue, 8 Dec 2026 13:57:24 +0200
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO
To: Oliver Neukum <oneukum@suse.com>, mathias.nyman@intel.com,
 linux-usb@vger.kernel.org, gregKH@kernel.org
References: <20261207142536.41341-1-oneukum@suse.com>
Content-Language: en-US
From: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
In-Reply-To: <20261207142536.41341-1-oneukum@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 07/12/2026 16.25, Oliver Neukum wrote:
> The function is used in the SCSI error handling path. Hence
> both memory allocations must use GFP_NOIO.

You mention "both memory allocations". Should the command allocation
in xhci_disable_slot() for Etron hosts also be changed to GFP_NOIO,
or is there a reason that path is not affected?

Best Regards,
Niklas

> 
> Fixes: ddba5cd0aeff ("xhci: Use command structures when queuing commands on the command ring")
> Signed-off-by: Oliver Neukum <oneukum@suse.com>
> ---
>  drivers/usb/host/xhci.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
> index fc1b0a6b0429..ffab2744b288 100644
> --- a/drivers/usb/host/xhci.c
> +++ b/drivers/usb/host/xhci.c
> @@ -4233,7 +4233,11 @@ int xhci_alloc_dev(struct usb_hcd *hcd, struct usb_device *udev)
>  	int ret, slot_id;
>  	struct xhci_command *command;
>  
> -	command = xhci_alloc_command(xhci, true, GFP_KERNEL);
> +	/* Use GFP_NOIO, since this function can be called from
> +	 * xhci_discover_or_reset_device(), which may be called as part of
> +	 * mass storage driver error handling.
> +	 */
> +	command = xhci_alloc_command(xhci, true, GFP_NOIO);
>  	if (!command)
>  		return 0;
>  

