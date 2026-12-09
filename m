Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796226;
	b=yxKfI7MmPpH205ihOvnU4+BWfb343VtQpfDJXhKbgsmIDMhPGJPebI/kl+7kJjnnzFCe
	 8Xe2sj04Q7uBlwmeKv0EW8x8we7w19tz5s82ovePyX5rdoNPgDK7WzOogL75efr79iW6J
	 Vffz+67kBM98/L7LpJW0l8C+tnsm0Bv1deGg1qqM2Ca1zlnX1PRIP6Kifv0Gx4lbp4U7N
	 QBL0mNyZuAoU9DfdnTP3BejSCa07MyWm+3ibtLBuhK6E6ELPTiFVySahFhgAOYqp8HGDJ
	 q+zRmQv2dy7ifrDpEv/0jFxm66bMigbnGA2DcKDsQFh6YnY+IDg2Bx/zWXI6Um5eGOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cY/evqMf9U7gDOXtmfx49m9A8OCS3bxISqbnScarhaQ=;
	b=z6ygWm4mcrDbNhj6gz/8iquZtwytTFn+4ix11ahurGB5LlGRh+KsaUpp0ooSxgTkP52R
	 a2ZdQXvOw6z7F7rf4mTM7KvfiW8fiHIhzoplHavfSk7zetfBKvO2txIE2EKLgulDOidcq
	 TqJ4QjjBWgAcr12vzrNflpcNVoWcC77598eJ5Qd5wP3XHnpoqbR/8FCcMZLAcmmqUDNg9
	 5Cumtdzq5MnG8Mdln4ZnVqfiDo6WLlvMpyVPLU0mrn+JLOqKRP95K3b7DWii1PIwIiFBE
	 RAWFQaf5LFsuwvjOgKjZ7GjtR476WqyI2PDF44TzRJEFL+9xiAB1JZrKvHv4clWvYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbDaD2ws;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E977606A31D;
	Wed,  9 Dec 2026 06:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E977606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fbDaD2ws
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796226; x=1828332226;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cY/evqMf9U7gDOXtmfx49m9A8OCS3bxISqbnScarhaQ=;
  b=fbDaD2wsGZVF3OZDKaU71qAVj+NFzRS4COVPAITZJIXcBrbiyqQNOgyx
   ZyI5gH/jPs0b359iPHO+dgdEb1d71Ey+pH6a8ER+z92tJMIblY/fBxAnp
   gKPYqLhv5x29VMF1MSFKoqikiAddmnnHmbspAMb5JbRDB97T/ACpbPV5x
   OlW3et+8RsaVl9eJC8Fz2r5Ee9E0t2inMyQRwFLgv0vGnvXJJay0t6PIu
   JS9FPSZ14XQ2gB0+4GTIn7CX91TQnltbo2itoPWNDdI9oSms60hBFyUPR
   SGjvjOZIF0LOenv37MNNruXJccxTiTjub9rezRJorhlHEM0hqbrOs5PST
   A==;
X-CSE-ConnectionGUID: LLpf7W8gTk+6rvPpJN0BDg==
X-CSE-MsgGUID: 48gABqIATM6keLDyzk6g3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5663244"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5663244"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:03:46 -0800
X-CSE-ConnectionGUID: WAAMz7LnRBG/g7U1yXxiYQ==
X-CSE-MsgGUID: 4lFLkoxLQrqwcnDt1f53aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15781631"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 22:03:42 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 476B599; Wed, 09 Dec 2026 07:03:41 +0100 (CET)
Date: Wed, 9 Dec 2026 07:03:41 +0100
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
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Message-ID: <20261209060341.GA210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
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
In-Reply-To: <20261205083342.4009278-5-chunfeng.yun@mediatek.com>

Hi,

On Sat, Dec 05, 2026 at 04:33:29PM +0800, Chunfeng Yun wrote:
> Currently, tb_is_switch() and tb_to_switch() are inline functions in
> tb.h that directly inspect dev->type == &tb_switch_type. In addition,
> pci.c has an open-coded child router lookup in
> icl_nhi_is_device_connected() that calls tb_is_switch().
> 
> This directly exposes the internal struct device_type tb_switch_type to
> outside files. In preparation for modularizing PCIe NHI and ICM support
> into a separate module, this would require exporting the internal
> tb_switch_type structure to avoid modpost undefined symbol errors.
> 
> Encapsulate router type inspection entirely within switch.c:
> - Move tb_to_switch() out-of-line into switch.c.
> - Move the child router check from pci.c to switch.c as
>   tb_switch_has_children().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This is great stuff. Few minor comments below.

> ---
> new patch
> ---
>  drivers/thunderbolt/pci.c    | 17 +----------------
>  drivers/thunderbolt/switch.c | 33 +++++++++++++++++++++++++++++++++
>  drivers/thunderbolt/tb.h     |  9 ++-------
>  3 files changed, 36 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
> index 11543bcb5634..c1f9ed93c364 100644
> --- a/drivers/thunderbolt/pci.c
> +++ b/drivers/thunderbolt/pci.c
> @@ -324,21 +324,6 @@ static const struct tb_nhi_ops pci_nhi_default_ops = {
>  
>  #define ICL_LC_MAILBOX_TIMEOUT	500 /* ms */
>  
> -static int check_for_device(struct device *dev, void *data)
> -{
> -	return tb_is_switch(dev);
> -}
> -
> -static bool icl_nhi_is_device_connected(struct tb_nhi *nhi)
> -{
> -	struct tb *tb = dev_get_drvdata(nhi->dev);
> -	int ret;
> -
> -	ret = device_for_each_child(&tb->root_switch->dev, NULL,
> -				    check_for_device);
> -	return ret > 0;
> -}
> -
>  static int icl_nhi_force_power(struct tb_nhi *nhi, bool power)
>  {
>  	struct pci_dev *pdev = to_pci_dev(nhi->dev);
> @@ -435,7 +420,7 @@ static int icl_nhi_suspend(struct tb_nhi *nhi)
>  	struct tb *tb = dev_get_drvdata(nhi->dev);
>  	int ret;
>  
> -	if (icl_nhi_is_device_connected(nhi))
> +	if (tb_switch_has_children(tb->root_switch))
>  		return 0;
>  
>  	if (tb_switch_is_icm(tb->root_switch)) {
> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
> index d22d8db8f890..0388c20c574a 100644
> --- a/drivers/thunderbolt/switch.c
> +++ b/drivers/thunderbolt/switch.c
> @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type = {
>  	.pm = &tb_switch_pm_ops,
>  };
>  
> +/**
> + * tb_to_switch() - Return a router pointer from a device
> + * @dev: Device to check
> + *
> + * Return: Pointer to &struct tb_switch if @dev is a router, %NULL otherwise.
> + */
> +struct tb_switch *tb_to_switch(const struct device *dev)

This should be without const because we return non-const pointer.

> +{
> +	if (tb_is_switch(dev))
> +		return container_of(dev, struct tb_switch, dev);
> +

Drop the empty line as it was originally.

> +	return NULL;
> +}
> +
>  static int tb_switch_get_generation(struct tb_switch *sw)
>  {
>  	if (tb_switch_is_usb4(sw))
> @@ -3904,6 +3918,25 @@ struct tb_port *tb_switch_find_port(struct tb_switch *sw,
>  	return NULL;
>  }
>  
> +static int check_for_device(struct device *dev, void *data)
> +{
> +	return tb_is_switch(dev);

Should we also count for XDomains, does that matter?

> +}
> +
> +/**
> + * tb_switch_has_children() - Check if router has any child routers connected
> + * @sw: Router to check
> + *
> + * Return: %true if there is at least one child router connected to @sw.
> + */
> +bool tb_switch_has_children(struct tb_switch *sw)
> +{
> +	int ret;
> +
> +	ret = device_for_each_child(&sw->dev, NULL, check_for_device);
> +	return ret > 0;

You can get rid of ret:

	return device_for_each_child(&sw->dev, NULL, check_for_device) > 0;

> +}
> +
>  /*
>   * Can be used for read/write a specified PCIe bridge for any Thunderbolt 3
>   * device. For now used only for Titan Ridge.
> diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
> index e86845762e22..9158b8f3580f 100644
> --- a/drivers/thunderbolt/tb.h
> +++ b/drivers/thunderbolt/tb.h
> @@ -862,10 +862,12 @@ int tb_switch_wait_for_bit(struct tb_switch *sw, u32 offset, u32 bit,
>  void tb_sw_set_unplugged(struct tb_switch *sw);
>  struct tb_port *tb_switch_find_port(struct tb_switch *sw,
>  				    enum tb_port_type type);
> +bool tb_switch_has_children(struct tb_switch *sw);
>  struct tb_switch *tb_switch_find_by_link_depth(struct tb *tb, u8 link,
>  					       u8 depth);
>  struct tb_switch *tb_switch_find_by_uuid(struct tb *tb, const uuid_t *uuid);
>  struct tb_switch *tb_switch_find_by_route(struct tb *tb, u64 route);
> +struct tb_switch *tb_to_switch(const struct device *dev);
>  
>  /**
>   * tb_switch_for_each_port() - Iterate over each switch port
> @@ -895,13 +897,6 @@ static inline bool tb_is_switch(const struct device *dev)
>  	return dev->type == &tb_switch_type;
>  }
>  
> -static inline struct tb_switch *tb_to_switch(const struct device *dev)
> -{
> -	if (tb_is_switch(dev))
> -		return container_of(dev, struct tb_switch, dev);
> -	return NULL;
> -}
> -
>  static inline struct tb_switch *tb_switch_parent(struct tb_switch *sw)
>  {
>  	return tb_to_switch(sw->dev.parent);
> -- 
> 2.45.2
