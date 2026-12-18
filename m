Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574465;
	b=x5BFig28kaL+9BdvXBoWD+t2MyDCdT4rzYLEzV194OgA1SFM5BJr/8SwFJ/2DDPWMIPi
	 O+rkWGPOBgN6S7O1JeMzkpGobWTlTTMH72AQvOvxq0i6EmiP1DKp2TvkfK9efIGE4gEJo
	 hx9W6rX6DumCeQK66EUeH5BUZlimmbzVDQG5Xj+3cXWkCiGGjBoZiqPMZ//nRe8YaqZP0
	 8ttEz5I/YAndsSSGeqo5i4Khm7mSeBIR54oLg+o4AaoAwEb0rvz3TzcHhioZ6l3vNhqFR
	 cENl+O97/c0auEV33UN2rkp+aqzJYo401Xwxdnqfn2RC7mKNaQMEJ3SfbHF2XXOlfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574465;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=1/yqemLtyeF87WPdrUThT37vStHs4GN7Ccl5mZI/2sk=;
	b=hllgPi7yUXjfKeRxv2t54uTP698A1zx2+n55FOz4Kx933IlwEJ3rIugUrt/QpMi9LX7H
	 weOjo1I8VeLMYwDBPkIBcPy0WlsxHiIKmr7PHMyCDsEK3nxVoYzax93lfu7qUkclpAflQ
	 VCxzY9AM9Ua1kGsMoLuDMzrk/bsskAtqLN5KTrz95UrsLhvfgVCyw+0eRCuo1+vvUF8MF
	 /YWgL1XFRyT9aH2bnWunQ1O0bDx1ZzzTN8gjNoDczmMAV34onWelUID5VwXArpyPpBtdh
	 8VeZW7s/err7UQ1ChojM7j55fvXbGPaniMH/7cqMYUtOPdmLausnxAMwV5OgLSVw04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tjbo9IMp;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3976606A32C;
	Fri, 18 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3976606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tjbo9IMp
X-UUID: 43961a8cfaaa11f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=1/yqemLtyeF87WPdrUThT37vStHs4GN7Ccl5mZI/2sk=;
	b=tjbo9IMpJhhm4cnptBYKJo0L9ZHmR/+mF7hvPaQ4njZ0NbY7CsgJO63YtHQG4K1CRl6x8OtiJyiLLmKhI3QZ8pjEc2MIUPsEClPKYVlgmalZXP1aY1z+YPUh/yaTqLcaT30PgP1gDQVsVxH0BWQL5E02NOqwr+z+BaAB89fyDjY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c0543e60-cd69-4e2b-89d1-af7ec28703b0,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:9ebbb74a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 43961a8cfaaa11f1a7aecdb2598be72c-20261218
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 349801626; Fri, 18 Dec 2026 14:14:21 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:19 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:19 +0800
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
Subject: [PATCH v5 03/11] thunderbolt: Encapsulate router device type checks in switch.c
Date: Fri, 18 Dec 2026 14:13:39 +0800
Message-ID: <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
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

Currently, tb_is_switch() and tb_to_switch() are inline functions in
tb.h that directly inspect dev->type == &tb_switch_type. In addition,
pci.c has an open-coded child router lookup in
icl_nhi_is_device_connected() that calls tb_is_switch().

This directly exposes the internal struct device_type tb_switch_type to
outside files. In preparation for modularizing PCIe NHI and ICM support
into a separate module, make tb_switch_type static, and remove it from
tb.h.

In addition, move the child device check from pci.c to switch.c as
tb_switch_has_children(), and also account for connected XDomains.
Without checking for XDomains, icl_nhi_suspend() would incorrectly assume
no device is connected and force-power down the controller during suspend,
breaking active peer-to-peer XDomain networking connections.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
v5:
  - tb_switch_type is now truly private & static;
  - Accounts for XDomains in tb_switch_has_children();
  - use container_of_const() in tb_switch_uevent();
  - drop const in tb_to_switch()
  - remove variable ret in tb_switch_has_children();
  - update commit message;

v4: new patch
---
 drivers/thunderbolt/pci.c    | 17 +---------------
 drivers/thunderbolt/switch.c | 38 ++++++++++++++++++++++++++++++++++--
 drivers/thunderbolt/tb.h     | 16 +++------------
 3 files changed, 40 insertions(+), 31 deletions(-)

diff --git a/drivers/thunderbolt/pci.c b/drivers/thunderbolt/pci.c
index 11543bcb5634..c1f9ed93c364 100644
--- a/drivers/thunderbolt/pci.c
+++ b/drivers/thunderbolt/pci.c
@@ -324,21 +324,6 @@ static const struct tb_nhi_ops pci_nhi_default_ops = {
 
 #define ICL_LC_MAILBOX_TIMEOUT	500 /* ms */
 
-static int check_for_device(struct device *dev, void *data)
-{
-	return tb_is_switch(dev);
-}
-
-static bool icl_nhi_is_device_connected(struct tb_nhi *nhi)
-{
-	struct tb *tb = dev_get_drvdata(nhi->dev);
-	int ret;
-
-	ret = device_for_each_child(&tb->root_switch->dev, NULL,
-				    check_for_device);
-	return ret > 0;
-}
-
 static int icl_nhi_force_power(struct tb_nhi *nhi, bool power)
 {
 	struct pci_dev *pdev = to_pci_dev(nhi->dev);
@@ -435,7 +420,7 @@ static int icl_nhi_suspend(struct tb_nhi *nhi)
 	struct tb *tb = dev_get_drvdata(nhi->dev);
 	int ret;
 
-	if (icl_nhi_is_device_connected(nhi))
+	if (tb_switch_has_children(tb->root_switch))
 		return 0;
 
 	if (tb_switch_is_icm(tb->root_switch)) {
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index 13a19145c848..99097ce771cf 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -2330,7 +2330,7 @@ static void tb_switch_release(struct device *dev)
 
 static int tb_switch_uevent(const struct device *dev, struct kobj_uevent_env *env)
 {
-	const struct tb_switch *sw = tb_to_switch(dev);
+	const struct tb_switch *sw = container_of_const(dev, struct tb_switch, dev);
 	const char *type;
 
 	if (tb_switch_is_usb4(sw)) {
@@ -2392,13 +2392,31 @@ static const struct dev_pm_ops tb_switch_pm_ops = {
 			   NULL)
 };
 
-const struct device_type tb_switch_type = {
+static const struct device_type tb_switch_type = {
 	.name = "thunderbolt_device",
 	.release = tb_switch_release,
 	.uevent = tb_switch_uevent,
 	.pm = &tb_switch_pm_ops,
 };
 
+bool tb_is_switch(const struct device *dev)
+{
+	return dev->type == &tb_switch_type;
+}
+
+/**
+ * tb_to_switch() - Return a router pointer from a device
+ * @dev: Device to check
+ *
+ * Return: Pointer to &struct tb_switch if @dev is a router, %NULL otherwise.
+ */
+struct tb_switch *tb_to_switch(struct device *dev)
+{
+	if (tb_is_switch(dev))
+		return container_of(dev, struct tb_switch, dev);
+	return NULL;
+}
+
 static int tb_switch_get_generation(struct tb_switch *sw)
 {
 	if (tb_switch_is_usb4(sw))
@@ -3906,6 +3924,22 @@ struct tb_port *tb_switch_find_port(struct tb_switch *sw,
 	return NULL;
 }
 
+static int check_for_device(struct device *dev, void *data)
+{
+	return tb_is_switch(dev) || tb_is_xdomain(dev);
+}
+
+/**
+ * tb_switch_has_children() - Check if router has any child routers or XDomains
+ * @sw: Router to check
+ *
+ * Return: %true if there is at least one child router or XDomain connected to @sw.
+ */
+bool tb_switch_has_children(struct tb_switch *sw)
+{
+	return device_for_each_child(&sw->dev, NULL, check_for_device) > 0;
+}
+
 /*
  * Can be used for read/write a specified PCIe bridge for any Thunderbolt 3
  * device. For now used only for Titan Ridge.
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index e86845762e22..4d006a6a961e 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -765,7 +765,6 @@ struct tb *tb_probe(struct tb_nhi *nhi);
 
 extern const struct device_type tb_domain_type;
 extern const struct device_type tb_retimer_type;
-extern const struct device_type tb_switch_type;
 extern const struct device_type usb4_port_device_type;
 
 int tb_domain_init(void);
@@ -862,10 +861,13 @@ int tb_switch_wait_for_bit(struct tb_switch *sw, u32 offset, u32 bit,
 void tb_sw_set_unplugged(struct tb_switch *sw);
 struct tb_port *tb_switch_find_port(struct tb_switch *sw,
 				    enum tb_port_type type);
+bool tb_switch_has_children(struct tb_switch *sw);
 struct tb_switch *tb_switch_find_by_link_depth(struct tb *tb, u8 link,
 					       u8 depth);
 struct tb_switch *tb_switch_find_by_uuid(struct tb *tb, const uuid_t *uuid);
 struct tb_switch *tb_switch_find_by_route(struct tb *tb, u64 route);
+struct tb_switch *tb_to_switch(struct device *dev);
+bool tb_is_switch(const struct device *dev);
 
 /**
  * tb_switch_for_each_port() - Iterate over each switch port
@@ -890,18 +892,6 @@ static inline void tb_switch_put(struct tb_switch *sw)
 	put_device(&sw->dev);
 }
 
-static inline bool tb_is_switch(const struct device *dev)
-{
-	return dev->type == &tb_switch_type;
-}
-
-static inline struct tb_switch *tb_to_switch(const struct device *dev)
-{
-	if (tb_is_switch(dev))
-		return container_of(dev, struct tb_switch, dev);
-	return NULL;
-}
-
 static inline struct tb_switch *tb_switch_parent(struct tb_switch *sw)
 {
 	return tb_to_switch(sw->dev.parent);
-- 
2.45.2

