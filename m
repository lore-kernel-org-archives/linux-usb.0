Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005588;
	b=U6mEbNj4uR0LkFy9kCPI9xuS6MV5J73uQC2N4JV5kAUdxO5gG1cRF1T23Cqin8Fgsu46
	 2Q42ZU/BCSAlSGbpJ8bsFBuayVRrd08Zih2ylhmWzr7Lvu/2zuZMs1rki3p7sFlxK/nV1
	 FKPPRueuJbmNjyzsAZb73sasDZtOjFe0j546FvyCstaiRk8R8t8roPYCVuKTOaQJ3TxrJ
	 uzySomVQsEoz24/Pd7LkItLG5L9kDd3XK/RG9WWd7F4x/70YrZlNEByNBTSNvS7kK8mCr
	 Jsv5k6qxap8N9AHzDyjFsZxmPo4eikoYdjjv0ogNMZ8si2ojXTiIct8BxZoWiJo4OaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005588;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B1m5pi5zutY+lsmomoqB2G+oRAqZnfGxoQbizHqZ2Y8=;
	b=ONoIq94VjPDEpt4Mi+pEG+I8TdvoDKWhBnXtYXPoFFgkk4SHyTCGQjSc35HZ4ZwwaMbO
	 LBQW46Ymiq3koAEC9utTuHtH6dRw6nITtfwDJ2x3nOUG0RWqo8GWpCHc3isISIH9buwNq
	 RQl/FEINu4zNvP3G9ZCD/3xoYndnh6T79fozy/rZ9FgvOMsBeQ1993nYZaVWbHyLq64+d
	 bAjHghQXDDTQzNZ6BGutPLMc56cUGDsQ114OZ4a3Yc/J1oZHtS4tEsPseBQT9qFugB8CK
	 EDcZWjaqE48AmSUs3XD5UqfmRHDWbTPz2phxlLVIXFYpWBvJsTcUgLh9rYU+9Glk3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XxHSsG3B;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E45606A330
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E45606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XxHSsG3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005587; x=1828541587;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3iIVQoZt7s7MbQw+ytH3PkorXTq0TbAiCOBfFQp1iH4=;
  b=XxHSsG3Blz4RmkxwI1/LHyWdm+9EX99VZkloDOTb6zO9+B5q479tFxJg
   m7lIHyRpw+qUkAB/hyCquyzpPxjxVYP4gILHgGwso8dTzNlB2GIGAWt9H
   3kPR99nNMju6faoX1Fof5lLDhT0/dqhYeJNm3VHWFeYJQ2PGi56R1xE68
   e3v/P4FcuAE5LMfWroWwnI2/90YRs5ovZPkeYM40E/SsVu6YuntxZh5h2
   3QbiKotSCKoXZMoXqWll9HzdYad9tHRlXhgooREp4tKfG4vlMMV7WiBUS
   V/jbpdW/QWW9d4qCnv2CPf9FHdm4tx6fSFhqQnAgZkXp6/yioztUMOXmR
   Q==;
X-CSE-ConnectionGUID: qYSSUUNsRpK0xD615sPk7Q==
X-CSE-MsgGUID: FsvhV37TRbGA5x7I4R7GTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787192"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787192"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:07 -0800
X-CSE-ConnectionGUID: 0knK0kEqQ9iIcHdZcGHmAQ==
X-CSE-MsgGUID: 0Q6bPUnfQZ2k6fcRT525jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699568"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:06 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Oliver Neukum <oneukum@suse.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 04/12] usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO
Date: Fri, 11 Dec 2026 18:08:46 +0200
Message-ID: <20261211160854.1094953-5-mathias.nyman@linux.intel.com>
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

From: Oliver Neukum <oneukum@suse.com>

The function is used in the SCSI error handling path. Hence
both memory allocations must use GFP_NOIO.

Fixes: ddba5cd0aeff ("xhci: Use command structures when queuing commands on the command ring")
Signed-off-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 20572fea60b5..fd1a73f61663 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -4198,7 +4198,11 @@ int xhci_alloc_dev(struct usb_hcd *hcd, struct usb_device *udev)
 	int ret, slot_id;
 	struct xhci_command *command;
 
-	command = xhci_alloc_command(xhci, true, GFP_KERNEL);
+	/* Use GFP_NOIO, since this function can be called from
+	 * xhci_discover_or_reset_device(), which may be called as part of
+	 * mass storage driver error handling.
+	 */
+	command = xhci_alloc_command(xhci, true, GFP_NOIO);
 	if (!command)
 		return 0;
 
-- 
2.43.0

