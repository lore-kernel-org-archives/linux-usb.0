Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005599;
	b=v7NsVkGvbfzrfH+28Wfp9wghk6oLyp/OcwxYWoHBdjR+/zDkJasTO4vRoTfebBfvE/xq
	 AnXILy52L4Zd1Jd1ubszR8M2tdiGwFqhLGzeR6vDg72wYnZCnSUf24aKRgR8A1pyBycmj
	 7jABY10rnF7JiArMGVbA+PYfgKSnTfoDkmgxiuVRZ1X3ltOdUci4DVjVoVMCpXYUWLoTJ
	 fY9bXVXTkChtBd0C3F5NoQhhiWCml0fmfFRdA2nN4861r8LO1/AZQ70lH6ffWTopAzdsL
	 hypDHrC15PTFG8N4VFaWOi8JywZTx6F08bP/cqYKDtO0IXR1do9ue/bHtmSFwS5Nolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QXpMI0LPm8FbrMhtG18voRotYUNRz6nYnWk847f+JCg=;
	b=0dYuF8PxYoXbNtqB24HCFU+3Gxxe06XElSrJEnLyyYH84Bt7Cd9gKSWlO/dcF5G/Fe2U
	 FTsq7Wb4FmYYVOHsNEMKLj5Thgmqgxc++FsATQuaDnJm1q4l3SVPoG1jNRppekC/awTJB
	 aTE9rvbMCPj/wZ4k9UeWfhoXPTZ2juOXW+X99ZL4sQ5QPtefubOTuS5BLMv8CA2g22fhE
	 2+f1k0zt9aetnajufb8vVsBZ0/6lIoJQ+OYcHr7JV1ULWigaEbOa0V4dJpdjA7H6HVu/w
	 Hq/xZbqmbTiobRHwHg+iu4fiH+pi+1ba6ya4lDRm3uhp0C57aPnqCRpMNFiNlMZMeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9bTtxy8;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7DB606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9bTtxy8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005599; x=1828541599;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WDn84kz32w6/fnmSvN4MOeK2oNC6+7qM8r7SDpdSiMI=;
  b=j9bTtxy8+HASQ3sNnuBIifKMhNZtFTcvO/Rw3reMhjO2ksiFFTJyHJ/P
   iR2gIuyhVdIzMqiy4Rfmz8vEc+WDA1u49yhufDBUoD1cZ5K8NqsEh+rMK
   qklXZbPhVGEWOVmKVPv7jJOZ1x+Eqnh8JMXSNy1X+y3U/YahuPmLCilzk
   em2XUz/+KUbUX+JuPhOTSwSKr1CPpx/iBruSNxyTfbvNBf8PoI9sAffBS
   KTO7iaezrznazmEtqzMScL/IT9jPrOVdhSwRY8LnETJPeJ1G5cHbBBPI6
   r0zdOspMcRoHCkLkqPMsEpiwvPIy9EVlt1T9c6lHSAtUy708g313jh49G
   A==;
X-CSE-ConnectionGUID: 3UuVFaiRRRqP377i0KdPUQ==
X-CSE-MsgGUID: ZxgPrsVoSDWJX4gCr07WYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787222"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787222"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:18 -0800
X-CSE-ConnectionGUID: e0lmzTcVTpSYDFyL0gE1JQ==
X-CSE-MsgGUID: aXc16e8xT0qWObd5jD0Pgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699607"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:17 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Henry Tseng <henrytseng@qnap.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 11/12] xhci: increase xhci_handshake() poll interval to reduce timeout overrun
Date: Fri, 11 Dec 2026 18:08:53 +0200
Message-ID: <20261211160854.1094953-12-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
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

From: Henry Tseng <henrytseng@qnap.com>

xhci_handshake() polls the register with readl_poll_timeout_atomic()
and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
to use readl_poll_timeout_atomic()") moved it to this helper, which at
the time computed its deadline with ktime_get(). Commit 7349a69cf312
("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
replaced that deadline with one counted from the delays, which does not
include the time spent in readl().

On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:

  [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
  [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Increase the delay to 10 us, so that it is larger than the time the
read takes. With this change the same handshake returned -ETIMEDOUT
6.05 s later:

  [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
  [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Henry Tseng <henrytseng@qnap.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index fd1a73f61663..787f2525529d 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -91,7 +91,7 @@ int xhci_handshake(void __iomem *ptr, u32 mask, u32 done, u64 timeout_us)
 	ret = readl_poll_timeout_atomic(ptr, result,
 					(result & mask) == done ||
 					result == U32_MAX,
-					1, timeout_us);
+					10, timeout_us);
 	if (result == U32_MAX)		/* card removed */
 		return -ENODEV;
 
-- 
2.43.0

