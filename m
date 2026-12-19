Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718683;
	b=nuIQACwiFosNL/6g3xJ6vwdaG6A80ep+l4i0Z1q0wujplnN0Q/lpugkxjOMq+xnACF54
	 spX6wecErO7dQEx0OLNy9WNuiETi4/PNk9exrxGmyUdy3koa5uOnIZ09jT8nGrxhAL528
	 xS/PhYu/I+KEfRki8D5lSNycp7hUiCeRHuxhpN2dmwMG9GfalJcLwPVbwHZz0g0xpaZWN
	 2EyRqAe33c+r4bmZFD0epwnnkw6JJUOcO/3lnYmjDKocz9ufai+P1vLqdH6oD2uuOGVrZ
	 exvbUZqI5pD0t4cx9HxkayVkCFZlpL6la8d/IIA5Gva7+PN1FNAMdkvoJtTKZFwYbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
	b=KaCQEZUSooeG1m2kPUEH8ilTDi6Tr5SIJ0MLSmAqk88lQkiGazyOTDPxoOIN5hU+A/zN
	 gQHXQivo4dd3WRjYltx7QbDPxaNOPDWEWg6nSrLJobNiJABQ8+lXkATDXr7MKJBtuDRV/
	 lWKu18j4Zj58Lr3i0e3r66scIX54gF9bdlnVNg9i9RRlfHj910MNGgT9VnLznIDgt/jVw
	 ip1tpFBlaihix9qj+C8gVFdTM4+ymM3fzXsFkhK0GA8K0MJeuAijmBNLP2IiBUDOBpE0h
	 T31OHaY2lb28P3LR15OWnr9UAJ2fsA/F9WUCH9nXEm1cYkhqdgdKKQjNFGEag4BW3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH9Z5gKf;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C47606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 22:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C47606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH9Z5gKf
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso1858579e0c.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 14:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797718682; x=1798323482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
        b=EH9Z5gKfbQRYsrI07F5BM+PZBg25U3XkPGKpHMLycW9EmkuSnTJGpJESvkmzuR5EHS
         TLcdrWAhlE+Ybs1JKVMg4mCVl3BSYYAthuvVa+Nh/yW+QXRDfW6N0N0mRZGfIQZSm5SR
         GubaUivef6wWqEzLFU1Nx9DGywdQkymxA4mzY76z02q3nfHXHOkkjWgnO9vJEZS0lStA
         eI15H7F9WJe8G0lj0JIZornZZLjynFGw652ogqu66MuNhVdJ4ahjJrsm0GMPhRILJ9O7
         MnIPltdmgoxQMwvyNWbqytC4bFfazsGWAz4/NLdoo6asmlxlVZkHhOqBkPnhoobhr+xK
         PRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718682; x=1798323482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DVYnMwbAqEFOjchtkQSYyuIIp/nKynjY4H4yiO+Fzc=;
        b=Zr2+pGp62LEbbc9O56vn3f/eLds3xRhK1d0k0uISnflld4jYq9tCiQnTWdYd/SE9Fl
         b9GraJ0Yfdrxna0s+FepxtHYfDQ9bpSzPV/fwW0V9TvmOBgaXzgKttZB25Rbvi9M2UTX
         H4I5q9HTq5rG05JRGobnUpGcQeYk0g0w/i0eVh6jgA0Cy2VQplqiupgzyAZpn1c2K5qp
         +eZfq2Pqcpp0erkdZLu9vzsQf3+0HQ7iG5z/ZzAiDxCM4VY8BZe97ccIo4g8b7Yqpc/Z
         /ywIcph0hyfkusnIEcYibIxLsRDxr3rHmg7rMdUpaxIM8FqXLxPDB78fQCHQVhWqLJli
         ITJw==
X-Gm-Message-State: AB4q+uEkkRtkwwY2wYEv9nm3cXRJefw2WjhPCh9PPgxFkD8Qr+OBvv5G
	oUEs25pGLjG6pznfZRxS53TrFo7klot6xpis+se2CBsfT+Kp191L0Uhv
X-Gm-Gg: AZFdTZfAgvwUw+7KBzPZL6eCUXH90UESaiZIg4KDGgS7Ai6QBD+mzA/kEzTO6XVebj2
	Xk9lnWtIm4nhg1fbl+FMpucUiJDa48D1JLwhsEU7xRu8de/I/wUVbSWaTeIpLG9FbBtTJXSPtKI
	sZ+olH0YshsasbBW6qUfm2L/cVyE+6VIoMdm0eWt5OBHsJXZaNm98KP4qt/InbwRJmaQRsMJIIp
	bcUnl521K4+HyjWxTpIRdth/zBbKcQ8MK9DdTytoJh2t3hIGw1RQmgqR5w2lkPE9ToL8KGUxFqO
	Sk3ekvr7N5seYgzmQ+jgSjs1GTpxgPo378Zp6zMS4RCk4rLMW72lgkdhWbDGTqYJ6W7VYkfXb9x
	EhndJRHROT0lAqEVJK8ykCpZxo3VeEp0dfiXoKxlry0WAJ8BaiYXOECYEOqBmXfHVChXwcOj3cj
	imqhkipYeLTFeYDOGCTnUEdHYbtjQi6WLdvfR+z5gGXcH/9HxP7xBlLv0J0ELv8axgQLwzRC44k
	SvXsCDMph644XL2tux6AbcXGKOWRO1dPqFzRBWpyehYufFP6a0p58MVd6iNzLfjS0vg/m6Bt69I
	/VVPqBK13Iofl9EEJqXKAUPJWQxKM3/H0VtRAZ85RTp2Gy9/1wHjwQnCBYigSUBQWHYWOn5VopK
	E4HeX3eKRvQ0IMtcS4+et9lhCJeE7wtAtqwzR6OqPhYY3kXS7hHHQk+r9kezgU/dnc1GhG+t2GN
	CKtw==
X-Received: by 2002:a05:6122:f1b:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f1d8975a75mr896661e0c.14.1797718681988;
        Sat, 19 Dec 2026 14:18:01 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm662317e0c.10.2026.12.19.14.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:18:01 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v3] usb: xhci: sideband: build sg_table per segment and check dma_get_sgtable()
Date: Sat, 19 Dec 2026 22:17:42 +0000
Message-ID: <20261219221742.25540-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219215059.23525-1-davemadmaxxx@gmail.com>
References: <20261219215059.23525-1-davemadmaxxx@gmail.com>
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
n_pages is smaller than ring->num_segs, causing the loop writing
pages[i] = sg_page(sgt->sgl) to overflow the allocated pages array.
Even if pages[] were enlarged, passing an inflated n_pages with a
smaller byte size to sg_alloc_table_from_pages() can underflow the
remaining size and lose per-segment page offsets within a larger page.

In addition, the return value of dma_get_sgtable() is ignored. If it
fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.

Allocate the scatterlist table directly with sg_alloc_table() for
ring->num_segs entries, check dma_get_sgtable() and seg_sgt.sgl for
each segment, and populate each entry via sg_set_page() with the
segment's page, offset_in_page(seg->trbs), and TRB_SEGMENT_SIZE length.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v3:
- Pass offset_in_page(seg->trbs) instead of seg_sgt.sgl->offset to
  sg_set_page(), since dma_get_sgtable() backends hardcode offset to 0
  and would drop sub-page dma_pool offsets on non-4K PAGE_SIZE kernels
  (reported by Sashiko AI review).

Changes in v2:
- Replace pages[] + sg_alloc_table_from_pages() with per-segment
  sg_alloc_table() + sg_set_page() to avoid an unsigned size underflow
  when PAGE_SIZE > TRB_SEGMENT_SIZE (reported by Sashiko AI review).
- Add Fixes tag.

Found by static analysis; compile-tested only.

 drivers/usb/host/xhci-sideband.c | 60 ++++++++++++++++++++--------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f9..58f21f7e 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -18,48 +18,48 @@ static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
 	struct xhci_segment *seg;
-	struct sg_table	*sgt;
-	unsigned int n_pages;
-	struct page **pages;
+	struct scatterlist *sg;
+	struct sg_table *sgt;
 	struct device *dev;
-	size_t sz;
-	int i;
+	unsigned int i;
 
-	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
-	sz = ring->num_segs * TRB_SEGMENT_SIZE;
-	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
-	pages = kvmalloc_objs(struct page *, n_pages);
-	if (!pages)
+	seg = ring->first_seg;
+	if (!seg || !ring->num_segs)
 		return NULL;
 
+	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	sgt = kzalloc_obj(*sgt);
-	if (!sgt) {
-		kvfree(pages);
+	if (!sgt)
+		return NULL;
+
+	if (sg_alloc_table(sgt, ring->num_segs, GFP_KERNEL)) {
+		kfree(sgt);
 		return NULL;
 	}
 
-	seg = ring->first_seg;
-	if (!seg)
-		goto err;
 	/*
-	 * Rings can potentially have multiple segments, create an array that
-	 * carries page references to allocated segments.  Utilize the
-	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
-	 * that page links are created.
+	 * Rings can potentially have multiple segments. Populate one
+	 * scatterlist entry per segment with its page, sub-page offset, and
+	 * TRB_SEGMENT_SIZE length so non-4K PAGE_SIZE kernels preserve
+	 * exact segment boundaries.
 	 */
-	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
-		pages[i] = sg_page(sgt->sgl);
-		sg_free_table(sgt);
+	for_each_sgtable_sg(sgt, sg, i) {
+		struct sg_table seg_sgt = {};
+		int ret;
+
+		ret = dma_get_sgtable(dev, &seg_sgt, seg->trbs, seg->dma,
+				      TRB_SEGMENT_SIZE);
+		if (ret || !seg_sgt.sgl) {
+			if (!ret)
+				sg_free_table(&seg_sgt);
+			goto err;
+		}
+		sg_set_page(sg, sg_page(seg_sgt.sgl), TRB_SEGMENT_SIZE,
+			    offset_in_page(seg->trbs));
+		sg_free_table(&seg_sgt);
 		seg = seg->next;
 	}
 
-	if (sg_alloc_table_from_pages(sgt, pages, n_pages, 0, sz, GFP_KERNEL))
-		goto err;
-
-	kvfree(pages);
-
 	/*
 	 * Save first segment dma address to sg dma_address field for the sideband
 	 * client to have access to the IOVA of the ring.
@@ -69,7 +69,7 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 	return sgt;
 
 err:
-	kvfree(pages);
+	sg_free_table(sgt);
 	kfree(sgt);
 
 	return NULL;
-- 
2.43.0
