Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723143;
	b=s6pFYtUYdlLReK3w/wTDTOBWwfzS7ctEOY4HFAuhlvo2JJRx0KexRCqMabFwMdbnz9RJ
	 I7y3O4LEDJQRFu5ueMJNLecTtFx4F5uomtJqzLCgTGoGMIqxzjgK5D2Xy7eTf29ACuwqp
	 iCgOk7C5BDjobH/z9fbcuTuXlM4AxMjRwb2RG2YG2oeWD8wlP09ZuBQVrXy0PhuKtlx8n
	 HXiyD6q97+LspjY0LNOvV9tlVIzMWHIsj7AIrN4h7+dGQ5lvj8kOXsYeQ8I+ddp86KmDz
	 oe+r/2dnqKY1DGac+nXFb8s1x30dhlWbqvvmzJTLLSmioAEs30T8ZlpD77UPRFU8KEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723143;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=9hWhIWLbz76hgqKcqF3FlKIwUnVXXX1b0aQmX7idtbU=;
	b=19OSV4Tu0YAPNYGElFPgT+W1kT2PG91C0YIoJsmcSx/5JANE+fjn8zWYFsJ32Qe+YTDh
	 m2eftUHvnSaRdsivUQDWz8OdiKg2DZq/b2Q0liSDXdZtOC4mGl+6oG3sDOypFhtbeFmD2
	 6zcBIubJ2smhbxvo7Fpw89cF/LP5ipoIfXHPBT8fT13KR7zPxkVVFkNbO44XyeGqTc89W
	 YPTSm2Ph4SPBXo5Iy3+tZFM+5SciI8XIq/l/e65zmj2NeOpyYzL2yH7rDqYPRK0dIbvdk
	 klYrCGR9KmDYIm8CzeNO2qC+wXttxyTQxGpGe5rkuLSQ8twr6DW2MtCLhrBg754lWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vBtOTYDq;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559D6606A333
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vBtOTYDq
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261208094540euoutp012d6b55317fe1023e0bc8f6cbf7be5d9f~vPi01mQcg0770307703euoutp01I
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:45:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261208094540euoutp012d6b55317fe1023e0bc8f6cbf7be5d9f~vPi01mQcg0770307703euoutp01I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796723140;
	bh=9hWhIWLbz76hgqKcqF3FlKIwUnVXXX1b0aQmX7idtbU=;
	h=From:To:Cc:Subject:Date:References:From;
	b=vBtOTYDqdUeSZWhzp4QYPppUnd6K5cyOMZcuj/8Pw0ak3rqQoegvZBqtapW9b2k+7
	 YECC6kkMD1vsqwar0zZkhY5gnzl6Hg/931S2vxgjL5uyT9nIjw+DnKjO2V6f8PtbOx
	 r7+kFPVMkmNjfZrAnn2Rcw+SPPLqAZ4WQI7t/VMw=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5~vPi0pAqBk0066100661eucas1p1q;
	Tue,  8 Dec 2026 09:45:40 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208094539eusmtip12b0acdc98d0968917d87dfb1676e3a37~vPi0YQwMd1531215312eusmtip1s;
	Tue,  8 Dec 2026 09:45:39 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-usb@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH] Revert
 "usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices"
Date: Tue,  8 Dec 2026 10:45:14 +0100
Message-ID: <20261208094516.1347828-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5
X-EPHeader: CA
X-CMS-RootMailID: 20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5
References: <CGME20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5@eucas1p1.samsung.com>

On SM8250 the DWC3 node has reg = <0 0x0a600000 0 0xcd00>, while the
DWC3_LLINKDBGCTRL(0) is 0xd058, past the end of that mapping, what
causes the following access fault on Qualcomm RB5 board:

  Unable to handle kernel paging request at virtual address ffff8000809de058
    FSC = 0x07: level 3 translation fault
  Internal error: Oops: 0000000096000007 [#1]  SMP
  Workqueue: events_unbound deferred_probe_work_func
  pc : dwc3_readl+0x30/0x198
  lr : dwc3_core_init+0xb90/0x1148
  x1 : 000000000000d058   (offset passed to dwc3_readl)
  Call trace:
   dwc3_readl+0x30/0x198 (P)
   dwc3_core_init+0xb90/0x1148
   dwc3_core_probe+0xd10/0x1764
   dwc3_probe+0x78/0xc8
   platform_probe+0x5c/0x9c
   ...

This reverts commit 1a6a25d7e0121d611c536276034c81073245c258.

Fixes: 1a6a25d7e012 ("usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices")
Closes: https://lore.kernel.org/all/97c447d3-0577-467f-bc38-7417d0909623@samsung.com/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/usb/dwc3/core.c | 8 --------
 drivers/usb/dwc3/core.h | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index c061f31d4c55..ac3d936c108e 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1537,14 +1537,6 @@ int dwc3_core_init(struct dwc3 *dwc)
 		}
 	}
 
-	if (DWC3_IP_IS(DWC31) || DWC3_IP_IS(DWC32)) {
-		for (int i = 0; i < dwc->num_usb3_ports; i++) {
-			reg = dwc3_readl(dwc, DWC3_LLINKDBGCTRL(i));
-			reg |= DWC3_LLINKDBGCTRL_RETRY_DP;
-			dwc3_writel(dwc, DWC3_LLINKDBGCTRL(i), reg);
-		}
-	}
-
 	/*
 	 * STAR 9001346572: This issue affects DWC_usb31 versions 1.80a and
 	 * prior. When an active endpoint not currently cached in the host
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 294d2736cd28..5cbfbb5caeac 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -181,8 +181,6 @@
 #define DWC3_OSTS		0xcc10
 
 #define DWC3_LLUCTL(n)		(0xd024 + ((n) * 0x80))
-#define DWC3_LLINKDBGCTRL(n)	(0xd058 + ((n) * 0x80))
-#define DWC3_LLINKDBGCTRL_RETRY_DP	BIT(31)
 
 /* Bit fields */
 
-- 
2.43.0

