Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796786;
	b=zUZY5Rp11SFj+UdqE4zk/yafxnD96EGIyl82IEidO8JwZvFRAeAxLBAJdyi+dI/sp8a8
	 Iaa+zG4GgAXcon3wMcoTWNhx7TmPOKAjWzR8OUkU17IeV0jmso1jfzx+tvMqXVi0AsbpV
	 3uUgMU+4rCwrSF2HTOLSIL+h1mIWJu0W+upc9Svhm+wr0E89g+B7PGFcNdW7uuRXnStkn
	 B6yc0ZcK1S2rERm6wqVn7okTDDLEsFSjKOozfwKEcVbjye8z0AHLXuTDhsVzeYC3yX4fv
	 dHpabcC01+DNAV/Dygs2pG/v4ycCCQfYBAj+dkRXHUKSmKFlIvCA0VkYpNumpzIOf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=INmlyvuGCeDsT+CMSal5vtuWBlJBKvzXItl0ySYJLGY=;
	b=kIK0Wm784s71JmmRYNRbU27zXAhwSpx+BLIPXfYOUMn80pih4qTNAZXWqkUoEGkvhmSt
	 9XKAWAH1EdtdXRyE/oz8dkTrOyUr8O5+85FlYQlGSUyska23O/0CFo91Om6gGb59cb76P
	 9K7izDtJITr3H++rwQs4o76iTkcJjFH0gFDW8lgZLjBS+EcukL5SJqWwd/9C6p7uz6SFJ
	 2gItShus8v/DqGhY6np9Ndf8rwOpak18FIXlz7gItt9Qfd+JvwMGvvuESQgJpC7CLrmxE
	 +zNYxakOxJmrNSKHhf4K5DUM1IRR7UJOoL8PGuDPHpnSTSRAz5Y74oSpILVtMULZKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a8iUwRGc;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0121D606A31D;
	Wed,  9 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0121D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a8iUwRGc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796786; x=1828332786;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ZNBZHAstFMqg3crsXhjobCd1xZfroqj/U6hOc3lOfbY=;
  b=a8iUwRGcRQJTkJpzBtm2C8HERQ4dqsMIB3fSqtgfb/jbmnNaF8ENCke+
   ZQY0xmpIs827royNBAP/gqUdinZmpkUPvXtYiidfKI+tRv0GoWBDRWfgh
   MF3KRI8fvm565OV8sbH4+aaKr8I0Eb4RS/kINkhVibmdsgZLFF23FxwPI
   q5oXewsvchMPr3ZyYb2gqeJ6BjKxDE2ji/EHu0ZdfLtR4kD6hEjaT75Ng
   5qaVbWA+mrSuQpIy5qmFlb20nxTMSDhR/PTUUwYd8NEFzdYs94bDVI8FD
   HC1fpiOlYGNh+39N29yjs3tM9Pc6MnQY8ZlS3crC8l5Ljo6uXOMT6Ix0o
   Q==;
X-CSE-ConnectionGUID: szLHVS9hSLq0B+FxQVzHHQ==
X-CSE-MsgGUID: oqPs2lXsTyu1MAsm0q3BtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="74812"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="74812"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:13:05 -0800
X-CSE-ConnectionGUID: ryaJghteSyOEkhZBa1TLrQ==
X-CSE-MsgGUID: m6KkL6hlRTau9ySNNY4vEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15323655"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 22:13:00 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id E962B99; Wed, 09 Dec 2026 07:12:58 +0100 (CET)
Date: Wed, 9 Dec 2026 07:12:58 +0100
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
Subject: Re: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Message-ID: <20261209061258.GC210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-10-chunfeng.yun@mediatek.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205083342.4009278-10-chunfeng.yun@mediatek.com>

Hi,

On Sat, Dec 05, 2026 at 04:33:34PM +0800, Chunfeng Yun wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Currently, the USB4/Thunderbolt subsystem directly depends on PCI,
> tightly bundling the core framework with the PCIe-attached Native Host
> Interface (NHI) driver (pci.c) and the Intel Connection Manager (icm.c)
> into a single module (thunderbolt.o).
> 
> With support for platform/SoC-attached USB4 host controllers coming in
> (such as on ARM64 systems), the core USB4 framework should no longer
> have a hard dependency on PCI. Furthermore, embedded or SoC systems
> without PCIe-attached host routers should be able to omit PCIe NHI
> support to reduce kernel footprint.
> 
> Decouple the PCIe NHI and ICM drivers from the core framework:
> 
> 1. Kconfig & Makefile:
>    - Remove "depends on PCI" from CONFIG_USB4.
>    - Introduce CONFIG_USB4_PCI to build PCIe NHI and ICM support as
>      a separate module (thunderbolt_pci.ko).
> 
> 2. Driver Registration:
>    - Make the core thunderbolt module standalone by converting
>      tb_domain_init/exit() to postcore_initcall() and module_exit().
>    - Register the PCIe driver in thunderbolt_pci via module_pci_driver().
> 
> 3. Symbol Exports:
>    - Export necessary APIs required by pci and platform drivers.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---
> v4:
> * split .select_cm() change into new patch 08/14 in the series
> * drop tb_bus_type, tb_switch_type, tb_domain_remove and nhi_shutdown exports
> * add tb_domain_complete_rpm, tb_to_switch, tb_switch_has_children and tb_nhi_remove exports
> 
> v3:
> Added 'default USB4' to CONFIG_USB4_PCI in Kconfig;
> Exported tb_xdomain_remove symbol immediately after its definition;
> 
> v2:
> cherry-pick the patch of Konrad to fix the issues of this series, and
> also do some changes:
> 
> * Renamed CONFIG_USB4_PCIE and thunderbolt_pcie.ko to CONFIG_USB4_PCI
>   and thunderbolt_pci.ko.
> * Updated exported NHI symbols to standard tb_ / tb_ring_ prefixes
>   (e.g., ring_msix → tb_ring_msix, nhi_msi → tb_nhi_isr).
> * Eliminated exports for nhi_mailbox_* and nhi_interrupt_work by
>   keeping them internal/static (handled by preparatory patches in v2).
> * Added missing trailing semicolon to module_pci_driver(nhi_driver);.
> * Expanded the commit message;
> * Fix cherry-pick conflict caused by .reset_interface();
> ---
>  drivers/thunderbolt/Kconfig   | 12 +++++++++++-
>  drivers/thunderbolt/Makefile  |  7 +++++--
>  drivers/thunderbolt/ctl.c     |  6 +++++-
>  drivers/thunderbolt/domain.c  | 13 +++++++++++--
>  drivers/thunderbolt/nhi.c     |  4 ++++
>  drivers/thunderbolt/pci.c     | 27 ++-------------------------
>  drivers/thunderbolt/switch.c  | 10 ++++++++++
>  drivers/thunderbolt/tb.h      |  2 --
>  drivers/thunderbolt/tunnel.c  |  1 +
>  drivers/thunderbolt/xdomain.c |  5 +++++
>  10 files changed, 54 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/thunderbolt/Kconfig b/drivers/thunderbolt/Kconfig
> index 294b3227a545..80960555a364 100644
> --- a/drivers/thunderbolt/Kconfig
> +++ b/drivers/thunderbolt/Kconfig
> @@ -1,7 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  menuconfig USB4
>  	tristate "Unified support for USB4 and Thunderbolt"
> -	depends on PCI
>  	select APPLE_PROPERTIES if EFI_STUB && X86
>  	select CRC32
>  	select CRYPTO_LIB_SHA256
> @@ -18,6 +17,17 @@ menuconfig USB4
>  
>  if USB4
>  
> +config USB4_PCI
> +	tristate "Support for PCIe-attached USB4 and Thunderbolt controllers"
> +	depends on PCI
> +	default USB4
> +	help
> +	  Say Y here to add support for the USB4 and Thunderbolt host
> +	  routers attached over the PCIe bus, commonly found on x86 PCs.
> +
> +	  To compile this driver a module, choose M here. The module will be
> +	  called thunderbolt_pci.
> +
>  config USB4_CONFIGFS
>  	def_tristate USB4
>  	depends on CONFIGFS_FS && !(USB4=y && CONFIGFS_FS=m)
> diff --git a/drivers/thunderbolt/Makefile b/drivers/thunderbolt/Makefile
> index beb054c3126b..a563bf2b0345 100644
> --- a/drivers/thunderbolt/Makefile
> +++ b/drivers/thunderbolt/Makefile
> @@ -1,10 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  ccflags-y := -I$(src)
>  obj-${CONFIG_USB4} := thunderbolt.o
> -thunderbolt-objs := nhi.o ctl.o tb.o switch.o cap.o pci.o path.o tunnel.o eeprom.o
> -thunderbolt-objs += domain.o dma_port.o icm.o property.o xdomain.o lc.o tmu.o usb4.o
> +thunderbolt-objs := nhi.o ctl.o tb.o switch.o cap.o path.o tunnel.o eeprom.o
> +thunderbolt-objs += domain.o dma_port.o property.o xdomain.o lc.o tmu.o usb4.o
>  thunderbolt-objs += usb4_port.o nvm.o retimer.o quirks.o clx.o
>  
> +obj-${CONFIG_USB4_PCI} += thunderbolt_pci.o
> +thunderbolt_pci-y := pci.o icm.o
> +
>  thunderbolt-${CONFIG_ACPI} += acpi.o
>  thunderbolt-$(CONFIG_DEBUG_FS) += debugfs.o
>  thunderbolt-$(CONFIG_USB4_CONFIGFS) += configfs.o
> diff --git a/drivers/thunderbolt/ctl.c b/drivers/thunderbolt/ctl.c
> index 965988b18608..96717a0a94b1 100644
> --- a/drivers/thunderbolt/ctl.c
> +++ b/drivers/thunderbolt/ctl.c
> @@ -9,7 +9,6 @@
>  #include <linux/crc32.h>
>  #include <linux/delay.h>
>  #include <linux/slab.h>
> -#include <linux/pci.h>
>  #include <linux/dmapool.h>
>  #include <linux/workqueue.h>
>  
> @@ -96,6 +95,7 @@ struct tb_cfg_request *tb_cfg_request_alloc(void)
>  
>  	return req;
>  }
> +EXPORT_SYMBOL_GPL(tb_cfg_request_alloc);

I think I commented this last time but we should not need to expose these
to the glue code at all.

Please ask your local LLM to drop all unnecessary exports - it should be
minimal set that is absolutely needed. Everything else is kept outside of
glue code to access.
