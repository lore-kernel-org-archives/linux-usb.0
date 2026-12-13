Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187639;
	b=fGxiM8UobFs7UxzrWWd/X/coP06UfUVDIjMxI6y0jx7pmml6L7DmT56U4lybFuJbK3EF
	 Kb6fNq3vNR0E6we1mN4yuVX4c+BknvZ8MLZeLqyJokxysY2FklmpFo/HYv5bm+gglSQGR
	 xEn62YXUIGTzzMM+wfHHDkip1V06KFCFLTf2QxvonAh6ar8VEfNLH5+5ebFF+j2oWbx8f
	 n+7YfxorDUHnJlMMlFPWLdnLxa/EAINfkFz0uVuKlJLjdtkLOAKfkC/Yxqgb8O5UF9S3J
	 P/fVzhUA/yhi0UiS9pM3AY2Cznvq9jV8+DN1pBGbakg1kJFq6Z/dx8+HYBRbAL9ceOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XyF78gVUCgLRI8l6Ul6rgsWbF4LtHXUMsoFdEtx7xQk=;
	b=x5SqxJgxjoW6FAk9+lPxWwtadPdRg1uPOv+lSOl1e9fSedbhDeTUWgnB7YYrCNoX9fSh
	 WvANWe00pvdJGP23Dlmv9USRe0PNEVOE6Ha5AAsHm/4HOeGfsEmRV2wzxC061of46L8Uf
	 X9NW1ZdHdpYEj5y5866N/emUKzmRR529MxJ3tJnMdExb8oQUUf9e5Xmkrsbk5ajHtvQ2/
	 /z00EYNtkg1lJIjqEhiJI4o9i6uTzKwLQQkvK92X2QoCxnVt3FlZvN4mK4CYneNWO0WjU
	 LNm1UX9Lj7BYDLuCNrGQBX4pHJfiqCNyHla37ic3kEIeMlQLXfva4d2JikV1qD0sIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nREDRyAD;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E110D606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 18:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E110D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nREDRyAD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797187637; x=1828723637;
  h=date:from:to:cc:subject:message-id;
  bh=XyF78gVUCgLRI8l6Ul6rgsWbF4LtHXUMsoFdEtx7xQk=;
  b=nREDRyADjvlVOYipx0G1hUixiBn4VJIJzPHpe61bYvPlvIhB/zE60ZyK
   xglQnieGEVxKZdbbKb4zOHkbDLOtooKBAiyq66MvmPjNL6MeG5fJJhtcL
   m3HN6kJ+9t80/1MjH7AhOSCnshhWtR3xBI7JzVL0mEoAzCy3AfxU5BOxL
   2JjMl0eoZEH5Sk4JVwPKtHlo3/lFEeVWo1lYfhVe0UZ0Z2QIELnaQqecD
   GRPzk66WPz5vncpeTNxPgfbz8s92P72LDNWbfY5tWT+hH4lCugK6ChOHG
   95Qj1KE4YDaOpK0Vh+yuKQuLZ0uiLuQADFYGr1IzUYwmt9d0G4eaWlUPT
   Q==;
X-CSE-ConnectionGUID: q3GqeVSyTK2yb9jK0JI69w==
X-CSE-MsgGUID: F5+mb3OhQ+OIy4t5TQm6FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6069482"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6069482"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 10:47:17 -0800
X-CSE-ConnectionGUID: jJw23Lk0TiSTSw+3W48ilw==
X-CSE-MsgGUID: ePildnaITraQmvBNHYGlRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16436243"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 13 Dec 2026 10:47:16 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcobJ-00000000FH8-3aLR;
	Sun, 13 Dec 2026 18:47:13 +0000
Date: Mon, 14 Dec 2026 02:46:35 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [usb:usb-testing] BUILD REGRESSION
 07c25043b233834ee0c407f41875161f4fea1bb6
Message-ID: <20261214024635.tZs03Zq2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
branch HEAD: 07c25043b233834ee0c407f41875161f4fea1bb6  xhci: dbc: advance transfer ring dequeue pointer

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261206061638.J67xJBOC-lkp@intel.com
    https://lore.kernel.org/oe-kbuild/20261206092006.31tst6KB-lkp@intel.com

    drivers/usb/phy/phy-generic.c:251:5-12: ERROR: PTR_ERR applied after initialization to constant on line 249
    drivers/usb/typec/tcpm/tcpci_maxim_core.c:582:7-32: WARNING: Threaded IRQ with no primary handler requested without IRQF_ONESHOT (unless it is nested IRQ)

Error/Warning ids grouped by kconfigs:

recent_errors
|-- csky-randconfig-r2105-20261213
|   `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line
|-- mips-randconfig-r2110-20261213
|   `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line
|-- openrisc-randconfig-r2100-20261213
|   `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line
|-- sparc-randconfig-r2111-20261213
|   |-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line
|   `-- drivers-usb-typec-tcpm-tcpci_maxim_core.c:WARNING:Threaded-IRQ-with-no-primary-handler-requested-without-IRQF_ONESHOT-(unless-it-is-nested-IRQ)
`-- x86_64-randconfig-r2102-20261213
    `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line

elapsed time: 2896m

configs tested: 249
configs skipped: 3

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261213    gcc-13.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261213    gcc-15.3.0 smatch
alpha       randconfig-r2300-20261213    gcc-11.5.0 sparse
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261213    gcc-8.5.0
arc          randconfig-2001-20261213    gcc-15.3.0
arc          randconfig-2002-20261213    gcc-13.5.0
arc          randconfig-2003-20261213    gcc-8.5.0
arc          randconfig-2004-20261213    gcc-13.5.0
arc          randconfig-2005-20261213    gcc-11.5.0
arc          randconfig-2006-20261213    gcc-9.5.0
arc          randconfig-2007-20261213    gcc-15.3.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2100-20261212    gcc-15.3.0 cocci
arc                   tb10x_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                  collie_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm          randconfig-2000-20261213    gcc-15.3.0
arm          randconfig-2001-20261213    clang-24
arm          randconfig-2002-20261213    gcc-11.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261213    gcc-10.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2308-20261213    clang-23   sparse
arm         randconfig-r2311-20261213    clang-24   sparse
arm               spear13xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261213    clang-17
arm64        randconfig-2001-20261213    gcc-12.5.0
arm64        randconfig-2002-20261213    clang-24
arm64        randconfig-2003-20261213    clang-24
arm64        randconfig-2004-20261213    clang-24
arm64        randconfig-2005-20261213    gcc-12.5.0
arm64        randconfig-2006-20261213    gcc-14.4.0
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2107-20261213    clang-24   cocci
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261213    gcc-11.5.0
csky         randconfig-2002-20261213    gcc-16.2.0
csky         randconfig-2003-20261213    gcc-11.5.0
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2100-20261212    gcc-13.5.0 cocci
csky        randconfig-r2105-20261213    gcc-10.5.0 cocci
csky        randconfig-r2109-20261213    gcc-10.5.0 cocci
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261213    clang-24
hexagon      randconfig-2001-20261213    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261213    clang-24
hexagon      randconfig-2200-20261213    clang-24   smatch
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-23
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261213    gcc-14
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261213    gcc-14
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2301-20261213    gcc-14     sparse
i386        randconfig-r2102-20261212    gcc-14     cocci
i386        randconfig-r2309-20261213    gcc-14     sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261213    gcc-16.2.0
loongarch    randconfig-2001-20261213    clang-24
loongarch    randconfig-2002-20261213    gcc-16.2.0
loongarch    randconfig-2003-20261213    clang-19
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2105-20261212    gcc-15.3.0 cocci
m68k                      allnoconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k              m54418evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    gcc-16.2.0
m68k                  multi_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261213    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-14.4.0
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2104-20261212    gcc-12.5.0 cocci
m68k        randconfig-r2108-20261213    gcc-8.5.0  cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261213    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze  randconfig-r2310-20261213    gcc-16.2.0 sparse
mips                      allnoconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261213    gcc-8.5.0
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261213    gcc-9.5.0  smatch
mips        randconfig-r2110-20261213    gcc-8.5.0  cocci
nios2                    alldefconfig    gcc-11.5.0
nios2                     allnoconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261213    gcc-11.5.0
nios2        randconfig-2001-20261213    gcc-11.5.0
nios2        randconfig-2002-20261213    gcc-11.5.0
nios2        randconfig-2003-20261213    gcc-8.5.0
nios2        randconfig-2200-20261213    gcc-11.5.0 smatch
nios2       randconfig-r2104-20261213    gcc-8.5.0  cocci
nios2       randconfig-r2105-20261212    gcc-11.5.0 cocci
openrisc                  allnoconfig    clang-24
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261213    gcc-16.2.0
openrisc     randconfig-2001-20261213    gcc-16.2.0
openrisc     randconfig-2002-20261213    gcc-13.5.0
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc    randconfig-r2100-20261213    gcc-16.2.0 cocci
openrisc    randconfig-r2103-20261213    gcc-12.5.0 cocci
parisc                    allnoconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261213    gcc-11.5.0
parisc       randconfig-2001-20261213    gcc-8.5.0
parisc       randconfig-2002-20261213    gcc-8.5.0
parisc       randconfig-2003-20261213    gcc-9.5.0
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-15.3.0 cocci
parisc      randconfig-r2101-20261213    gcc-14.4.0 cocci
parisc      randconfig-r2301-20261213    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    clang-24
powerpc             mpc83xx_defconfig    clang-24
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261213    gcc-8.5.0
powerpc      randconfig-2001-20261213    clang-21
powerpc      randconfig-2002-20261213    clang-17
powerpc      randconfig-2003-20261213    clang-24
powerpc      randconfig-2004-20261213    clang-24
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc             tqm5200_defconfig    gcc-16.2.0
powerpc                warp_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261213    gcc-14.4.0
powerpc64    randconfig-2001-20261213    clang-23
powerpc64    randconfig-2002-20261213    clang-21
powerpc64    randconfig-2003-20261213    gcc-16.2.0
powerpc64    randconfig-2004-20261213    clang-17
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
riscv                     allnoconfig    clang-24
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261213    gcc-12.5.0
riscv        randconfig-2001-20261213    clang-17
riscv        randconfig-2002-20261213    clang-24
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261213    clang-24
riscv        randconfig-2005-20261213    clang-17
riscv        randconfig-2006-20261213    clang-23
riscv        randconfig-2007-20261213    clang-24
riscv        randconfig-2200-20261213    clang-24   smatch
s390                      allnoconfig    clang-24
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2006-20261213    gcc-16.2.0
s390         randconfig-2007-20261213    clang-24
s390         randconfig-2200-20261213    clang-24   smatch
s390        randconfig-r2302-20261213    clang-24   sparse
s390        randconfig-r2304-20261213    gcc-8.5.0  sparse
sh                        allnoconfig    clang-24
sh                          defconfig    gcc-14
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-16.2.0
sh           randconfig-2006-20261213    gcc-16.2.0
sh           randconfig-2007-20261213    gcc-11.5.0
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2305-20261213    gcc-16.2.0 sparse
sparc                     allnoconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261213    gcc-8.5.0
sparc        randconfig-2001-20261213    gcc-11.5.0
sparc        randconfig-2002-20261213    gcc-8.5.0
sparc        randconfig-2003-20261213    gcc-15.3.0
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2102-20261212    gcc-16.2.0 cocci
sparc       randconfig-r2106-20261213    gcc-8.5.0  cocci
sparc       randconfig-r2111-20261213    gcc-16.2.0 cocci
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261213    clang-24
sparc64      randconfig-2002-20261213    clang-24
sparc64      randconfig-2003-20261213    clang-21
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
um                        allnoconfig    clang-24
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261213    gcc-12
um           randconfig-2001-20261213    clang-24
um           randconfig-2002-20261213    clang-18
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2303-20261213    gcc-13     sparse
um          randconfig-r2306-20261213    clang-24   sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2002-20261213    gcc-14
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2004-20261213    gcc-14
x86_64       randconfig-2005-20261213    gcc-14
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2302-20261213    gcc-14     sparse
x86_64      randconfig-r2102-20261213    clang-23   cocci
x86_64      randconfig-r2103-20261212    clang-23   cocci
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    gcc-14
xtensa                    allnoconfig    clang-24
xtensa       randconfig-2000-20261213    gcc-8.5.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261213    gcc-15.3.0
xtensa       randconfig-2003-20261213    gcc-9.5.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
