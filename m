Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715830;
	b=emAeChPyc8uOVqfaV5vKMmR3ZOCwg/3AQYQMyvSkA6txAVMGydzNniFONLBZgwYmhh+z
	 waLD+e7+rU2hFAEQQe08D2U5JhEb0sCJYl7/iiun13Ea+TNLldw2jFjr/HZ+aVKxWVM+9
	 HY0Gp4jYiVHzH18fRLqcZey69RgVuTjOm3tfYTN8CEQePVc5G5zmYoLsnfqOKY/LCfwNQ
	 bCfQ9qPxeih7jQUsjJT3VKIMo8hpGPz6Osl9Ds8pvGR6O25LiMIJt2kBgfNKGjJGNJobg
	 DLEoR5BW0KCj7+5h5uYDSGxDU7Au+xBoEpehNnVC+9UngIcmtcb87jiOf+y7zIgz6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
	b=qMH8viWOXaLXc3V7H6eEvTmJQLGFpm5nHN4GNy+4ZruBLG3/OUKWCN3tYM2T27TGGHmL
	 Q8I5jg365xywqOKQYWl8q3EdoNarn4gjUoFrndTU6xPmQMBqsHE2C/JMcEddU7ZNK2Vhf
	 qyPk2571ZvK1wx75L02+4g3MYNCsszbknwpnM9WAuGM97x3PoSFB1wtuSBm6Vq2I1UnN/
	 uBYCS0DOLmEWRNBC5JbR8xzgtuB9jGoMqGb/H5ocYauORCkU9MxKEfcQatcBcDa62zGIp
	 12lhLf+FGZbVZjO5AZVTpM5ysUblj/8b440uRM7z195n5cI7lECtSfhKC5QTLvHBY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI6PZbQj;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD363606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 21:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD363606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI6PZbQj
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7dd7e1487c8so533688137.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715829; x=1798320629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
        b=pI6PZbQjPLPUfhkVZ+t5NBh75Uxn4+JAS0YyzNzRFO2ZNMEKz0FJ59pzfHMHGOeGje
         aLMwL5MkNpgpdCGIEypnBdPeuGiWAXnzmpXbhLVvLfSP9XtK9/aEfEM/Oix1/qPHDf3D
         spJg6MporaCSzkI/Ffzxt7B+g7Zh3YeAx+zVMunS68e4mECX+G5nZKeA7iQr3ldhW43w
         Guv1/xh8+DqW8h2+S+ev52lXehqS/SmvaDMccMlLo8/H3EBBJM0GgMUgoCHU2FC9Vky6
         862ghSeuqQDljErg+/5jrqX5vtaBm3ZxO3H2d4PRYpO4y+QzXuuiChr3kS0qfluSy/YF
         h4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715829; x=1798320629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnI5OdDza2cJqDsw3ZH563h40+GJJ2Z+7t6cZu1v05k=;
        b=F7UU6qiXLr3JZwgxbWeDEYKAIh8Pu55W9x8dEe2TxTNSGTFOQX3DofC9Q4Y2l+/noK
         MXPFC70jYsk5Srt/VtnJ9f29KiV9Ny7fHECz+1PRyrEen96Egbd5t1VxwHdcAA4479NC
         8RrX2+6jSobl+5m4enc+pzy+b+gngeQfBJkdIshJ/5q3xxtPOUHfj0cOf/EqdD5C/RsD
         aRyBJrfAsJWc981JNCLDsKTKtcw6/I2+8GSmDwkmrE6hVgYBn6Onp1s9x/tuxyTeGCw0
         7vlTTL8k6gK57rF/FibP7mSYsTUFXblG91kJkO5qgiZucgfZNuLvkNoow86fryHltVbW
         ci5Q==
X-Gm-Message-State: AB4q+uGBp75+bHiYuf2mhsAQKcekFRKeWmXSp2/mDDUBIJuLGeS4ALIb
	6bXVsYQMjkkmHUUl9EpRC+0wvtQfpgX1JTtRXE18RLGwVV9VM9vNHhvA0u3HCyTmuF5t8A==
X-Gm-Gg: AZFdTZflqBnUDTSIhjApVBya5hOxq8+H3bdcQ9ZGwUC1gcFg9PD7roO1UecjpJ0ABJZ
	ZM3Xu2JbSPhXcRQs2cYLRcbgTxRRttWJyKXyqJCJtxi/zXF+rSCqjChD72hy2tGqTlUTq/+EHhq
	G1HoDUspKoMR1U35zJg/NSBKcSSVoFxh9wxgVhqgCFwrTjeUVoGSzIZuIiZ/q0kPjDh8NenV7QY
	4yllh8X8cfWkx4BXrMwpr/a7Oe5HoQgSJFYHk4UAEWvg7UMVCGLk3tQG/lH5+B1/FkeQQ/X7FOm
	CfEKZHQTccZhc1lgCBrA7Y79noXUguoPGqcwlxo09beOtsHj2OoGP5WjmFD3aulMpY3/xGV2A73
	4LIxM+RArdD0TaSK0nYHSMa7J2RGV0Fn2ngAnonvQTXDR9ZYwD2dmgl5GJEVD02m3WtUOUXCoc8
	EJtRehP6wkAxkR7aP69LULXcaYWHLG63fZ6CzUYnfDYt/uvw/v8p1QugMDZQZXMjpTJ4bSDeDRw
	DXHUrwHTaRcBbvQc6E/CvSZbqITtsVdGZfZ7XM8hY6YTDfzUpdCkNZ7i42zqV5cBb9mNIrMUhiD
	n1JzCrVu4Oc6jRAKkvvJ+QEgcL1Us32gGVBUL9xPoh4/OdFmUX5GMZpIA7xYICBgHX6Nj01lScK
	dolb/K0nRXaLFbv/6l+jRbjffJHHo+EeLn36CDQY9Eg6xxGs6U8H+NgB9/VNz9a5pedNRrvoxzU
	//P0ZwJoGeGiFxKIcKcQXtgo8=
X-Received: by 2002:a05:6102:5804:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7dd9302be68mr541066137.9.1797715828688;
        Sat, 19 Dec 2026 13:30:28 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9092c4besm769343137.11.2026.12.19.13.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] usb: xhci: sideband: fix OOB write and unchecked dma_get_sgtable()
Date: Sat, 19 Dec 2026 21:30:03 +0000
Message-ID: <20261219213003.21882-1-davemadmaxxx@gmail.com>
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

In xhci_ring_to_sgtable(), the pages array is sized to
PAGE_ALIGN(ring->num_segs * TRB_SEGMENT_SIZE) >> PAGE_SHIFT entries,
where TRB_SEGMENT_SIZE is 4096 bytes. On kernels configured with a
larger PAGE_SIZE (e.g., 16K or 64K) and rings with multiple segments,
n_pages is smaller than ring->num_segs, so the loop writing
pages[i] = sg_page(sgt->sgl) overflows the allocated pages array.

In addition, the return value of dma_get_sgtable() is ignored. If it
fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.

Ensure n_pages is at least ring->num_segs when allocating the pages
array, and check both the return value of dma_get_sgtable() and
sgt->sgl before dereferencing it.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/usb/host/xhci-sideband.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f..a7df686 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -28,6 +28,9 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	sz = ring->num_segs * TRB_SEGMENT_SIZE;
 	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
+	/* Ensure one page entry per segment even when PAGE_SIZE > TRB_SEGMENT_SIZE */
+	if (n_pages < ring->num_segs)
+		n_pages = ring->num_segs;
 	pages = kvmalloc_objs(struct page *, n_pages);
 	if (!pages)
 		return NULL;
@@ -48,8 +51,12 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	 * that page links are created.
 	 */
 	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
+		int ret;
+
+		ret = dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
+				      TRB_SEGMENT_SIZE);
+		if (ret || !sgt->sgl)
+			goto err;
 		pages[i] = sg_page(sgt->sgl);
 		sg_free_table(sgt);
 		seg = seg->next;
-- 
2.39.5
