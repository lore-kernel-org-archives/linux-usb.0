Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797156;
	b=p2xfJkaSZMFjhhw4T6dd+EoJTO74edqOP+WKwHu7LT83GqYxxJ70yWUN6HhbgKV46MQs
	 t+o73OwPA1bonsxAqzyTwo0bTeJUo1Jm/hesDb2rXa+qAe4AwG2UrCzaOI3ifKvgso9JE
	 gRG2/OYdxfykcz/XyMHOpfkOQ+92vOd17rf2k+k2kwEMAEbtXvoJUaWuyiKbTjYpr0wI7
	 N3arKCFDAIBjXB225IcJ+/jNlVUUYkufXqhAvJpHscF8Cst3ccIv2s6wvi8jofOzMXPt7
	 SWqQv3acIYqqXZN+MpW99z1LNc5doYYJTa9fWL0KQKgjsEZErzB2URN4dG8t3zVTMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Dqwsc5pEHZTywcUL2+wYsLH/xyOghtCKNsb73hw4bTs=;
	b=GtKHbmpkKqXuv8fJPV7FwK/FPwcHk+D0EnVO1FguTt0kLRdsjzCTF+SPc26uk5QgxJ6E
	 f48r+2tfQ2juo/4LgNd7eoGbnfdzbZONwMghCytpWbooQziLsd9ixvmStELp7rGpgqfTl
	 ZfRBaLHZDV74KEesN3+YtC08x6bAy1RcAPbPhbBFPpoLRzso+2mp2Pl2Tp2m1i51+HmHY
	 Nz149mtypXRewRa7IM4XXHA0OU0ox19XvHKPyuVNTBvzL9usWcw/qb/afqLHoEhLVrSlO
	 le1SbE7/HH8C8+wvv3kEYCo2sGz2yeIllTp7CePSABjOZqyBLWzPfAYVXnYb6X3qbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n4HKUz5n;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A33C606A320;
	Wed,  9 Dec 2026 06:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A33C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n4HKUz5n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797156; x=1828333156;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Dqwsc5pEHZTywcUL2+wYsLH/xyOghtCKNsb73hw4bTs=;
  b=n4HKUz5nrWV2NkrmG72qalkS1ILmlTNr7ygwBs6Rz+z0g4SuQhB/586y
   /0Ph9a9lAhcKnhGV+QrZlnFGVyH1Etqfnov+qYjeYOju7/Z8HUGwmBFWe
   J/RKTw8d6lN1ke8VfXDHQmmQlCMUFAu5nW1DJ3OrgZcVcqz5FQhRM90TU
   ey7TceLW0tVynmdIwy3r4PPtTJ3ZrFaMt+jomfjpTGL5F3OhmSXsKzPbc
   SAt+WKYLOUzHrklg/FO/bSnze3pZi5k+OK+g7+hhxCZtowhdG8PGGQDBc
   wPiY8XQvTOtcGlqDrfFPkafM+EEDhsoarUq10fSFnt/8+SoBOmwfS4qN2
   w==;
X-CSE-ConnectionGUID: Q7XkUEBPT3yov5UseRi0Vg==
X-CSE-MsgGUID: ujrm9RYbR5W8NMA7F3KBlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5662669"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5662669"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:19:16 -0800
X-CSE-ConnectionGUID: O8oCynj0SKO8mv2pdrlyTg==
X-CSE-MsgGUID: e5w7uu7nTRS0EeFWSJN/tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15142417"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 22:19:12 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id F1FB699; Wed, 09 Dec 2026 07:19:10 +0100 (CET)
Date: Wed, 9 Dec 2026 07:19:10 +0100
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
Subject: Re: [PATCH v4 11/14] thunderbolt: Add platform NHI driver
Message-ID: <20261209061910.GD210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-12-chunfeng.yun@mediatek.com>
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
In-Reply-To: <20261205083342.4009278-12-chunfeng.yun@mediatek.com>

Hi,

On Sat, Dec 05, 2026 at 04:33:36PM +0800, Chunfeng Yun wrote:
> Historically, the Thunderbolt/USB4 Native Host Interface (NHI)
> controller has been exposed as a PCI device handled by pci.c.
> However, some SoCs (such as MediaTek mt8901/mt8992) integrate
> the NHI as a memory-mapped platform device described via ACPI.
> 
> To support platform-attached NHI controllers:
> 
> Introduce platform.c to register a platform driver matching
> "ACPI0015" (ACPI). Because the primary interrupt is handled
> generically by the NHI core, no custom struct tb_nhi_ops
> hooks are required.
> 
> Support an optional dedicated wake interrupt: on integrated SoCs,
> the MAC/PHY reside in a power domain whose clocks and power can be
> gated during sleep, preventing the primary NHI interrupt from
> acting as a wakeup source; so add an optional dedicated wakeup
> interrupt which comes from the always-on power domain; it is
> implementation specific.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> v4: changes:
> * Drop nhi_platform_default_ops
> * Add struct tb_nhi_platform
> * Drop primary irq register and handle wake irq
> * Teardown via tb_nhi_remove
> * Drop pm_runtime_resume in nhi_suspend
> 
> v3 changes:
> * Added 'depends on ACPI' to CONFIG_USB4_PLATFORM.
> * Drop OF matching.
> * Runtime PM Fix in Suspend.
> * Cleaner Wake IRQ Handling.
> * Kernel Coding Cleanups.
> 
> v2 changes:
> * Added CONFIG_USB4_PLATFORM to build the platform driver as a separate
>   module (thunderbolt_platform.ko), instead of statically embedding it
>   into thunderbolt.o.
> * Renamed plat.c to platform.c, renamed internal functions from nhi_plat_*
>   to nhi_platform_*, and updated the Device Tree compatible string from
>   "thunderbolt-platform" to "usb4-nhi-platform".
> * Removed domain lifecycle changes (domain.c) and PCI driver cleanups
>   (pci.c) from this patch, handled by previous patches.
> * Squashed the optional dedicated wake IRQ support (previously a separate
>   patch in v1) directly into this patch.
> * Replaced the custom local ISR with the shared tb_nhi_isr(), adopted
>   the renamed tb_nhi_probe() / tb_nhi_shutdown() / tb_nhi_pm_ops
>   interfaces, and added -EPROBE_DEFER handling for the wake IRQ.
> ---
>  drivers/thunderbolt/Kconfig    |  10 +++
>  drivers/thunderbolt/Makefile   |   3 +
>  drivers/thunderbolt/platform.c | 155 +++++++++++++++++++++++++++++++++
>  3 files changed, 168 insertions(+)
>  create mode 100644 drivers/thunderbolt/platform.c
> 
> diff --git a/drivers/thunderbolt/Kconfig b/drivers/thunderbolt/Kconfig
> index 80960555a364..2cf1997d4508 100644
> --- a/drivers/thunderbolt/Kconfig
> +++ b/drivers/thunderbolt/Kconfig
> @@ -28,6 +28,16 @@ config USB4_PCI
>  	  To compile this driver a module, choose M here. The module will be
>  	  called thunderbolt_pci.
>  
> +config USB4_PLATFORM
> +	tristate "Support for platform USB4 and Thunderbolt controllers"
> +	depends on ACPI
> +	help
> +	  Say Y here to add support for the USB4 and Thunderbolt host routers
> +	  enumerated via ACPI (such as devices matching ACPI0015).
> +
> +	  To compile this driver as a module, choose M here. The module will be
> +	  called thunderbolt_platform.
> +
>  config USB4_CONFIGFS
>  	def_tristate USB4
>  	depends on CONFIGFS_FS && !(USB4=y && CONFIGFS_FS=m)
> diff --git a/drivers/thunderbolt/Makefile b/drivers/thunderbolt/Makefile
> index a563bf2b0345..334fa4ebdfc8 100644
> --- a/drivers/thunderbolt/Makefile
> +++ b/drivers/thunderbolt/Makefile
> @@ -8,6 +8,9 @@ thunderbolt-objs += usb4_port.o nvm.o retimer.o quirks.o clx.o
>  obj-${CONFIG_USB4_PCI} += thunderbolt_pci.o
>  thunderbolt_pci-y := pci.o icm.o
>  
> +obj-${CONFIG_USB4_PLATFORM} += thunderbolt_platform.o
> +thunderbolt_platform-y := platform.o
> +
>  thunderbolt-${CONFIG_ACPI} += acpi.o
>  thunderbolt-$(CONFIG_DEBUG_FS) += debugfs.o
>  thunderbolt-$(CONFIG_USB4_CONFIGFS) += configfs.o
> diff --git a/drivers/thunderbolt/platform.c b/drivers/thunderbolt/platform.c
> new file mode 100644
> index 000000000000..ce3bb65543c1
> --- /dev/null
> +++ b/drivers/thunderbolt/platform.c
> @@ -0,0 +1,155 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Thunderbolt driver - NHI driver (Platform bus specific implementation)

Just:

Platform bus specific NHI implementation


> + *
> + * Author: Chunfeng Yun <chunfeng.yun@mediatek.com>
> + */
> +
> +#include <linux/acpi.h>
> +#include <linux/interrupt.h>
> +#include <linux/errno.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/pm_wakeirq.h>
> +#include <linux/slab.h>
> +
> +#include "nhi.h"
> +#include "tb.h"
> +
> +/**
> + * struct tb_nhi_platform - NHI device connected over platform bus
> + * @nhi: Thunderbolt native host interface.
> + * @wake_irq: Optional dedicated wakeup interrupt.
> + */
> +struct tb_nhi_platform {
> +	struct tb_nhi nhi;
> +	int wake_irq;
> +};
> +
> +static inline struct tb_nhi_platform *nhi_to_platform(struct tb_nhi *nhi)
> +{
> +	return container_of(nhi, struct tb_nhi_platform, nhi);
> +}
> +
> +static int nhi_platform_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct tb_nhi_platform *nhi_plat;
> +	struct tb_nhi *nhi;
> +	int ret;
> +
> +	nhi_plat = devm_kzalloc_obj(dev, *nhi_plat);
> +	if (!nhi_plat)
> +		return -ENOMEM;
> +
> +	nhi = &nhi_plat->nhi;
> +	nhi->dev = dev;
> +
> +	nhi->iobase = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(nhi->iobase))
> +		return PTR_ERR(nhi->iobase);
> +
> +	ret = platform_get_irq(pdev, 0);
> +	if (ret < 0)
> +		return ret;

Drop the empty line.

> +
> +	nhi->irq = ret;
> +
> +	/*
> +	 * Since the wake interrupt is implementation specific, make it
> +	 * optional.
> +	 */
> +	ret = platform_get_irq_optional(pdev, 1);
> +	if (ret < 0 && ret != -ENXIO)
> +		return dev_err_probe(dev, ret, "failed to get wake IRQ\n");

This one says "IRQ" the other says "interrupt" I suggest use "interrupt" in
both.

> +	if (ret > 0)
> +		nhi_plat->wake_irq = ret;
> +
> +	pm_runtime_set_active(dev);
> +	pm_runtime_get_noresume(dev);
> +	pm_runtime_enable(dev);
> +
> +	/* Enable system wakeup capability */

This one is completely useless comment.

> +	device_set_wakeup_capable(dev, true);
> +
> +	if (nhi_plat->wake_irq) {
> +		ret = dev_pm_set_dedicated_wake_irq(dev, nhi_plat->wake_irq);
> +		if (ret) {
> +			dev_err_probe(dev, ret,
> +				      "failed to set wake interrupt %d\n",
> +				      nhi_plat->wake_irq);
> +			goto wake_irq_err;
> +		}
> +	}
> +
> +	ret = tb_nhi_probe(nhi);
> +	if (ret)
> +		goto probe_err;
> +
> +	device_enable_async_suspend(dev);
> +

Drop the empty line.

> +	return 0;
> +
> +probe_err:
> +	if (nhi_plat->wake_irq)
> +		dev_pm_clear_wake_irq(dev);
> +
> +wake_irq_err:
> +	device_set_wakeup_capable(dev, false);
> +	pm_runtime_put_noidle(dev);
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);

Add empty line ;-)

> +	return ret;
> +}
> +
