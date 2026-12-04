Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388716;
	b=0V5eBUi1bACGtP5EsVYBcsNtUX3iO7iHXWDARLyVxSTkb1zENkq3VI9xIZRlshe2X32u
	 AehxKdmsBRqmZvjwO/H+iPKxPZ1xvMSQcrgaamynIztzgysAkXYrojiMUaVQymJey45oT
	 8N0LGODYkz1xN1KTyh2NJfZgBSwOGDJaRyC6N1jhTQvW3E59eBtmcBpKdbK8nbi1A7Ojj
	 l7xvx13pTUn0gIDMwAgBQkZE8RzdCYmPHcxmOJRGs0z5tG6Y0fxg09NNaUgzGur4v+O6B
	 m582KEgrftGwqBtSZn54NTPA0WHAAYxHi391Ht2LTDyzePrD8rF/AGgeITdOZ5NAcSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XQ5ItEWekPz8HElvocrNp+FiS9amMHh4mIGJ8HzyRE0=;
	b=Ru9VnO5p9WeSS6IWuxZXabBwiLKZ+mTBhGipTfiiE/5bg+vNrJIiRvjLSuGJ7IHFMwTE
	 HxOdRrEHXmz3Zu2B39toMUPaEdAc3/dnWyPBirW3m4rkaO+/9ndjIJyhrFEN7Ul6VcFrO
	 OZGxvI22PtFuGodk4KeA//XBzqIsQ77DMJ5CvurfWMM5mzo1pm9aHlF5AbKU8wsc2Z534
	 w5vWIGxotCH/6dE3kcWv6h2I1g5IHKWXu0DK4+R7k4tLTJuUuXoQtut/0ZQh6AEXa3Edg
	 G1icb5QFT14vIl3leDUfIuzRlbEMJEYnOYpRM9GLyqIzOyOYB/bfJkg7PGkq8WYX6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+bVPQcD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F33E606A32C;
	Fri,  4 Dec 2026 12:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F33E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+bVPQcD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388716; x=1827924716;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XQ5ItEWekPz8HElvocrNp+FiS9amMHh4mIGJ8HzyRE0=;
  b=E+bVPQcDdy31VIt4ytNSnSgyQnsNDtG2qpRf1zGbn4liLLdrGBvtFoxN
   hLMKMDEEsoNFiUy8MpTymNR1KcHvtHdSrpF0rm63gOkZfb+U2GtNgvdTd
   PAT2gkIyPyVGEDS2umlOgk1FLzWy0Z5jwvYQ+CRWDxLxnSDKRIgkqdWqW
   ChJu9JgzNAiFq8KxsMZybKn8peG1bme0ThFPIGWBj3JWnJpieg+D8iwGc
   7Am7LdPDGUagbz2S09Gp6urwEjnTrOhEj+E414hTpQgmrpf403CNeEN1d
   CM/bCYTF37mKnRDahSfxKkdwpoiRHUkHYmBnhk/m285Hw9YhTxvGEUmzu
   Q==;
X-CSE-ConnectionGUID: VsCRxcK2R92i5knuRjHAfw==
X-CSE-MsgGUID: ajuYZtx3T/yQONqLg3bDxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5474428"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5474428"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:51:55 -0800
X-CSE-ConnectionGUID: g7hZfwJGRxCK7XVy4FjPiA==
X-CSE-MsgGUID: cuTDye7UTLCw+v3Y/cMYgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14327481"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa002.fm.intel.com with ESMTP; 04 Dec 2026 04:51:55 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3D45C98; Fri, 04 Dec 2026 13:51:53 +0100 (CET)
Date: Fri, 4 Dec 2026 13:51:53 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	ChiYuan Huang <cy_huang@richtek.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: rt1719: unregister the partner on remove
Message-ID: <axK3adybKXTafh1I@black.igk.intel.com>
References: <20261202173436.3634770-1-congnt264@gmail.com>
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
In-Reply-To: <20261202173436.3634770-1-congnt264@gmail.com>

On Thu, Dec 03, 2026 at 12:34:36AM +0700, Cong Nguyen wrote:
> typec_unregister_port() does not unregister a partner registered by the
> driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
> live after remove() returns, and its handler can register a new partner
> on the unregistered port.
> 
> Disable the IRQ and unregister the partner in remove().
> 
> Cc: stable@vger.kernel.org
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> Changes in v2:
> - Add Cc: stable (Heikki Krogerus).
> 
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

-- 
heikki
