Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717100;
	b=pyzuwHWne3Hl+afMlyDOzm/WSwSisUWyAOgi1kFwPevjJfFyQ/zCwQSzm+x8DJym1zhI
	 PSusnxdxJmhIWNzYLDY+U0qPn+fhRZl2WNwOuBHoSh07ym3mXWD1wjaVWUiDtioBpCi/U
	 L/ozkxB++4AjhtyxnyDNdjpVMboTlYYpUWjdDBCzR/RyHOV/DgnKt2C5ZdKSLTfgPxEBo
	 uLeRyr5uHmU0V2QV+my+Ywl/n1tkUZDghBfnooPWYXUxK8x1z/rkbImuNIBhEXbTdpQon
	 fHQBZmG6fOIOui7JfWp9uG6qk1gLEt3moMPr5stEtIAMj2hnVDFAhRKPd/ir3CUL8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HQ/AXnrQvy6GJlFBr5YgWQZzC7HsJA6IckPyuPTqCXc=;
	b=plPOxrXg11k6/bhcU31YoAchfhBXLIGPFrwn5O1zJk8puekR05/cx2znlK/NkVZuQ50P
	 N4Ea3GavaY1bujRv5uG9AQlu/R19P7GCXpNTZ8gahvZwOXIjFapiqYXnXXuJed3KzCs6r
	 /eTzGXMb0jRT+HVM7ViTlEbvoM0/eNOpGgQB/sxiXC4TZAcGqzTc0b2iEk9GbwDtLYneu
	 +z4DFEmGCC+uD3IaaH+V0C6uCkL7IfaV+yMRQkMr9PHDOlFeDFFrC6M1hy79z4zfV82xu
	 ezbgDXa1T3JozvZC72MdoUOG2HvWK4fLPf8DERlTBEWHS3NC9IA8JRTDl6Dhxgj/4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pab1APCY;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62912606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 21:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62912606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pab1APCY
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7a6e560f580so1842704137.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717099; x=1798321899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQ/AXnrQvy6GJlFBr5YgWQZzC7HsJA6IckPyuPTqCXc=;
        b=pab1APCYQOF7qoaKMsHFm973JU1RzDyTkpxLjFJ/aw9bGRmu3nHNh6g6+qr9r9V8tj
         y1y6unY/YFgXBqrGr2lbmio5fYKUXK+kElNwmdSj4f8tIPcdF5VDllvM5DfAh+Pjo6Mp
         mNte1lucqYPmMBSIy34RxKxITm2BLGMBO0gnHn2/+zp6OjKRUhz6tvHOvtPrvlZv+7ol
         +nib8gWYl3qXCtoZ3rAFyIW31mCgAFZjWBtNt1njUYKMmQI2LLCkoctF+eTfPrCpVugj
         PRVmdJD2I/T+TUsNCGP71fwg40+vRXaioOuGcJpOUfowbPf7V1x7tVnC6H3BG2tv2uVv
         EBkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717099; x=1798321899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQ/AXnrQvy6GJlFBr5YgWQZzC7HsJA6IckPyuPTqCXc=;
        b=v1wPY7MOrLQx70sNGG7TUqzTJ5XgUpWHdC+hyOeof35UYCh1maNxUD9rDNBuJyu7y/
         gNnaRbVCovepDJAD1myTpLlwzRvurdqWxYveP2hDm9Kpd2C/g3B+Koggpa40toQ4Y3VN
         lmdkz/xWkB0HdJqah12/+PieohjpC7kZPrRgINZQsDypaPVa5BV+ZgALVPQiDyeGZzCH
         /SCux7CAQbv0fo6kwQbgsRgjz+jeGZI5BK/y1bSlRWirpKA1JyaxCqx0S7tJrpdAAgjk
         WXMckG7dWCLs/L53Y4+39oiH0+I6y/SAPPND81fAbAa4vkd6539eTCpFCgHD2n/OgKDq
         E03A==
X-Gm-Message-State: AB4q+uFMCjZP9gC4bfWz3o/eJI3v2/ikyoVquCf6CwvMYjDm3hsfqKZY
	puHr9jb7L7gRcbHy2R5prfeSKvs98hgUdrdGYrvVYD86Ud+73izoXgXJ
X-Gm-Gg: AZFdTZcWD1Sx2Khbhas3lavSRIK3aSdMXBKCyHO/f1JKgrva5YbIe5Q91eqwtsln6g1
	qbCxtHUVuqJgbpR6JLvY5TUWg5TWZNaeYLL/7hAmKKTIH9xwXe5PPbDxNms5QtPfIXKuuwa6SIV
	BoJYkB4iau1tkopDWIZPIareO9OcVgsMs0/fP4Hs2eln7+6gd0xYbwEZV/1XsMMlUx/EPSFUSDI
	kA0EDKjpXrH871Qcea5nDEAyPes1se01x01Py52K0VykKidYBEfNLx+nCsUfXT/bmFHMTwzPHRh
	5fpG+JZnIjNF9/8eoQtvujtbC4lSGrEDlZo5bm1HjSzOY9JGXWxmT4fln5ysZnkxWmxPJ38pL1O
	uSDQkFJ1nl0tzModkxKDqgaWVg4Q7dMbK2j5+to0/Y+kLpA7he0e1uDKZSHATiaAw97SbSXSaUq
	sK0ydf9Bg5f/Z6JV7JaT4rbAjD9tRlLX7wHQ3QvPeYeoyzJgM96tAbrg4PwJ16HjRg1Vc4ueDmw
	7xjvInfZMCKjOtErMguH8w4U4i2+FC3UOi71ZA8n0bfqNKnvDEDeKWXzkfh69wHSP2FeSrMMriE
	V317mTni7jZyp4NTH6zS9TF3I9wmsRTHtielFmUDPeS6fttQmrFF6yfsyphobiJilH9YwdCJTk+
	6gMd4nNqNI+z9+XtKlY1E/8dtsqSUGpO5MRPEQ65TsOKAhQjw+dtu4sOiX0BcUD2Xwf2HVXphoB
	dRbw==
X-Received: by 2002:a05:6102:370e:b0:7bc:dd88:add with SMTP id ada2fe7eead31-7dd908f64afmr876945137.14.1797717099279;
        Sat, 19 Dec 2026 13:51:39 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9087b5d9sm799404137.4.2026.12.19.13.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:51:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] usb: xhci: sideband: build sg_table per segment and check dma_get_sgtable()
Date: Sat, 19 Dec 2026 21:50:59 +0000
Message-ID: <20261219215059.23525-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219213003.21882-1-davemadmaxxx@gmail.com>
References: <20261219213003.21882-1-davemadmaxxx@gmail.com>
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
segment's actual page, offset, and TRB_SEGMENT_SIZE length.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Replace pages[] + sg_alloc_table_from_pages() with per-segment
  sg_alloc_table() + sg_set_page() using each segment's actual page
  offset and TRB_SEGMENT_SIZE to avoid an unsigned size underflow when
  PAGE_SIZE > TRB_SEGMENT_SIZE (reported by Sashiko AI review).
- Add Fixes tag.

Found by static analysis; compile-tested only.

 drivers/usb/host/xhci-sideband.c | 60 ++++++++++++++++++++--------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f9..832623ce 100644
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
+	 * scatterlist entry per segment with its page, offset, and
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
+			    seg_sgt.sgl->offset);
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
