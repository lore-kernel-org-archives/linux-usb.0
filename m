Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308617;
	b=Cq8I+CtnaHW8+rtuDPVKO+PBNyh9jS2No/qNrgpWvyq1MgKEmztO6quu5+Q9hxqx8bsh
	 nf8zkzc674S4fZ7AxpIqmykXZqx6O9iV462BevLOObQw9NAmPvjReqJ8jqp2GU9OQYRvd
	 WTem05lcyfBkcODJgE83PdSRNrV8lQL+j/b8aJ1fw/xNUNDVWolw6zDLN2phKczAA0uPl
	 QxDTet0Ii4JzD8QDZgB4qA5VBFJF+vQM/lPePfeEzPMta6yaqWDlJNYazLJwvYrdJn7LX
	 VSIyVvdadUmzuBHYaMfVLpP58XQ8ktW9GMElLDdHfsmLUJH7OW2/e1/c4kIab227Qfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=efsY65qvxbXXIhRUP24l+QV/olyOhynUtB1eL2kBk10=;
	b=PnFZBZKn3YGVZlt2jxItRxDDQZQg99Y+OsRAq6r7kx8PUkJ7v0vVm3ANnstG8bQbmQHC
	 f8JXLsmQToxOEE7/Mb0wO7ihS7FUsbV+U0MXx1XHTp7lYRnkaFLiFIQJCRxCsD4kED2bZ
	 i6Mo4EzPRzFX7zzpuyuc+mdUJEbn9RCAC7tQl4VEeHH0ef0s9FB6v5eS5ZVujWa41WED9
	 Rh+CqwalRuT0rbzgNQgSpF5eUec2UKIFKKGrAwJzvQjLsifvNtXl62ZVjCFM0PKDUKAuc
	 dKA6CdYbYvyodo5lfewyyL2EmvwiZaDI4VsLCh7JqGd4NQ4JoCWwB4G5Ujk1BDKc6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfFxuAjd;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD4C606A31D;
	Tue, 15 Dec 2026 04:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GfFxuAjd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797308617; x=1828844617;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=efsY65qvxbXXIhRUP24l+QV/olyOhynUtB1eL2kBk10=;
  b=GfFxuAjdoAwkKzsIza/WjE7Dl6SkkIgfHARE5z0JvZXdZW1mrZhz7BqH
   3GY+ZzfYyOIMEMolTUhToNwNDZ+MfNZdOEm/15KawiewrI69CF5nuUcom
   mVdtqSB4sB12EccuFLJynp6DjBLNCq9XSF/tekMSnvFVO6TjSh8N8mOv1
   LmrhcoSACNPgdyr4INQdMMlClsWy637He6a6ee0/1XM+WMuEkei+3M95q
   aZjGGRnDHl20kCTJqRlTtmzw2VjBlpbo8dlJLIJWFcMa+b0hq+0TPS1DZ
   XL/ykQn55bCwuSMQ1sJdtr9H6/GAy6A/EOfYaL8ef/9yjh441EbuVNT6W
   A==;
X-CSE-ConnectionGUID: omF0De2nQnuGfRcXKpfZqA==
X-CSE-MsgGUID: Jghm5GaZQWC2NfwiRDcIRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6471571"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6471571"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 20:23:32 -0800
X-CSE-ConnectionGUID: ViW3kuWyQt2aD2/v039xmg==
X-CSE-MsgGUID: Ga90UrAXTvmFvSZy7McpZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16948721"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 20:23:28 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdK4T-00000000IHr-06yK;
	Tue, 15 Dec 2026 04:23:25 +0000
Date: Tue, 15 Dec 2026 12:23:01 +0800
From: kernel test robot <lkp@intel.com>
To: Birger Koblitz <mail@birger-koblitz.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Birger Koblitz <mail@birger-koblitz.de>,
	Manuel Ebner <manuelebnerli@mailbox.org>
Subject: Re: [PATCH net-next v3 2/3] net: usb: ax88179: Add PTP Implementation
Message-ID: <20261215121317.sKIz1AT8-lkp@intel.com>
References: <20261214-ptp-v3-2-6c4e3f343c31@birger-koblitz.de>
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
In-Reply-To: <20261214-ptp-v3-2-6c4e3f343c31@birger-koblitz.de>

Hi Birger,

kernel test robot noticed the following build warnings:

[auto build test WARNING on eb6d6c80d35449c27471b1874f13066c09a8964d]

url:    https://github.com/intel-lab-lkp/linux/commits/Birger-Koblitz/net-usb-ax88179-Add-PTP-data-structures-and-definitions/20261214-180848
base:   eb6d6c80d35449c27471b1874f13066c09a8964d
patch link:    https://lore.kernel.org/r/20261214-ptp-v3-2-6c4e3f343c31%40birger-koblitz.de
patch subject: [PATCH net-next v3 2/3] net: usb: ax88179: Add PTP Implementation
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215121317.sKIz1AT8-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215121317.sKIz1AT8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215121317.sKIz1AT8-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/usb/ax88179a_ptp.c: In function 'ax88179a_ptp_config':
>> drivers/net/usb/ax88179a_ptp.c:508:30: warning: variable 'ptp_data' set but not used [-Wunused-but-set-variable=]
     508 |         struct ax88179a_ptp *ptp_data;
         |                              ^~~~~~~~


vim +/ptp_data +508 drivers/net/usb/ax88179a_ptp.c

   503	
   504	static int ax88179a_ptp_config(struct usbnet *dev, int speed)
   505	{
   506		struct ax88179_data *ax179_data = dev->driver_priv;
   507		u32 new_addend_val = AX88179A_BASE_ADDEND;
 > 508		struct ax88179a_ptp *ptp_data;
   509		u8 ptp_tx_delay[5] = { 0 };
   510		u8 ptp_rx_delay[5] = { 0 };
   511		u32 timeout = 0;
   512		u8 ptpset = 0;
   513		u8 reg8 = 0;
   514		int ret;
   515	
   516		if (!ax179_data->ptp)
   517			return -EOPNOTSUPP;
   518		ptp_data = ax179_data->ptp;
   519	
   520		ret = ax88179a_ptp_pps_ctrl(dev, true);
   521		if (ret < 0)
   522			return ret;
   523	
   524		ax88179_write_u32(dev, AX_PTP_OP, AX_SET_ADDEND, 0, new_addend_val);
   525	
   526		ret = ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_TIMER_PERIOD, 0, AX_PTP_PERIOD);
   527		if (ret < 0)
   528			return ret;
   529	
   530		ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_2, 0, 1, &reg8);
   531		if (ret < 0)
   532			return ret;
   533		reg8 |= AX_PTP_CTRL_SET_PERIOD;
   534		ret = ax88179_write_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_2, 0, 1, &reg8);
   535		if (ret < 0)
   536			return ret;
   537	
   538		ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, 1, &ptpset);
   539		if (ret < 0)
   540			return ret;
   541		ptpset |= AX_PTP_CTRL_L3_EN | AX_PTP_CTRL_EN | AX_PTP_TX_PLUS_DELAY |
   542			  AX_PTP_TX_FILTER_GENERAL_MSG | AX_PTP_RX_FILTER_GENERAL_MSG;
   543		ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, ptpset);
   544		ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_SIZE, 0,
   545				 sizeof(struct ptp_info_179a) * AX88179A_PTP_QUEUE_SIZE);
   546	
   547		do {
   548			ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_SET, 0, 0);
   549			ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_STATUS,
   550					       0, 1, &reg8);
   551			if (ret < 0)
   552				return ret;
   553			reg8 &= AX_PTP_MEM_SEG_MASK;
   554	
   555			if (timeout++ > 5)
   556				break;
   557		} while (reg8 != AX_PTP_MEM_SEG_0);
   558	
   559		ax88179_write_u32(dev, AX_PTP_OP, AX_SET_ACTIVE_TIME, 0, AX_PPS_ACTIVE_DEFAULT_TIME);
   560	
   561		switch (speed) {
   562		case SPEED_10:
   563			ptp_tx_delay[0] = 0xB7;
   564			ptp_tx_delay[1] = 0x0F;
   565			ptp_tx_delay[4] = ptpset;
   566			ptp_rx_delay[0] = 0xAC;
   567			ptp_rx_delay[1] = 0x0A;
   568			ptp_rx_delay[4] = ptpset;
   569			break;
   570		case SPEED_100:
   571			ptp_tx_delay[0] = 0x64;
   572			ptp_tx_delay[4] = ptpset;
   573			ptp_rx_delay[0] = 0x22;
   574			ptp_rx_delay[1] = 0x01;
   575			ptp_rx_delay[4] = ptpset;
   576			break;
   577		case SPEED_1000:
   578		default:
   579			ptp_tx_delay[0] = 0x6E;
   580			ptp_tx_delay[4] = ptpset;
   581			ptp_rx_delay[0] = 0xE4;
   582			ptp_rx_delay[4] = ptpset;
   583			break;
   584		}
   585	
   586		ax88179_write_cmd(dev, AX_PTP_OP, AX_SET_TX_PHY_DELAY, 0,
   587				  AX_SET_TX_PHY_DELAY_SIZE, ptp_tx_delay);
   588		ax88179_write_cmd(dev, AX_PTP_OP, AX_SET_RX_PHY_DELAY, 0,
   589				  AX_SET_RX_PHY_DELAY_SIZE, ptp_rx_delay);
   590	
   591		return 0;
   592	}
   593	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
