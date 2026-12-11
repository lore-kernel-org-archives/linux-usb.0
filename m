Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005592;
	b=I16h5jFwa+btNgBCWkQSK3SvSf6CqJcr5/WgmaDh5eGfh1xMpZAB5nWRgUBRIpCCkU+0
	 AsBIaDe6vt+QQZws+a7IIr1C/ayH4uH3UEmakwmYWmTAFcOkGSML8zy1/Xif9V6kOkVLN
	 E+4ITO+vGIp/09bRJSKyLQ+kLnSemRZnHUz4oHz81qnNrGvLx655cpV/QisEyVMM/8NA6
	 jWE1P5U7SmPAZMsNEHeugrKgRwh4vc20pXLUr0W4SjiBKpSfBGCf4eR7M5ZsQq8OtI/3y
	 U7V6WyzIIyDPs9VWEy9nB58L/FKGNuL6NwVse5+ZBE0HmDGq0QeTp/th11NhEZGWhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kUOD6zBqTM3qCOsqxGwiRC9w9DiwNachZoYYKgMaMCw=;
	b=h1p7UbFUf31JL+ICEqkbaD0D8ekMbJ+ljmKjq0hgk6/VHLqczgXq2Bi9KNsEZROKQXT8
	 Em64xSQ2wS5QTscsqvpNLqatEA9C42havUQTe2+xiCuqi6ryLvmeZYyppLY96Xguy/isr
	 ZDnMrfm+YCM32QOAXZDIhFzqTaNcdgE5T44S1stXdnAMjp9JcPIq6ACDjMSNAhf927Pw+
	 i0IW/Fmg+H0tb2ng6yh/rioAC9RIgZnlukBhoTVCwWCI2iqnj6UNFhHSUY7EDuDBLBeFu
	 1AaZGuJnxUTcdJoMLFUSo3mKWRLc0QZzEoObKVn2la/GZWwh/17ccg9pTMW9VHobYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMGbw9dG;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2477F606A335
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2477F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMGbw9dG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005592; x=1828541592;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2bvAmjWHhpx0jxU3t6/M4lKKEM5qb6WZ0oLgbQnOkZM=;
  b=LMGbw9dGaoqgWhyfHuJmBatCBynqW3GrDkRJq70yyOYuPQxiewXTdVJj
   MdzBSR6Fu51aLL0WgdX09B9K3zLLv8IVO5fnB6n8cdFdPTjYXQSUyMUDH
   wQ7aB/decPFN4nHcQdtxEf69Kl/yirCvVtNKyC0UyQ+hPiyhAwFojSfCV
   gmAcGK2v4J/mq2fnToPU8rO7JBe5tLvN1CY+O6djowAONr/AdNw1kxKE9
   nB69QR/zp3g2sd2r5Xj4DCOq62joevVQsfg3VrNHx9uqgGrPQMz7RndOp
   bwDyRKPDuLRbip6UCv+g6LSR1uueUVuU3oOKxiVPptmPlZaIHL/N2lj/E
   A==;
X-CSE-ConnectionGUID: JUMA7m1iTzS2TjMao7LIfQ==
X-CSE-MsgGUID: n8VRMPcKSxCa4qqrsG0k5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787205"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787205"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:12 -0800
X-CSE-ConnectionGUID: y5GaKUo5R5GS1Rr2ZWNaJw==
X-CSE-MsgGUID: xceTPAO8Q/+RpTATNw3wCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699589"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:10 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 07/12] xhci: Don't read the next extended capability header when id is 0
Date: Fri, 11 Dec 2026 18:08:49 +0200
Message-ID: <20261211160854.1094953-8-mathias.nyman@linux.intel.com>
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

xhci_find_next_ext_cap() reads the extended capability header at the
offset it is about to return, even when called with id 0 to just walk
to the next capability.

Ensure xhci_find_next_ext_cap() callers that walk the list with id 0
can first verify that the returned offset is within an allowed MMIO
range before that offset is read anywhere.

This is needed for early xhci-dbc that may operate with a reduced size
early MMIO fixmap

HCCPARAMS1 register at offset 0x10 from base contains the first extended
capability offset from base. Avoid inifinite loop  by ensuring the offset
value in HCCPARAMS doesn't point back to HCCPARAMS1, i.e.
offset is larget than 0x10

Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-ext-caps.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-ext-caps.h b/drivers/usb/host/xhci-ext-caps.h
index af7d624cd38e..5c302c7060cf 100644
--- a/drivers/usb/host/xhci-ext-caps.h
+++ b/drivers/usb/host/xhci-ext-caps.h
@@ -129,6 +129,9 @@ struct xhci_protocol_caps {
  * Returns the offset of the next matching extended capability structure.
  * Some capabilities can occur several times, e.g., the XHCI_EXT_CAPS_PROTOCOL,
  * and this provides a way to find them all.
+ *
+ * With id 0 the returned offset is not read, allowing caller to verify it is
+ * within the mapped MMIO range before accessing it.
  */
 
 static inline int xhci_find_next_ext_cap(void __iomem *base, u32 start, int id)
@@ -143,18 +146,25 @@ static inline int xhci_find_next_ext_cap(void __iomem *base, u32 start, int id)
 		if (val == ~0)
 			return 0;
 		offset = XHCI_HCC_EXT_CAPS(val) << 2;
-		if (!offset)
+
+		/* Extended capabilities can't overlap the capability registers */
+		if (offset <= XHCI_HCC_PARAMS_OFFSET)
 			return 0;
+
+		if (!id)
+			return offset;
 	}
 	do {
 		val = readl(base + offset);
 		if (val == ~0)
 			return 0;
-		if (offset != start && (id == 0 || XHCI_EXT_CAPS_ID(val) == id))
+		if (offset != start && XHCI_EXT_CAPS_ID(val) == id)
 			return offset;
 
 		next = XHCI_EXT_CAPS_NEXT(val);
 		offset += next << 2;
+		if (next && !id)
+			return offset;
 	} while (next);
 
 	return 0;
-- 
2.43.0

