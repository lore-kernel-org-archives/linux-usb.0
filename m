Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574467;
	b=QN7BskAlQ8kSDVLgN+Zxw1hl0PaMp+CnWqUhCM0fBbtwwyb5sAMReYCj7blYYbhJxGRe
	 jZtGE/YL620rqkVoxYLZSrxS/HERrp4DsqDJkYwM2WWaOdBbDwfKy186ZgVKb9QkpKPmj
	 hTfGOLNCJ5uIojA/KzISs9sC+//Kr9ADl0lCOalroTwyLdeJ8XANjQOwNbJC2gi6DcAEu
	 bRKVpdzVwOjbMlrRzOybyXEXUKqV9nF6pPqW/OJ+wcbeJrZ0qwclFDlS5kg2xbDMQvbgN
	 tI6VLpofipmpYKlLKhLg3+AYgfU9+thUB7LUG9YaMGofGLJ+WzyEKhCxOCX0/NR0+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574467;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=pPggBw2xkDZBYowbMDGVB4P9jDn4zp2XBh5Y1RvxnLI=;
	b=CVd1LJuZzQzgGzt8OTVWP96kxzwqLyCv9fT6ZPPZo9KlsKLojVXFlXPn6mO1B6ByZb4m
	 TkTqUOHsz1Z/DKiCufjFc7LU0uNgFmYROP5dV0NxLrAQgS3o4O8crj0R3b3UIuwUSE4J6
	 D8g+G6Rur9eDRReplbSbvmg/R2CrTKYAkWpbIpemD8mhed8oFzSyRwtBHPwMGnMpt77gH
	 HiSAPIqHA7P2tVYRk2MATNsMYTel4SU69FwdCLtbGqOqFbIOP5LzPWV22Q5m9cYktU8YR
	 SrRYRUzOQqUoRv33iRIChLnqftOgA3HQwSl/skB9md2DSczNxWdZNImolcpWr1jgjvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=cLVSZFjw;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E4B606A33C;
	Fri, 18 Dec 2026 06:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E4B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=cLVSZFjw
X-UUID: 440ee8b8faaa11f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=pPggBw2xkDZBYowbMDGVB4P9jDn4zp2XBh5Y1RvxnLI=;
	b=cLVSZFjwKt1HEL1MO7GcIN3Jkl0ZCGIc4RnGOoM+oiEy83ybmg8X/NNANT5ln9HnRXIpE/zMThzEjQmS0wDHL6jEg5x7MVRuGdN6pDnBEviJ2HaFMqequC5bTOtF/JI1N4ZIuRoqSlwvj/3X0zxUk07gSl84SYjoPj0owa+8Kt8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4763fabe-5733-44cc-9bb9-5d4889c41124,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:3f407ad4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 440ee8b8faaa11f1a7aecdb2598be72c-20261218
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1020769216; Fri, 18 Dec 2026 14:14:21 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:20 +0800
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
Subject: [PATCH v5 04/11] thunderbolt: Walk router subtree for rpm_complete
Date: Fri, 18 Dec 2026 14:13:40 +0800
Message-ID: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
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

Currently, remove_unplugged_switch() in icm.c traverses all devices on
the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
before calling tb_switch_remove().

This global bus walk has two drawbacks:
1. It traverses all devices registered after the switch on the bus rather
   than specifically targeting the child routers in the subtree being
   removed.
2. It creates a direct dependency on struct bus_type tb_bus_type in
   icm.c, which would require exporting tb_bus_type when icm.c is
   modularized into a separate driver.

Update complete_rpm() in icm.c to recursively traverse child routers
directly via tb_switch_for_each_port() and tb_port_has_remote(), matching
the pattern used by icm_unplug_children() and tb_switch_remove().

This eliminates the bus traversal and drops the tb_bus_type dependency
from icm.c. In addition, since tb_bus_type is now strictly private to
the driver, move its declaration from the public
include/linux/thunderbolt.h to the private tb.h header.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
v5: replaces the bus walk entirely with a clean, local subtree walk;
  - Only visits the exact child switches in the subtree being removed;
  - tb_bus_type Scoped to Private Header;
  - update commit message;

v4: new patch.
---
 drivers/thunderbolt/icm.c   | 16 +++++++++-------
 drivers/thunderbolt/tb.h    |  1 +
 include/linux/thunderbolt.h |  1 -
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
index a295a5e6cc9c..d6801d8b669b 100644
--- a/drivers/thunderbolt/icm.c
+++ b/drivers/thunderbolt/icm.c
@@ -2068,13 +2068,16 @@ static void icm_unplug_children(struct tb_switch *sw)
 	}
 }
 
-static int complete_rpm(struct device *dev, void *data)
+static void complete_rpm(struct tb_switch *sw)
 {
-	struct tb_switch *sw = tb_to_switch(dev);
+	struct tb_port *port;
 
-	if (sw && sw->tb == data)
-		complete(&sw->rpm_complete);
-	return 0;
+	complete(&sw->rpm_complete);
+
+	tb_switch_for_each_port(sw, port) {
+		if (tb_port_has_remote(port))
+			complete_rpm(port->remote->sw);
+	}
 }
 
 static void remove_unplugged_switch(struct tb_switch *sw)
@@ -2088,8 +2091,7 @@ static void remove_unplugged_switch(struct tb_switch *sw)
 	 * tb_switch_remove() calls pm_runtime_get_sync() that then waits
 	 * for it.
 	 */
-	complete_rpm(&sw->dev, sw->tb);
-	bus_for_each_dev(&tb_bus_type, &sw->dev, sw->tb, complete_rpm);
+	complete_rpm(sw);
 	tb_switch_remove(sw);
 
 	pm_runtime_mark_last_busy(parent);
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 4d006a6a961e..64f43d8e02d9 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -763,6 +763,7 @@ static inline int tb_port_write(struct tb_port *port, const void *buffer,
 struct tb *icm_probe(struct tb_nhi *nhi);
 struct tb *tb_probe(struct tb_nhi *nhi);
 
+extern const struct bus_type tb_bus_type;
 extern const struct device_type tb_domain_type;
 extern const struct device_type tb_retimer_type;
 extern const struct device_type usb4_port_device_type;
diff --git a/include/linux/thunderbolt.h b/include/linux/thunderbolt.h
index 412fcc6adcf7..d12f0b0dd146 100644
--- a/include/linux/thunderbolt.h
+++ b/include/linux/thunderbolt.h
@@ -94,7 +94,6 @@ struct tb {
 	unsigned long privdata[];
 };
 
-extern const struct bus_type tb_bus_type;
 extern const struct device_type tb_service_type;
 extern const struct device_type tb_xdomain_type;
 
-- 
2.45.2

