Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478706;
	b=eEdpEZq1jLKsbwvQKUwjcEDtWpoky17fIt0osXi5fMzCLYYFIcjh1OtFftG31usgkEJ7
	 0//IjHOfuQE4uFhvpiuvmuN1qGp0z6SgzKDFNpX37BisETtG+VQIEWvBPhMu9rzjpcAkf
	 3/uk5FSakLPe/PEdDzabiZu5wCPpynGl02WSO/yiCRSx7zEhwSBO4OMhkQfF1P5tvJCA1
	 h9TZOPHdhkRBqbxiPt0LPDExYPnEH7cuyleU1nZWoviCquMktYBepRJCnx/pzOeJyb5Td
	 CPSlsNldI4v02KC7eCI2iVBqWVHcGNxfOcttU3GQeRKnFFF17Rxi0dhG1HPMfiL23sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478706;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XgA84gkwincUJoHju+0yWJ8shCXmixNwK+Si5tGoFgI=;
	b=nx4Fn9s6HP/266IXlOIl0UZMntAwpZZEcr2xT5mcQzQuE3bquj0b1Ax50Bj2sWeA1dDf
	 W+vP4hJw9GrPf9TSoODYMsoHJv6KlXFqRbbRSARmCqeE3vsJhhxMv2nCQrSE4mHqBgy84
	 jzdiIMzGCV2sFW5s2NXZZfTpG/6l1SUYQWRz0jdy7I8H+f7OkFkvnbyBgiCc1xIEi0Ldc
	 gjtIZby9iB6XgoRUrdml+3A91VHO7BfFanul7Sw8xk7FDP+Dld0gPAMjNB4VtdDYyX0Da
	 wuaYMgvfcwkgv978H3IDyjHFCwMgkdmHyEGNTk9yJ6Zft2L4b0VfnDEzrE961Uz6UlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ht6d+1Ey;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D031E606A320
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D031E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ht6d+1Ey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478706; x=1829014706;
  h=date:from:to:cc:subject:message-id;
  bh=XgA84gkwincUJoHju+0yWJ8shCXmixNwK+Si5tGoFgI=;
  b=Ht6d+1EysIPfFH4AYWKyjK+5FPVmdl3w/IIqcej6ehxO+Y4OtpKwxblr
   5Guom/XmenMG/Dy30O7FAqMSanDDXXgsrg5YqKOMV2cwTYY7R4wa9Zh6W
   mNzj++Fx8PGp3j031wwSoAULFXKLPLWV8LLPByRCyUyph1yILlsCWdk2P
   l83AlWbbuk7C2m8GK+VLoLmyu43JaXBhnzVx6df9ypipXjYd1mM12oJZi
   STWNZY509I8WTrF7slxeFxk3Tbo/zHxyFWSy9v1QSSadvhBDWFgm628Sh
   dyrZePKYUIacedZTQHo4iWSECkN4BdEdqn6kat4Wxh+7rDzfoI/RgVIw9
   w==;
X-CSE-ConnectionGUID: sj0Yr4jBSrSMLFfSRkRxUQ==
X-CSE-MsgGUID: 1awg2BqGTtyygf/IXy18vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6451261"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6451261"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:38:25 -0800
X-CSE-ConnectionGUID: 7yJhEIR8S0ipIRcgbmIlTw==
X-CSE-MsgGUID: jSgqYlB4RASfKdALd+BzJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18060962"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 19:38:23 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2Jw-00000000MLU-3izC;
	Thu, 17 Dec 2026 03:38:20 +0000
Date: Thu, 17 Dec 2026 11:38:19 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [usb:usb-next] BUILD SUCCESS
 ed33571be246833f63e637e6333cceede7be2ab3
Message-ID: <20261217113819.QDCZCOX2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-next
branch HEAD: ed33571be246833f63e637e6333cceede7be2ab3  Revert "usb: pci-quirks: always assert xHCI OS ownership"

elapsed time: 1716m

configs tested: 535
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261215    gcc-13.5.0
alpha           randconfig-2000-20261216    gcc-10.5.0
alpha           randconfig-2001-20261215    gcc-13.5.0
alpha           randconfig-2001-20261216    gcc-10.5.0
alpha           randconfig-2200-20261215    gcc-13.5.0 smatch
alpha           randconfig-2200-20261216    gcc-14.4.0 smatch
alpha          randconfig-r2101-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2105-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2106-20261216    gcc-9.5.0  cocci
alpha          randconfig-r2110-20261216    clang-24   cocci
alpha          randconfig-r2111-20261216    gcc-9.5.0  cocci
alpha          randconfig-r2302-20261216    clang-24   sparse
alpha          randconfig-r2310-20261215    clang-23   sparse
arc                     axs101_defconfig    clang-21
arc                            defconfig    gcc-16.2.0
arc             randconfig-2000-20261215    gcc-13.5.0
arc             randconfig-2000-20261216    gcc-14.4.0
arc             randconfig-2001-20261215    gcc-13.5.0
arc             randconfig-2001-20261216    gcc-14.4.0
arc             randconfig-2002-20261215    gcc-13.5.0
arc             randconfig-2002-20261216    gcc-14.4.0
arc             randconfig-2003-20261215    gcc-13.5.0
arc             randconfig-2003-20261216    gcc-14.4.0
arc             randconfig-2004-20261215    gcc-13.5.0
arc             randconfig-2004-20261216    gcc-14.4.0
arc             randconfig-2005-20261215    gcc-13.5.0
arc             randconfig-2005-20261216    gcc-14.4.0
arc             randconfig-2006-20261215    clang-17
arc             randconfig-2006-20261216    clang-17
arc             randconfig-2007-20261215    clang-17
arc             randconfig-2007-20261216    clang-17
arc             randconfig-2200-20261215    gcc-9.5.0  smatch
arc             randconfig-2200-20261216    gcc-10.5.0 smatch
arc            randconfig-r2100-20261216    gcc-8.5.0  cocci
arc            randconfig-r2101-20261216    gcc-8.5.0  cocci
arc            randconfig-r2102-20261215    clang-24   cocci
arc            randconfig-r2110-20261216    gcc-9.5.0  cocci
arc            randconfig-r2309-20261215    clang-23   sparse
arc            randconfig-r2311-20261216    gcc-15.3.0 sparse
arm                            defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm              milbeaut_m10v_defconfig    gcc-16.2.0
arm                        mxs_defconfig    clang-24
arm                     pxa910_defconfig    gcc-16.2.0
arm             randconfig-2000-20261215    clang-24
arm             randconfig-2000-20261216    gcc-8.5.0
arm             randconfig-2001-20261215    clang-24
arm             randconfig-2001-20261216    gcc-8.5.0
arm             randconfig-2002-20261215    clang-24
arm             randconfig-2002-20261216    gcc-8.5.0
arm             randconfig-2003-20261215    clang-17
arm             randconfig-2003-20261216    clang-17
arm             randconfig-2004-20261215    clang-17
arm             randconfig-2004-20261216    clang-17
arm             randconfig-2005-20261215    clang-17
arm             randconfig-2005-20261216    clang-17
arm             randconfig-2006-20261215    clang-17
arm             randconfig-2006-20261216    clang-17
arm             randconfig-2200-20261215    clang-17   smatch
arm             randconfig-2200-20261216    gcc-16.2.0 smatch
arm            randconfig-r2103-20261216    gcc-16.2.0 cocci
arm            randconfig-r2104-20261216    gcc-16.2.0 cocci
arm            randconfig-r2106-20261216    clang-24   cocci
arm            randconfig-r2107-20261216    gcc-8.5.0  cocci
arm            randconfig-r2109-20261216    gcc-10.5.0 cocci
arm            randconfig-r2110-20261216    gcc-16.2.0 cocci
arm            randconfig-r2111-20261215    clang-24   cocci
arm            randconfig-r2300-20261216    clang-22   sparse
arm            randconfig-r2300-20261216    gcc-13.5.0 sparse
arm            randconfig-r2300-20261216    gcc-16.2.0 sparse
arm            randconfig-r2303-20261216    clang-24   sparse
arm            randconfig-r2307-20261216    gcc-15.3.0 sparse
arm            randconfig-r2308-20261216    gcc-9.5.0  sparse
arm                   realview_defconfig    clang-21
arm                      stm32_defconfig    gcc-16.2.0
arm                    wpcm450_defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261215    clang-24
arm64           randconfig-2000-20261216    gcc-8.5.0
arm64           randconfig-2001-20261215    clang-24
arm64           randconfig-2001-20261216    gcc-8.5.0
arm64           randconfig-2002-20261215    clang-24
arm64           randconfig-2002-20261216    gcc-8.5.0
arm64           randconfig-2003-20261215    gcc-16.2.0
arm64           randconfig-2003-20261216    gcc-14.4.0
arm64           randconfig-2004-20261215    gcc-16.2.0
arm64           randconfig-2004-20261216    gcc-14.4.0
arm64           randconfig-2005-20261215    gcc-16.2.0
arm64           randconfig-2005-20261216    gcc-14.4.0
arm64           randconfig-2006-20261215    gcc-16.2.0
arm64           randconfig-2006-20261216    gcc-14.4.0
arm64           randconfig-2200-20261215    clang-21   smatch
arm64           randconfig-2200-20261216    gcc-13.5.0 smatch
arm64          randconfig-r2105-20261216    gcc-8.5.0  cocci
arm64          randconfig-r2108-20261216    gcc-9.5.0  cocci
arm64          randconfig-r2110-20261216    gcc-10.5.0 cocci
arm64          randconfig-r2301-20261216    clang-22   sparse
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261215    gcc-15.3.0
csky            randconfig-2000-20261216    gcc-12.5.0
csky            randconfig-2001-20261215    gcc-15.3.0
csky            randconfig-2001-20261216    gcc-12.5.0
csky            randconfig-2002-20261215    gcc-16.2.0
csky            randconfig-2002-20261216    gcc-14.4.0
csky            randconfig-2003-20261215    gcc-16.2.0
csky            randconfig-2003-20261216    gcc-14.4.0
csky            randconfig-2200-20261216    gcc-16.2.0 smatch
csky           randconfig-r2100-20261216    gcc-13.5.0 cocci
csky           randconfig-r2100-20261216    gcc-16.2.0 cocci
csky           randconfig-r2103-20261216    gcc-16.2.0 cocci
csky           randconfig-r2302-20261215    gcc-14.4.0 sparse
csky           randconfig-r2311-20261216    gcc-14.4.0 sparse
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261215    gcc-15.3.0
hexagon         randconfig-2000-20261216    gcc-12.5.0
hexagon         randconfig-2001-20261215    gcc-15.3.0
hexagon         randconfig-2001-20261216    gcc-12.5.0
hexagon         randconfig-2002-20261215    clang-17
hexagon         randconfig-2002-20261216    clang-24
hexagon         randconfig-2003-20261215    clang-17
hexagon         randconfig-2003-20261216    clang-24
hexagon         randconfig-2200-20261215    clang-24   smatch
hexagon         randconfig-2200-20261216    clang-24   smatch
hexagon        randconfig-r2104-20261215    clang-24   cocci
hexagon        randconfig-r2105-20261215    clang-24   cocci
hexagon        randconfig-r2109-20261216    gcc-9.5.0  cocci
hexagon        randconfig-r2300-20261216    clang-24   sparse
hexagon        randconfig-r2304-20261215    gcc-14.4.0 sparse
hexagon        randconfig-r2305-20261216    gcc-13.5.0 sparse
hexagon        randconfig-r2306-20261215    clang-23   sparse
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261215    clang-23
i386            randconfig-2000-20261216    gcc-14
i386            randconfig-2001-20261215    clang-23
i386            randconfig-2001-20261216    gcc-14
i386            randconfig-2002-20261215    clang-23
i386            randconfig-2002-20261216    gcc-14
i386            randconfig-2003-20261215    clang-23
i386            randconfig-2003-20261216    gcc-14
i386            randconfig-2004-20261215    clang-23
i386            randconfig-2004-20261216    gcc-14
i386            randconfig-2005-20261215    clang-23
i386            randconfig-2005-20261216    gcc-14
i386            randconfig-2006-20261215    clang-23
i386            randconfig-2006-20261216    clang-23
i386            randconfig-2007-20261215    clang-23
i386            randconfig-2007-20261216    clang-23
i386            randconfig-2008-20261215    clang-23
i386            randconfig-2008-20261216    clang-23
i386            randconfig-2009-20261215    clang-23
i386            randconfig-2009-20261216    clang-23
i386            randconfig-2010-20261215    clang-23
i386            randconfig-2010-20261216    clang-23
i386            randconfig-2011-20261215    clang-23
i386            randconfig-2011-20261216    clang-23
i386            randconfig-2012-20261215    clang-23
i386            randconfig-2012-20261216    clang-23
i386            randconfig-2100-20261215    clang-23   cocci
i386            randconfig-2100-20261216    clang-23   cocci
i386            randconfig-2101-20261215    clang-23   cocci
i386            randconfig-2101-20261216    clang-23   cocci
i386            randconfig-2102-20261215    clang-23   cocci
i386            randconfig-2102-20261216    clang-23   cocci
i386            randconfig-2103-20261215    clang-23   cocci
i386            randconfig-2103-20261216    clang-23   cocci
i386            randconfig-2104-20261215    clang-23   cocci
i386            randconfig-2104-20261216    clang-23   cocci
i386            randconfig-2105-20261215    clang-23   cocci
i386            randconfig-2105-20261216    clang-23   cocci
i386            randconfig-2200-20261215    gcc-14     smatch
i386            randconfig-2200-20261216    gcc-14     smatch
i386            randconfig-2300-20261215    clang-23   sparse
i386            randconfig-2300-20261216    gcc-14     sparse
i386            randconfig-2301-20261215    clang-23   sparse
i386            randconfig-2301-20261216    gcc-14     sparse
i386            randconfig-2302-20261215    clang-23   sparse
i386            randconfig-2302-20261216    gcc-14     sparse
i386           randconfig-r2301-20261216    clang-24   sparse
i386           randconfig-r2307-20261215    clang-23   sparse
i386           randconfig-r2310-20261216    gcc-14.4.0 sparse
loongarch                   alldefconfig    clang-24
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261215    gcc-9.5.0
loongarch       randconfig-2000-20261216    gcc-10.5.0
loongarch       randconfig-2001-20261215    gcc-9.5.0
loongarch       randconfig-2001-20261216    gcc-10.5.0
loongarch       randconfig-2002-20261215    clang-17
loongarch       randconfig-2002-20261216    clang-24
loongarch       randconfig-2003-20261215    clang-17
loongarch       randconfig-2003-20261216    clang-24
loongarch       randconfig-2200-20261215    clang-18   smatch
loongarch       randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch      randconfig-r2101-20261215    clang-24   cocci
loongarch      randconfig-r2109-20261216    clang-24   cocci
loongarch      randconfig-r2111-20261216    clang-24   cocci
loongarch      randconfig-r2303-20261216    clang-22   sparse
loongarch      randconfig-r2303-20261216    gcc-13.5.0 sparse
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k            randconfig-2000-20261215    gcc-13.5.0
m68k            randconfig-2000-20261216    gcc-10.5.0
m68k            randconfig-2001-20261215    gcc-13.5.0
m68k            randconfig-2001-20261216    gcc-10.5.0
m68k            randconfig-2200-20261215    gcc-12.5.0 smatch
m68k            randconfig-2200-20261216    gcc-11.5.0 smatch
microblaze                     defconfig    clang-22
microblaze      randconfig-2000-20261215    gcc-13.5.0
microblaze      randconfig-2000-20261216    gcc-10.5.0
microblaze      randconfig-2001-20261215    gcc-13.5.0
microblaze      randconfig-2001-20261216    gcc-10.5.0
microblaze      randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze      randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze     randconfig-r2303-20261216    gcc-16.2.0 sparse
microblaze     randconfig-r2304-20261216    gcc-13.5.0 sparse
microblaze     randconfig-r2309-20261216    gcc-15.3.0 sparse
mips                     ath25_defconfig    gcc-16.2.0
mips                   bcm63xx_defconfig    clang-21
mips             decstation_64_defconfig    gcc-16.2.0
mips                       gpr_defconfig    clang-21
mips                       gpr_defconfig    gcc-16.2.0
mips                      ip32_defconfig    clang-24
mips             maltasmvp_eva_defconfig    clang-24
mips               maltaup_xpa_defconfig    gcc-16.2.0
mips                      mtx1_defconfig    gcc-16.2.0
mips            randconfig-2000-20261215    gcc-8.5.0
mips            randconfig-2000-20261216    clang-24
mips            randconfig-2001-20261215    gcc-8.5.0
mips            randconfig-2001-20261216    clang-24
mips            randconfig-2002-20261215    gcc-8.5.0
mips            randconfig-2002-20261216    clang-24
mips            randconfig-2200-20261216    clang-23   smatch
mips           randconfig-r2100-20261215    clang-24   cocci
mips           randconfig-r2101-20261216    gcc-13.5.0 cocci
mips           randconfig-r2103-20261215    clang-24   cocci
mips           randconfig-r2104-20261216    gcc-8.5.0  cocci
mips           randconfig-r2111-20261216    gcc-16.2.0 cocci
mips           randconfig-r2301-20261216    gcc-16.2.0 sparse
mips           randconfig-r2307-20261216    gcc-14.4.0 sparse
mips           randconfig-r2309-20261216    gcc-14.4.0 sparse
mips           randconfig-r2311-20261215    clang-23   sparse
nios2                       alldefconfig    clang-21
nios2                          defconfig    clang-22
nios2           randconfig-2000-20261215    gcc-9.5.0
nios2           randconfig-2000-20261216    gcc-10.5.0
nios2           randconfig-2001-20261215    gcc-9.5.0
nios2           randconfig-2001-20261216    gcc-10.5.0
nios2           randconfig-2002-20261215    clang-17
nios2           randconfig-2002-20261216    clang-24
nios2           randconfig-2003-20261215    clang-17
nios2           randconfig-2003-20261216    clang-24
nios2           randconfig-2200-20261215    gcc-9.5.0  smatch
nios2           randconfig-2200-20261216    gcc-8.5.0  smatch
nios2          randconfig-r2305-20261216    clang-22   sparse
openrisc    de0_nano_multicore_defconfig    clang-24
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261215    gcc-8.5.0
openrisc        randconfig-2000-20261216    clang-24
openrisc        randconfig-2001-20261215    gcc-8.5.0
openrisc        randconfig-2001-20261216    clang-24
openrisc        randconfig-2002-20261215    gcc-8.5.0
openrisc        randconfig-2002-20261216    clang-24
openrisc        randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc       randconfig-r2100-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2105-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc       randconfig-r2301-20261216    gcc-13.5.0 sparse
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261215    gcc-9.5.0
parisc          randconfig-2000-20261216    gcc-10.5.0
parisc          randconfig-2001-20261215    gcc-9.5.0
parisc          randconfig-2001-20261216    gcc-10.5.0
parisc          randconfig-2002-20261215    gcc-10.5.0
parisc          randconfig-2002-20261216    gcc-13.5.0
parisc          randconfig-2003-20261215    gcc-10.5.0
parisc          randconfig-2003-20261216    gcc-13.5.0
parisc          randconfig-2200-20261215    gcc-11.5.0 smatch
parisc          randconfig-2200-20261216    gcc-8.5.0  smatch
parisc         randconfig-r2103-20261216    gcc-8.5.0  cocci
parisc         randconfig-r2108-20261216    gcc-10.5.0 cocci
parisc         randconfig-r2109-20261216    gcc-8.5.0  cocci
parisc         randconfig-r2304-20261216    clang-22   sparse
parisc         randconfig-r2305-20261215    gcc-14.4.0 sparse
parisc         randconfig-r2306-20261216    gcc-14.4.0 sparse
parisc         randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc64                       defconfig    clang-22
powerpc              bluestone_defconfig    clang-21
powerpc                  eiger_defconfig    gcc-16.2.0
powerpc                 ep88xc_defconfig    clang-24
powerpc                   fsp2_defconfig    gcc-16.2.0
powerpc               gamecube_defconfig    gcc-16.2.0
powerpc                   icon_defconfig    gcc-16.2.0
powerpc                ksi8560_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc            mpc837x_rdb_defconfig    clang-24
powerpc             mpc885_ads_defconfig    clang-24
powerpc             mpc885_ads_defconfig    gcc-16.2.0
powerpc                 pcm030_defconfig    clang-24
powerpc                powernv_defconfig    gcc-16.2.0
powerpc                    ps3_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261215    clang-23
powerpc         randconfig-2000-20261216    gcc-11.5.0
powerpc         randconfig-2001-20261215    clang-23
powerpc         randconfig-2001-20261216    gcc-11.5.0
powerpc         randconfig-2002-20261215    clang-23
powerpc         randconfig-2002-20261216    gcc-11.5.0
powerpc         randconfig-2003-20261215    gcc-10.5.0
powerpc         randconfig-2003-20261216    gcc-13.5.0
powerpc         randconfig-2004-20261215    gcc-10.5.0
powerpc         randconfig-2004-20261216    gcc-13.5.0
powerpc         randconfig-2200-20261216    clang-24   smatch
powerpc        randconfig-r2101-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2102-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2104-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2105-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2106-20261216    gcc-10.5.0 cocci
powerpc        randconfig-r2108-20261216    clang-24   cocci
powerpc        randconfig-r2307-20261216    gcc-15.3.0 sparse
powerpc64                   alldefconfig    clang-24
powerpc64       randconfig-2000-20261215    clang-23
powerpc64       randconfig-2000-20261216    gcc-11.5.0
powerpc64       randconfig-2001-20261215    clang-23
powerpc64       randconfig-2001-20261216    gcc-11.5.0
powerpc64       randconfig-2002-20261215    clang-23
powerpc64       randconfig-2002-20261216    gcc-11.5.0
powerpc64       randconfig-2003-20261215    gcc-10.5.0
powerpc64       randconfig-2003-20261216    gcc-13.5.0
powerpc64       randconfig-2004-20261215    gcc-10.5.0
powerpc64       randconfig-2004-20261216    gcc-13.5.0
powerpc64       randconfig-2200-20261215    clang-17   smatch
powerpc64       randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64      randconfig-r2306-20261216    gcc-15.3.0 sparse
powerpc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261215    clang-24
riscv           randconfig-2000-20261216    gcc-15.3.0
riscv           randconfig-2001-20261215    clang-24
riscv           randconfig-2001-20261216    gcc-15.3.0
riscv           randconfig-2002-20261215    clang-24
riscv           randconfig-2002-20261216    gcc-15.3.0
riscv           randconfig-2003-20261215    clang-24
riscv           randconfig-2003-20261216    gcc-15.3.0
riscv           randconfig-2004-20261215    clang-24
riscv           randconfig-2004-20261216    gcc-15.3.0
riscv           randconfig-2005-20261215    clang-24
riscv           randconfig-2005-20261216    gcc-15.3.0
riscv           randconfig-2006-20261215    gcc-8.5.0
riscv           randconfig-2006-20261216    gcc-8.5.0
riscv           randconfig-2007-20261215    gcc-8.5.0
riscv           randconfig-2007-20261216    gcc-8.5.0
riscv           randconfig-2200-20261215    gcc-12.5.0 smatch
riscv           randconfig-2200-20261216    gcc-8.5.0  smatch
riscv          randconfig-r2102-20261216    gcc-8.5.0  cocci
riscv          randconfig-r2107-20261215    clang-24   cocci
riscv          randconfig-r2107-20261216    gcc-9.5.0  cocci
riscv          randconfig-r2108-20261215    clang-24   cocci
riscv          randconfig-r2303-20261215    gcc-14.4.0 sparse
riscv          randconfig-r2311-20261216    gcc-9.5.0  sparse
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261215    gcc-10.5.0
s390            randconfig-2000-20261216    clang-20
s390            randconfig-2001-20261215    gcc-10.5.0
s390            randconfig-2001-20261216    clang-20
s390            randconfig-2002-20261215    gcc-10.5.0
s390            randconfig-2002-20261216    clang-20
s390            randconfig-2003-20261215    gcc-10.5.0
s390            randconfig-2003-20261216    clang-20
s390            randconfig-2004-20261215    gcc-10.5.0
s390            randconfig-2004-20261216    clang-20
s390            randconfig-2005-20261215    gcc-10.5.0
s390            randconfig-2005-20261216    clang-20
s390            randconfig-2006-20261215    gcc-8.5.0
s390            randconfig-2006-20261216    gcc-8.5.0
s390            randconfig-2007-20261215    gcc-8.5.0
s390            randconfig-2007-20261216    gcc-8.5.0
s390            randconfig-2200-20261216    gcc-11.5.0 smatch
s390           randconfig-r2301-20261215    gcc-14.4.0 sparse
sh                             defconfig    gcc-14
sh                     lboxre2_defconfig    gcc-16.2.0
sh                       migor_defconfig    clang-21
sh              randconfig-2000-20261215    gcc-15.3.0
sh              randconfig-2000-20261216    gcc-16.2.0
sh              randconfig-2001-20261215    gcc-15.3.0
sh              randconfig-2001-20261216    gcc-16.2.0
sh              randconfig-2002-20261215    gcc-15.3.0
sh              randconfig-2002-20261216    gcc-16.2.0
sh              randconfig-2003-20261215    gcc-15.3.0
sh              randconfig-2003-20261216    gcc-16.2.0
sh              randconfig-2004-20261215    gcc-15.3.0
sh              randconfig-2004-20261216    gcc-16.2.0
sh              randconfig-2005-20261215    gcc-15.3.0
sh              randconfig-2005-20261216    gcc-16.2.0
sh              randconfig-2006-20261215    gcc-8.5.0
sh              randconfig-2006-20261216    gcc-8.5.0
sh              randconfig-2007-20261215    gcc-8.5.0
sh              randconfig-2007-20261216    gcc-8.5.0
sh              randconfig-2200-20261215    gcc-13.5.0 smatch
sh              randconfig-2200-20261216    gcc-10.5.0 smatch
sh             randconfig-r2106-20261216    gcc-16.2.0 cocci
sh             randconfig-r2108-20261216    gcc-16.2.0 cocci
sh             randconfig-r2309-20261216    gcc-9.5.0  sparse
sh             randconfig-r2310-20261216    gcc-9.5.0  sparse
sh                   sh7757lcr_defconfig    gcc-16.2.0
sh                       titan_defconfig    clang-24
sparc                       alldefconfig    gcc-16.2.0
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261215    clang-21
sparc           randconfig-2000-20261216    clang-24
sparc           randconfig-2001-20261215    clang-21
sparc           randconfig-2001-20261216    clang-24
sparc           randconfig-2002-20261215    gcc-14
sparc           randconfig-2002-20261216    clang-24
sparc           randconfig-2003-20261215    gcc-14
sparc           randconfig-2003-20261216    clang-24
sparc           randconfig-2200-20261216    gcc-16.2.0 smatch
sparc          randconfig-r2106-20261215    clang-24   cocci
sparc          randconfig-r2106-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2107-20261216    gcc-16.2.0 cocci
sparc          randconfig-r2108-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2109-20261215    clang-24   cocci
sparc          randconfig-r2110-20261215    clang-24   cocci
sparc          randconfig-r2302-20261216    gcc-13.5.0 sparse
sparc          randconfig-r2308-20261216    gcc-14.4.0 sparse
sparc          randconfig-r2310-20261216    gcc-15.3.0 sparse
sparc          randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261215    clang-21
sparc64         randconfig-2000-20261216    clang-24
sparc64         randconfig-2001-20261215    clang-21
sparc64         randconfig-2001-20261216    clang-24
sparc64         randconfig-2002-20261215    gcc-14
sparc64         randconfig-2002-20261216    clang-24
sparc64         randconfig-2003-20261215    gcc-14
sparc64         randconfig-2003-20261216    clang-24
sparc64         randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64        randconfig-r2107-20261216    clang-24   cocci
sparc64        randconfig-r2110-20261216    gcc-8.5.0  cocci
sparc64        randconfig-r2111-20261216    gcc-10.5.0 cocci
sparc64        randconfig-r2304-20261216    clang-24   sparse
sparc64        randconfig-r2305-20261216    clang-24   sparse
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261215    clang-21
um              randconfig-2000-20261216    clang-24
um              randconfig-2001-20261215    clang-21
um              randconfig-2001-20261216    clang-24
um              randconfig-2002-20261215    gcc-14
um              randconfig-2002-20261216    clang-24
um              randconfig-2003-20261215    gcc-14
um              randconfig-2003-20261216    clang-24
um              randconfig-2200-20261215    gcc-14     smatch
um              randconfig-2200-20261216    clang-24   smatch
um             randconfig-r2103-20261216    gcc-13.5.0 cocci
um             randconfig-r2104-20261216    gcc-13.5.0 cocci
um             randconfig-r2107-20261216    gcc-10.5.0 cocci
um             randconfig-r2302-20261216    clang-22   sparse
um             randconfig-r2304-20261216    gcc-16.2.0 sparse
um             randconfig-r2306-20261216    gcc-15.3.0 sparse
um             randconfig-r2308-20261215    clang-23   sparse
um                      x86_64_defconfig    clang-24
um                      x86_64_defconfig    gcc-14
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261215    gcc-14
x86_64          randconfig-2000-20261216    gcc-14
x86_64          randconfig-2001-20261215    gcc-14
x86_64          randconfig-2001-20261216    gcc-14
x86_64          randconfig-2002-20261215    gcc-14
x86_64          randconfig-2002-20261216    gcc-14
x86_64          randconfig-2003-20261215    gcc-14
x86_64          randconfig-2003-20261216    gcc-14
x86_64          randconfig-2004-20261215    gcc-14
x86_64          randconfig-2004-20261216    gcc-14
x86_64          randconfig-2005-20261215    gcc-14
x86_64          randconfig-2005-20261216    gcc-14
x86_64          randconfig-2006-20261215    gcc-14
x86_64          randconfig-2006-20261216    clang-23
x86_64          randconfig-2007-20261215    gcc-14
x86_64          randconfig-2007-20261216    clang-23
x86_64          randconfig-2008-20261215    gcc-14
x86_64          randconfig-2008-20261216    clang-23
x86_64          randconfig-2009-20261215    gcc-14
x86_64          randconfig-2009-20261216    clang-23
x86_64          randconfig-2010-20261215    gcc-14
x86_64          randconfig-2010-20261216    clang-23
x86_64          randconfig-2011-20261215    gcc-14
x86_64          randconfig-2011-20261216    clang-23
x86_64          randconfig-2100-20261215    gcc-14     cocci
x86_64          randconfig-2100-20261216    gcc-13     cocci
x86_64          randconfig-2101-20261215    gcc-14     cocci
x86_64          randconfig-2101-20261216    gcc-13     cocci
x86_64          randconfig-2102-20261215    gcc-14     cocci
x86_64          randconfig-2102-20261216    gcc-13     cocci
x86_64          randconfig-2103-20261215    gcc-14     cocci
x86_64          randconfig-2103-20261216    gcc-13     cocci
x86_64          randconfig-2104-20261215    gcc-14     cocci
x86_64          randconfig-2104-20261216    gcc-13     cocci
x86_64          randconfig-2105-20261215    gcc-14     cocci
x86_64          randconfig-2105-20261216    gcc-13     cocci
x86_64          randconfig-2200-20261215    clang-23   smatch
x86_64          randconfig-2200-20261216    clang-23   smatch
x86_64          randconfig-2300-20261215    clang-23   sparse
x86_64          randconfig-2300-20261216    gcc-14     sparse
x86_64          randconfig-2301-20261215    clang-23   sparse
x86_64          randconfig-2301-20261216    gcc-14     sparse
x86_64          randconfig-2302-20261215    clang-23   sparse
x86_64          randconfig-2302-20261216    gcc-14     sparse
x86_64         randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2109-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2302-20261216    gcc-16.2.0 sparse
x86_64         randconfig-r2305-20261216    gcc-16.2.0 sparse
x86_64         randconfig-r2310-20261216    gcc-15.3.0 sparse
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa             cadence_csp_defconfig    clang-24
xtensa          randconfig-2000-20261215    gcc-15.3.0
xtensa          randconfig-2000-20261216    gcc-12.5.0
xtensa          randconfig-2001-20261215    gcc-15.3.0
xtensa          randconfig-2001-20261216    gcc-12.5.0
xtensa          randconfig-2002-20261215    gcc-14
xtensa          randconfig-2002-20261216    clang-24
xtensa          randconfig-2003-20261215    gcc-14
xtensa          randconfig-2003-20261216    clang-24
xtensa          randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa          randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa         randconfig-r2111-20261216    gcc-8.5.0  cocci
xtensa         randconfig-r2306-20261216    gcc-9.5.0  sparse
xtensa         randconfig-r2307-20261216    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
