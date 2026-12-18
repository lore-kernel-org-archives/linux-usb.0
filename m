Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574470;
	b=C/rtlAMRVYt4cZ1uAMxlbDUexjGq7qKffGMcxvva7S9vCKqFzcBdVrXJr94DQUk9ObVf
	 9T71yfzBjTcrHYtvV1svrEJId0xAdJQSRQILyhbxFa3wwPB7CABbs9OjYbPVNXCgGk2J2
	 2RDT4amin3pSB+mgzcrotOUVXcPimSlVU9ZrZ3pdpfPaGbqR2Am84fRq+ifZQl/isoKsf
	 F18YPktfEIZGEqB+vowIa3/HtGSx4X/ii3GZjze497SU1aCt908c16HrQWoSwQ9BPL8uP
	 wwI6re53SoREAfjxzExyVTTZ6mzi/ATDn5iUyfbmd6cIBGlylml863rjaXCDSgytV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574470;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=8jXmC4GrLM96/OVMsHnRETfnoAmEPhJvbimf+2vMfhQ=;
	b=jHIY0kbEWy/qQYAt522zhjdyrU+1PnySrNeEngcscF2+96knI4L22f461/pyTyOEUFd2
	 4RCZcuBa6GawSluMeUzagDWK51owJW05u394FLAGidAUmyNsQHhwhkViYzA6DvyuToqw3
	 2jH0L64ZaNCuSpyfQUN6uRQXY7Rqhw3M1ZCrtQ+uhgmYwv+VUgJIZ6TMmoYBYdnWcbOSd
	 k6ZgZNxrToxIaWCrn5pUzMm0fZA+wKpezCMEr2aM7mENXcL+d2b0sLkpRKHg0nVCAQb+d
	 Esl34WIq6NlgjUeeiNV0rCvdPmUDJ8iR5o63BJJcIOlG3RC7nD1iSI043012XNhoFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=f3AIZVxb;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAA6606A32F;
	Fri, 18 Dec 2026 06:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=f3AIZVxb
X-UUID: 4495c9befaaa11f1b9cf3d4034dccee2-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=8jXmC4GrLM96/OVMsHnRETfnoAmEPhJvbimf+2vMfhQ=;
	b=f3AIZVxbXXwH/fpRuEe5u1Qw+eBH4qwmydr8l31kSNtfgql2e2NVkY7X24JdBMY5N6tjZJEHWfKCeN9C85yW5Q5gu77MFhsfZ5ptpunm4NB2/P647KrMofO2T86uBOth1Rkm7NSLqyWPN8+1JVcKlOMbXn8PasfxYzK7eJx5L2E=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:6df63476-da01-4867-88b7-9ba83c35c5da,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:f9492671-775f-4c07-b288-cd269ae27bde,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4495c9befaaa11f1b9cf3d4034dccee2-20261218
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 356539778; Fri, 18 Dec 2026 14:14:22 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:21 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:20 +0800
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
Subject: [PATCH v5 05/11] thunderbolt: Consolidate domain and NHI teardown into tb_nhi_remove()
Date: Fri, 18 Dec 2026 14:13:41 +0800
Message-ID: <20261218061406.2269472-6-chunfeng.yun@mediatek.com>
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

Currently, the remove and shutdown paths in pci.c manually do several
core teardown steps which breaks abstraction symmetry with tb_nhi_probe()
and exposes internal teardown primitives (tb_domain_remove, nhi_shutdown)
across file and module boundaries.

Consolidate this teardown sequence into a symmetric tb_nhi_remove()
helper in nhi.c, making nhi_shutdown() static to nhi.c. Balance the
pm_runtime_get_sync() call with pm_runtime_put_noidle() at the end of
tb_nhi_remove() to ensure runtime PM reference counts remain balanced.

In addition, move pm_runtime_allow() from tb_nhi_probe() into
nhi_pci_probe() to pair symmetrically with pm_runtime_forbid() in
nhi_pci_do_remove(). This keeps the generic NHI core bus-agnostic and
avoids overriding userspace power settings on non-PCI platforms.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
v5:
  - balanced runtime PM in tb_nhi_remove() (call pm_runtime_put_noidle).
  - proper PCI PM symmetry ( move pm_runtime_allow to nhi_pci_probe).
  - no wakeup source leak (call device_wakeup_disable in tb_nhi_remove).
  - update commit message.

v4: new patch
---
 drivers/thunderbolt/nhi.c | 35 +++++++++++++++++++++++++++++++++--
 drivers/thunderbolt/nhi.h |  2 +-
 drivers/thunderbolt/pci.c | 24 +++++++++---------------
 3 files changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index 96ee12501c5d..8e6f75eb1b5e 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -1216,7 +1216,7 @@ static int nhi_runtime_resume(struct device *dev)
 	return tb_domain_runtime_resume(tb);
 }
 
-void nhi_shutdown(struct tb_nhi *nhi)
+static void nhi_shutdown(struct tb_nhi *nhi)
 {
 	int i;
 
@@ -1393,7 +1393,6 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 
 	device_wakeup_enable(dev);
 
-	pm_runtime_allow(dev);
 	pm_runtime_set_autosuspend_delay(dev, TB_AUTOSUSPEND_DELAY);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_put_autosuspend(dev);
@@ -1405,6 +1404,38 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 	return res;
 }
 
+/**
+ * tb_nhi_remove() - Remove and release NHI instance and its domain
+ * @nhi: Pointer to the NHI structure
+ * @reset: Whether to force a host router reset (e.g. on shutdown/reboot)
+ *
+ * Common teardown sequence across all bus types. Stops and unregisters
+ * the domain, waits for domain release, and shuts down the NHI hardware.
+ */
+void tb_nhi_remove(struct tb_nhi *nhi, bool reset)
+{
+	struct device *dev = nhi->dev;
+	struct tb *tb = dev_get_drvdata(dev);
+
+	/*
+	 * On system shutdown/reboot force a host router reset so the
+	 * connection manager asserts DPR on connected Thunderbolt 3 devices
+	 * before the router tree is removed (see tb_stop()).
+	 */
+	if (reset)
+		nhi->host_reset = true;
+
+	pm_runtime_get_sync(dev);
+	pm_runtime_dont_use_autosuspend(dev);
+	device_wakeup_disable(dev);
+
+	tb_domain_remove(tb);
+	wait_for_completion(&nhi->domain_released);
+	nhi_shutdown(nhi);
+
+	pm_runtime_put_noidle(dev);
+}
+
 /*
  * The tunneled pci bridges are siblings of us. Use resume_noirq to reenable
  * the tunnels asap. A corresponding pci quirk blocks the downstream bridges
diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 24a52f5f3fca..9aa167321cfe 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -31,7 +31,7 @@ int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data);
 enum nhi_fw_mode nhi_mailbox_mode(struct tb_nhi *nhi);
 irqreturn_t tb_ring_msix(int irq, void *data);
 int tb_nhi_probe(struct tb_nhi *nhi);
-void nhi_shutdown(struct tb_nhi *nhi);
+void tb_nhi_remove(struct tb_nhi *nhi, bool reset);
 extern const struct dev_pm_ops tb_nhi_pm_ops;
 
 /**
diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
index c1f9ed93c364..d8c3f4cd5446 100644
--- a/drivers/thunderbolt/pci.c
+++ b/drivers/thunderbolt/pci.c
@@ -557,10 +557,14 @@ static int nhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return dev_err_probe(dev, res, "cannot initialize msi, aborting\n");
 
 	res = tb_nhi_probe(nhi);
-	if (res)
+	if (res) {
 		nhi_pci_release_msi(nhi_pci);
+		return res;
+	}
 
-	return res;
+	pm_runtime_allow(dev);
+
+	return 0;
 }
 
 static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
@@ -568,21 +572,11 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
 	struct tb *tb = pci_get_drvdata(pdev);
 	struct tb_nhi *nhi = tb->nhi;
 
-	/*
-	 * On system shutdown/reboot force a host router reset so the
-	 * connection manager asserts DPR on connected Thunderbolt 3 devices
-	 * before the router tree is removed (see tb_stop()).
-	 */
-	if (reset)
-		nhi->host_reset = true;
-
-	pm_runtime_get_sync(&pdev->dev);
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
+	/* Restore PCI device to forbid state */
 	pm_runtime_forbid(&pdev->dev);
 
-	tb_domain_remove(tb);
-	wait_for_completion(&nhi->domain_released);
-	nhi_shutdown(nhi);
+	tb_nhi_remove(nhi, reset);
+
 	nhi_pci_release_msi(nhi_to_pci(nhi));
 }
 
-- 
2.45.2

