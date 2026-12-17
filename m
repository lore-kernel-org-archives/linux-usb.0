Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519432;
	b=NWcOcziKtd1RgUzaNm41M9a8U1secqi0C1YHf+WZW9UuLQhx7M43u0jGlWeIa34SiSgF
	 gBYtI3vH/LyZvnAmV3REtvaiUKOU3o56oRKVvDGqrQ3uOAuL+VWUGY7mnrgvbs52x7x/1
	 FelCss+KZ/wdVNxS/IL6XbylKYbav5QZ7Fojz08zJ0E/8IOCiQelDr5ppnsmI4J/TBmSs
	 BhBbGgPcvTb4J2ECbWobNFFXk66+1EIFDJxodj/hoNC0kO9meb6cAUASevFzDLrwURO+y
	 PvID/XPrsT1ZqGFMAS2A8LlwAaGXganWS2nyD4cJpCqYvnFw8wI5fTLEq6TjXRuhpoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519432;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xMmeuPcIMURei48VK7xYRmrHeB1dYptoptpHUk0GdzM=;
	b=tM+gmrrnhT9W/Sq0W5sprLBCXQzcv4obs49vTdgfR5c51M1GS8sXLeuhMTJp5Xo4gxTJ
	 RRPWAo03sNNO1sD+bKPYGyQbTZ/5ht+aawW/JxacA75VrZYkwZF3CYExKU99S/WxmkQWb
	 0jZ8gW3t2YOkfpGgp6mKymqcRTIX1AeF/hXl/0KFFvEWqCFsL8J2TFI8fCy7kzKoLlHAd
	 PaxiUA7ZXIz+JMEcd5bBPGJN8TqIZ2gBtie85lWTHBvXW7B3i2lAC+94JoJjir8JrpIuw
	 GHXgFoaCLb2hw5OEejQ43dFLcg5GyZraLDcJpLo2eArVnGpyMv7W7w8ML0aKubQm0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SAfmFXi+;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4129C606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4129C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SAfmFXi+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xM
	meuPcIMURei48VK7xYRmrHeB1dYptoptpHUk0GdzM=; b=SAfmFXi+gKo2m2sE2o
	eq+CkSetb9RTizu95IiqIDvkNxvg8I3nvWeKFaeXFyXocLeEkOmcYAuKz/xwXz7b
	JqEzWk5n+l9soaKPyY+oH2l0AJ0EAdATTyddaHM0c1P6sh66lx6wnxpO5cug/hC/
	rcIk+k4Qe4/gSZo568LKOmyqg=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCXhDYh+CNrMyqYPg--.17108S2;
	Thu, 17 Dec 2026 22:56:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Pawel Laszczak <pawell@cadence.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: cdns2: fix bulk IN scatterlist request handling
Date: Thu, 17 Dec 2026 14:56:33 +0000
Message-Id: <20261217145633.3923488-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wCXhDYh+CNrMyqYPg--.17108S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw4DGFykWryrAF1ktryftFb_yoW5Cw43pa
	ykJayayF45ZFyUurs7KrW7Aan8ArZakF9rtrW8Kw1YvFn3XF4DZF1UGFyYqFWUAF95XF1Y
	yr4qgayUuayq9rDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uv-erUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gLp92sj+CLnDAAA3X

FunctionFS can queue large endpoint writes as SG-backed requests when the
gadget advertises SG support, which the CDNS2 UDC does. For a bulk-IN request
with multiple scatterlist entries, the driver counts an extra Link TRB for
each entry. The request builder emits only one Link TRB, so the excess count
makes it advance past the final SG entry and dereference a NULL pointer while
building the transfer ring.

Count one Link TRB per request and advance through SG entries only while
request data remains. Limit each data TRB to the remaining request length so
the final SG entry cannot extend the transfer beyond the requested data.

Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: KUnit on x86-64/QEMU; the baseline Oopses in
cdns2_ep_tx_bulk(), and the patched test passes.
Reproducer: https://gist.github.com/shaos26/4c8655d9a1b26a7a536c2962655f7f8b

 drivers/usb/gadget/udc/cdns2/cdns2-gadget.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
index 8719f1f86e610..22b42d94c2c29 100644
--- a/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
+++ b/drivers/usb/gadget/udc/cdns2/cdns2-gadget.c
@@ -416,12 +416,14 @@ static unsigned int cdns2_count_sg_trbs(struct cdns2_endpoint *pep,
 	unsigned int i, len, full_len, num_trbs = 0;
 	struct scatterlist *sg;
 	int trb_len = 0;
+	bool add_link = pep->dir && pep->type != USB_ENDPOINT_XFER_ISOC;
 
 	full_len = req->length;
 
 	for_each_sg(req->sg, sg, req->num_sgs, i) {
 		len = sg_dma_len(sg);
-		num_trbs += cdns2_count_trbs(pep, sg_dma_address(sg), len);
+		num_trbs += cdns2_count_trbs(pep, sg_dma_address(sg), len) -
+			add_link;
 		len = min(len, full_len);
 
 		/*
@@ -454,7 +456,7 @@ static unsigned int cdns2_count_sg_trbs(struct cdns2_endpoint *pep,
 			break;
 	}
 
-	return num_trbs;
+	return num_trbs + add_link;
 }
 
 /*
@@ -620,6 +622,7 @@ static void cdns2_ep_tx_bulk(struct cdns2_endpoint *pep,
 	struct cdns2_ring *ring;
 	struct cdns2_trb *trb;
 	dma_addr_t trb_dma;
+	u32 remaining_len = preq->request.length;
 	int sg_iter = 0;
 	u32 control;
 	u32 length;
@@ -627,7 +630,7 @@ static void cdns2_ep_tx_bulk(struct cdns2_endpoint *pep,
 	if (preq->request.num_sgs) {
 		sg = preq->request.sg;
 		trb_dma = sg_dma_address(sg);
-		length = sg_dma_len(sg);
+		length = min(sg_dma_len(sg), remaining_len);
 	} else {
 		trb_dma = preq->request.dma;
 		length = preq->request.length;
@@ -674,11 +677,13 @@ static void cdns2_ep_tx_bulk(struct cdns2_endpoint *pep,
 		trb->length = cpu_to_le32(TRB_BURST(pep->trb_burst_size) |
 					   TRB_LEN(length));
 		trb->control = cpu_to_le32(control);
+		remaining_len -= length;
 
-		if (sg && sg_iter < (trbs_per_td - 1)) {
+		if (sg && remaining_len &&
+		    sg_iter + 1 < preq->request.num_sgs) {
 			sg = sg_next(sg);
 			trb_dma = sg_dma_address(sg);
-			length = sg_dma_len(sg);
+			length = min(sg_dma_len(sg), remaining_len);
 		}
 
 		preq->end_trb = ring->enqueue;
-- 
2.34.1

