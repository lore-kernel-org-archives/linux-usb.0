Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797551;
	b=W3LVXX8jgidKfz1MW09jg/fPnXPnuPJpyZ88WbuIRjrqDR7N57gcShDaxZtX5qFVDhF+
	 JTxOW1SbzvD/50avy1Q4PLg0g9V0c851PnzWEM4uFnPyMRla32YE3xSdu38LpwV32wdhN
	 3zG6gBonDusXnFvQynFX47LW9sXeRqVkjPh0m8UmkSAaKk33BMSkWhrN0SoHiMDqe6Vj+
	 dywJBhusCtLUVAfbp7J20wtfrqYLphUr4ORytwaQK20zuJ9jQVuwnBQQR96FO/rEH3Dpc
	 mAdsQyxLsYjgYuR3580qJJYY4Rld91KS1WtUw6Vi74dZxTkZ8dsf5TKWLf4bKBfaa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=afRe1OPklEk5FqeFbwhtFTTNd4zDPHAerKsn5EXFtm8=;
	b=Gx89E3/85JN0y3hAT3z/b2JI1mIFZE3bngiA9I719kjZG3P0ZRnV7SI9YeeiA56u/lOT
	 l8jjmi7WIgeGNiq3RJOuP4Bfy+1IXUoZm5f48Kz+ifABmLJF1ciHLHFn8VuKK9WO2Defl
	 Lx/8a2m3n1vUSdSBOz7wwvVzm/WW1RcYLhTOVWSrQyW6+QrR+gSUvXPfSZLkdQsF5xRtE
	 1tCkkj/ZoSMFFWvUYWiNI9Aa+5uzfZL3BUvesdMpA9AUj+trnSS959rQt0ZsGjyhsXPMy
	 aSwuzaSNtTa2hMYT5GsB0OhizBCJ7GcDZhWNlx0Taeu+UOByTKxr18AkXcDQmFyBGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ed3/KiiZ";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDC8606A31D;
	Wed,  9 Dec 2026 06:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ed3/KiiZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797551; x=1828333551;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=afRe1OPklEk5FqeFbwhtFTTNd4zDPHAerKsn5EXFtm8=;
  b=Ed3/KiiZQkz2afZ9zWvXwbgO31QRQ2NoTTecCmgbe+j9OgpgvN9lX9f3
   +lHNhbsEhifEV9wU8DPmgHpsIVXZPw7xaBPbKdlBan9eRLIR9mPxz8Yr5
   SPN5n0pn2AIMYpbgKhUTjBSzdEl6fSKC3H8T9yh7DLQCmyzkDLwuQ8Hud
   7KBv5s41Rmdnz6tNTPoxgHhtAPdEnFCimo4f75aw0GoW5CJgJTNXSdvlF
   l8QAjRgoX+0DBCMEE1I+0xeBYldQNXJjvnrsAJvCdccng5yMz8iX6BzqS
   0r4fILkxUxRypBRv1ksQBcB79GviJ9ymal8nLfJ23LaXn64jFq1RTj5Nd
   g==;
X-CSE-ConnectionGUID: ugc37fsrSy+ZOdfDZwtejg==
X-CSE-MsgGUID: QejRXXXwSyi7ICDOtkbCOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5646305"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5646305"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:25:50 -0800
X-CSE-ConnectionGUID: R5gEjwapRAWy/aZVQ93b3g==
X-CSE-MsgGUID: AhwUAK3OTqyCH96c3QlEcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15097490"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 22:25:47 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A982A99; Wed, 09 Dec 2026 07:25:45 +0100 (CET)
Date: Wed, 9 Dec 2026 07:25:45 +0100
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
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Message-ID: <20261209062545.GF210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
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
In-Reply-To: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>

Hi,

On Sat, Dec 05, 2026 at 04:33:25PM +0800, Chunfeng Yun wrote:
> Historically, the USB4 / Thunderbolt subsystem has had a hard dependency
> on PCI, bundling the core framework, the PCIe-attached Native Host
> Interface (NHI) driver (pci.c), and the Intel Connection Manager (icm.c)
> into a single module (thunderbolt.ko).
> 
> Modern ARM64 SoCs (such as MediaTek MT8901 / MT8992) integrate the USB4
> host router and NHI directly as a memory-mapped platform device described
> via ACPI ("ACPI0015"). Furthermore, embedded and SoC-based platforms
> often lack PCIe-attached host routers and do not require Intel ICM
> support, making a mandatory PCI dependency and bundled PCIe code
> undesirable.
> 
> This series:
> 1. Fixes an initialization race and error unwind issue in nhi_probe().
> 2. Refactors and encapsulates internal subsystem interfaces (interrupt
>    handling, router device type checks, bus walks, and teardown).
> 3. Decouples PCIe NHI and Intel ICM support from the core framework into
>    an opt-in module (thunderbolt_pci.ko).
> 4. Makes struct tb_nhi_ops optional for simple drivers.
> 5. Introduces a standalone platform NHI driver (thunderbolt_platform.ko).
> 6. Improves link training timeouts and disconnect handling under dynamic
>    runtime conditions.
> 
> Overview of Changes
> ===================
> 
> 1. Standalone Core Bugfix (Patch 1)
>    - Fixes initialization order and error unwind paths in nhi_probe().
>      Initializes &nhi->lock and configures the DMA mask before enabling
>      interrupts to prevent race conditions with early interrupts, and
>      consolidates post-interrupt failure paths to invoke nhi_shutdown().
> 
> 2. Subsystem Interface Encapsulation (Patches 2-8)
>    In preparation for modularizing PCIe NHI support, several internal
>    abstractions are cleaned up to avoid leaking core internals across
>    module boundaries:
>    - Patch 2 renames core ring and NHI symbols to use standard tb_/tb_ring_
>      prefixes.
>    - Patch 3 internalizes non-MSI-X interrupt request and work handling
>      into nhi.c, allowing nhi_isr(), nhi_interrupt_work(), and
>      nhi_disable_interrupts() to become static, and drops the
>      .init_interrupts callback from struct tb_nhi_ops.
>    - Patch 4 encapsulates router type checking within switch.c by moving
>      tb_to_switch() out-of-line and introducing tb_switch_has_children(),
>      keeping struct device_type tb_switch_type private to switch.c.
>    - Patch 5 encapsulates the bus iteration for runtime resume completion
>      into domain.c as tb_domain_complete_rpm(), keeping tb_bus_type
>      private to domain.c.
>    - Patch 6 consolidates domain and NHI teardown into tb_nhi_remove(),
>      making nhi_shutdown() static and eliminating the need to export
>      tb_domain_remove() and nhi_shutdown().
>    - Patch 7 moves Intel ICM mailbox helpers (nhi_mailbox_cmd/mode) into
>      icm.c as static functions.
>    - Patch 8 decouples ICM probing from the NHI core by introducing an
>      optional .select_cm() hook in struct tb_nhi_ops.
> 
> 3. Modularizing PCIe NHI & Making Ops Optional (Patches 9-10)
>    - Patch 9 drops the hard "depends on PCI" from CONFIG_USB4, adds
>      CONFIG_USB4_PCI (defaulting to USB4) to build PCIe NHI and ICM as
>      thunderbolt_pci.ko, and exports the minimal set of remaining APIs.
>      Thanks to patches 2-8, internal structures like tb_bus_type and
>      tb_switch_type do not need to be exported.
>    - Patch 10 makes struct tb_nhi_ops completely optional by introducing
>      the TB_NHI_HAS_OP() helper macro and dropping the mandatory
>      "if (!nhi->ops)" check in tb_nhi_probe(), allowing platform drivers
>      to operate without any ops table.
> 
> 4. Platform NHI Driver (Patch 11)
>    - Introduces CONFIG_USB4_PLATFORM (thunderbolt_platform.ko), adding
>      support for memory-mapped USB4 NHIs via ACPI ("ACPI0015").
>    - Supports an optional dedicated wakeup interrupt from an always-on
>      power domain (registered via dev_pm_set_dedicated_wake_irq()),
>      necessary for SoCs where the primary NHI power domain is gated
>      during system sleep.
> 
> 5. Link Training and Disconnect Improvements (Patches 12-14)
>    - Patch 12 increases the port link training timeout in
>      tb_wait_for_port() from 1s to 2s to accommodate Phase 5 equalization
>      and retimer propagation delays across multi-retimer topologies
>      during wakeups.
>    - Patch 13 decouples TB_PORT_UNPLUGGED wait time from the overall 2s
>      link-up timeout, capping it to 400ms so genuine disconnects are
>      handled promptly.
>    - Patch 14 drops an unnecessary WARN_ON() in tb_disconnect_pci() when
>      userspace deauthorizes a router after a tunnel was already torn down.
> 
> Differences since v3
> ====================
> - Re-ordered the nhi_probe() error handling and race condition fix to
>   Patch 1 as a standalone bugfix with a Fixes: tag.
> - Decomposed the previous monolithic modularization patch into discrete
>   preparatory encapsulation patches (Patches 2-8):
>   * Internalized primary interrupt request and work into nhi.c.
>   * Encapsulated router type checks (tb_to_switch / tb_switch_has_children)
>     in switch.c.
>   * Encapsulated rpm_complete bus walk in domain.c.
>   * Consolidated teardown into tb_nhi_remove().
>   * Decoupled ICM mailbox helpers and probe logic.
> - Avoided exporting tb_bus_type, tb_switch_type, tb_domain_remove, and
>   nhi_shutdown in the PCIe modularization patch.
> - Added TB_NHI_HAS_OP() and made struct tb_nhi_ops optional (Patch 10).
> - In the platform driver (Patch 11):
>   * Wrapped wake_irq in a local driver structure (struct tb_nhi_platform)
>     instead of modifying include/linux/thunderbolt.h.
>   * Corrected wake IRQ registration order by setting wakeup capability
>     before dev_pm_set_dedicated_wake_irq().
>   * Added cleanup for sysfs wakeup nodes on error and device removal.
> 
> Testing
> =======
> This series has been tested on MediaTek ARM64 SoC platforms with an
> integrated platform USB4 NHI, verifying:
> - Cold boot, device discovery, and tunnel allocation (PCIe, USB3).
> - System/runtime suspend and wake-on-connect/disconnect/remote wakeup.
> - Link training across wakeups with dual-retimer topologies.
> - Concurrent sysfs deauthorization during disconnect events (verifying
>   absence of WARN_ON splats).
> - Modular builds with CONFIG_USB4=m, CONFIG_USB4_PCI=m, and
>   CONFIG_USB4_PLATFORM=m, as well as built-in configurations.
> 
> Chunfeng Yun (13):
>   thunderbolt: Fix error handling and unwind paths in nhi_probe()
>   thunderbolt: Prefix NHI core symbols with tb_ and tb_ring_
>   thunderbolt: Internalize non-MSI-X interrupt request and work in NHI
>     core
>   thunderbolt: Encapsulate router device type checks in switch.c
>   thunderbolt: Move rpm_complete bus walk to domain.c
>   thunderbolt: Consolidate domain and NHI teardown into tb_nhi_remove()
>   thunderbolt: Move ICM mailbox functions to icm.c
>   thunderbolt: Decouple ICM probe from NHI core via .select_cm hook
>   thunderbolt: Make nhi->ops optional
>   thunderbolt: Add platform NHI driver
>   thunderbolt: Increase the lane adapter link-up timeout value
>   thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and
>     TB_PORT_UP
>   thunderbolt: Drop WARN_ON() in tb_disconnect_pci()
> 
> Konrad Dybcio (1):
>   thunderbolt: Make PCIe NHI support opt-in

This is great material in general. There were points, I sent reply for them
separately.

I think the patch 1 and then the last 3 can be taken already through my
next tree as they should be independent on the rest of the series and
should be useful for others. Let me know what you think.
