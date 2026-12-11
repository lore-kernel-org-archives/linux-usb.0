Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005591;
	b=s7wC2zHtBLZoqffwN1ighRWoXtWc4UiIikR0lS3Hk1+bnlORwZo+MKCa6qR/mTvR8Q/0
	 /yXkEusvjPltg91p/Gx23+lAg8QP5AO37kCs2HdwFsjZQz8vRExOu9iUgwy4q8LKUnCPp
	 HMa5GlvKmKmbR786gPipRIJ6hY5MsTs750KZ9m9ws+hpPu4S0FwfTxT40mCRDd5YJVaqK
	 PLHyx47+zJLE4qoGGadPXpvGu+04T/gLPBvi+GgZ/mG2NEEKI2o+gGShGean186b2k/Qc
	 akwfyH3cS0NNpq+xbPj8blLKmwHF1nSIDMSeNLJO7b0E0vXyxK7QodV4MTdoS4cJp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6qcBwRCXyn62ZxQzvzBsvqkTmn+NXWeMm/Z59bzhQS8=;
	b=00xAVbeJK2Vhp1Qrprm7v72RAv89g1ROryjYK07rg7jT/pqaxTAWvoY/8+EfC/7I0phc
	 ocrvVa8eX+Az15KsqZBrOdsnbjB2lhoIaF43hCfpI7K6bLeZoxKD9+w0pLwQ1/n654Q7r
	 s0XFDldKV5c9My5pweYenCeKziQcqEqyJ+NyYBWp4JeWK514zphn1B+BQ83ezPJvCEH2x
	 uwWbt5acpO1KC+1qLVdIVhaUAqlqaBtKAHtkLsCVUuQGdwZwwqkZ1jbSPP7yfZZ7RwYaF
	 R6RWhYh9VjFatybjYgIaPisvPFIyxbaRrSlJO9WuulJEd/ZAwIKL5xHF0Iupordp+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3IcbgSe;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF90A606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF90A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3IcbgSe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005591; x=1828541591;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4pTozv8fVXvPSHEey6cguR6axOeIri4eZjQ/CO1H0aw=;
  b=L3IcbgSeQubU28kUsFEmL9J1IUVBaJTkyl8WPT27k4v9iE2PkuyVn/iY
   +BlUR06oxyda/ePkB5sC92n35xFm2kWKAChD8SVJnzOR70wq7NxO6g1zI
   JWFpxjbpGScUopkOVUkrtpUWJSUSqDBkF9yrnjmburD5NiSstMKpXd3DR
   kDTOaT9N7ydTTJ3Oo4q4JOf3TL/afSvIeHXbjGTlCytpQPIt8xxKFr0L3
   trb2zqA/b9zWPncvzMbROFs0dIAIreh2VsX6kxrl8ncOfC+YAxykU1ClF
   D99E1CpLWqyBJkiaBMF3uuumvDjHpW+b2LWM4toGpAgz4Iv15pHqqWFBy
   w==;
X-CSE-ConnectionGUID: cHeofsFsQvuWAqitqqe7PA==
X-CSE-MsgGUID: Nyb3Fo9mTDmVwNYlYf3cQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787201"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787201"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:10 -0800
X-CSE-ConnectionGUID: 2abjNcjzSie7p7DfZzmnEA==
X-CSE-MsgGUID: sfPhdRglQWqXlBCnu3k0Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699581"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:09 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 06/12] usb: xhci: Fix runtime PM usage count leak in port bandwidth debugfs
Date: Fri, 11 Dec 2026 18:08:48 +0200
Message-ID: <20261211160854.1094953-7-mathias.nyman@linux.intel.com>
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

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

xhci_port_bw_show() returns when pm_runtime_get_sync() fails without
dropping the usage count that pm_runtime_get_sync() always takes, so
each failed read of the debugfs file leaks one count.

Use pm_runtime_resume_and_get(), which drops the count on failure.

Fixes: 59d50e53e070 ("usb: xhci: Add debugfs support for xHCI port bandwidth")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index b2627be84655..ad12fd978258 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -683,7 +683,7 @@ static int xhci_port_bw_show(struct xhci_hcd *xhci, u8 dev_speed,
 	struct usb_hcd			*hcd = xhci_to_hcd(xhci);
 	struct device			*dev = hcd->self.controller;
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0)
 		return ret;
 
-- 
2.43.0

