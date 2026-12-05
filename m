Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500480;
	b=QICnFnSy434sQRwGLTeaPhrz3Fho8YFoCvTgexq4d9n46CJhO/Hfyq9nFK7SRB7etrRY
	 YEtW6Ko1RBsmqmm7PonBYIDAf3rd5RSuF6dVY1PdnE/Ka1fHyjLWfu70B/BDbmLGAg6f1
	 S0atXH+lZaPD4PBQOPv4mVVunaKBXZvwv5VaoRKYISa+TWjEIW+YrkDLlDGdMF4hEZVSW
	 2gM3MCu7WcJC+RN+ex5SLZSTLO34Z8IxtKLwPDnZW1rZWEnZHCmxR9KoPwTGsY3oC/6PF
	 0QfCvWTPt7Fo8VU8jLlrj3h0/0EUxHaX8cRRVYr3FaZTxYsaaOZBoMmsNies/oNdfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CnQURhUmuIp07CcSnSjGztV03RvTanEnGz7R+dJjmjc=;
	b=xWkPiGxPPZ5g3Qnr5g6Zw7fFtWY5ZyoWtG7I5vYNeQF4hVL79J/DBNZm5FA4CHDQoxsL
	 wCrmTqR/CHj4nILCt0Qzq2+OfhOF6lm6Z4hR5C6SSb6HnBiPEqf3Przs3YoeCWLwvlzsE
	 cnF1DjubivfBQX0Nf2B3WBaDlcj8Uer80+BJIk7PhZNmn1c1ozr7kIz+5zhCBcwDz4hpp
	 PzTMd1YVei72CmXPLFOnNGvrE4h0J3TiPpHgx7DhH50ONiYBowfHK0WCeyv6OtntIutRH
	 6N6T403CqxQyF7AGbAme3txkojF+RGkJm0YCtPNJeLNeeHJ3avyVTcjneYTAdN2ARJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCHSqjTc;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A934D606A31F
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 19:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A934D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCHSqjTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500480; x=1828036480;
  h=date:from:to:cc:subject:message-id;
  bh=CnQURhUmuIp07CcSnSjGztV03RvTanEnGz7R+dJjmjc=;
  b=ZCHSqjTcqSlRkwUp1+oLtfde5hIjgVVW5K9QFJlL5AaZG6DPrhugKPl+
   ggOXp5v8oXtzCXZYe9Ze7RK9zbqz0l+pybPVKMn2JC5zACjAZnSZ9nOTE
   pKlHWOINzm6isy6geTYOHCb6FWy/MTzjW0Xcb0R4kwLpNBQPJ4kKpmRIN
   2hnKjCYiUFuFXrxKVD0fJ6/NwJt0XGbxwnwObtpcO4/3/A5qVH4JN4M3u
   sqAvi+vmqAcnFQpVSVhqBLOKUPKpapFxL7gfPEmzQqzRary31lpX2sBZ9
   jVu6XY3jV5nLFzmCuOebOK3IuhdJAgF/DQJX39F2QEAgbOxWv229E4IYV
   A==;
X-CSE-ConnectionGUID: uBt9vU1kRlOePvxC2jGTQw==
X-CSE-MsgGUID: vpgOOcqbQfWd0mq6vO7/Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5378730"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378730"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:54:40 -0800
X-CSE-ConnectionGUID: UqZe2KoRSBWDykBknzjaCw==
X-CSE-MsgGUID: Is4PCM33Qvql//Af3k6LnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14367250"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 11:54:38 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvq7-00000001mt7-2gc8;
	Sat, 05 Dec 2026 19:54:35 +0000
Date: Sun, 06 Dec 2026 03:54:15 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [usb:usb-testing] BUILD SUCCESS
 d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
Message-ID: <20261206035414.vs5NOQCG-lkp@intel.com>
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
branch HEAD: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2  USB: dwc2: shut down the wakeup timer before removing the HCD

elapsed time: 799m

configs tested: 400
configs skipped: 27

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261204    gcc-14     cocci
alpha                randconfig-r2107-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261204    clang-20   cocci
alpha                randconfig-r2111-20261204    clang-24   cocci
alpha                randconfig-r2300-20261204    gcc-11.5.0 sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2107-20261204    clang-24   cocci
arc                  randconfig-r2110-20261204    clang-20   cocci
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2302-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2308-20261204    gcc-11.5.0 sparse
arc                  randconfig-r2309-20261204    clang-20   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                       integrator_defconfig    gcc-16.2.0
arm                           ixp4xx_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2101-20261204    gcc-14.4.0 cocci
arm                  randconfig-r2101-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261204    clang-24   cocci
arm                  randconfig-r2109-20261204    clang-24   cocci
arm                  randconfig-r2309-20261204    clang-24   sparse
arm                  randconfig-r2310-20261204    gcc-11.5.0 sparse
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2100-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2102-20261204    clang-24   cocci
arm64                randconfig-r2103-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2106-20261204    clang-24   cocci
arm64                randconfig-r2108-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261204    gcc-10.5.0 cocci
arm64                randconfig-r2303-20261204    gcc-16.2.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2105-20261204    gcc-14     cocci
csky                 randconfig-r2107-20261204    clang-20   cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2302-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2306-20261204    clang-24   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2106-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261204    clang-24   cocci
hexagon              randconfig-r2303-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2304-20261204    gcc-16.2.0 sparse
hexagon              randconfig-r2306-20261204    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-14     cocci
i386                 randconfig-r2302-20261204    gcc-11.5.0 sparse
i386                 randconfig-r2308-20261204    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2104-20261204    clang-24   cocci
loongarch            randconfig-r2104-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261204    clang-24   cocci
loongarch            randconfig-r2106-20261204    clang-20   cocci
loongarch            randconfig-r2106-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2301-20261204    gcc-16.2.0 sparse
loongarch            randconfig-r2306-20261204    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2104-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2303-20261204    gcc-10.5.0 sparse
m68k                 randconfig-r2303-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2304-20261204    gcc-11.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2105-20261204    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2305-20261204    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2105-20261204    gcc-14.4.0 cocci
mips                 randconfig-r2106-20261204    gcc-10.5.0 cocci
mips                 randconfig-r2110-20261204    clang-24   cocci
mips                 randconfig-r2304-20261204    clang-24   sparse
mips                 randconfig-r2305-20261204    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2109-20261204    clang-24   cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261204    gcc-11.5.0 sparse
nios2                randconfig-r2304-20261204    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2111-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2308-20261204    clang-17   sparse
openrisc             randconfig-r2309-20261204    gcc-8.5.0  sparse
openrisc             randconfig-r2311-20261204    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2107-20261204    clang-24   cocci
parisc               randconfig-r2110-20261204    clang-24   cocci
parisc               randconfig-r2303-20261204    gcc-16.2.0 sparse
parisc               randconfig-r2309-20261204    clang-17   sparse
parisc               randconfig-r2311-20261204    gcc-8.5.0  sparse
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         cell_defconfig    gcc-16.2.0
powerpc                     ge_imp3a_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-14     cocci
powerpc              randconfig-r2303-20261204    clang-24   sparse
powerpc              randconfig-r2304-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2306-20261204    clang-24   sparse
powerpc              randconfig-r2306-20261204    gcc-8.5.0  sparse
powerpc              randconfig-r2308-20261204    clang-22   sparse
powerpc              randconfig-r2311-20261204    clang-22   sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261204    clang-24   cocci
powerpc64            randconfig-r2101-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261204    clang-24   cocci
powerpc64            randconfig-r2103-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2307-20261204    clang-17   sparse
powerpc64            randconfig-r2311-20261204    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2103-20261204    gcc-14     cocci
riscv                randconfig-r2103-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261204    clang-24   sparse
riscv                randconfig-r2301-20261204    gcc-16.2.0 sparse
riscv                randconfig-r2305-20261204    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                           debug_defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2106-20261204    clang-24   cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2111-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2307-20261204    clang-24   sparse
s390                 randconfig-r2308-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           r7780mp_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2100-20261204    gcc-14     cocci
sh                   randconfig-r2103-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2111-20261204    clang-20   cocci
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2101-20261204    clang-24   cocci
sparc                randconfig-r2105-20261204    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261204    gcc-16.2.0 cocci
sparc                randconfig-r2302-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261204    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2102-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2108-20261204    clang-20   cocci
sparc64              randconfig-r2301-20261204    gcc-10.5.0 sparse
sparc64              randconfig-r2307-20261204    clang-20   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2307-20261204    clang-24   sparse
um                   randconfig-r2309-20261204    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2100-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2307-20261204    clang-22   sparse
x86_64               randconfig-r2307-20261204    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261204    clang-24   cocci
xtensa               randconfig-r2108-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2300-20261204    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
