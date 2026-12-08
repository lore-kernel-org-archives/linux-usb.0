Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774036;
	b=t420iliANkIh13E3R13FHSSvKCGqZHDvEpiv7Wdg5M1VZYryiVX8BDFUddN4FZEXgxZ1
	 Oz/EnWP9ApHjKXV1nEL+lVo+rxRHNZeJHyjHJsVnEcdyVIoo7y0g5SXRVD+2wRei9/1I0
	 lDhSbYjONhOGlwMvkhvKHoUfCFfztdMRV5tP4lXiXUYo+5y4nVJ/Vgr0vZx4rltqMXofO
	 PgZZcOI62sFXEzxZEsJoc6+yO9rzX7v3j6kM670ofU6vlgJeksh+Ri+otGapBEm8Dcoo1
	 UsiMqEtWq64bFbMaUV/CmQ7n9U39xKBLWhkciRQLfPx4qLw8oqwWbOi32mU1bZYVx/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774036;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=gSAMVe3DcW+kgcqZcrahlIZviKmjZwJ0Ia/B0n05gy4=;
	b=AFSmrH6yZgM894Sy0bWBEbe+tw1l9PilH3XalBGV96ow5UYxGYM6QJM35Xvm0/Pcv10Q
	 IM5nPW4/f390OK5gcWrdVebEKWnZ2J9+bu4OsJRmlU5DDrergatwRThUo8nQW3zJuEGIf
	 q2Ok0QZ1zceM0Hz8aN+7/z+Bi+fnGi5eCjlnMTkXtmhfWATdzapKeGH4mC7XFL9h4AANT
	 zHmq2sJXuAHigiIfQm3OanbuxeaLGDkJUcQOEAfqn6DxP/jjgxMPr9N1QZCDN6bHgzFXH
	 4RpOo55U/lxSUuFssD0HCw/xyA6OQP6oigBdmsx3601jtc0G6BvCbENNQ0alm6PA5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=160.236.52.78
Received: from mail-m1602365278.xmail.ntesmail.com (mail-m1602365278.xmail.ntesmail.com [160.236.52.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B5606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7034a849c;
	Wed, 9 Dec 2026 07:53:43 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	Frank Li <frank.li@nxp.com>,
	linux-usb@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH] usb: cdns3: restore fast OTG timings on power-lost resume
Date: Wed,  9 Dec 2026 07:53:34 +0800
Message-ID: <20261208235335.1563622-1-yongchao.wu@autochips.com>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25813d0fa03a8kunmc3de0b043e818
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB4dVkpCTB0YQ0MYGE0fT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tJT09PSFVKS0tVSkJLS1kG

cdns_drd_init() sets OTG_CFG_FAST_SIMS (OTG simulate bit 0) on CDNS3
v0/v1, which reduces OTG timings, and cdns_power_is_lost() uses the same
bit as a power-loss marker. After power loss the bit is never set again,
so role switching becomes slow and every later resume is treated as
power-lost.

Set the bit again in cdns_resume() when power loss is detected, to keep
the controller in the same state as after cdns_drd_init().

Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
---
 drivers/usb/cdns3/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
index 0c455a46a8..484b4a2b9c 100644
--- a/drivers/usb/cdns3/core.c
+++ b/drivers/usb/cdns3/core.c
@@ -512,6 +512,12 @@ int cdns_resume(struct cdns *cdns)
 	int ret = 0;
 
 	if (power_lost) {
+		/* Restore OTG_CFG_FAST_SIMS, cleared by power loss */
+		if (cdns->version == CDNS3_CONTROLLER_V0)
+			writel(1, &cdns->otg_v0_regs->simulate);
+		else if (cdns->version == CDNS3_CONTROLLER_V1)
+			writel(1, &cdns->otg_v1_regs->simulate);
+
 		if (!cdns->role_sw) {
 			real_role = cdns_hw_role_state_machine(cdns);
 			if (real_role != cdns->role) {
-- 
2.43.0

