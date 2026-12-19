Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696061;
	b=yhRA19iuw2nomrCW0vGagUSjtt3K/hquKlU4bK97HQiuy3a/KjYjRXWe/j4HFBJJzsIk
	 VLJamUTghja2v79ljcGYYzBnlBQrxYqnFEZJZ+HySnA5VI9CRjue7iSyo/E7zrHRR+v7z
	 pKSz65hPVukZIURYVesEmR8SooYsVfOVkrRGD8Cc3xgApVeUCWmySyg/J5otTBxGEJwjs
	 fLEJjoNEj6XYUiLR9hwrTCv+77+O4NYSPuFuPYOdvuxet3uEuPi7DuIqYs7G34xxfCWyP
	 dNq9M5bcCL6eGvBeIBJ0A1zIBYY/Y3smygEGuDj1EwMhOn+wbA5ctme3vKeVfkQxXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=a1T5UXZrQ3yf5O+MeVr85JaLVeZoQSo9WeWSm6UD/wc=;
	b=U2iK4OvIgvtXqWShZGCNQqmtkqlbBBRvo9hPEFUNiXB+P8sviPSrCXoWTfEGY4JrGvCf
	 zPHPXGFfyl4gBoUULK5U6SyUm5mgFgF+jrV7oEpYpk5hoZX9mfA6SueqmeyPS6VgtLc2z
	 Dv/cgnf5/5BvE9yHR/Vx6HmGuISpJt6Lxw0oDdObLzgpIcfrQBHK93WkGZveU42siRhSj
	 xQ+zIfZvTDZykFw8dauK8weMjjmEycMCuOiVhZ8okaq/RhPgm1oAyCXTIOlAAPIyhzIj/
	 AwFPe1QWZjxEjPtPrj4/Rni73O+dlTdLlKgaua08BIVcOWAN7Tjz7dRF9xe33ne8RMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2EAo8gc;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F388606A333
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 16:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F388606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2EAo8gc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797696061; x=1829232061;
  h=date:from:to:cc:subject:message-id;
  bh=a1T5UXZrQ3yf5O+MeVr85JaLVeZoQSo9WeWSm6UD/wc=;
  b=P2EAo8gcitblmotqF3mA9VCcsH+5S8ED9cmreVt6n1gRlzYG/0dO5dAE
   ZASTosU7MKT3kYmsYHtkyEJ6QnRd5WcdmvYK/dSa1dNX/BLvlghd+BnYh
   8ULyIG8g/Qow1qcC1nyygtVqwWS9LsFMdzazrSIXzUtH8nP+Jo4ecyuU9
   7uPevpg/BsuBdW8qHlA6nVcIg6JHRG8fvgiyInWNvihQieMPXriH6GiBa
   4Ym/H2BGFP9tNh+hE5n2MinBY1dL/dxnqjhUpjm7ug+5m0ayTunn6a7pe
   4b3tH44G/W0qsxeMAR0MRIQf8oLjtHzShghRfs1/rwuyLu1tuOyFDKcPw
   w==;
X-CSE-ConnectionGUID: 4bl0rUylT76dySg+JcEOHA==
X-CSE-MsgGUID: /cVzihlPTkK4kToysoBQfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6757988"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6757988"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 08:01:00 -0800
X-CSE-ConnectionGUID: XHQxrlNqR/66HSCcEzCMdg==
X-CSE-MsgGUID: +hNEJZ2gQXyU8Khc1wxQ+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18304220"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 08:00:59 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xewrg-00000000TWB-1h80;
	Sat, 19 Dec 2026 16:00:56 +0000
Date: Sun, 20 Dec 2026 00:00:50 +0800
From: kernel test robot <lkp@intel.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [usb:usb-testing] BUILD REGRESSION
 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
Message-ID: <20261220000050.R0z9fdzn-lkp@intel.com>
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
branch HEAD: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261206061638.J67xJBOC-lkp@intel.com

    drivers/usb/phy/phy-generic.c:251:5-12: ERROR: PTR_ERR applied after initialization to constant on line 249

Error/Warning ids grouped by kconfigs:

recent_errors
|-- i386-randconfig-2102-20261219
|   `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line
`-- i386-randconfig-2105-20261219
    `-- drivers-usb-phy-phy-generic.c:ERROR:PTR_ERR-applied-after-initialization-to-constant-on-line

elapsed time: 2907m

configs tested: 406
configs skipped: 5

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-8.5.0
alpha        randconfig-2000-20261219    gcc-13.5.0
alpha        randconfig-2000-20261219    gcc-15.3.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2107-20261218    gcc-8.5.0  cocci
alpha       randconfig-r2310-20261219    gcc-10.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc                 haps_hs_defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-10.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-10.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-12.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-10.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    gcc-8.5.0
arc          randconfig-2006-20261219    gcc-8.5.0
arc          randconfig-2007-20261218    gcc-8.5.0
arc          randconfig-2007-20261219    gcc-8.5.0
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2311-20261219    gcc-15.3.0 sparse
arm             am200epdkit_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm                  moxart_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    clang-17
arm          randconfig-2000-20261218    clang-17
arm          randconfig-2000-20261219    gcc-16.2.0
arm          randconfig-2001-20261218    gcc-8.5.0
arm          randconfig-2001-20261219    gcc-16.2.0
arm          randconfig-2002-20261218    clang-19
arm          randconfig-2002-20261219    gcc-16.2.0
arm          randconfig-2003-20261218    gcc-14.4.0
arm          randconfig-2003-20261219    gcc-8.5.0
arm          randconfig-2004-20261218    clang-23
arm          randconfig-2004-20261219    gcc-8.5.0
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2005-20261219    gcc-8.5.0
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2308-20261219    gcc-8.5.0  sparse
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-24
arm64        randconfig-2000-20261219    gcc-16.2.0
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2001-20261219    gcc-16.2.0
arm64        randconfig-2002-20261218    gcc-13.5.0
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2003-20261218    gcc-8.5.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2004-20261218    gcc-13.5.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2005-20261218    gcc-8.5.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2006-20261218    gcc-13.5.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2102-20261219    clang-24   cocci
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-12.5.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-14.4.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2101-20261218    gcc-16.2.0 cocci
csky        randconfig-r2104-20261218    gcc-16.2.0 cocci
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261218    clang-24
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    clang-20
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2002-20261219    gcc-8.5.0
hexagon      randconfig-2003-20261218    clang-17
hexagon      randconfig-2003-20261219    gcc-8.5.0
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2100-20261218    clang-24   cocci
hexagon     randconfig-r2101-20261219    clang-24   cocci
hexagon     randconfig-r2108-20261218    clang-24   cocci
hexagon     randconfig-r2303-20261219    clang-24   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261218    gcc-14
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2002-20261218    gcc-14
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2004-20261218    gcc-14
i386         randconfig-2004-20261219    gcc-14
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2007-20261219    clang-23
i386         randconfig-2008-20261218    clang-23
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261218    clang-23
i386         randconfig-2011-20261219    clang-23
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261219    gcc-12     cocci
i386         randconfig-2102-20261219    gcc-14     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261219    clang-23   cocci
i386         randconfig-2104-20261219    gcc-14     cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261219    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2301-20261219    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386         randconfig-2302-20261219    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-16.2.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-16.2.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-20
loongarch    randconfig-2002-20261219    gcc-8.5.0
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2003-20261219    gcc-8.5.0
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2303-20261219    gcc-13.5.0 sparse
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-11.5.0
m68k         randconfig-2000-20261219    gcc-13.5.0
m68k         randconfig-2000-20261219    gcc-14.4.0
m68k         randconfig-2001-20261218    gcc-9.5.0
m68k         randconfig-2001-20261219    gcc-13.5.0
m68k         randconfig-2001-20261219    gcc-8.5.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2100-20261219    clang-24   cocci
m68k        randconfig-r2302-20261218    gcc-8.5.0  sparse
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261218    gcc-8.5.0
microblaze   randconfig-2000-20261219    gcc-11.5.0
microblaze   randconfig-2000-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2300-20261218    gcc-16.2.0 sparse
microblaze  randconfig-r2305-20261219    gcc-8.5.0  sparse
mips                   ip28_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips                   mtx1_defconfig    clang-24
mips         randconfig-2000-20261218    clang-23
mips         randconfig-2000-20261219    gcc-11.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2001-20261219    gcc-11.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2002-20261219    gcc-11.5.0
mips         randconfig-2200-20261218    clang-21   smatch
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2104-20261219    clang-24   cocci
mips        randconfig-r2304-20261219    gcc-13.5.0 sparse
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261218    gcc-10.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-11.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    gcc-10.5.0
nios2        randconfig-2002-20261219    gcc-8.5.0
nios2        randconfig-2003-20261218    gcc-11.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2301-20261219    gcc-13.5.0 sparse
nios2       randconfig-r2303-20261218    gcc-11.5.0 sparse
nios2       randconfig-r2306-20261218    gcc-9.5.0  sparse
nios2       randconfig-r2306-20261219    gcc-11.5.0 sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    gcc-14.4.0
openrisc     randconfig-2000-20261219    gcc-11.5.0
openrisc     randconfig-2001-20261218    gcc-16.2.0
openrisc     randconfig-2001-20261219    gcc-11.5.0
openrisc     randconfig-2002-20261218    gcc-10.5.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2105-20261218    gcc-15.3.0 cocci
openrisc    randconfig-r2301-20261219    gcc-12.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-14.4.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261219    clang-23
parisc       randconfig-2003-20261219    clang-23
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc      randconfig-r2301-20261218    gcc-8.5.0  sparse
parisc      randconfig-r2304-20261219    gcc-12.5.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc            adder875_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    gcc-16.2.0
powerpc               ppc64_defconfig    clang-23
powerpc      randconfig-2000-20261218    gcc-15.3.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261218    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261219    clang-23
powerpc      randconfig-2004-20261219    clang-23
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2110-20261218    clang-21   cocci
powerpc     randconfig-r2308-20261218    clang-24   sparse
powerpc     randconfig-r2309-20261218    gcc-8.5.0  sparse
powerpc     randconfig-r2309-20261219    gcc-12.5.0 sparse
powerpc             skiroot_defconfig    clang-20
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261218    clang-17
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261218    gcc-15.3.0
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261219    clang-23
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261219    clang-21   smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261218    clang-24
riscv        randconfig-2000-20261219    gcc-16.2.0
riscv        randconfig-2001-20261218    clang-20
riscv        randconfig-2001-20261219    gcc-16.2.0
riscv        randconfig-2002-20261218    gcc-11.5.0
riscv        randconfig-2002-20261219    gcc-16.2.0
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2003-20261219    gcc-16.2.0
riscv        randconfig-2004-20261218    gcc-11.5.0
riscv        randconfig-2004-20261219    gcc-16.2.0
riscv        randconfig-2005-20261218    clang-24
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2006-20261218    gcc-8.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2307-20261219    gcc-12.5.0 sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    clang-17
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    clang-24
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2109-20261218    clang-24   cocci
sh                 ap325rxa_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2001-20261218    gcc-12.5.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2002-20261218    gcc-14.4.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261218    gcc-12.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2005-20261218    gcc-16.2.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2006-20261218    gcc-16.2.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-16.2.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2103-20261219    clang-24   cocci
sh          randconfig-r2302-20261219    gcc-13.5.0 sparse
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    gcc-14.4.0
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    gcc-16.2.0
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    gcc-16.2.0
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261218    gcc-8.5.0
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2300-20261219    gcc-13.5.0 sparse
sparc64                  alldefconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    gcc-13.5.0
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    gcc-15.3.0
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261218    clang-24
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2102-20261218    clang-22   cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-24
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-24
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    gcc-13
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261218    clang-17
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2105-20261219    clang-24   cocci
um          randconfig-r2310-20261218    clang-21   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261218    gcc-14     cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261218    gcc-13     sparse
x86_64       randconfig-2301-20261219    gcc-12     sparse
x86_64       randconfig-2302-20261218    gcc-14     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64      randconfig-r2103-20261218    clang-23   cocci
x86_64      randconfig-r2305-20261219    gcc-13.5.0 sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261218    gcc-12.5.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-8.5.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    gcc-12.5.0
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261218    gcc-10.5.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2302-20261219    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
