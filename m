Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574474;
	b=49A+6gfaA08qVwG07brlCwtUb7k9SzjoGoIVOLkZS1VAMKw0CbPfYSxf4JMUWKsFltKd
	 KVRl0VmrENV+bL6WOaraj4W2ZESWcmLi7hEOSzrcHKsyBm9BM4sI/F3knNomscQ6Afq7r
	 5BzrK2vOlkypbW4HkkMZT2UTi4pjDveVI8loEqu6h16EgX0/o98/9Oh1uNMGLBQoNfe0M
	 4cLc9OkKeD5SMHnTIZjQ9im5mEFSyIcvwbgviQyQKNPFyPtT26AzR0Sfmy2456f5vgiSh
	 aDWmvt+kCHP8rjrOIh/E2tJznGkBGnNR0XmUr24RdyH4IdDxP5+A1cI5xIl8c9hMLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574474;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=BUFYa97fV0TIZmGPB2a4z8kNI3sTBu3TPmDpc9/8cY0=;
	b=XwP+672/ld9bdap5XsjX3TxUrhk+NFK/VHD6UcGEuD3kT8syQdMpKH8UbwJglrvCXrle
	 1WxJr4P3eSH84wHLRSwG6LOaISdrh0OZuYQxgtUzHHYHx/cT0fQGLMwb5RxHUlntXAqmL
	 LEvqkEDSRDtU0H4KKnRAEOfx1dAVvLoklrOxXBQ3DLckACeXFgyBI+LwtwqXsZVXiFUAs
	 PGzWJfvYFKCcP8Ep3Qrr914ta2HHWrPeDgkZaLKVQv5jUPLmPjShgqgIOg9Y6AOi7i+sj
	 hyxRmc+uhftfSj3iS9CwrMeAiXRPfQDnKahpFKuecp/k4ThY+05WlH0EuQXmRjJcfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=I8xoAHjA;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B65606A6B3;
	Fri, 18 Dec 2026 06:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B65606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=I8xoAHjA
X-UUID: 471fb6a4faaa11f1b9cf3d4034dccee2-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=BUFYa97fV0TIZmGPB2a4z8kNI3sTBu3TPmDpc9/8cY0=;
	b=I8xoAHjAxEI7KgP8osWnnG2shFdL49XN/EoNh1Aa0R4EF9EPjjAS8OQxWP7veU7s9JicVYGFCTj6QdaqqwKdvOAGX/QRLqgPTR7dJQSogq5tYaNqBVQ70VwirbKHoAs3XtPAempK6VhVVMHf86rG11HnPEUjJTAPGwu2ds1/Sug=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4e49d9de-7e8e-42d9-bd8c-54ce1689cfa0,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:c9eff2cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 471fb6a4faaa11f1b9cf3d4034dccee2-20261218
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1484423228; Fri, 18 Dec 2026 14:14:26 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:25 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:25 +0800
From: Chunfeng Yun <chunfeng.yun@mediatek.com>
To: Mika Westerberg <westeri@kernel.org>
CC: Andreas Noever <andreas.noever@gmail.com>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>, Sven Peter <sven@kernel.org>, Yehezkel
 Bernat <YehezkelShB@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, <linux-kernel@vger.kernel.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Chunfeng Yun
	<chunfeng.yun@mediatek.com>
Subject: [PATCH v5 10/11] thunderbolt: Switch non-MSI-X interrupt to threaded IRQ
Date: Fri, 18 Dec 2026 14:13:46 +0800
Message-ID: <20261218061406.2269472-11-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

In the non-MSI-X path, the primary interrupt handler uses a hard-IRQ
top-half (nhi_isr) that simply schedules a work item (nhi_interrupt_work)
to inspect and clear the ring interrupt status registers.

While this works for edge-triggered interrupts (such as PCIe MSI),
platform-attached NHI controllers on ARM64 SoCs often use level-triggered
interrupts from the interrupt controller (such as ARM GIC). With a
level-triggered interrupt, returning IRQ_HANDLED from the top-half before
the hardware interrupt status is acknowledged and cleared in the work
item leaves the interrupt line asserted. The interrupt controller
immediately re-asserts the IRQ, may cause a interrupt storm that starves
the CPU before the work item ever has a chance to run.

Switch the interrupt handling to a threaded IRQ using
devm_request_threaded_irq() with IRQF_ONESHOT. The interrupt core will
keep the line masked until the threaded handler (nhi_interrupt_thread)
runs and clears the ring interrupt status.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
new patch.

Here is a rough comparison of the interrupt counts (averaged over 5 runs):

1. Driver probe / loading:
   - Top-half + workqueue: ~500
   - Threaded IRQ:         ~150

2. USB4 dock plug/unplug test:
   - Top-half + workqueue: ~33,000
   - Threaded IRQ:         ~4,000

Since I haven't run a heavy stress test yet, I did not encounter an
interrupt storm, though theoretically it could happen with the top-half
approach.

As shown above, using a threaded IRQ (with IRQF_ONESHOT) keeps the interrupt
masked until the thread finishes processing, which significantly reduces
the total interrupt count and prevents potential interrupt storms.

---
 drivers/thunderbolt/nhi.c   | 27 ++++++++-------------------
 include/linux/thunderbolt.h |  5 +----
 2 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index cd0cd66b4c46..14e867ff65cf 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -911,7 +911,7 @@ void tb_ring_free(struct tb_ring *ring)
 	spin_lock_irq(&ring->nhi->lock);
 	/*
 	 * Dissociate the ring from the NHI. This also ensures that
-	 * nhi_interrupt_work cannot reschedule ring->work.
+	 * nhi_interrupt_thread cannot reschedule ring->work.
 	 */
 	if (ring->is_tx)
 		ring->nhi->tx_rings[ring->hop] = NULL;
@@ -940,7 +940,7 @@ void tb_ring_free(struct tb_ring *ring)
 
 	/*
 	 * ring->work can no longer be scheduled (it is scheduled only
-	 * by nhi_interrupt_work, ring_stop and tb_ring_msix). Wait for it
+	 * by nhi_interrupt_thread, ring_stop and tb_ring_msix). Wait for it
 	 * to finish before freeing the ring.
 	 */
 	flush_work(&ring->work);
@@ -969,9 +969,9 @@ int tb_ring_throttling(struct tb_ring *ring, unsigned int interval_nsec)
 }
 EXPORT_SYMBOL_GPL(tb_ring_throttling);
 
-static void nhi_interrupt_work(struct work_struct *work)
+static irqreturn_t nhi_interrupt_thread(int irq, void *data)
 {
-	struct tb_nhi *nhi = container_of(work, typeof(*nhi), interrupt_work);
+	struct tb_nhi *nhi = data;
 	int value = 0; /* Suppress uninitialized usage warning. */
 	int bit;
 	int hop = -1;
@@ -1017,12 +1017,6 @@ static void nhi_interrupt_work(struct work_struct *work)
 		spin_unlock(&ring->lock);
 	}
 	spin_unlock_irq(&nhi->lock);
-}
-
-static irqreturn_t nhi_isr(int irq, void *data)
-{
-	struct tb_nhi *nhi = data;
-	schedule_work(&nhi->interrupt_work);
 	return IRQ_HANDLED;
 }
 
@@ -1179,13 +1173,8 @@ static void nhi_shutdown(struct tb_nhi *nhi)
 	}
 	nhi_disable_interrupts(nhi);
 
-	/*
-	 * We have to release the irq before calling flush_work. Otherwise an
-	 * already executing IRQ handler could call schedule_work again.
-	 */
 	if (nhi->irq > 0) {
 		devm_free_irq(nhi->dev, nhi->irq, nhi);
-		flush_work(&nhi->interrupt_work);
 	}
 
 	if (TB_NHI_HAS_OP(nhi, shutdown))
@@ -1282,16 +1271,16 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 
 	spin_lock_init(&nhi->lock);
 
-	INIT_WORK(&nhi->interrupt_work, nhi_interrupt_work);
-
 	nhi_reset(nhi);
 
 	/* In case someone left them on. */
 	nhi_disable_interrupts(nhi);
 
 	if (nhi->irq > 0) {
-		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
-				       "thunderbolt", nhi);
+		res = devm_request_threaded_irq(dev, nhi->irq, NULL,
+						nhi_interrupt_thread,
+						IRQF_NO_SUSPEND | IRQF_ONESHOT,
+						"thunderbolt", nhi);
 		if (res)
 			return res;
 	}
diff --git a/include/linux/thunderbolt.h b/include/linux/thunderbolt.h
index d12f0b0dd146..b56d5d528dba 100644
--- a/include/linux/thunderbolt.h
+++ b/include/linux/thunderbolt.h
@@ -500,7 +500,7 @@ void tb_service_properties_changed(struct tb_service *svc);
 /**
  * struct tb_nhi - thunderbolt native host interface
  * @lock: Must be held during ring creation/destruction. Is acquired by
- *	  interrupt_work when dispatching interrupts to individual rings.
+ *	  interrupt handler when dispatching interrupts to individual rings.
  * @dev: Device associated with this NHI instance
  * @ops: NHI specific optional ops
  * @iobase: MMIO space of the NHI
@@ -510,8 +510,6 @@ void tb_service_properties_changed(struct tb_service *svc);
  * @going_away: The host controller device is about to disappear so when
  *		this flag is set, avoid touching the hardware anymore.
  * @iommu_dma_protection: An IOMMU will isolate external-facing ports.
- * @interrupt_work: Work scheduled to handle ring interrupt when no
- *		    MSI-X is used.
  * @irq: Interrupt number of NHI when MSI-X is not used.
  * @hop_count: Number of rings (end point hops) supported by NHI.
  * @quirks: NHI specific quirks if any
@@ -532,7 +530,6 @@ struct tb_nhi {
 	u32 *interrupt_mask;
 	bool going_away;
 	bool iommu_dma_protection;
-	struct work_struct interrupt_work;
 	int irq;
 	u32 hop_count;
 	unsigned long quirks;
-- 
2.45.2

