Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574466;
	b=vP+gqJn/8LYFjRgoLJNMzhEIfmMC7heqN/EebgIcFIYlE4IOVW1Xlj7P0X2mEJpN9WkU
	 7JZLISUubTz5pzqSmD2zzb/FdQfBcZD9z8GQ4yZ5WlKqXdy75hOvH8WDe7iVApuq3yxJJ
	 2sbp2LuE8+QK3X+xAua+x3wc+A4giQApxnZR0HEYCzH1zBKnlW6rBpIO8+eOraMy6QvIu
	 MJPjW91qkjEviFoWvoW3Gi99CmqQpi3VLrda+eB3QDOivOwXjug/SNfwvCMtkWTa5fkTY
	 j1dNeCmltMKiyKdIIoVVXjKxH3UnN3ALZNVpij29Kqa0NdAX7HfdUxCtrgWyJyRS+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574466;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=rUVJf0YQuGoImS/Rsr29ijTcCxUYHOQvQoZmPpn/4/8=;
	b=lbtvO80QKxIwUAyxePM4IihXDgN/m+wLJERk7vni2NwWfozqTbH8zJbqo9laE08pWdNv
	 O9o7UG0KEWmD4qGs+BbV2Z4oQs8LVmei50kZyEJ/BmRiNfR2CxKuwgpkuoe0sjwcSRFLb
	 huLU4ojTvVh0Ki/cBn4iYocZUC82uoDM6ZNryYGdFP7UdWxumtIoNpKfeE83Sdbi0pZn8
	 8YvtvJKOJtFlyZGs+JSW6sepvwP00g+3VT9D5V/I963d04p9z8BknWdjZ/3xXi3zINnC0
	 hu4ODJ6pUxD1lajAUH4SFOvGOg3Bw/8tR7SxHTHUV04HwUkO12AMPXdx7Kg7JUwL2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JHfF4jVg;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC99606A32D;
	Fri, 18 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JHfF4jVg
X-UUID: 429c2f68faaa11f1b9cf3d4034dccee2-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=rUVJf0YQuGoImS/Rsr29ijTcCxUYHOQvQoZmPpn/4/8=;
	b=JHfF4jVgzpOGYwlf+Rs8ebSF+tgNDPkDCNfKB/UDPhHMX9V7Cl9YtcTfzQIZUOzZxBixhm1iAhM4ddc+Mrwdd4T+mXndIkKn96VuT9gGnTlEFggk+WiOFyrdBSpSXVXjKe0Dvrx9rVXBOl/Y8xoJw6kMZDpAdR1TjFilHZyP/JI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:69a3872e-a6c3-48c1-9970-3f03d01a9381,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:b7492671-775f-4c07-b288-cd269ae27bde,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 429c2f68faaa11f1b9cf3d4034dccee2-20261218
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1832925420; Fri, 18 Dec 2026 14:14:19 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:18 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:18 +0800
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
Subject: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt request and work in NHI core
Date: Fri, 18 Dec 2026 14:13:38 +0800
Message-ID: <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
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

Currently, the primary interrupt request and work initialization are
handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in
nhi.h, and requiring struct tb_nhi_ops to provide an .init_interrupts
hook.

Since the interrupt work and ISR only interact with NHI core rings and
locks, they can be made entirely private to nhi.c. Backend drivers only
need to discover and provide the IRQ number in struct tb_nhi.

Move the non-MSI-X interrupt handling into the NHI core, drop the
.init_interrupts callback from struct tb_nhi_ops, and clean up the
declarations in nhi.h.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
v5:
  - fix devm_request_irq() error handle;
  - keep interrupt name as "thunderbolt";

v4: new patch
---
 drivers/thunderbolt/nhi.c   | 29 ++++++++++++++-------
 drivers/thunderbolt/nhi.h   |  6 -----
 drivers/thunderbolt/pci.c   | 50 ++++++++++++++-----------------------
 include/linux/thunderbolt.h |  2 ++
 4 files changed, 41 insertions(+), 46 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index 01311ad1f693..96ee12501c5d 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -177,7 +177,7 @@ static void ring_interrupt_active(struct tb_ring *ring, bool active)
  *
  * Use only during init and shutdown.
  */
-void nhi_disable_interrupts(struct tb_nhi *nhi)
+static void nhi_disable_interrupts(struct tb_nhi *nhi)
 {
 	int i = 0;
 	/* disable interrupts */
@@ -1022,7 +1022,7 @@ enum nhi_fw_mode nhi_mailbox_mode(struct tb_nhi *nhi)
 	return (enum nhi_fw_mode)val;
 }
 
-void nhi_interrupt_work(struct work_struct *work)
+static void nhi_interrupt_work(struct work_struct *work)
 {
 	struct tb_nhi *nhi = container_of(work, typeof(*nhi), interrupt_work);
 	int value = 0; /* Suppress uninitialized usage warning. */
@@ -1072,7 +1072,7 @@ void nhi_interrupt_work(struct work_struct *work)
 	spin_unlock_irq(&nhi->lock);
 }
 
-irqreturn_t nhi_msi(int irq, void *data)
+static irqreturn_t nhi_isr(int irq, void *data)
 {
 	struct tb_nhi *nhi = data;
 	schedule_work(&nhi->interrupt_work);
@@ -1232,6 +1232,15 @@ void nhi_shutdown(struct tb_nhi *nhi)
 	}
 	nhi_disable_interrupts(nhi);
 
+	/*
+	 * We have to release the irq before calling flush_work. Otherwise an
+	 * already executing IRQ handler could call schedule_work again.
+	 */
+	if (nhi->irq > 0) {
+		devm_free_irq(nhi->dev, nhi->irq, nhi);
+		flush_work(&nhi->interrupt_work);
+	}
+
 	if (nhi->ops->shutdown)
 		nhi->ops->shutdown(nhi);
 }
@@ -1315,9 +1324,6 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 	if (!nhi->ops)
 		return dev_err_probe(dev, -EINVAL, "NHI ops not set\n");
 
-	if (!nhi->ops->init_interrupts)
-		return dev_err_probe(dev, -EINVAL, "missing required NHI ops\n");
-
 	res = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
 	if (res)
 		return dev_err_probe(dev, res, "failed to set DMA mask\n");
@@ -1337,14 +1343,19 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 
 	spin_lock_init(&nhi->lock);
 
+	INIT_WORK(&nhi->interrupt_work, nhi_interrupt_work);
+
 	nhi_reset(nhi);
 
 	/* In case someone left them on. */
 	nhi_disable_interrupts(nhi);
 
-	res = nhi->ops->init_interrupts(nhi);
-	if (res)
-		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
+	if (nhi->irq > 0) {
+		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
+				       "thunderbolt", nhi);
+		if (res)
+			return res;
+	}
 
 	if (nhi->ops->init) {
 		res = nhi->ops->init(nhi);
diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 594a38b4225d..24a52f5f3fca 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -29,10 +29,6 @@ enum nhi_mailbox_cmd {
 
 int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data);
 enum nhi_fw_mode nhi_mailbox_mode(struct tb_nhi *nhi);
-void nhi_enable_int_throttling(struct tb_nhi *nhi);
-void nhi_disable_interrupts(struct tb_nhi *nhi);
-void nhi_interrupt_work(struct work_struct *work);
-irqreturn_t nhi_msi(int irq, void *data);
 irqreturn_t tb_ring_msix(int irq, void *data);
 int tb_nhi_probe(struct tb_nhi *nhi);
 void nhi_shutdown(struct tb_nhi *nhi);
@@ -52,7 +48,6 @@ extern const struct dev_pm_ops tb_nhi_pm_ops;
  * @request_ring_irq: NHI specific interrupt retrieval hook
  * @release_ring_irq: NHI specific interrupt release hook
  * @is_present: Whether the device is currently present on the parent bus
- * @init_interrupts: NHI specific interrupt initialization hook
  */
 struct tb_nhi_ops {
 	int (*init)(struct tb_nhi *nhi);
@@ -67,7 +62,6 @@ struct tb_nhi_ops {
 	int (*request_ring_irq)(struct tb_ring *ring, bool no_suspend);
 	void (*release_ring_irq)(struct tb_ring *ring);
 	bool (*is_present)(struct tb_nhi *nhi);
-	int (*init_interrupts)(struct tb_nhi *nhi);
 };
 
 /*
diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
index 9cdfadf8b1b7..11543bcb5634 100644
--- a/drivers/thunderbolt/pci.c
+++ b/drivers/thunderbolt/pci.c
@@ -185,11 +185,11 @@ static bool nhi_pci_add_links(struct tb_nhi *nhi)
 	return ret;
 }
 
-static int nhi_pci_init_msi(struct tb_nhi *nhi)
+static int nhi_pci_init_msi(struct tb_nhi_pci *nhi_pci)
 {
-	struct tb_nhi_pci *nhi_pci = nhi_to_pci(nhi);
+	struct tb_nhi *nhi = &nhi_pci->nhi;
 	struct pci_dev *pdev = to_pci_dev(nhi->dev);
-	int res, irq, nvec;
+	int irq, nvec;
 
 	ida_init(&nhi_pci->msix_ida);
 
@@ -206,21 +206,21 @@ static int nhi_pci_init_msi(struct tb_nhi *nhi)
 		if (nvec < 0)
 			return nvec;
 
-		INIT_WORK(&nhi->interrupt_work, nhi_interrupt_work);
-
 		irq = pci_irq_vector(pdev, 0);
 		if (irq < 0)
 			return irq;
 
-		res = devm_request_irq(&pdev->dev, irq, nhi_msi,
-				       IRQF_NO_SUSPEND, "thunderbolt", nhi);
-		if (res)
-			return res;
+		nhi->irq = irq;
 	}
 
 	return 0;
 }
 
+static void nhi_pci_release_msi(struct tb_nhi_pci *nhi_pci)
+{
+	ida_destroy(&nhi_pci->msix_ida);
+}
+
 static bool nhi_pci_imr_valid(struct pci_dev *pdev)
 {
 	u8 val;
@@ -306,22 +306,6 @@ static void nhi_pci_ring_release_msix(struct tb_ring *ring)
 	ring->irq = 0;
 }
 
-static void nhi_pci_release_irq(struct tb_nhi *nhi)
-{
-	struct tb_nhi_pci *nhi_pci = nhi_to_pci(nhi);
-	struct pci_dev *pdev = to_pci_dev(nhi->dev);
-
-	/*
-	 * We have to release the irq before calling flush_work. Otherwise an
-	 * already executing IRQ handler could call schedule_work again.
-	 */
-	if (!pdev->msix_enabled) {
-		devm_free_irq(nhi->dev, pdev->irq, nhi);
-		flush_work(&nhi->interrupt_work);
-	}
-	ida_destroy(&nhi_pci->msix_ida);
-}
-
 static bool nhi_pci_is_present(struct tb_nhi *nhi)
 {
 	return pci_device_is_present(to_pci_dev(nhi->dev));
@@ -333,9 +317,7 @@ static const struct tb_nhi_ops pci_nhi_default_ops = {
 	.post_nvm_auth = nhi_pci_complete_dma_port,
 	.request_ring_irq = nhi_pci_ring_request_msix,
 	.release_ring_irq = nhi_pci_ring_release_msix,
-	.shutdown = nhi_pci_release_irq,
 	.is_present = nhi_pci_is_present,
-	.init_interrupts = nhi_pci_init_msi,
 };
 
 /* Ice Lake specific NHI operations */
@@ -535,8 +517,6 @@ static bool icl_nhi_add_links(struct tb_nhi *nhi)
 
 static void icl_nhi_shutdown(struct tb_nhi *nhi)
 {
-	nhi_pci_release_irq(nhi);
-
 	icl_nhi_force_power(nhi, false);
 }
 
@@ -553,7 +533,6 @@ static const struct tb_nhi_ops icl_nhi_ops = {
 	.request_ring_irq = nhi_pci_ring_request_msix,
 	.release_ring_irq = nhi_pci_ring_release_msix,
 	.is_present = nhi_pci_is_present,
-	.init_interrupts = nhi_pci_init_msi,
 };
 
 static int nhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
@@ -588,7 +567,15 @@ static int nhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	pci_set_master(pdev);
 
-	return tb_nhi_probe(&nhi_pci->nhi);
+	res = nhi_pci_init_msi(nhi_pci);
+	if (res)
+		return dev_err_probe(dev, res, "cannot initialize msi, aborting\n");
+
+	res = tb_nhi_probe(nhi);
+	if (res)
+		nhi_pci_release_msi(nhi_pci);
+
+	return res;
 }
 
 static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
@@ -611,6 +598,7 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
 	tb_domain_remove(tb);
 	wait_for_completion(&nhi->domain_released);
 	nhi_shutdown(nhi);
+	nhi_pci_release_msi(nhi_to_pci(nhi));
 }
 
 static void nhi_pci_remove(struct pci_dev *pdev)
diff --git a/include/linux/thunderbolt.h b/include/linux/thunderbolt.h
index 57502da29080..412fcc6adcf7 100644
--- a/include/linux/thunderbolt.h
+++ b/include/linux/thunderbolt.h
@@ -513,6 +513,7 @@ void tb_service_properties_changed(struct tb_service *svc);
  * @iommu_dma_protection: An IOMMU will isolate external-facing ports.
  * @interrupt_work: Work scheduled to handle ring interrupt when no
  *		    MSI-X is used.
+ * @irq: Interrupt number of NHI when MSI-X is not used.
  * @hop_count: Number of rings (end point hops) supported by NHI.
  * @quirks: NHI specific quirks if any
  * @domain_released: Completed when domain has been fully released
@@ -533,6 +534,7 @@ struct tb_nhi {
 	bool going_away;
 	bool iommu_dma_protection;
 	struct work_struct interrupt_work;
+	int irq;
 	u32 hop_count;
 	unsigned long quirks;
 	struct completion domain_released;
-- 
2.45.2

