Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570759;
	b=EveAufJhzFaAKquyrVWSq8KRYqKWa0H42HCSIW/RAKJcuobR1PK/b7cztlQkIYDUOdlN
	 gvrkngAzYSOhR/eTBjbjO4HbUEsD1vW28LhFG2oIfP1tl5tJ0qr9z2aJ/lobD+1UmsP6x
	 QaPzxYYgfd+yi/Qx4XOs/u4hxxG8YsV3iwErFnnxOGCIg7DQSj2X05rZlWd7Pgq8uyLwM
	 3z2swuz/C8E/VGjzR5Yrn92YT4hY/Rdjoiay0SwnidE03AUKKsXTtR55bwo1LP8cQpyiI
	 pQh4+wCI7157fE6D/2Q9esWWao3zOMxJO+kLkZrZZPYJWBdrxPyn2ti+Wm455OosCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iivY41ck9MsQhyJzXRi0qn7+RH6A/esKu0FjfthwGbU=;
	b=gvcVBTtVXnAQIqFtF3d2+BqQ+2+drNxGq25Rvf2FYJoWCtk/NN/gLZGmKynIBUPDl3hJ
	 LOV/psrErX2aLUO7BLTRwPDCsknyay0Tc4RRyhPR/ejHno/1zeejLj/7pmDXHUFpZMCpR
	 F9DTSq4A2QYhuO1v8fyob55eRcRfyX+aA6PxpIov+/20KzjRCXXbfu+WEXfNks6kLC4Ft
	 fRU5awiP5kvQ9+G9PJUivGk8grkerEKPAJBPA8Syqw5Us5nYvR5zio4OeJJPRlTzA2G2p
	 B3Mj/UZpV5+/u+J+r5aR2mrz9OV8oA16cJC/EtzfFymc/jTGB2P2nrhY/HEkZZGq3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WrA6IeXK;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F9C606A31D;
	Fri, 18 Dec 2026 05:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WrA6IeXK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797570758; x=1829106758;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iivY41ck9MsQhyJzXRi0qn7+RH6A/esKu0FjfthwGbU=;
  b=WrA6IeXK3yBnFOcF7K7w3x2JoLWPSWPHaWOw8EfUevK9NOVSoWCwwDaI
   N6dAMnwhAdl9T7GHCbZU2nNfBV5+CyynKqFxuM2vnVomSGxkPALaTzAZ+
   2yxRREGuYs85ACryH7fxjfZ0F4bfhu21uYPjSJlKtlcn+nXkuRowAiXkY
   zpi9UK6qCY+1kzIWxTx9V97kDRtu7ybsTL/TSycTnMC7QYxQVZnDUW2ig
   Avue0m/JaY20Nf9kWfFoQA5u1k+rJwdbNnWGMXVXgyIHHqIBXipQtvahe
   8DE4BhQMDR8azXhUH6/XPC/dr1rDCcO3Yrf+zG+gN6+jd+s2Mc1ui+6A/
   Q==;
X-CSE-ConnectionGUID: ojf5vZyCTWyHdAQzVYnNNQ==
X-CSE-MsgGUID: ablIs3/cQra5/W8qNR23+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6852971"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6852971"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:12:38 -0800
X-CSE-ConnectionGUID: F2s0si0BQpeTfg9Mp/qiPw==
X-CSE-MsgGUID: 1cB37ZVpRgysQpPGqItQYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18660518"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 17 Dec 2026 21:12:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeQGf-000000004RN-3wTw;
	Fri, 18 Dec 2026 05:12:33 +0000
Date: Fri, 18 Dec 2026 06:12:10 +0100
From: kernel test robot <lkp@intel.com>
To: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>,
	gregkh@linuxfoundation.org
Cc: oe-kbuild-all@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, prostitisgabriel@gmail.com,
	Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: Re: [PATCH] usb: gadget: f_fs: defer mm teardown during AIO
 completion
Message-ID: <20261218060851.SEHCN9F0-lkp@intel.com>
References: <20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com>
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
In-Reply-To: <20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com>

Hi Jeff,

kernel test robot noticed the following build errors:

[auto build test ERROR on usb/usb-testing]
[also build test ERROR on usb/usb-next usb/usb-linus westeri-thunderbolt/next linus/master v7.4-rc7 next-20261217]
[cannot apply to peter-chen-usb/for-usb-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jeff-Thomas-Pampackal/usb-gadget-f_fs-defer-mm-teardown-during-AIO-completion/20261217-141715
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
patch link:    https://lore.kernel.org/r/20261217084715.2146163-1-jeff.pampackal%40oss.qualcomm.com
patch subject: [PATCH] usb: gadget: f_fs: defer mm teardown during AIO completion
config: riscv-randconfig-2002-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218060851.SEHCN9F0-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218060851.SEHCN9F0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218060851.SEHCN9F0-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/gadget/function/f_fs.c: In function 'ffs_user_copy_worker':
>> drivers/usb/gadget/function/f_fs.c:885:25: error: implicit declaration of function 'mmput_async'; did you mean 'input_sync'? [-Werror=implicit-function-declaration]
     885 |                         mmput_async(io_data->mm);
         |                         ^~~~~~~~~~~
         |                         input_sync
   cc1: some warnings being treated as errors


vim +885 drivers/usb/gadget/function/f_fs.c

   872	
   873	static void ffs_user_copy_worker(struct work_struct *work)
   874	{
   875		struct ffs_io_data *io_data = container_of(work, struct ffs_io_data,
   876							   work);
   877		int ret = io_data->status;
   878		bool kiocb_has_eventfd = io_data->kiocb->ki_flags & IOCB_EVENTFD;
   879	
   880		if (io_data->read && ret > 0) {
   881			if (mmget_not_zero(io_data->mm)) {
   882				kthread_use_mm(io_data->mm);
   883				ret = ffs_copy_to_iter(io_data->buf, ret, &io_data->data);
   884				kthread_unuse_mm(io_data->mm);
 > 885				mmput_async(io_data->mm);
   886			} else {
   887				ret = -EFAULT;
   888			}
   889		}
   890		mmdrop(io_data->mm);
   891	
   892		/* Make sure kiocb_set_cancel_fn() was already called. */
   893		smp_cond_load_acquire(&io_data->aio_active, VAL == true);
   894		io_data->kiocb->ki_complete(io_data->kiocb, ret);
   895	
   896		if (io_data->ffs->ffs_eventfd && !kiocb_has_eventfd)
   897			eventfd_signal(io_data->ffs->ffs_eventfd);
   898	
   899		usb_ep_free_request(io_data->ep, io_data->req);
   900	
   901		if (io_data->read)
   902			kfree(io_data->to_free);
   903		ffs_free_buffer(io_data);
   904		kfree(io_data);
   905	}
   906	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
