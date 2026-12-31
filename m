Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678784;
	b=xiTyOulIJbmK0oI8aSYxFqO39M6zKInJOG6VtJMVKUwu2k2vkD1Hh4PdZF2+69G2Vaco
	 qGFP5mUf/gz+WtLPUOsE3/oZZ99i+iO6CcY3ElIGX7ICeBQsomQA4H8UB9a/t05BzxOkd
	 KD14BGxPFO9xoYoZhfwshECBli4p612AOjy7QoUolmBy374o/AKvL7Qni/vGqs2CyjFBR
	 VEZvnYGYpzeTFM7MmWcQbugnyADbWBPlC29Cj/OjftOsZPlQCGo2OFyaqfKfi59kmiQDz
	 DJmzU+gNf1HZx1R6M+9ZhlYDfe0PSeKf0hyzSVpEZG02NWkz4TlFy8adpLrm2mDrB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9ag62UlLx2gSjWPWuTXPT36wnNZAxrLa0ihFRr5rnro=;
	b=yZOnqw50/QNQSQ6O5VJ9m1ZIBTGPC2Je9I4T7+FwGOUG2F7w4RVucvR5hotcOq7tmS1b
	 orfDlq9eHLCObNjS/3/zy+W1xLzmes3JcQfoNNx9ECXxgk6HvEXuYWrcnyXNnGsyM1uOO
	 gvJBPhQZD4ZvCFip5/LYdEBHBZW93Qczjw7OTwugwck7lifHOHVCPAykNKA9bDK01jylY
	 Uo88UlKvAi3gqhxaidol1jCwA62q4T4mH2pt+g4ysOtNqKTFOp6DfH4hBt9eLS9DW2atY
	 LjCjSR2ZmOtzWO49361fYeZTqeIV5ZBnHW4PkckUu1w+zElgQdV4jdDlk1JotQJu3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gjYxbNfA;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9941606A683;
	Thu, 31 Dec 2026 00:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9941606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gjYxbNfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798678784; x=1830214784;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ag62UlLx2gSjWPWuTXPT36wnNZAxrLa0ihFRr5rnro=;
  b=gjYxbNfAi3b3UVGUKwTlrW91Sr34erQoY2XbxGxir5Lw0At0qN3F4VSD
   DbgzWsTKl7id2ulu+hYyqpaG16+ilgBEPPuxxV0Mrg731/LYYhvffp9lg
   T/eOUywEyY/viFAqyabDIo7jAa7J/rfeFpbeGXJ4GDUcUoA2MKr/wb6jS
   W70IFOeQQx2vlJG3NgfZfYSy7aXwhwVSmKZIrONSoSSohl0wYAD4HdIWO
   A03bePqFXyvLHnCcfgM4K4XbCbGeaQxlFGvOsrF9uSYNrxyOIafBFJd0/
   rozWEJt39lwXt/XkBUb6o5tefJ+Ttq9l4BOs1TbXxqzrLbfr3EMyvL3Rx
   Q==;
X-CSE-ConnectionGUID: EuJv9rEWRcGj4nFzkkYv8A==
X-CSE-MsgGUID: rW4VpvV+S2GpIt2PILxpsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7516882"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7516882"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:59:43 -0800
X-CSE-ConnectionGUID: lozoacQ+TAmnZ4Pqw0AALA==
X-CSE-MsgGUID: F85tqHYRQrO1pUWK6TjVKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="12369990"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 30 Dec 2026 16:59:41 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj4W3-000000000Ap-1Qh1;
	Thu, 31 Dec 2026 00:59:39 +0000
Date: Thu, 31 Dec 2026 01:59:13 +0100
From: kernel test robot <lkp@intel.com>
To: Olliver Schinagl <oliver+list@schinagl.nl>,
	Olliver Schinagl <oliver@schinagl.nl>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across
 system sleep
Message-ID: <20261231015251.KDl15GPk-lkp@intel.com>
References: <20261230115558.28863-1-oliver+list@schinagl.nl>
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
In-Reply-To: <20261230115558.28863-1-oliver+list@schinagl.nl>

Hi Olliver,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Olliver-Schinagl/usb-xhci-pci-Power-off-Apple-SD-card-reader-across-system-sleep/20261230-125558
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261230115558.28863-1-oliver%2Blist%40schinagl.nl
patch subject: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across system sleep
config: powerpc-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231015251.KDl15GPk-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231015251.KDl15GPk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231015251.KDl15GPk-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/host/xhci-pci.c: In function 'xhci_pci_suspend':
>> drivers/usb/host/xhci-pci.c:970:21: error: 'struct dev_pm_info' has no member named 'runtime_status'
         pdev->dev.power.runtime_status != RPM_SUSPENDING) {
                        ^


vim +970 drivers/usb/host/xhci-pci.c

   950	
   951		if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
   952			xhci_pme_quirk(hcd);
   953	
   954		if (xhci->quirks & XHCI_SSIC_PORT_UNUSED)
   955			xhci_ssic_port_unused_quirk(hcd, true);
   956	
   957		if (xhci->quirks & XHCI_DISABLE_SPARSE)
   958			xhci_sparse_control_quirk(hcd);
   959	
   960		ret = xhci_suspend(xhci, do_wakeup);
   961	
   962		/* synchronize irq when using MSI-X */
   963		xhci_msix_sync_irqs(xhci);
   964	
   965		if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
   966			xhci_ssic_port_unused_quirk(hcd, false);
   967	
   968		/* Runtime suspend leaves the reader powered for card detection */
   969		if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
 > 970		    pdev->dev.power.runtime_status != RPM_SUSPENDING) {
   971			xhci_apple_sdcard_disable_wake(xhci, pdev);
   972			xhci_apple_sdcard_power(pdev, false);
   973			xhci->apple_sdcard_off = 1;
   974		}
   975	
   976		return ret;
   977	}
   978	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
