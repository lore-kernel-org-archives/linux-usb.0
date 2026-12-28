Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461082;
	b=AVD2TlXQDqjh9n/fULrcbkHMgLNOep6fS8adh16gU+mR/NyXNSsKZdpyibcAceZYsdqG
	 LlVOlSDKPgvFHC9PtHfj7D387MbjZSmmuj9xNVJKt0i0XueIW6VfGL0CuUPiQEea0Rx7j
	 Bt/1xQrTzojvoxtgFRqmWpL64ltdhG5Pqj903KRX+71KHQKKvdeN/uBxATOezOWKlGJuO
	 b8mJtoaDJ6dram0AO16jivMgO6GE3n0oJf/kiFktm4PCdCMAY2s5rKCQnDvn1ASzGN4dI
	 65mia75nau2+7xLWj6ECjKZK39+0fzs5c7PavUatyZVdhMAldiZLhRKoB9dfA1Mla9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461082;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7tFeAU5lb53G9N2ivd+rypmUQIH74I+JnmwdfAwHmLk=;
	b=S00ZnGWSJVh/uPJfhI6hskRf3q0MW2gRYJILbfHOCuYy2wOhHxOWcfb/o9c6yDBdLFae
	 GEA0s93z307xuIimJXhixiUxzkcrl1GxeDM3BfgC5QFtR3YL96nMlgSmM5ZomRB/dymbd
	 kINUe7TGZFKnH06FumtLZUdhbo95vbfoTS3dA3fV30NVxVwvBri7WAzjXK1ALqDlim5Qe
	 3Hpsy7SjTSEMTmOO937XTGmdfrhioXU6n6Co91d7MP9CAlA5db7E/+KG9f4j6OxbYmIyT
	 u8Vg9aWFAaI+J9tCArWmx11xuP3k1CGauWlwfSiZwUHrgVNUZaIeKUe4tBHSrYEBr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PjGwhuqi;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC20606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 12:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PjGwhuqi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798461080; x=1829997080;
  h=date:from:to:cc:subject:message-id;
  bh=7tFeAU5lb53G9N2ivd+rypmUQIH74I+JnmwdfAwHmLk=;
  b=PjGwhuqip+FB76HnmW8J9+Ti61GaKtQFEExYVuACRWMDa2INBoLat72h
   ad9Prdj6D7m7mF88u0B+03qdjq5TiGlH+165u5gibBvvD61AGnXOeSq+E
   2slJPF9Q2/84ZamGMJNRCqr8eA1R1U924Dzcw0oTy/38UlNEcyjYeKTMw
   Eqt3WE3rgLV94C2aJtIuSxwkZKQ7Pfgenkvssjj3S76LpVEuRE/jNN59R
   iDLyRT6jndGlx6blUvIQvYCDVhoKxnWS0wOI87R9LEdSn/TfBbl2CIjj8
   YbmW5+iLo/0KdEtEJihMuLgI71/x4prdH3A3QfwbaSu6bVlZR0IcCEfmg
   Q==;
X-CSE-ConnectionGUID: EQCmlOqtRAi61QcVK9/qcw==
X-CSE-MsgGUID: 3U5tVOCYTwaYdaJzuxpGTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7423015"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7423015"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 04:31:19 -0800
X-CSE-ConnectionGUID: FYzbAiQRQHa95cUY5gqUjQ==
X-CSE-MsgGUID: M/zBW8Q4R5ekBL1J2y1+Pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="19932299"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 28 Dec 2026 04:31:18 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi9sh-00000000ExW-4B4o;
	Mon, 28 Dec 2026 12:31:15 +0000
Date: Mon, 28 Dec 2026 20:30:23 +0800
From: kernel test robot <lkp@intel.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject: [westeri-thunderbolt:wip] BUILD REGRESSION
 9d31f37e0f157732376729b6ee412b7974142188
Message-ID: <20261228203023.IkksTqz8-lkp@intel.com>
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
branch HEAD: 9d31f37e0f157732376729b6ee412b7974142188  thunderbolt: Add support for Preferred Single Data Path DROM entry

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261227173544.Nk8Vyn3q-lkp@intel.com

    ERROR: modpost: __ex_table+0x1cfc references non-executable section '.printk_index'

Error/Warning ids grouped by kconfigs:

recent_errors
`-- riscv-randconfig-2001-20261227
    `-- ERROR:__ex_table-references-non-executable-section-.printk_index

elapsed time: 1475m

configs tested: 226
configs skipped: 2

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261227    gcc-15.3.0
alpha        randconfig-2001-20261227    gcc-9.5.0
alpha        randconfig-2200-20261227    gcc-13.5.0 smatch
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261227    gcc-8.5.0
arc          randconfig-2001-20261227    gcc-13.5.0
arc          randconfig-2002-20261227    gcc-8.5.0
arc          randconfig-2003-20261227    gcc-8.5.0
arc          randconfig-2004-20261227    gcc-15.3.0
arc          randconfig-2005-20261227    gcc-8.5.0
arc          randconfig-2006-20261227    gcc-15.3.0
arc          randconfig-2007-20261227    gcc-13.5.0
arc          randconfig-2200-20261227    gcc-8.5.0  smatch
arc         randconfig-r2311-20261227    gcc-15.3.0 sparse
arm                         defconfig    clang-20
arm                keystone_defconfig    gcc-16.2.0
arm          randconfig-2000-20261227    gcc-13.5.0
arm          randconfig-2001-20261227    gcc-15.3.0
arm          randconfig-2002-20261227    gcc-13.5.0
arm          randconfig-2003-20261227    gcc-11.5.0
arm          randconfig-2004-20261227    clang-24
arm          randconfig-2005-20261227    gcc-11.5.0
arm          randconfig-2006-20261227    clang-17
arm          randconfig-2200-20261227    gcc-8.5.0  smatch
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261227    gcc-12.5.0
arm64        randconfig-2001-20261227    clang-24
arm64        randconfig-2002-20261227    gcc-16.2.0
arm64        randconfig-2003-20261227    clang-21
arm64        randconfig-2004-20261227    clang-17
arm64        randconfig-2005-20261227    gcc-10.5.0
arm64        randconfig-2006-20261227    gcc-8.5.0
arm64        randconfig-2200-20261227    clang-21   smatch
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261227    gcc-11.5.0
csky         randconfig-2001-20261227    gcc-16.2.0
csky         randconfig-2002-20261227    gcc-15.3.0
csky         randconfig-2003-20261227    gcc-9.5.0
csky         randconfig-2200-20261227    gcc-13.5.0 smatch
csky        randconfig-r2106-20261227    gcc-10.5.0 cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261227    clang-24
hexagon      randconfig-2001-20261227    clang-17
hexagon      randconfig-2002-20261227    clang-21
hexagon      randconfig-2003-20261227    clang-19
hexagon      randconfig-2200-20261227    clang-24   smatch
hexagon     randconfig-r2101-20261227    clang-17   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261227    clang-23
i386         randconfig-2001-20261227    clang-23
i386         randconfig-2002-20261227    clang-23
i386         randconfig-2003-20261227    clang-23
i386         randconfig-2004-20261227    gcc-14
i386         randconfig-2005-20261227    clang-23
i386         randconfig-2006-20261227    clang-23
i386         randconfig-2007-20261227    gcc-13
i386         randconfig-2008-20261227    clang-23
i386         randconfig-2009-20261227    clang-23
i386         randconfig-2010-20261227    clang-23
i386         randconfig-2011-20261227    clang-23
i386         randconfig-2012-20261227    gcc-14
i386         randconfig-2100-20261227    gcc-14     cocci
i386         randconfig-2101-20261227    gcc-14     cocci
i386         randconfig-2102-20261227    clang-23   cocci
i386         randconfig-2103-20261227    clang-23   cocci
i386         randconfig-2104-20261227    gcc-14     cocci
i386         randconfig-2105-20261227    clang-23   cocci
i386         randconfig-2200-20261227    gcc-14     smatch
i386         randconfig-2300-20261227    gcc-14     sparse
i386         randconfig-2301-20261227    gcc-14     sparse
i386         randconfig-2302-20261227    gcc-14     sparse
i386        randconfig-r2308-20261227    clang-23   sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261227    gcc-12.5.0
loongarch    randconfig-2001-20261227    clang-18
loongarch    randconfig-2002-20261227    gcc-16.2.0
loongarch    randconfig-2003-20261227    gcc-16.2.0
loongarch    randconfig-2200-20261227    clang-24   smatch
loongarch   randconfig-r2102-20261227    clang-18   cocci
loongarch   randconfig-r2104-20261227    clang-21   cocci
m68k                        defconfig    gcc-16.2.0
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261227    gcc-14.4.0
m68k         randconfig-2001-20261227    gcc-16.2.0
m68k         randconfig-2200-20261227    gcc-8.5.0  smatch
microblaze               alldefconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261227    gcc-15.3.0
microblaze   randconfig-2001-20261227    gcc-13.5.0
microblaze   randconfig-2200-20261227    gcc-9.5.0  smatch
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261227    clang-24
mips         randconfig-2001-20261227    gcc-8.5.0
mips         randconfig-2002-20261227    gcc-8.5.0
mips         randconfig-2200-20261227    clang-24   smatch
mips        randconfig-r2300-20261227    clang-24   sparse
mips        randconfig-r2301-20261227    clang-24   sparse
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261227    gcc-8.5.0
nios2        randconfig-2001-20261227    gcc-8.5.0
nios2        randconfig-2002-20261227    gcc-11.5.0
nios2        randconfig-2003-20261227    gcc-8.5.0
nios2        randconfig-2200-20261227    gcc-8.5.0  smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261227    gcc-11.5.0
openrisc     randconfig-2001-20261227    gcc-9.5.0
openrisc     randconfig-2002-20261227    gcc-16.2.0
openrisc     randconfig-2200-20261227    gcc-13.5.0 smatch
openrisc    randconfig-r2110-20261227    gcc-11.5.0 cocci
openrisc    randconfig-r2111-20261227    gcc-13.5.0 cocci
openrisc    randconfig-r2302-20261227    gcc-14.4.0 sparse
openrisc    randconfig-r2310-20261227    gcc-9.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261227    gcc-9.5.0
parisc       randconfig-2001-20261227    gcc-8.5.0
parisc       randconfig-2002-20261227    gcc-9.5.0
parisc       randconfig-2003-20261227    gcc-11.5.0
parisc       randconfig-2200-20261227    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261227    gcc-14.4.0 cocci
parisc      randconfig-r2103-20261227    gcc-12.5.0 cocci
parisc      randconfig-r2309-20261227    gcc-14.4.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc              pmac32_defconfig    clang-24
powerpc      randconfig-2000-20261227    gcc-10.5.0
powerpc      randconfig-2001-20261227    gcc-12.5.0
powerpc      randconfig-2002-20261227    gcc-8.5.0
powerpc      randconfig-2003-20261227    clang-19
powerpc      randconfig-2004-20261227    clang-24
powerpc      randconfig-2200-20261227    clang-24   smatch
powerpc     randconfig-r2109-20261227    clang-24   cocci
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    clang-24
powerpc64    randconfig-2000-20261227    gcc-8.5.0
powerpc64    randconfig-2001-20261227    gcc-10.5.0
powerpc64    randconfig-2002-20261227    clang-17
powerpc64    randconfig-2003-20261227    clang-24
powerpc64    randconfig-2004-20261227    gcc-8.5.0
powerpc64    randconfig-2200-20261227    clang-24   smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261227    clang-24
riscv        randconfig-2001-20261227    gcc-16.2.0
riscv        randconfig-2002-20261227    gcc-8.5.0
riscv        randconfig-2003-20261227    clang-19
riscv        randconfig-2004-20261227    clang-24
riscv        randconfig-2005-20261227    clang-23
riscv        randconfig-2006-20261227    clang-24
riscv        randconfig-2007-20261227    gcc-12.5.0
riscv        randconfig-2200-20261227    clang-19   smatch
riscv       randconfig-r2105-20261227    clang-24   cocci
riscv       randconfig-r2305-20261227    clang-23   sparse
riscv       randconfig-r2307-20261227    clang-19   sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261227    gcc-10.5.0
s390         randconfig-2001-20261227    clang-24
s390         randconfig-2002-20261227    clang-24
s390         randconfig-2003-20261227    clang-19
s390         randconfig-2004-20261227    clang-17
s390         randconfig-2005-20261227    gcc-8.5.0
s390         randconfig-2006-20261227    clang-21
s390         randconfig-2007-20261227    gcc-16.2.0
s390         randconfig-2200-20261227    clang-24   smatch
s390        randconfig-r2107-20261227    clang-23   cocci
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261227    gcc-16.2.0
sh           randconfig-2001-20261227    gcc-16.2.0
sh           randconfig-2002-20261227    gcc-11.5.0
sh           randconfig-2003-20261227    gcc-9.5.0
sh           randconfig-2004-20261227    gcc-15.3.0
sh           randconfig-2005-20261227    gcc-16.2.0
sh           randconfig-2006-20261227    gcc-15.3.0
sh           randconfig-2007-20261227    gcc-9.5.0
sh           randconfig-2200-20261227    gcc-9.5.0  smatch
sh                sh7785lcr_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261227    gcc-15.3.0
sparc        randconfig-2001-20261227    gcc-16.2.0
sparc        randconfig-2002-20261227    gcc-15.3.0
sparc        randconfig-2003-20261227    gcc-16.2.0
sparc        randconfig-2200-20261227    gcc-16.2.0 smatch
sparc       randconfig-r2306-20261227    gcc-13.5.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261227    clang-21
sparc64      randconfig-2001-20261227    clang-20
sparc64      randconfig-2002-20261227    clang-20
sparc64      randconfig-2003-20261227    gcc-12.5.0
sparc64      randconfig-2200-20261227    clang-20   smatch
sparc64     randconfig-r2304-20261227    clang-20   sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261227    gcc-14
um           randconfig-2001-20261227    gcc-14
um           randconfig-2002-20261227    gcc-14
um           randconfig-2003-20261227    gcc-12
um           randconfig-2200-20261227    clang-22   smatch
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261227    clang-23
x86_64       randconfig-2001-20261227    clang-23
x86_64       randconfig-2002-20261227    clang-23
x86_64       randconfig-2003-20261227    clang-23
x86_64       randconfig-2004-20261227    gcc-14
x86_64       randconfig-2005-20261227    clang-23
x86_64       randconfig-2006-20261227    clang-23
x86_64       randconfig-2007-20261227    gcc-14
x86_64       randconfig-2008-20261227    gcc-14
x86_64       randconfig-2009-20261227    clang-23
x86_64       randconfig-2010-20261227    gcc-14
x86_64       randconfig-2011-20261227    gcc-14
x86_64       randconfig-2100-20261227    clang-23   cocci
x86_64       randconfig-2101-20261227    gcc-14     cocci
x86_64       randconfig-2102-20261227    gcc-14     cocci
x86_64       randconfig-2103-20261227    gcc-14     cocci
x86_64       randconfig-2104-20261227    clang-23   cocci
x86_64       randconfig-2105-20261227    gcc-14     cocci
x86_64       randconfig-2200-20261227    clang-23   smatch
x86_64       randconfig-2300-20261227    clang-23   sparse
x86_64       randconfig-2301-20261227    gcc-14     sparse
x86_64       randconfig-2302-20261227    gcc-14     sparse
x86_64      randconfig-r2303-20261227    clang-23   sparse
xtensa       randconfig-2000-20261227    gcc-13.5.0
xtensa       randconfig-2001-20261227    gcc-15.3.0
xtensa       randconfig-2002-20261227    gcc-9.5.0
xtensa       randconfig-2003-20261227    gcc-8.5.0
xtensa       randconfig-2200-20261227    gcc-11.5.0 smatch
xtensa      randconfig-r2108-20261227    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
