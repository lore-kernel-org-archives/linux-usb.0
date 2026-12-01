Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162945;
	b=EtflLzkz8ZqqzMriDldqhDK7v2lCRYAwUihZDKVkS/vmebxCTcZjK2aKHphGo/wuQ+9p
	 SCsNIqBm4bRHkKZNNF62gs3adldIc6r9MxPJO35wpPdyCqwiZXvLvoqyJ1v2P+paX4WxH
	 u+fWrSzIfPV8JLpc1e6qZ4j4MiOssOSvydPbg5cckUZaj+zgYuUPIStqmCyCdtoj5oTUc
	 aE91rGqc8MqpqNtOWSHzBNSHQsH4/Su2XUrrBkrQ3r2x7Fb40R9kllf6D4xXaH7OzJ4Dn
	 pVWdYjKrs1Zn+yEO+575g5f4JeI0QpluRBEccBIyEtDhGCN4fj4MU5vmQ5KvBaroXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
	b=oI63tYHCZB5SqMNMpdiOdqOiFeWqZ3LAOv7GKQKgz3ziJVSs1SDb+iNBgcSI8JUOhW8G
	 Wb9HsxjNN3j9B/Ckx67p1rzuFTFfZsyqVy5ekZAlfhd6JMpAAnL5pcyalm7DGOMp9aZ/h
	 ifaEjHdiHtcusWIJY5TqYn1enOXgJ2vpfNxS6QnTprKqi5Wd7iLk9xR6j00VaQ+oEQDF6
	 g+zYYXxegVTDsVdjR72WoaQeCwTnRpReS3Zdo6KI2e7LJ6ZXXAyh9AKC65c63LF0Ba9Ts
	 Z4FWBnmo97eUcauhxeBUqpmHvUcfLjUFkZBq8mzt4JHy/0VXdudra16+nxJbkLrv30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFB2606A327
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 22:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DFB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1KrxrZ1066293
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 22:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=; b=EhmcgE7hYn4NzCoM
	O4959upybaZvfvgcFJLDSkWp81eGDuYwlLv1MsmP3kJULScwHLkDp5yIUVJlRwOo
	mYbKpAUmEirpcZzmQc1knfYeFvdOqIkOLHfyiQO8dkAvCwTtB+UZwcqfK0t3WwAH
	yVlqGhdqp7ocQ3BrBgQVIDxRZ/c+ujwhzShUH4QtB0IPHYYlJAtH+MsWXOS0PUzt
	YzSnK02jXGN1UfugerL1U9unE4rx03jVLuK+gj6k19faBBcEyv+yTP5F4+uooulJ
	NS9x9prADFBCseHPDn9IK/dIiYUXWBcVB5I+9xnNMxvgqQPMI0gKWJGxXbmSR0ow
	jY9yHw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9g7mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 22:09:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso18098408eec.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 14:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162944; x=1796767744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=JMg9BkG82GikG9LXJZZE8hlDtNO68GFkgg/TZb2w0jMCaPoX2BmmeNudew4A3wNXui
         vHwssNqERw+xyUikLHhogkCHxDbNHvuLMb/NbiS/xn00J+AGP8NEqulXTsHnc6IOqy6W
         GVxHOZzr1aSqr7fn0M6W3uGlbJmXN4kqfcW1dr++nF5XublHemAs6JnalchzCw7CyKti
         BDl2qx0axfRi6Aa3eQdhAOk2WIFiZqHK6Vh/WtwZhzB6uZxzvCbcYWeD97sV6p+JkxkC
         yxLhuWrXJnOz6vXvn10gN2g2eiKBud0RTsrx7L8wHl4u+fMuxe3YR9cDqM5QKhRg9Lnu
         CWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162944; x=1796767744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=zGxso+UJjro4RKoAHEfWEvbwVwUhISdWe5ibXHGqlibaBS2Q3Dz1/sjGofBmhvP9Fr
         aFFRLzQQB/+WeoIWCCBCMEQ8wbkZ3zlXJiWbZ6SjeTnLbDTzFNCgNjG1VA3/OXypVbvz
         yIzDmZiDa+qQc8Ybg0iT48gdMH5j3tlCcOPWiloFPxmYgrHI9qbWhlaS3PHOqOnWEr0H
         9iw8dusHoYK6oewcSAJ+VV3G0VLUcpgIWEDmk6KHBXkewh7qiTE8OE6xQtkFfe6Z1h+3
         ePVYO+UJShDegvR2kuuDncuT/yn2XlOP/Rh6xSVHUmKoQ25vzjZZ93jeqzpoy2S5d2O/
         lgzg==
X-Gm-Message-State: APuU4Z9zOUKmuieW5tt4C73OWqtlKdPKTfagnhazbLdTgzhz6ITkOJCh
	H3zCImeStmBetdj+4egf/7z+ETdxn7GDWmTAfAC3v84AgqipG2e4vTMfkjgwtdDsWFh+szyxNKT
	FjPbDasGTiASugqPG932dMimQ3tLGnct08oizVQzLB9BUbFhIHPFOKcH/pmYT6ao=
X-Gm-Gg: AZFdTZeH52ReksINwMLACQlQ2kYz9jKqnz5tk5Ieyad0gnvM+jKFJy5bpXn/Wv0cNTR
	bye991Ud/OsxJLXUEgVoRqcAckFQc9xjel/66+3TgvlGKRkJBKS3TvFLjqR6ed92QHrxhx+EPlp
	gQRoBWbNTThJwrpYLTNmCY7UTCtVRrmhmyyPVyJAtOXBvFSv5xVjTgn9YJmZli+2dgL7ZoV85Rx
	IKt/WVmFN8W6u1jKfIdcf9iDlwN43Rtcx7MoOE3WpkztYutRghTGNxnVqQTloGtIyxo7MfGCi9/
	evH1H13PX3GMJ5V+/Y8dBXFBOCtWXgy+adN5/XlnNoG+1ZPk74HRw0KsRTVPK4NR7spFDva9od5
	2O+ycnP3kfjwclknoF6fH4uDlEsvJHEfIuvjiLb6eyiU9TMGrLLdN7En1Lv1hBPmVj/eexizLQH
	M2SDIc9EqiQkdyU5TTeZQP5qeM
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431826eec.5.1796162943712;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431806eec.5.1796162943160;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:02 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:09:00 -0800
Subject: [PATCH v7 1/4] usb: xhci: sideband: fix ring sg table for sub-page
 TRB segments
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-16k_offload_v1_b4-v7-1-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f4580 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=zbI7ttHqI6kfeEXDPioA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX6UegaBr3oNYU
 uBsRZMNDMplth92UUti1afqzkGHDnsuhEbbCKIJ54wSxbPliSg6KmDDxBjjLOTjEyP6RmH2310u
 dDvp/h4jgZ/vgcDPbn83Q6ayDm2FljA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX3SO0yqGk1MVK
 dOWGo4BiaAbbuXRctOfclAVcd7XqtliIdeZKabYBJUs90t2nDDDlfRJvEzx5m85Qcwwd94crQeq
 XGgq2j1HRF79vIexH1ItzRZCZm+65moCADrXJlQGpjXwAyQyRleoZDPWnW9aR7IXNtg3L8nRj3C
 U0E1Z424vJEhoKMjQr8uodo8ag5dbQ/PkErAnG3i+bVZZlLPPDuf98ubPUmsvP/ezpubKUHJZI9
 tdtcBTs9Pel2XopDtPRwj2gG3zWivHXAv4MX3Lz09wEscmR8pzm30KqpIaQB71e+mMRPcUOWUCH
 Ic8AYz9sPitFizyxwK9OynK1/swYFTtxkbJvCTnNz25F5x4IgPORr+1px9RDSw0VSGJgMVWI2Qh
 ypKKwW5KxnU+sD3A82xwkukStQbbayAZU3FBv3vaKM2ywDvVa7Hf6w7ixgGCoIlYNc5NpAW7us6
 +KHKiUNVOkN/QEnnNEw==
X-Proofpoint-ORIG-GUID: 7JmVTR2hl6kybVROPRCwZ_Ox4Ca3sRJ-
X-Proofpoint-GUID: 7JmVTR2hl6kybVROPRCwZ_Ox4Ca3sRJ-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010088

xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
per segment and sg_alloc_table_from_pages(), both of which only
operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
can be smaller than PAGE_SIZE, these helpers describe a full page for
each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
correctly represent segments that share the same physical page.

Build the sg_table directly instead: allocate one sg entry per ring
segment with sg_alloc_table(), and fill each entry explicitly with
sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
length, and offset_in_page() for the exact intra-page offset. Walk the
table with for_each_sg() so this also works for chained sg tables.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 drivers/usb/host/xhci-sideband.c | 80 ++++++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 35 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f95033..35a7166aa974 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -8,68 +8,78 @@
  * Author: Mathias Nyman
  */
 
+#include <linux/dma-mapping.h>
 #include <linux/usb/xhci-sideband.h>
-#include <linux/dma-direct.h>
 
 #include "xhci.h"
 
 /* sideband internal helpers */
+static struct page *
+xhci_segment_to_page(struct device *dev, struct xhci_segment *seg)
+{
+	struct sg_table sgt;
+	struct page *page;
+
+	/*
+	 * Remapped coherent memory is in the vmalloc area, where
+	 * vmalloc_to_page() finds the page for any offset into the allocation.
+	 * dma_get_sgtable() could describe the buffer from the start of its
+	 * allocation instead.
+	 */
+	if (is_vmalloc_addr(seg->trbs))
+		return vmalloc_to_page(seg->trbs);
+
+	if (dma_get_sgtable(dev, &sgt, seg->trbs, seg->dma, TRB_SEGMENT_SIZE))
+		return NULL;
+
+	page = sg_page(sgt.sgl);
+	sg_free_table(&sgt);
+
+	return page;
+}
+
 static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
+	struct device *dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	struct xhci_segment *seg;
-	struct sg_table	*sgt;
-	unsigned int n_pages;
-	struct page **pages;
-	struct device *dev;
-	size_t sz;
+	struct sg_table *sgt;
+	struct scatterlist *sg;
+	struct page *page;
 	int i;
 
-	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
-	sz = ring->num_segs * TRB_SEGMENT_SIZE;
-	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
-	pages = kvmalloc_objs(struct page *, n_pages);
-	if (!pages)
+	seg = ring->first_seg;
+	if (!seg)
 		return NULL;
 
 	sgt = kzalloc_obj(*sgt);
-	if (!sgt) {
-		kvfree(pages);
+	if (!sgt)
 		return NULL;
-	}
 
-	seg = ring->first_seg;
-	if (!seg)
-		goto err;
-	/*
-	 * Rings can potentially have multiple segments, create an array that
-	 * carries page references to allocated segments.  Utilize the
-	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
-	 * that page links are created.
-	 */
-	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
-		pages[i] = sg_page(sgt->sgl);
-		sg_free_table(sgt);
-		seg = seg->next;
+	if (sg_alloc_table(sgt, ring->num_segs, GFP_KERNEL)) {
+		kfree(sgt);
+		return NULL;
 	}
 
-	if (sg_alloc_table_from_pages(sgt, pages, n_pages, 0, sz, GFP_KERNEL))
-		goto err;
+	for_each_sg(sgt->sgl, sg, sgt->orig_nents, i) {
+		page = xhci_segment_to_page(dev, seg);
+		if (!page)
+			goto err;
 
-	kvfree(pages);
+		sg_set_page(sg, page, TRB_SEGMENT_SIZE, offset_in_page(seg->trbs));
+		seg = seg->next;
+	}
 
 	/*
-	 * Save first segment dma address to sg dma_address field for the sideband
-	 * client to have access to the IOVA of the ring.
+	 * Save the first segment DMA address for the sideband client. The returned
+	 * table is metadata and must not be passed to dma_map_sg().
 	 */
 	sg_dma_address(sgt->sgl) = ring->first_seg->dma;
 
 	return sgt;
 
 err:
-	kvfree(pages);
+	sg_free_table(sgt);
 	kfree(sgt);
 
 	return NULL;

-- 
2.43.0

