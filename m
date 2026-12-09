Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796465;
	b=WTnXYb9BF85a3RgnVnblhne160bIOPE0M+Qpv1B9Viat+rIuMOgymlJzc9KRD4fWryZC
	 +i3jbVNBrfA7RcO/Cz/iBww6Qgr/dTpKEyzHJECoFjfZTPo69jJNc5ayd4aksrCnFTj05
	 Ml1kGWtHtNFOcd4rfZC4mca8AWeZrO407faWZzgNtgjheD3mnTLdygpFoTFu1TZvUQjqq
	 wN8cvvXnP63hCLqeXgv2Fu+u8YB3Xq2x4vSM0Q/ZIwMNfjSw3qnFk+2WPkXdkkv0gbVRp
	 3rmKGjK5lnSdFXwv4PJvVVY/oAWpjtEKozDsPLruTe1iT9yX7DUcogIWI/J+qpdR/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tRKfC6VOg8iwN8uclZXX/KDoOG4zFGHVbSiMzQtY+wA=;
	b=Iky72tPc+GZ3sYQSnrzzz2TskrHsmtR36R3Zt3kIjxTqGDpp31M+qoDjE3RpVrZvAsPK
	 PK5Y7+agoG3EIafgiyOCFVM3TwxZCey13nFTAC/1H2FSLxFqx3+UIdueWezV3iTQ7zBo8
	 mVCZUFa+rEd443vfRMzcoLzhALZih1+STE26sYoaLjTPA41oNNxuz9cbKglwwVgEfwdfu
	 pBzjuoQ0i/X2axXsT8MTZ6twtlvf2qrf9PXy8EymElHDvt1FC1J8+L3JHyTO9uriHlkCF
	 WkCrUk5cDl61joUJtUhRJoQoJE+1fE/V7ecdzX9EbctoZSunvlE7mbDKJQEVrqL7Avw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mh9eBoGJ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C61606A320;
	Wed,  9 Dec 2026 06:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C61606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mh9eBoGJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796464; x=1828332464;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tRKfC6VOg8iwN8uclZXX/KDoOG4zFGHVbSiMzQtY+wA=;
  b=mh9eBoGJf0KGbNWl27BATPfeoZtpf2yAzuWw4TBWdAzZaTLsxk7ofB45
   hxWKpzoYuZB7HJ3U45Ht+sCoOVzGx+v1EekOdWqtfE7rOZJB4l1AE2YnS
   fhQkLidyZf4XT9Kl6HradOUFIBZi2qcg4XlgjbUs1PMOvDHZ59ofQGc+Y
   LLZMob//Z8J+7dAIg8kPENeHtb/5yUZybIMHV4tFujTBoc9FdLQHLMNpz
   qN4GxqGN0WSnGGIWrGFT7D5eLzXjVCn4Bj7dyEJOD+NkpVrn3HIEE+afL
   MiZ73h4/49vGYI+TKGDZ/gyXIZ9oPfmXl7znHeBIj9scQ3bjVkT4525uU
   Q==;
X-CSE-ConnectionGUID: paNmzwa5RC+xACx3DD0Olg==
X-CSE-MsgGUID: OJ9zCDSxQ9maMBGzpJxgmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5863216"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5863216"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:07:44 -0800
X-CSE-ConnectionGUID: 6j+VUqE1QbCjka423lpmiw==
X-CSE-MsgGUID: kgBHyd2vTUSU0DjrfGV+/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6681708"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 22:07:41 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 2A34D99; Wed, 09 Dec 2026 07:07:40 +0100 (CET)
Date: Wed, 9 Dec 2026 07:07:40 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sven Peter <sven@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Message-ID: <20261209060740.GB210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205083342.4009278-6-chunfeng.yun@mediatek.com>

Hi,

On Sat, Dec 05, 2026 at 04:33:30PM +0800, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This creates a direct dependency on the internal struct bus_type
> tb_bus_type in icm.c. When icm.c is modularized, this would require
> exporting tb_bus_type to other modules, leaking subsystem core internals.
> 
> Encapsulate this bus traversal inside domain.c as tb_domain_complete_rpm().
> This keeps tb_bus_type private to domain.c and eliminates the need to
> export the bus structure.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> new patch
> ---
>  drivers/thunderbolt/domain.c | 24 ++++++++++++++++++++++++
>  drivers/thunderbolt/icm.c    | 17 +----------------
>  drivers/thunderbolt/tb.h     |  1 +
>  3 files changed, 26 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/thunderbolt/domain.c b/drivers/thunderbolt/domain.c
> index 24611f05b3cd..075e0f8af1e8 100644
> --- a/drivers/thunderbolt/domain.c
> +++ b/drivers/thunderbolt/domain.c
> @@ -881,6 +881,30 @@ int tb_domain_unregister_unplugged_xdomains(struct tb *tb)
>  	return ctx.n;
>  }
>  
> +static int complete_rpm(struct device *dev, void *data)
> +{
> +	struct tb_switch *sw = tb_to_switch(dev);
> +
> +	if (sw && sw->tb == data)
> +		complete(&sw->rpm_complete);
> +
> +	return 0;
> +}
> +
> +/**
> + * tb_domain_complete_rpm() - Signal runtime resume completion for router and below

Since it is now exported we should name it better. Perhaps
tb_domain_pm_runtime_complete_switch() (or if you can figure shorter name
that's even better). Something that follows the naming for PM core as well.

> + * @tb: Domain the router belongs to
> + * @sw: Router to complete runtime resume
> + *
> + * Signal @sw and routers below for rpm_complete because
> + * tb_switch_remove() calls pm_runtime_get_sync() that then waits for it.
> + */
> +void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw)
> +{
> +	complete_rpm(&sw->dev, tb);
> +	bus_for_each_dev(&tb_bus_type, &sw->dev, tb, complete_rpm);
> +}
> +
>  int tb_domain_init(void)
>  {
>  	int ret;
> diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
> index a295a5e6cc9c..f2c387d226f0 100644
> --- a/drivers/thunderbolt/icm.c
> +++ b/drivers/thunderbolt/icm.c
> @@ -2068,28 +2068,13 @@ static void icm_unplug_children(struct tb_switch *sw)
>  	}
>  }
>  
> -static int complete_rpm(struct device *dev, void *data)
> -{
> -	struct tb_switch *sw = tb_to_switch(dev);
> -
> -	if (sw && sw->tb == data)
> -		complete(&sw->rpm_complete);
> -	return 0;
> -}
> -
>  static void remove_unplugged_switch(struct tb_switch *sw)
>  {
>  	struct device *parent = get_device(sw->dev.parent);
>  
>  	pm_runtime_get_sync(parent);
>  
> -	/*
> -	 * Signal this and switches below for rpm_complete because
> -	 * tb_switch_remove() calls pm_runtime_get_sync() that then waits
> -	 * for it.
> -	 */
> -	complete_rpm(&sw->dev, sw->tb);
> -	bus_for_each_dev(&tb_bus_type, &sw->dev, sw->tb, complete_rpm);
> +	tb_domain_complete_rpm(sw->tb, sw);
>  	tb_switch_remove(sw);
>  
>  	pm_runtime_mark_last_busy(parent);
> diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
> index 9158b8f3580f..d6c188922ca1 100644
> --- a/drivers/thunderbolt/tb.h
> +++ b/drivers/thunderbolt/tb.h
> @@ -797,6 +797,7 @@ int tb_domain_disconnect_xdomain_paths(struct tb *tb, struct tb_xdomain *xd,
>  				       int receive_path, int receive_ring);
>  int tb_domain_disconnect_all_paths(struct tb *tb);
>  int tb_domain_unregister_unplugged_xdomains(struct tb *tb);
> +void tb_domain_complete_rpm(struct tb *tb, struct tb_switch *sw);
>  
>  static inline struct tb *tb_domain_get(struct tb *tb)
>  {
> -- 
> 2.45.2
