Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309008;
	b=g4JJB/0W81xDzg69ksa79uGVF3ri4q/8zZebkDbf9y01A6pHwmjZh98VcLv8bMyP9oLu
	 fJ6HJ31IYPWU64CQA5XcHsxeO+FH5hcBmcHdUS/eN1QY4gwQgZBjV4Fc2UIU+UouGwy0Z
	 8cud+4YKGHfrQm11sKekho/zHm7GrxWzRlBdzFgQtkes0Hs3mY3XfvEp+n7Ui78zChCkg
	 adOAp9CMifuNMfcICj5wp8yX+v+McCLiJ0XBt4lwf8rxVMqTPGNudPhtjMXAGB0tbmpgI
	 z9ctFPRif2MGefpFWwcP+nKnY8UzG7KtUcBwukWdAey9knuW4b//kiWYYqHDCUAFriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309008;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/FWsqenIUM89N66SKt8mVCQFZKtd3ir2mPWdqD1Z61M=;
	b=BlgfYsqqNO4mR2DbU73NjPGKk8CVnccMadfmVuSoqLYTX6+xRI3h2D+JqmKSuo54dUWt
	 Qbq1F1d0+KkWtMonf3y0r88p8IhyzdVyTafMIcYih0/zoHZturALms1VhaDc2FbI1j+Bi
	 IS18IfgnURQ3VUXvzbQT8FikTWKS67v00oxnfa/vFZkZhWEZAB3XN62ztnHnz9zUJ5iin
	 9LTcznUMERo+b0yvM2jQXJp/Z70kK44IYbZYJku+g3x2gmCy2iSUe4Clq8uzVW0LxeN6V
	 rpUFqOz1tLc11oUoaLCCUFCv7Qga4WynvW8J05lynQD18lmzf3+vDKI0yvvTcZFHi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIOImc+e;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A444606A335
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A444606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIOImc+e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309008; x=1827845008;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/FWsqenIUM89N66SKt8mVCQFZKtd3ir2mPWdqD1Z61M=;
  b=BIOImc+e5hIZLy91P6sfuVAfXlqnfRLw9ier7fuwlE/HPtAtudhmM3ul
   SIqXzUx4NwLr2siCcHsHMw398l/m6SeXLorUUR6KsZ1QlmJbfPsk8p0so
   ltKkTexTKX5IyxXxIbB/oPouxzFPk8Qn0ktYMhoKLqEfb0iwylMUA6EwA
   YABlQmOcbki1mlgYnAGhdQNxOSXig4B5J11eegMrhU6uyikSXg1+awLB1
   Nx6dMQnBMFnMVirCVh0/4wj+urUAUf321Cblg0qm5dhrjiKn2UGwkZ9lr
   yod5gUyD8Buod50BGGy5dpXk18y8OAiNLhbvtlWYQgda4qnozWwDtNKmN
   A==;
X-CSE-ConnectionGUID: 7aIKhlngTp69+oxI5Xgphw==
X-CSE-MsgGUID: QV6M6QKyS7yH8MjVqU0STA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182619"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5182619"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:43:28 -0800
X-CSE-ConnectionGUID: 23HbC5FDQ7yKCY+G4/waRg==
X-CSE-MsgGUID: KaMoSQpPR3+zQOA3dWcicQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14024133"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 06:43:27 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id 3CA2E9E; Thu, 03 Dec 2026 15:43:26 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH v3 04/12] usb: xhci: rework Port Indicator Control macro
Date: Thu,  3 Dec 2026 15:42:36 +0100
Message-ID: <20261203144244.1680587-5-niklas.neronin@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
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

Define the PORTSC Port Indicator Control field mask with GENMASK() and
make the indicator values plain field values. Rename the macros after
the xHCI specification abbreviation (PIC):

The macros currently have no users.

No functional change.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-port.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
index bf6e6e4d8ec6..40e403a46b20 100644
--- a/drivers/usb/host/xhci-port.h
+++ b/drivers/usb/host/xhci-port.h
@@ -55,11 +55,11 @@
 #define PORT_SPEED_SS	4
 #define PORT_SPEED_SSP	5
 
-/* Port Indicator Control */
-#define PORT_LED_OFF	(0 << 14)
-#define PORT_LED_AMBER	(1 << 14)
-#define PORT_LED_GREEN	(2 << 14)
-#define PORT_LED_MASK	(3 << 14)
+/* bits 15:14 - Port Indicator Control */
+#define PORT_PIC_MASK	GENMASK(15, 14)
+#define PIC_OFF		0
+#define PIC_AMBER	1
+#define PIC_GREEN	2
 /* Port Link State Write Strobe - set this when changing link state */
 #define PORT_LINK_STROBE	BIT(16)
 /* true: connect status change */
-- 
2.50.1

