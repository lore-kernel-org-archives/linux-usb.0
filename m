Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574468;
	b=RsLULe997VhvIGxw3nqsEtI1cyBNNZRNCtzF1nKztfKb3D/hQLuJwyxDNG7+telXYQFL
	 cODsEXmioMcHbgLZWojSA9+mDhsx+vl3Hr+gRlQk0xQnpQmA7+tRbzc8fASPyz/iexX3c
	 gG7wm/HJf0qu6v//85hW0mNWb4uTGbl5U3jAbezGEUewCNa86bVH2nqTePV4BfZecKHvu
	 jp9BoBK5vk3WBrqvy31yQ1M10pITxCXkGFNskjwDWE83ydUUF9z7ijeP1MRYGkGf+wr4k
	 oBcz81RXHrx2AKCEUu6wuTe9KL2teE9qsqr784vsi9H6K+OiIB0RllgfCoFdhWTG0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574468;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=ykE8mv4JBI3+BXGu57YDD71vTRsYGLxV+Pu0KJTXwnI=;
	b=KqRJ1qjl8f/+VYqP1Uq3vKmt9x+oGBCQTCNA4VI8bkFMazvDJdwfJAdPitL9fIYFlFjD
	 WqgJkLuDnuGq6HhRbFT1LKtvL7o24jb5pUFOmwblwB+V/fA0fcHt/GWQTDO7bidUjlD5x
	 FzSnfWTX8ITxsDRj5LxyJB2y0TekKBPezF2WjzUGvQOzoEzEjL8Q/RqHS8Us6+evUtple
	 3v8kmstCoa5n1jRQt7PWpj5IeNivpNMFWTvEFdM7kF68pFuDEM5+KNe6sACD7kN75kmEv
	 lG001PaR6yrUhKE6skUkn6rbqJcfEhT5PeKEZPNgo+swhz2Avv8DFTzaQquox88kiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=nR+xXet9;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF23606A33B;
	Fri, 18 Dec 2026 06:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF23606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=nR+xXet9
X-UUID: 45248096faaa11f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=ykE8mv4JBI3+BXGu57YDD71vTRsYGLxV+Pu0KJTXwnI=;
	b=nR+xXet9ob1RtOYkX8PgBWUnCLTElDSEZaGaHBHHRp3G7pXxGO2JLJQ8XV1vptx9es9e9oE7KEzlnvt8fE7/YVI1jUlvaxIh8StI5rpWDZ3V9uNmCHSMC1n1Jq3zVlnpG+adhxv2knTvMiAP83kLc2FFbyrpRM8RmB6xbNA6BqA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:141dcf46-a288-4b92-9ead-d172116e909e,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:40407ad4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 45248096faaa11f1a7aecdb2598be72c-20261218
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1311966980; Fri, 18 Dec 2026 14:14:23 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:22 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:21 +0800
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
Subject: [PATCH v5 06/11] thunderbolt: Move ICM mailbox functions to icm.c
Date: Fri, 18 Dec 2026 14:13:42 +0800
Message-ID: <20261218061406.2269472-7-chunfeng.yun@mediatek.com>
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

In preparation for modularizing PCIe NHI and ICM support as a separate
driver, clean up internal helper functions so that they do not need to
be exported:

nhi_mailbox_cmd(), nhi_mailbox_mode(), and their associated command and
mode enums are only used by the Intel firmware Connection Manager (icm.c)
to exchange mailbox commands with firmware running on Intel PCIe NHIs.

Move both functions along with enum nhi_mailbox_cmd and enum nhi_fw_mode
into icm.c, make the functions static, and rename them to
icm_nhi_mailbox_cmd() and icm_nhi_mailbox_mode() to match the namespace
and keep them completely private to icm.c.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
v5:
  - move both enum nhi_mailbox_cmd and enum nhi_fw_mode into icm.c;
  - add prefix icm_ for nhi_mailbox_cmd and nhi_mailbox_mode;
  - update commit message;

v4: drop &nhi->interrupt_work init which moved into the patch 03/14 in this series
v3: fix a indent
v2: new patch
---
 drivers/thunderbolt/icm.c | 93 +++++++++++++++++++++++++++++++++++----
 drivers/thunderbolt/nhi.c | 60 -------------------------
 drivers/thunderbolt/nhi.h | 18 --------
 3 files changed, 84 insertions(+), 87 deletions(-)

diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
index d6801d8b669b..0f7a7fb86c53 100644
--- a/drivers/thunderbolt/icm.c
+++ b/drivers/thunderbolt/icm.c
@@ -45,6 +45,23 @@
 #define ICM_RETRIES			3
 #define ICM_APPROVE_TIMEOUT		10000	/* ms */
 #define ICM_MAX_LINK			4
+#define ICM_MAILBOX_TIMEOUT		500 /* ms */
+
+enum nhi_fw_mode {
+	NHI_FW_SAFE_MODE,
+	NHI_FW_AUTH_MODE,
+	NHI_FW_EP_MODE,
+	NHI_FW_CM_MODE,
+};
+
+enum nhi_mailbox_cmd {
+	NHI_MAILBOX_SAVE_DEVS = 0x05,
+	NHI_MAILBOX_DISCONNECT_PCIE_PATHS = 0x06,
+	NHI_MAILBOX_DRV_UNLOADS = 0x07,
+	NHI_MAILBOX_DISCONNECT_PA = 0x10,
+	NHI_MAILBOX_DISCONNECT_PB = 0x11,
+	NHI_MAILBOX_ALLOW_ALL_DEVS = 0x23,
+};
 
 static bool start_icm;
 module_param(start_icm, bool, 0444);
@@ -269,6 +286,64 @@ static int pcie2cio_write(struct icm *icm, enum tb_cfg_space cs,
 	return pci2cio_wait_completion(icm, 5000);
 }
 
+/**
+ * icm_nhi_mailbox_cmd() - Send a command through NHI mailbox
+ * @nhi: Pointer to the NHI structure
+ * @cmd: Command to send
+ * @data: Data to be sent with the command
+ *
+ * Sends mailbox command to the firmware running on NHI.
+ *
+ * Return: %0 on success, negative errno otherwise.
+ */
+static int icm_nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)
+{
+	ktime_t timeout;
+	u32 val;
+
+	iowrite32(data, nhi->iobase + REG_INMAIL_DATA);
+
+	val = ioread32(nhi->iobase + REG_INMAIL_CMD);
+	val &= ~(REG_INMAIL_CMD_MASK | REG_INMAIL_ERROR);
+	val |= REG_INMAIL_OP_REQUEST | cmd;
+	iowrite32(val, nhi->iobase + REG_INMAIL_CMD);
+
+	timeout = ktime_add_ms(ktime_get(), ICM_MAILBOX_TIMEOUT);
+	do {
+		val = ioread32(nhi->iobase + REG_INMAIL_CMD);
+		if (!(val & REG_INMAIL_OP_REQUEST))
+			break;
+		usleep_range(10, 20);
+	} while (ktime_before(ktime_get(), timeout));
+
+	if (val & REG_INMAIL_OP_REQUEST)
+		return -ETIMEDOUT;
+	if (val & REG_INMAIL_ERROR)
+		return -EIO;
+
+	return 0;
+}
+
+/**
+ * icm_nhi_mailbox_mode() - Return current firmware operation mode
+ * @nhi: Pointer to the NHI structure
+ *
+ * The function reads current firmware operation mode using NHI mailbox
+ * registers and returns it to the caller.
+ *
+ * Return: &enum nhi_fw_mode.
+ */
+static enum nhi_fw_mode icm_nhi_mailbox_mode(struct tb_nhi *nhi)
+{
+	u32 val;
+
+	val = ioread32(nhi->iobase + REG_OUTMAIL_CMD);
+	val &= REG_OUTMAIL_CMD_OPMODE_MASK;
+	val >>= REG_OUTMAIL_CMD_OPMODE_SHIFT;
+
+	return (enum nhi_fw_mode)val;
+}
+
 static bool icm_match(const struct tb_cfg_request *req,
 		      const struct ctl_pkg *pkg)
 {
@@ -470,7 +545,7 @@ static int icm_fr_get_route(struct tb *tb, u8 link, u8 depth, u64 *route)
 
 static void icm_fr_save_devices(struct tb *tb)
 {
-	nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_SAVE_DEVS, 0);
+	icm_nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_SAVE_DEVS, 0);
 }
 
 static int
@@ -628,9 +703,9 @@ static int icm_fr_disconnect_xdomain_paths(struct tb *tb, struct tb_xdomain *xd,
 	else
 		cmd = NHI_MAILBOX_DISCONNECT_PB;
 
-	nhi_mailbox_cmd(tb->nhi, cmd, 1);
+	icm_nhi_mailbox_cmd(tb->nhi, cmd, 1);
 	usleep_range(10, 50);
-	nhi_mailbox_cmd(tb->nhi, cmd, 2);
+	icm_nhi_mailbox_cmd(tb->nhi, cmd, 2);
 
 	icm_xdomain_activated(xd, false);
 	return 0;
@@ -1524,7 +1599,7 @@ static int icm_ar_get_mode(struct tb *tb)
 		return -ENODEV;
 	}
 
-	return nhi_mailbox_mode(nhi);
+	return icm_nhi_mailbox_mode(nhi);
 }
 
 static int
@@ -1976,7 +2051,7 @@ static int icm_firmware_init(struct tb *tb)
 
 		case NHI_FW_CM_MODE:
 			/* Ask ICM to accept all Thunderbolt devices */
-			nhi_mailbox_cmd(nhi, NHI_MAILBOX_ALLOW_ALL_DEVS, 0);
+			icm_nhi_mailbox_cmd(nhi, NHI_MAILBOX_ALLOW_ALL_DEVS, 0);
 			break;
 
 		default:
@@ -2043,7 +2118,7 @@ static int icm_suspend(struct tb *tb)
 	if (icm->save_devices)
 		icm->save_devices(tb);
 
-	nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
+	icm_nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
 	return 0;
 }
 
@@ -2164,7 +2239,7 @@ static void icm_complete(struct tb *tb)
 
 static int icm_runtime_suspend(struct tb *tb)
 {
-	nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
+	icm_nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
 	return 0;
 }
 
@@ -2230,14 +2305,14 @@ static void icm_stop(struct tb *tb)
 	cancel_delayed_work(&icm->rescan_work);
 	tb_switch_remove(tb->root_switch);
 	tb->root_switch = NULL;
-	nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
+	icm_nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DRV_UNLOADS, 0);
 	kfree(icm->last_nvm_auth);
 	icm->last_nvm_auth = NULL;
 }
 
 static int icm_disconnect_pcie_paths(struct tb *tb)
 {
-	return nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DISCONNECT_PCIE_PATHS, 0);
+	return icm_nhi_mailbox_cmd(tb->nhi, NHI_MAILBOX_DISCONNECT_PCIE_PATHS, 0);
 }
 
 static void icm_usb4_switch_nvm_auth_complete(void *data)
diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index 8e6f75eb1b5e..8db1b6511532 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -35,8 +35,6 @@
  */
 #define RING_E2E_RESERVED_HOPID	RING_FIRST_USABLE_HOPID
 
-#define NHI_MAILBOX_TIMEOUT	500 /* ms */
-
 static bool host_reset = true;
 module_param(host_reset, bool, 0444);
 MODULE_PARM_DESC(host_reset, "reset USB4 host router (default: true)");
@@ -964,64 +962,6 @@ int tb_ring_throttling(struct tb_ring *ring, unsigned int interval_nsec)
 }
 EXPORT_SYMBOL_GPL(tb_ring_throttling);
 
-/**
- * nhi_mailbox_cmd() - Send a command through NHI mailbox
- * @nhi: Pointer to the NHI structure
- * @cmd: Command to send
- * @data: Data to be send with the command
- *
- * Sends mailbox command to the firmware running on NHI.
- *
- * Return: %0 on success, negative errno otherwise.
- */
-int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)
-{
-	ktime_t timeout;
-	u32 val;
-
-	iowrite32(data, nhi->iobase + REG_INMAIL_DATA);
-
-	val = ioread32(nhi->iobase + REG_INMAIL_CMD);
-	val &= ~(REG_INMAIL_CMD_MASK | REG_INMAIL_ERROR);
-	val |= REG_INMAIL_OP_REQUEST | cmd;
-	iowrite32(val, nhi->iobase + REG_INMAIL_CMD);
-
-	timeout = ktime_add_ms(ktime_get(), NHI_MAILBOX_TIMEOUT);
-	do {
-		val = ioread32(nhi->iobase + REG_INMAIL_CMD);
-		if (!(val & REG_INMAIL_OP_REQUEST))
-			break;
-		usleep_range(10, 20);
-	} while (ktime_before(ktime_get(), timeout));
-
-	if (val & REG_INMAIL_OP_REQUEST)
-		return -ETIMEDOUT;
-	if (val & REG_INMAIL_ERROR)
-		return -EIO;
-
-	return 0;
-}
-
-/**
- * nhi_mailbox_mode() - Return current firmware operation mode
- * @nhi: Pointer to the NHI structure
- *
- * The function reads current firmware operation mode using NHI mailbox
- * registers and returns it to the caller.
- *
- * Return: &enum nhi_fw_mode.
- */
-enum nhi_fw_mode nhi_mailbox_mode(struct tb_nhi *nhi)
-{
-	u32 val;
-
-	val = ioread32(nhi->iobase + REG_OUTMAIL_CMD);
-	val &= REG_OUTMAIL_CMD_OPMODE_MASK;
-	val >>= REG_OUTMAIL_CMD_OPMODE_SHIFT;
-
-	return (enum nhi_fw_mode)val;
-}
-
 static void nhi_interrupt_work(struct work_struct *work)
 {
 	struct tb_nhi *nhi = container_of(work, typeof(*nhi), interrupt_work);
diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 9aa167321cfe..1d5fa0922d98 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -11,24 +11,6 @@
 
 #include <linux/thunderbolt.h>
 
-enum nhi_fw_mode {
-	NHI_FW_SAFE_MODE,
-	NHI_FW_AUTH_MODE,
-	NHI_FW_EP_MODE,
-	NHI_FW_CM_MODE,
-};
-
-enum nhi_mailbox_cmd {
-	NHI_MAILBOX_SAVE_DEVS = 0x05,
-	NHI_MAILBOX_DISCONNECT_PCIE_PATHS = 0x06,
-	NHI_MAILBOX_DRV_UNLOADS = 0x07,
-	NHI_MAILBOX_DISCONNECT_PA = 0x10,
-	NHI_MAILBOX_DISCONNECT_PB = 0x11,
-	NHI_MAILBOX_ALLOW_ALL_DEVS = 0x23,
-};
-
-int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data);
-enum nhi_fw_mode nhi_mailbox_mode(struct tb_nhi *nhi);
 irqreturn_t tb_ring_msix(int irq, void *data);
 int tb_nhi_probe(struct tb_nhi *nhi);
 void tb_nhi_remove(struct tb_nhi *nhi, bool reset);
-- 
2.45.2

