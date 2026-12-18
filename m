Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574473;
	b=nq9mKYTiaGXRsTYphd+2tr/3/TovNv1FcypBG07wRLGVSvJOk+MDFAweNETpX5y7pJUP
	 i/MMA29ZO66kEL4LJumM89jbKLQ+r6OQw+MsAoKtJThHdwZPyEsbI0mYomYpRTljAIpZn
	 GitCSkoBrNklr0nWh4cnwpIn7UBZJirfe31CWV+lUaEmXiGGOT/evmEIByqwy/EEJliQ0
	 nRLKzp3kYl4suQzRJPn3klTCncgroMUpbc6eEDSs8o9FwWu8Iii6oYq2Rs6iHjuk3gNX/
	 IkDdRr5UeOqUEOo7PZS3VGZvKBrCiVJ91KRihZgClR+I2jIiOiJ9IUvLuPumneMrjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574473;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=aoHu1BVIjKmzSp6SPUK1U0kirg3/hCfmagXrbEPK6w8=;
	b=xxyuDvubrBk0ARHrrf/MwvMsrnij6SMDEBp+1iFzeUS15t8L/G0ubLlcX0e6thalFRVU
	 37GVDmtPGYnrZgjPJ24r3tcFn1NNs3IRwEE7QBmKZ/4m4sOcKp1Gu1nRkmm9IZHr4Zyad
	 XH7AWxm06XusBC6f6TpEXuliX4pzb68wDIIQ8X+PC/Me6+69D3NrYqekx7x33CjQzHVo2
	 ZzydAzkz4cc54Mbkew8xf1jyRoH53zKvryI/q2uHwYzVHA4SF9kNzNoXMwuhptbtrUxQ2
	 xcW7rwSQNDqU1s/+K1vg/O/ljKMa+JWua5S34mAj9SZwvXg9DLQsYRj33la8NQ5DXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="jPGg21/u";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B91C606A6A7;
	Fri, 18 Dec 2026 06:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B91C606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jPGg21/u
X-UUID: 47acaeecfaaa11f1b9cf3d4034dccee2-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=aoHu1BVIjKmzSp6SPUK1U0kirg3/hCfmagXrbEPK6w8=;
	b=jPGg21/umAGl2US2hQkbJ2XRMafdVY/ZebAWi4bjmDEUiKuk73XigHkIn08HaOQfc32iiRGv9cuScXlUwpCB8MT+MqvnmlVVFnsXoPTPAhej6TwhvO3E4kNkSb3m3QeOaI+yLnYmV4cLElN9jevZzmWLpRJ7ut5npR47/Sbv2+w=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d1f3e806-a07f-4128-bf2f-f056efb07704,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:72742a74-2229-4bc4-b823-906f261a24de,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 47acaeecfaaa11f1b9cf3d4034dccee2-20261218
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 979229300; Fri, 18 Dec 2026 14:14:27 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:26 +0800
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
Subject: [PATCH v5 11/11] thunderbolt: Add platform NHI driver
Date: Fri, 18 Dec 2026 14:13:47 +0800
Message-ID: <20261218061406.2269472-12-chunfeng.yun@mediatek.com>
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

Historically, the Thunderbolt/USB4 Native Host Interface (NHI)
controller has been exposed as a PCI device handled by pci.c.
However, some SoCs (such as MediaTek mt8901/mt8992) integrate
the NHI as a memory-mapped platform device described via ACPI.

To support platform-attached NHI controllers:

Introduce platform.c to register a platform driver matching
"ACPI0015" (ACPI). Because the primary interrupt is handled
generically by the NHI core, no custom struct tb_nhi_ops
hooks are required.

Support an optional dedicated wake interrupt: on integrated SoCs,
the MAC/PHY reside in a power domain whose clocks and power can be
gated during sleep, preventing the primary NHI interrupt from
acting as a wakeup source; so add an optional dedicated wakeup
interrupt which comes from the always-on power domain; it is
implementation specific.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
NOTE:
the issue below reported by sashiko-bot is still being debugged,
(start to implement the standard _PS0, _PS3 etc power management methods):
* tb_nhi_pm_ops noirq callbacks invert ACPI platform PM ordering

v5 changes: runtime PM cleanup
* moves pm_runtime_disable() before the final put
* uses device_init_wakeup() to avoid wakeup_source leak
* adds pm_runtime_get_noresume() before tb_nhi_remove() to avoid drvdata race condition
* assign .driver.pm with pm_ptr()
* modify wording

v4 changes:
* Drop nhi_platform_default_ops
* Add struct tb_nhi_platform
* Drop primary irq register and handle wake irq
* Teardown via tb_nhi_remove
* Drop pm_runtime_resume in nhi_suspend

v3 changes:
* Added 'depends on ACPI' to CONFIG_USB4_PLATFORM.
* Drop OF matching.
* Runtime PM Fix in Suspend.
* Cleaner Wake IRQ Handling.
* Kernel Coding Cleanups.

v2 changes:
* Added CONFIG_USB4_PLATFORM to build the platform driver as a separate
  module (thunderbolt_platform.ko), instead of statically embedding it
  into thunderbolt.o.
* Renamed plat.c to platform.c, renamed internal functions from nhi_plat_*
  to nhi_platform_*, and updated the Device Tree compatible string from
  "thunderbolt-platform" to "usb4-nhi-platform".
* Removed domain lifecycle changes (domain.c) and PCI driver cleanups
  (pci.c) from this patch, handled by previous patches.
* Squashed the optional dedicated wake IRQ support (previously a separate
  patch in v1) directly into this patch.
* Replaced the custom local ISR with the shared tb_nhi_isr(), adopted
  the renamed tb_nhi_probe() / tb_nhi_shutdown() / tb_nhi_pm_ops
  interfaces, and added -EPROBE_DEFER handling for the wake IRQ.
---
 drivers/thunderbolt/Kconfig    |  10 +++
 drivers/thunderbolt/Makefile   |   3 +
 drivers/thunderbolt/platform.c | 154 +++++++++++++++++++++++++++++++++
 3 files changed, 167 insertions(+)
 create mode 100644 drivers/thunderbolt/platform.c

diff --git a/drivers/thunderbolt/Kconfig b/drivers/thunderbolt/Kconfig
index ff2e145de50f..550403099d2c 100644
--- a/drivers/thunderbolt/Kconfig
+++ b/drivers/thunderbolt/Kconfig
@@ -28,6 +28,16 @@ config USB4_PCI
 	  To compile this driver as a module, choose M here. The module will be
 	  called thunderbolt_pci.
 
+config USB4_PLATFORM
+	tristate "Support for platform USB4 and Thunderbolt controllers"
+	depends on ACPI
+	help
+	  Say Y here to add support for the USB4 and Thunderbolt host routers
+	  enumerated via ACPI (such as devices matching ACPI0015).
+
+	  To compile this driver as a module, choose M here. The module will be
+	  called thunderbolt_platform.
+
 config USB4_CONFIGFS
 	def_tristate USB4
 	depends on CONFIGFS_FS && !(USB4=y && CONFIGFS_FS=m)
diff --git a/drivers/thunderbolt/Makefile b/drivers/thunderbolt/Makefile
index a563bf2b0345..334fa4ebdfc8 100644
--- a/drivers/thunderbolt/Makefile
+++ b/drivers/thunderbolt/Makefile
@@ -8,6 +8,9 @@ thunderbolt-objs += usb4_port.o nvm.o retimer.o quirks.o clx.o
 obj-${CONFIG_USB4_PCI} += thunderbolt_pci.o
 thunderbolt_pci-y := pci.o icm.o
 
+obj-${CONFIG_USB4_PLATFORM} += thunderbolt_platform.o
+thunderbolt_platform-y := platform.o
+
 thunderbolt-${CONFIG_ACPI} += acpi.o
 thunderbolt-$(CONFIG_DEBUG_FS) += debugfs.o
 thunderbolt-$(CONFIG_USB4_CONFIGFS) += configfs.o
diff --git a/drivers/thunderbolt/platform.c b/drivers/thunderbolt/platform.c
new file mode 100644
index 000000000000..f537316859eb
--- /dev/null
+++ b/drivers/thunderbolt/platform.c
@@ -0,0 +1,154 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Platform bus specific NHI implementation
+ *
+ * Author: Chunfeng Yun <chunfeng.yun@mediatek.com>
+ */
+
+#include <linux/acpi.h>
+#include <linux/interrupt.h>
+#include <linux/errno.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/pm_wakeirq.h>
+#include <linux/slab.h>
+
+#include "nhi.h"
+#include "tb.h"
+
+/**
+ * struct tb_nhi_platform - NHI device connected over platform bus
+ * @nhi: Thunderbolt native host interface.
+ * @wake_irq: Optional dedicated wakeup interrupt.
+ */
+struct tb_nhi_platform {
+	struct tb_nhi nhi;
+	int wake_irq;
+};
+
+static inline struct tb_nhi_platform *nhi_to_platform(struct tb_nhi *nhi)
+{
+	return container_of(nhi, struct tb_nhi_platform, nhi);
+}
+
+static int nhi_platform_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct tb_nhi_platform *nhi_plat;
+	struct tb_nhi *nhi;
+	int ret;
+
+	nhi_plat = devm_kzalloc_obj(dev, *nhi_plat);
+	if (!nhi_plat)
+		return -ENOMEM;
+
+	nhi = &nhi_plat->nhi;
+	nhi->dev = dev;
+
+	nhi->iobase = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(nhi->iobase))
+		return PTR_ERR(nhi->iobase);
+
+	ret = platform_get_irq(pdev, 0);
+	if (ret < 0)
+		return ret;
+	nhi->irq = ret;
+
+	/*
+	 * Since the wake interrupt is implementation specific, make it
+	 * optional.
+	 */
+	ret = platform_get_irq_optional(pdev, 1);
+	if (ret < 0 && ret != -ENXIO)
+		return dev_err_probe(dev, ret, "failed to get wake interrupt\n");
+	if (ret > 0)
+		nhi_plat->wake_irq = ret;
+
+	pm_runtime_set_active(dev);
+	pm_runtime_get_noresume(dev);
+	pm_runtime_enable(dev);
+
+	device_set_wakeup_capable(dev, true);
+
+	if (nhi_plat->wake_irq) {
+		ret = dev_pm_set_dedicated_wake_irq(dev, nhi_plat->wake_irq);
+		if (ret) {
+			dev_err_probe(dev, ret,
+				      "failed to set wake interrupt %d\n",
+				      nhi_plat->wake_irq);
+			goto wake_irq_err;
+		}
+	}
+
+	ret = tb_nhi_probe(nhi);
+	if (ret)
+		goto probe_err;
+
+	device_enable_async_suspend(dev);
+	return 0;
+
+probe_err:
+	if (nhi_plat->wake_irq)
+		dev_pm_clear_wake_irq(dev);
+
+wake_irq_err:
+	device_init_wakeup(dev, false);
+	pm_runtime_disable(dev);
+	pm_runtime_put_noidle(dev);
+	pm_runtime_set_suspended(dev);
+
+	return ret;
+}
+
+static void nhi_platform_do_remove(struct platform_device *pdev, bool reset)
+{
+	struct tb *tb = platform_get_drvdata(pdev);
+	struct device *dev = &pdev->dev;
+	struct tb_nhi *nhi = tb->nhi;
+	struct tb_nhi_platform *nhi_plat = nhi_to_platform(nhi);
+
+	pm_runtime_get_noresume(dev);
+	tb_nhi_remove(nhi, reset);
+
+	if (nhi_plat->wake_irq)
+		dev_pm_clear_wake_irq(dev);
+
+	device_init_wakeup(dev, false);
+	pm_runtime_disable(dev);
+	pm_runtime_put_noidle(dev);
+	pm_runtime_set_suspended(dev);
+}
+
+static void nhi_platform_remove(struct platform_device *pdev)
+{
+	nhi_platform_do_remove(pdev, false);
+}
+
+static void nhi_platform_shutdown(struct platform_device *pdev)
+{
+	nhi_platform_do_remove(pdev, true);
+}
+
+#ifdef CONFIG_ACPI
+static const struct acpi_device_id nhi_platform_acpi_match[] = {
+	{ "ACPI0015", 0 },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, nhi_platform_acpi_match);
+#endif
+
+static struct platform_driver nhi_platform_driver = {
+	.probe = nhi_platform_probe,
+	.remove = nhi_platform_remove,
+	.shutdown = nhi_platform_shutdown,
+	.driver = {
+		.name = "thunderbolt",
+		.acpi_match_table = ACPI_PTR(nhi_platform_acpi_match),
+		.pm = pm_ptr(&tb_nhi_pm_ops),
+	},
+};
+
+module_platform_driver(nhi_platform_driver);
+MODULE_ALIAS("platform:thunderbolt");
+MODULE_DESCRIPTION("Thunderbolt/USB4 platform host interface driver");
+MODULE_LICENSE("GPL");
-- 
2.45.2

