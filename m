Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005582;
	b=ZNXa1Hpr72nTp5zxOtYk24hKE+ZSMupZOQK+yJCdILV8ZeLqs3XlAoWYiK1kOVeVMV3/
	 TXyAW/MmXGRNqD9QZ4xOtyUx4ysJO6l6yZYNIwtV5La1Y8Tw3YnLwxVdxXiI8NOYkG4QY
	 aRRxmCP9p7lf83tc1Kw0mRDqGKFYe1c5aJFH4JYnP4vAK1twSrMyySvxz1N3ZmYuNr5S7
	 J1p8PAIP5bfZXFwtMsdNy2ydVGdPOFqHhau65t+sYeYQmSw1GjW/GebIltNVs4fSIwIuJ
	 jE32L7v+f7jo9xa5e2Nc/UckuPlgfoBg9fRzllxGn5fvND9Oj/vJdcrJVnsaHnU7AUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Rn/tyxZZRH7DLhIH5TXElHe7xccN1bIUIkNdTS0CS3I=;
	b=4gsI32RLXZ9oh7CPg+ZdUnMjqFMgmGxP2kNPuYcWZ7wYI4o+ldujezobIRanFgSlrFfd
	 cQBDCAkssYIHuFPT/5C8dhZm1K06Zx3wqSDUJ0m9378o3H6ovKobk5qZtTehbkmtS2+AQ
	 VHNM/8S49pVJPMIwg3jLTGGw7Zecd4yOIWYHmUpVhQGW9heSZm6Ex0DLPrzyrGebDi5/Y
	 Z7iQID0UEleXMKOpAtbw5xOeTQWHoicNroWpfIJAEw9cOOlw2PNKlFIaM3LdT5k1czywm
	 IryOdQ44VWCBj0yT9HlrtkaNzVeZ07bNQwwT3MmicrVvBdRzSM/o8xM3XCXLYIhjUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fanq1bki;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8E5606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fanq1bki
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005581; x=1828541581;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZIjBsE0DWUuS/A8LE8Yz1hw0QG95+NNQw1Dcxe4ATt8=;
  b=Fanq1bkifp0NrvqnesYOHXP0QymALw+SWxmieBJ/7eYHPZ38rV98kvoy
   OZSg8ReHTad6wFK5CxVsHSL41fLMbTGuyvXO0r/1/J1nnu5vo4MKF2LmS
   twMM9BGXfpasy7A68Rkgo52EDpwOp6jzteBF9W9UV7AfvZoIdwzgJJmJ0
   Q5aO/V7vGKXCuodWliUv2VOT+jCP+LsKSdzsen74C7zJKqKQCy+sDruHV
   GVBse/u/d62DPJdadnV4Ry3p8CT0Tcma/F+8D8UFutmIgf8IhXzvsJ2qJ
   Jh6SD8quh2c3KZSjp+QZHQ4Y54ONtUhG6y/uvzUlTjsqXai3VwQ3Bq8YJ
   w==;
X-CSE-ConnectionGUID: 0z3nI40eSfmvMl18hRVx1w==
X-CSE-MsgGUID: dYxRNCizQ52hLqa/RWSp9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787173"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787173"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:00 -0800
X-CSE-ConnectionGUID: v7zsTnmRQomECuOXjKUd7w==
X-CSE-MsgGUID: 56JgsfZvTVKCT967+iqjXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699534"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:12:59 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 00/12] xhci features and fixes for v7.5-rc1
Date: Fri, 11 Dec 2026 18:08:42 +0200
Message-ID: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Greg

xhci features, fixes and cleanups for 7.5-rc1 kernel

There are some pending patches in your usb-linus branch that I
assume will go upstream first, so this series is built on top
of your usb-linus instead of usb-next.

Thanks
Mathias

Arina Kharlamova (1):
  usb: xhci: Fix runtime PM usage count leak in port bandwidth debugfs

Henry Tseng (1):
  xhci: increase xhci_handshake() poll interval to reduce timeout
    overrun

Konrad Dybcio (3):
  usb: xhci: debugfs: Expose the USB3 tunneling ext_cap register value
  usb: xhci: Honor portsc register tunnel mode (PORTSC.TM) bit if valid
  usb: xhci: Use update_device overrides for tunnel reporting

Mathias Nyman (2):
  xhci: dbc: advance transfer ring dequeue pointer
  xhci: Don't read the next extended capability header when id is 0

Michal Pecio (1):
  usb: xhci: Relax high-speed bulk max packet size rules

Niklas Neronin (1):
  usb: xhci: simplify xhci_get_input_control_ctx()

Oliver Neukum (1):
  usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO

Umang Jain (1):
  usb: early: xhci-dbc: Handle out of bounds xhci-xdbc capability

Wesley Cheng (1):
  usb: xhci: sideband: fix ring sg table for sub-page TRB segments

 drivers/usb/early/xhci-dbc.c     |  99 ++++++++++++++++--
 drivers/usb/early/xhci-dbc.h     |   2 +
 drivers/usb/host/xhci-dbgcap.c   |   1 +
 drivers/usb/host/xhci-debugfs.c  |  11 +-
 drivers/usb/host/xhci-debugfs.h  |   2 +
 drivers/usb/host/xhci-ext-caps.h |  18 +++-
 drivers/usb/host/xhci-hub.c      |  44 --------
 drivers/usb/host/xhci-mem.c      |  25 +++--
 drivers/usb/host/xhci-pci.c      |  46 +++++++++
 drivers/usb/host/xhci-plat.c     |  18 ++++
 drivers/usb/host/xhci-plat.h     |   2 +
 drivers/usb/host/xhci-port.h     |   3 +-
 drivers/usb/host/xhci-ring.c     |  12 +--
 drivers/usb/host/xhci-sideband.c |  80 ++++++++-------
 drivers/usb/host/xhci.c          | 166 +++++++++++--------------------
 drivers/usb/host/xhci.h          |   7 +-
 16 files changed, 321 insertions(+), 215 deletions(-)

-- 
2.43.0

