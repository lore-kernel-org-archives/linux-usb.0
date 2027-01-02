Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885140;
	b=JhuKE/I1hpyNCey8B4dgA/4zFCZoxO3JoPO5oSWYkOu9iYzJZiSXABrdRFGoAOyWxgor
	 SI74KEadmehyiBDTBYVl2jRjQztoJGvbbBr+no6iDuiYgIugurX8cdg7gKI4m2OV7lVhY
	 UbLVoLOizlD+K31YxXskgZCbdGYGcD7jh9079UFfW+gQBdxXWGd+ZkKYITG4QejmnPv1A
	 zSlKN1xOgNCOfEJ5x0IYtVYkoPr7JaZajP7VhznKKxeOPJ0hOGUe/0ZbO77QbKe+9AUoR
	 UEsjE8vyJHWHolq+jOsOzVfZ/XZlngYx1bzzlykGyFeMN7/5Ojf2+FlDhzQ26CTqAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=7NIQ222zDbioccaGpLvOKJexitBrVS2s0cmM0bSzrMs=;
	b=tcHy23xfpnqC+koamdA8k+rfDYQd++hYI1FhqhzZ0R4ls8ryZllpllG9nGbdbPB3xe6b
	 8B5wvGi2cWccx4RMVcCkTqJf+UA0DMrKalAdqqNi26UGjqIRn+TGMmVaRaIzA5XWFVMHy
	 vQUi/Tr28VBIVt1hzIWTx9zZjxsHABcsXTyN5MCi0AolenOEvPZGUOKWfuBZa6Cw9lCMj
	 sPUp2qclO6HqXSEZmlJP27tqsQbvqUdW/suo7jKQUXyxz/XsHbl5jkUH9u2qqfcMrfRTO
	 FNX/tmDcaSQzwjhBpQiLFUvCynNpvq17rei0WnZrxEDRetCitNjy30QyNSIILafRqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=KTw0kakw;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B5B606A31F;
	Sat,  2 Jan 2027 10:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=KTw0kakw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=7NIQ222zDbioccaGpLvOKJexitBrVS2s0cmM0bSzrMs=;
  b=KTw0kakwxLxntdQIfRMtdCjwwE5xJmJ7wynw1zBrO0/+sBgnEPbuz9Fu
   kSnDI3v19edqPTrCELnOSWb+9f884fp3LgtExfLTcfWE5dx/ZISIg8M6/
   PhgRLLy0yGjQAFRE/MtIO6Ei5HtdP8XlJ4htxSMWShl4dMDRA5YsM4Lpy
   Y=;
X-CSE-ConnectionGUID: 4je68DxYQa2rrNAESNOz4Q==
X-CSE-MsgGUID: 3mxCoqNbR56ykKHUD9TDNg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,142,1794870000"; 
   d="scan'208";a="312471365"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 11:18:58 +0100
Date: Sat, 2 Jan 2027 11:18:57 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>, 
    Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
    Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Subject: Re: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
 (fwd)
Message-ID: <25fa9cd2-cc97-7326-7d2b-f42d73d6621@inria.fr>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold lets clang check callers.

julia

---------- Forwarded message ----------
Date: Sat, 2 Jan 2027 05:15:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
References: <20261228104540.2483332-1-faisal.hassan@oss.qualcomm.com>
TO: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
TO: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: linux-usb@vger.kernel.org
CC: linux-arm-msm@vger.kernel.org
CC: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

Hi Faisal,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 190437dbf86ed6ae20b8d57d45f9c559c49abfe9]

url:    https://github.com/intel-lab-lkp/linux/commits/Faisal-Hassan/usb-dwc3-Program-eUSB2-UTMI-opmode-in-host-mode/20261228-161540
base:   190437dbf86ed6ae20b8d57d45f9c559c49abfe9
patch link:    https://lore.kernel.org/r/20261228104540.2483332-1-faisal.hassan%40oss.qualcomm.com
patch subject: [PATCH] usb: dwc3: Program eUSB2 UTMI opmode in host mode
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102050928.sYfPTLTC-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102050928.sYfPTLTC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/usb/dwc3/core.c:133:1-20: __dwc3_enable_susphy() asserts &dwc->lock is held but lacks __must_hold(&dwc->lock) or __must_hold_shared(&dwc->lock)
>> drivers/usb/dwc3/core.c:174:1-20: dwc3_set_eusb2_host_opmode() asserts &dwc->lock is held but lacks __must_hold(&dwc->lock) or __must_hold_shared(&dwc->lock); check prototype

vim +174 drivers/usb/dwc3/core.c

6d735722063a94 Thinh Nguyen  2024-04-17  163
79b921003caaa0 Faisal Hassan 2026-12-28  164  /*
79b921003caaa0 Faisal Hassan 2026-12-28  165   * eUSB2 PHYs need GUSB2PHYCFG.EUSB2OPMODE set in host mode for proper UTMI
79b921003caaa0 Faisal Hassan 2026-12-28  166   * signaling during USB2 test modes. The setting is optional in device mode,
79b921003caaa0 Faisal Hassan 2026-12-28  167   * so it is not cleared when switching to device mode.
79b921003caaa0 Faisal Hassan 2026-12-28  168   */
79b921003caaa0 Faisal Hassan 2026-12-28  169  void dwc3_set_eusb2_host_opmode(struct dwc3 *dwc)
79b921003caaa0 Faisal Hassan 2026-12-28  170  {
79b921003caaa0 Faisal Hassan 2026-12-28  171  	u32 reg;
79b921003caaa0 Faisal Hassan 2026-12-28  172  	int i;
79b921003caaa0 Faisal Hassan 2026-12-28  173
79b921003caaa0 Faisal Hassan 2026-12-28 @174  	lockdep_assert_held(&dwc->lock);
79b921003caaa0 Faisal Hassan 2026-12-28  175
79b921003caaa0 Faisal Hassan 2026-12-28  176  	for (i = 0; i < dwc->num_usb2_ports; i++) {
79b921003caaa0 Faisal Hassan 2026-12-28  177  		if (phy_get_type(dwc->usb2_generic_phy[i]) != PHY_TYPE_EUSB2)
79b921003caaa0 Faisal Hassan 2026-12-28  178  			continue;
79b921003caaa0 Faisal Hassan 2026-12-28  179
79b921003caaa0 Faisal Hassan 2026-12-28  180  		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
79b921003caaa0 Faisal Hassan 2026-12-28  181  		reg |= DWC3_GUSB2PHYCFG_EUSB2OPMODE;
79b921003caaa0 Faisal Hassan 2026-12-28  182  		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
79b921003caaa0 Faisal Hassan 2026-12-28  183  	}
79b921003caaa0 Faisal Hassan 2026-12-28  184  }
79b921003caaa0 Faisal Hassan 2026-12-28  185

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
