Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751591;
	b=gU30/rI6TbjvfMGpqITtizj/q7wjH7LptsskFjM4OACsM3trq2WxrlZRkpdDC5ZZa+YC
	 8WiLUgu98GBed3bC9eOtyty205Tdth70dh1dMEkPiUQwQdrSnf0wKHf1kfPtVeT2AOvpO
	 kFQg8vIyvKyjWd5LpBtDxgP5UyamAUfrgFlw4bdaouy6whCLkLoSNT3dBbMUMQ+RahqNJ
	 +KnJaYnwBmwAY5kOBuDBHMbaMaEtn+YksIHRSYwVE8NumYHhvPLpyOJCN6C6Fn2PXOOdx
	 4B2MT9SP81IGjzGFfpObt9GNVkQSxIQMFu+tTtpcE8/hAXzU4ElBj3lt2Myk8VvFrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S17qhPOXsetZoCem3zAANxxYFErprkg+ASZxoY5M/XY=;
	b=vfFjh67GoVYqI2vxVrRP0zulVIgX/fS4LLTfmSTzGJG/yhmpFIHH08lN80snLYQiZmJs
	 N2rdHP4N8Aj51a4Z/FtTKAhc21E4JXB5PYNCfY9RkQkLq/A5dMhQ9/S2zpdZIs0FijcvD
	 70bIZkfLiRx32tUhGs4Eq/MnjFYwusILzbB8IWdKMfnNt+OMN8bCE5MYziYbG2hy5MOhb
	 aNFaoO+2AKtgcrO62eJOSVjs0/gOA+UE6gonfWyUfSPcVWvb1Qt1ni9CnjOTngIZMHJrP
	 gVz86RarSMSdT6uHmAjL1P9xN6u3paFpnUQ9gC+RrQkE61H2MvF7ZAxlDOFlyTA7+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyjD5obp;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128B8606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 21:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyjD5obp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798751590; x=1830287590;
  h=date:from:to:cc:subject:message-id;
  bh=S17qhPOXsetZoCem3zAANxxYFErprkg+ASZxoY5M/XY=;
  b=cyjD5obp9JTED7NmtMOedXyGloUdGR4eQa8NRLlpzd1GKVH8rBuYqLZ+
   eo67ZrAhzat02Jlc/PdMukVxKi1j+fWPNP1liXN8PiRoTv6DrkePY/aD2
   Ml5NIlfwlLVeANOjfNwV9S5FqeTlluJFsh6V79TJ0tbtmEBXcHqT59BKZ
   JZdwxPZtoLDbFBrfpaBSefOriPSRBSywlvCz3yTH0KBGk5Y8d1ERAUHaT
   k23dZsdVghuyyf34o6xnCGXsoCMAAuywczfOvfGnIELlX25aUqNh/pOGq
   fkttVM8GezFNvByeic42LR7/BGyJFQNLmCJl50y78UO1yOnpyrBt9ogIu
   w==;
X-CSE-ConnectionGUID: waBM8bmMTsyz0ySkc9Hyfw==
X-CSE-MsgGUID: z2HMR0eWTbWCzNiJFnEg/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7642182"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7642182"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 13:13:09 -0800
X-CSE-ConnectionGUID: eN3WAhzpSwOHSx8tiRr74Q==
X-CSE-MsgGUID: xSnt3F1bS3S1/3jt1rKDBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22718398"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 31 Dec 2026 13:13:08 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjNSL-000000002TR-2oRO;
	Thu, 31 Dec 2026 21:13:05 +0000
Date: Fri, 01 Jan 2027 05:12:48 +0800
From: kernel test robot <lkp@intel.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject: [westeri-thunderbolt:wip] BUILD REGRESSION
 ab5d63025d4b0f82baec4062aacb952f792f88c5
Message-ID: <20270101051248.SKlTOhqI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git wip
branch HEAD: ab5d63025d4b0f82baec4062aacb952f792f88c5  thunderbolt: Add support for Preferred Single Data Path DROM entry

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261231064200.ijxvImfL-lkp@intel.com

    ERROR: modpost: __ex_table+0x14dc references non-executable section '.rodata'

Error/Warning ids grouped by kconfigs:

recent_errors
`-- riscv-randconfig-2004-20261231
    `-- ERROR:__ex_table-references-non-executable-section-.rodata

elapsed time: 1466m

configs tested: 209
configs skipped: 2

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261231    gcc-12.5.0
alpha        randconfig-2001-20261231    gcc-14.4.0
alpha        randconfig-2200-20261231    gcc-10.5.0 smatch
arc                         defconfig    gcc-16.2.0
arc                    hsdk_defconfig    gcc-16.2.0
arc          randconfig-2000-20261230    gcc-8.5.0
arc          randconfig-2001-20261230    gcc-8.5.0
arc          randconfig-2002-20261230    gcc-8.5.0
arc          randconfig-2003-20261230    gcc-15.3.0
arc          randconfig-2004-20261230    gcc-13.5.0
arc          randconfig-2005-20261230    gcc-15.3.0
arc          randconfig-2006-20261231    gcc-8.5.0
arc          randconfig-2007-20261231    gcc-8.5.0
arc          randconfig-2200-20261231    gcc-10.5.0 smatch
arc         randconfig-r2308-20261231    gcc-13.5.0 sparse
arm                         defconfig    clang-20
arm                    qcom_defconfig    clang-24
arm          randconfig-2000-20261231    clang-24
arm          randconfig-2001-20261231    gcc-16.2.0
arm          randconfig-2002-20261231    clang-21
arm          randconfig-2003-20261231    clang-19
arm          randconfig-2004-20261231    gcc-8.5.0
arm          randconfig-2005-20261231    clang-23
arm          randconfig-2006-20261231    clang-21
arm         randconfig-r2306-20261231    gcc-8.5.0  sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261231    gcc-15.3.0
arm64        randconfig-2001-20261231    gcc-8.5.0
arm64        randconfig-2002-20261231    gcc-15.3.0
arm64        randconfig-2200-20261231    clang-17   smatch
arm64       randconfig-r2303-20261231    gcc-11.5.0 sparse
arm64       randconfig-r2307-20261231    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261231    gcc-12.5.0
csky         randconfig-2001-20261231    gcc-16.2.0
csky         randconfig-2200-20261231    gcc-10.5.0 smatch
csky        randconfig-r2309-20261231    gcc-13.5.0 sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261231    clang-24
hexagon      randconfig-2001-20261231    clang-24
hexagon      randconfig-2002-20261231    clang-24
hexagon      randconfig-2003-20261231    clang-24
hexagon      randconfig-2200-20261231    clang-24   smatch
hexagon     randconfig-r2101-20261231    clang-24   cocci
hexagon     randconfig-r2304-20261231    clang-22   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261231    clang-23
i386         randconfig-2001-20261231    gcc-14
i386         randconfig-2002-20261231    gcc-14
i386         randconfig-2003-20261231    gcc-14
i386         randconfig-2004-20261231    gcc-14
i386         randconfig-2005-20261231    clang-23
i386         randconfig-2006-20261231    gcc-14
i386         randconfig-2007-20261231    clang-23
i386         randconfig-2008-20261231    gcc-14
i386         randconfig-2009-20261231    clang-23
i386         randconfig-2010-20261231    gcc-14
i386         randconfig-2011-20261231    gcc-14
i386         randconfig-2012-20261231    clang-23
i386         randconfig-2100-20261231    gcc-14     cocci
i386         randconfig-2101-20261231    clang-23   cocci
i386         randconfig-2102-20261231    clang-23   cocci
i386         randconfig-2103-20261231    clang-23   cocci
i386         randconfig-2104-20261231    clang-23   cocci
i386         randconfig-2105-20261231    clang-23   cocci
i386         randconfig-2200-20261231    clang-23   smatch
i386        randconfig-r2107-20261231    gcc-14     cocci
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261231    gcc-15.3.0
loongarch    randconfig-2001-20261231    clang-24
loongarch    randconfig-2002-20261231    gcc-16.2.0
loongarch    randconfig-2003-20261231    clang-24
loongarch    randconfig-2200-20261231    gcc-16.2.0 smatch
m68k                        defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261231    gcc-8.5.0
m68k         randconfig-2001-20261231    gcc-11.5.0
m68k         randconfig-2200-20261231    gcc-15.3.0 smatch
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261231    gcc-12.5.0
microblaze   randconfig-2001-20261231    gcc-8.5.0
microblaze   randconfig-2200-20261231    gcc-10.5.0 smatch
microblaze  randconfig-r2103-20261231    gcc-14.4.0 cocci
mips        econet_en751221_defconfig    gcc-16.2.0
mips         randconfig-2000-20261231    clang-24
mips         randconfig-2001-20261231    gcc-16.2.0
mips         randconfig-2002-20261231    clang-24
mips         randconfig-2200-20261231    clang-24   smatch
mips        randconfig-r2100-20261231    clang-18   cocci
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261231    gcc-11.5.0
nios2        randconfig-2001-20261231    gcc-10.5.0
nios2        randconfig-2002-20261231    gcc-11.5.0
nios2        randconfig-2003-20261231    gcc-8.5.0
nios2        randconfig-2200-20261231    gcc-10.5.0 smatch
nios2       randconfig-r2108-20261231    gcc-11.5.0 cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261231    gcc-16.2.0
openrisc     randconfig-2001-20261231    gcc-16.2.0
openrisc     randconfig-2002-20261231    gcc-16.2.0
openrisc     randconfig-2200-20261231    gcc-10.5.0 smatch
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261231    gcc-14.4.0
parisc       randconfig-2001-20261231    gcc-16.2.0
parisc       randconfig-2002-20261231    gcc-14.4.0
parisc       randconfig-2003-20261231    gcc-8.5.0
parisc      randconfig-r2104-20261231    gcc-13.5.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc       mpc834x_itxgp_defconfig    clang-24
powerpc      randconfig-2000-20261231    gcc-8.5.0
powerpc      randconfig-2001-20261231    gcc-15.3.0
powerpc      randconfig-2002-20261231    clang-24
powerpc      randconfig-2003-20261231    clang-22
powerpc      randconfig-2004-20261231    gcc-13.5.0
powerpc      randconfig-2200-20261231    gcc-8.5.0  smatch
powerpc             redwood_defconfig    clang-24
powerpc64    randconfig-2000-20261231    gcc-15.3.0
powerpc64    randconfig-2001-20261231    gcc-8.5.0
powerpc64    randconfig-2002-20261231    clang-24
powerpc64    randconfig-2003-20261231    gcc-8.5.0
powerpc64    randconfig-2004-20261231    clang-17
powerpc64    randconfig-2200-20261231    gcc-10.5.0 smatch
powerpc64   randconfig-r2106-20261231    gcc-13.5.0 cocci
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261231    clang-20
riscv        randconfig-2001-20261231    gcc-15.3.0
riscv        randconfig-2002-20261231    gcc-13.5.0
riscv        randconfig-2003-20261231    gcc-15.3.0
riscv        randconfig-2004-20261231    gcc-9.5.0
riscv        randconfig-2005-20261231    gcc-11.5.0
riscv        randconfig-2006-20261231    gcc-9.5.0
riscv        randconfig-2007-20261231    gcc-11.5.0
riscv        randconfig-2200-20261231    clang-17   smatch
s390                        defconfig    clang-23
s390         randconfig-2000-20261231    gcc-8.5.0
s390         randconfig-2001-20261231    clang-24
s390         randconfig-2002-20261231    clang-24
s390         randconfig-2003-20261231    clang-17
s390         randconfig-2004-20261231    clang-20
s390         randconfig-2005-20261231    gcc-8.5.0
s390         randconfig-2006-20261231    clang-17
s390         randconfig-2007-20261231    gcc-11.5.0
s390         randconfig-2200-20261231    gcc-15.3.0 smatch
sh                 apsh4a3a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261231    gcc-12.5.0
sh           randconfig-2001-20261231    gcc-10.5.0
sh           randconfig-2002-20261231    gcc-16.2.0
sh           randconfig-2003-20261231    gcc-14.4.0
sh           randconfig-2004-20261231    gcc-16.2.0
sh           randconfig-2005-20261231    gcc-16.2.0
sh           randconfig-2006-20261231    gcc-16.2.0
sh           randconfig-2007-20261231    gcc-14.4.0
sh           randconfig-2200-20261231    gcc-10.5.0 smatch
sh                   se7705_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261231    gcc-12.5.0
sparc        randconfig-2001-20261231    gcc-16.2.0
sparc        randconfig-2002-20261231    gcc-12.5.0
sparc        randconfig-2003-20261231    gcc-8.5.0
sparc        randconfig-2200-20261231    gcc-16.2.0 smatch
sparc       randconfig-r2305-20261231    gcc-8.5.0  sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261231    gcc-9.5.0
sparc64      randconfig-2001-20261231    clang-24
sparc64      randconfig-2002-20261231    clang-24
sparc64      randconfig-2003-20261231    clang-20
sparc64      randconfig-2200-20261231    gcc-11.5.0 smatch
sparc64     randconfig-r2102-20261231    clang-24   cocci
sparc64     randconfig-r2110-20261231    clang-20   cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261231    clang-24
um           randconfig-2001-20261231    clang-17
um           randconfig-2002-20261231    clang-24
um           randconfig-2003-20261231    clang-24
um           randconfig-2200-20261231    gcc-14     smatch
um          randconfig-r2111-20261231    clang-24   cocci
um          randconfig-r2302-20261231    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261231    gcc-14
x86_64       randconfig-2001-20261231    gcc-14
x86_64       randconfig-2002-20261231    gcc-14
x86_64       randconfig-2003-20261231    gcc-14
x86_64       randconfig-2004-20261231    clang-23
x86_64       randconfig-2005-20261231    gcc-14
x86_64       randconfig-2006-20261231    clang-23
x86_64       randconfig-2007-20261231    gcc-14
x86_64       randconfig-2008-20261231    gcc-14
x86_64       randconfig-2009-20261231    gcc-14
x86_64       randconfig-2010-20261231    gcc-14
x86_64       randconfig-2011-20261231    gcc-14
x86_64       randconfig-2100-20261231    clang-23   cocci
x86_64       randconfig-2101-20261231    gcc-14     cocci
x86_64       randconfig-2102-20261231    clang-23   cocci
x86_64       randconfig-2103-20261231    clang-23   cocci
x86_64       randconfig-2104-20261231    clang-23   cocci
x86_64       randconfig-2105-20261231    clang-23   cocci
x86_64       randconfig-2200-20261231    clang-23   smatch
x86_64      randconfig-r2105-20261231    gcc-14     cocci
x86_64      randconfig-r2109-20261231    gcc-14     cocci
x86_64      randconfig-r2300-20261231    gcc-14     sparse
x86_64      randconfig-r2301-20261231    clang-23   sparse
xtensa       randconfig-2000-20261231    gcc-14.4.0
xtensa       randconfig-2001-20261231    gcc-8.5.0
xtensa       randconfig-2002-20261231    gcc-10.5.0
xtensa       randconfig-2200-20261231    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
