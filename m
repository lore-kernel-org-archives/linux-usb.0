Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795245;
	b=ADAr8Poj6p4tLyPYUhuqxz0Fy3+0HdueK+HnKxSRSi49/i+tDYQLQ5521AQwVEgdu7wB
	 8S0NYVWaFPYs5ZYlsjH81ckmeK18mPjL0kWr+LNTOzjfkkH/BUhXOPAUprRBTtQ/M+d45
	 v4FyDQRssuKbstPQ5F3yCnuLwdK1DF0siIe655vn7eekBTJZbQs37t3HyvfvFbelMH3cc
	 IsgLbXQxADhgoizg38hi1Ut+VhHvut2h9MNtLgBEAAUF0lKCEN0Br2kGl3GQo+hK4YVsv
	 9hZBtM//Farg/5ESZ0aydO1Nf90K3ya2TEqrq59iFyCPkR/8Q5X0aZX32yqkggRqD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795245;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=FGbkRXB/uqFxctEX3F1VRV8AKNd/+7xS6EmtA+ifvxY=;
	b=1/c7uoWz4uuon8DHlmSuZ/t6cMjd7Zzr3qeOVvKVGHkg/8dr4Py4jXmJguM3eyFN0eXY
	 21SDeCt2Fwl4DWCw8FjSRn7TTWG4OJ+7/RVwOepj4ED/BnG1H1PG4ElR0fOKF5BajYfbR
	 uwY66UTWwYGXs464NyKmqth9qN7sjCfeavEBcAB/0DRnZfRXopC5hfEcnSNemXv91/ks+
	 9epq2NYjfkZg9r127I3v6SciLkqtjyx+nm5/lVGyKQelMNLr+e+tWIu8vkXGgFc4CE8+T
	 ttUu+eFehoZKgOU/XtulE8/pcMTsb3H6WybjqZayktvgWclzy99RCtVOj0GGdkrYOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=103.209.128.146
Received: from mail-m128146.netease.com (mail-m128146.netease.com [103.209.128.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B696C606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 05:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B696C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from H20F120008.autochips.inc (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 704170f44;
	Wed, 9 Dec 2026 13:47:13 +0800 (GMT+08:00)
From: Yongchao Wu <yongchao.wu@autochips.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	Frank Li <frank.li@nxp.com>,
	linux-usb@vger.kernel.org,
	Yongchao Wu <yongchao.wu@autochips.com>
Subject: [PATCH v2] usb: cdns3: restore fast OTG timings on power-lost resume
Date: Wed,  9 Dec 2026 13:47:07 +0800
Message-ID: <20261209054708.1878244-1-yongchao.wu@autochips.com>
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
X-HM-Tid: 0aa25957730003a8kunm04366c2f6fa54
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQx5OVhlJTB4aSxkYGhkeGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tJQkNDTFVKS0tVS1kG

cdns_drd_init() sets OTG_CFG_FAST_SIMS (OTG simulate bit 0) on CDNS3
v0/v1, which reduces OTG timings, and cdns_power_is_lost() uses the same
bit as a power-loss marker. After power loss the bit is never set again,
so role switching becomes slow and every later resume is treated as
power-lost.

Set the bit again in cdns_resume() when power loss is detected, to keep
the controller in the same state as after cdns_drd_init(). Clear it if
recovery fails, so the next resume still detects the power loss.

Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
---
Changes in v2:
- Clear OTG_CFG_FAST_SIMS again if power-loss recovery fails, so the
  next resume still detects power loss (Sashiko AI review)
- Move the simulate register access into drd.c helpers

 drivers/usb/cdns3/core.c | 11 +++++++++--
 drivers/usb/cdns3/drd.c  | 17 +++++++++++++++++
 drivers/usb/cdns3/drd.h  |  2 ++
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
index 0c455a46a8..88b509d23a 100644
--- a/drivers/usb/cdns3/core.c
+++ b/drivers/usb/cdns3/core.c
@@ -512,12 +512,14 @@ int cdns_resume(struct cdns *cdns)
 	int ret = 0;
 
 	if (power_lost) {
+		cdns_set_fast_sims(cdns);
+
 		if (!cdns->role_sw) {
 			real_role = cdns_hw_role_state_machine(cdns);
 			if (real_role != cdns->role) {
 				ret = cdns_hw_role_switch(cdns);
 				if (ret)
-					return ret;
+					goto err_power_lost;
 				role_changed = true;
 			}
 		}
@@ -529,7 +531,7 @@ int cdns_resume(struct cdns *cdns)
 				ret = cdns_drd_gadget_on(cdns);
 
 			if (ret)
-				return ret;
+				goto err_power_lost;
 		}
 	}
 
@@ -537,6 +539,11 @@ int cdns_resume(struct cdns *cdns)
 		cdns->roles[cdns->role]->resume(cdns, power_lost);
 
 	return 0;
+
+err_power_lost:
+	/* Keep power loss detectable so the next resume retries recovery */
+	cdns_clear_fast_sims(cdns);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(cdns_resume);
 
diff --git a/drivers/usb/cdns3/drd.c b/drivers/usb/cdns3/drd.c
index 42f13757d9..a829b90238 100644
--- a/drivers/usb/cdns3/drd.c
+++ b/drivers/usb/cdns3/drd.c
@@ -547,3 +547,20 @@ bool cdns_power_is_lost(struct cdns *cdns)
 	return false;
 }
 EXPORT_SYMBOL_GPL(cdns_power_is_lost);
+
+/* OTG_CFG_FAST_SIMS, also used as power-loss marker by cdns_power_is_lost() */
+void cdns_set_fast_sims(struct cdns *cdns)
+{
+	if (cdns->version == CDNS3_CONTROLLER_V0)
+		writel(1, &cdns->otg_v0_regs->simulate);
+	else if (cdns->version == CDNS3_CONTROLLER_V1)
+		writel(1, &cdns->otg_v1_regs->simulate);
+}
+
+void cdns_clear_fast_sims(struct cdns *cdns)
+{
+	if (cdns->version == CDNS3_CONTROLLER_V0)
+		writel(0, &cdns->otg_v0_regs->simulate);
+	else if (cdns->version == CDNS3_CONTROLLER_V1)
+		writel(0, &cdns->otg_v1_regs->simulate);
+}
diff --git a/drivers/usb/cdns3/drd.h b/drivers/usb/cdns3/drd.h
index 1e2aee14d6..4a8ef3ef03 100644
--- a/drivers/usb/cdns3/drd.h
+++ b/drivers/usb/cdns3/drd.h
@@ -223,4 +223,6 @@ void cdns_drd_gadget_off(struct cdns *cdns);
 int cdns_drd_host_on(struct cdns *cdns);
 void cdns_drd_host_off(struct cdns *cdns);
 bool cdns_power_is_lost(struct cdns *cdns);
+void cdns_set_fast_sims(struct cdns *cdns);
+void cdns_clear_fast_sims(struct cdns *cdns);
 #endif /* __LINUX_CDNS3_DRD */
-- 
2.43.0

