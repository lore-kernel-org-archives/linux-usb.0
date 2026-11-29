Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969869;
	b=XwjUeVLsSogV+j/VccGGzONqd2ONQlYJNNeye7bQ/4tk6coin2268mhC3BqzDqCXBS9t
	 qoflzwD7CItkCEW1Basz0l/Jm/0162t9rAf+cAvD1lcmrGIlhm/dWFR+1qNAFhh5RijEy
	 WOLyFSlTXqqWRetoG1m3YgRCp6TekbQ8pMX5hPbTC3LWfrart6de1LClujYxWaNysleA8
	 iy6aPnDP+dQH24pIgCINqt26zBuFnHcktZWDqDcobwzE0S76k4ECJ5RlF2iMG9p+0L7dH
	 eeLs5IHQSW7RS5pF6kCSevA2+RyVYNjJpONM0IEKBC35UX5kmvs5usUsYpO+CtCRrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969869;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=WkUX/91g46sv4KH2+x4+aE5awRem+PZiivgs01WRkOw=;
	b=kgwyVDvfaJQ43vkkXnE/7CbtVl3rS34IxWIDhAYwe0jRt0PBoFXPpxB7jwPrnlU6NUMA
	 kux8Cc1PIsTtxwwuKbZW2mYHP7A3U5HPaqjt8DfIv5Bg6nJGnu33Si1gJ7egfaPWqI6RL
	 p5GaYVwYawJ4ChNT04X9BTKRExKNkYxgPuVnWEMAZB/VG2WHzdMPFmx7dwduhupSyUTys
	 DmgfBOvR4C/Ws2HbmKXiZyvVZ7fiF2vlPZu/djokwvtI58EQLtmmGfkGpLv5Hs581ZX60
	 JjsQ4k2nCz8Zvz7PyqXs2y3IBT4Gc5TO5htDSVE4w+Ix01m+rSoY70CSUEvX9Ikw6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BK6K2Eme;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B80E606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 16:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B80E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BK6K2Eme
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566456082;
	Mon, 30 Nov 2026 00:31:04 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: gregkh@linuxfoundation.org,
	kuninori.morimoto.gx@renesas.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: renesas_usbhs: Stop an active host on removal
Date: Mon, 30 Nov 2026 00:31:03 +0800
Message-ID: <20261130-7242f82796-u58-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22825523603a1kunmb26cf9f44a2da3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUlLVk1IQxpPH0oYGk8dQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BK6K2EmeYlsMf2NOtZATDN72jJfRZa7SSRYZTlMupMbUBuR8lnE51MEKbXNrqi7Gl2+Kxamr1AtcfZm2LSjVD/XCeXXigCV4uVMnq39D0p5uYJ8jqaEjccpbKlSnNP6VdWeL59pqU9RxysQXMiKr+qoFO/eKFnBibNvz1f5Qa6w=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=WkUX/91g46sv4KH2+x4+aE5awRem+PZiivgs01WRkOw=;
	h=date:mime-version:subject:message-id:from;

The platform remove path drops the host controller reference without
deregistering an active root hub. Disable hotplug work before teardown
and stop the current host while its registers and power are still
available.

A failed usb_add_hcd() leaves no root hub. Skip host teardown in that
case, as on a host that was never started.

This issue was found by our static analysis tool under development.

Fixes: 034d7c13a79c ("usb: gadget: renesas_usbhs: add mod_host support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/usb/renesas_usbhs/common.c   | 9 ++++++++-
 drivers/usb/renesas_usbhs/mod_host.c | 3 +++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/renesas_usbhs/common.c b/drivers/usb/renesas_usbhs/common.c
index 22a5175dcceb..6e3c6891b6b4 100644
--- a/drivers/usb/renesas_usbhs/common.c
+++ b/drivers/usb/renesas_usbhs/common.c
@@ -811,7 +811,7 @@ static void usbhs_remove(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "usb remove\n");
 
-	flush_delayed_work(&priv->notify_hotplug_work);
+	disable_delayed_work_sync(&priv->notify_hotplug_work);
 
 	/*
 	 * Explicitly free the IRQ to ensure the interrupt handler is
@@ -821,6 +821,13 @@ static void usbhs_remove(struct platform_device *pdev)
 	 */
 	devm_free_irq(&pdev->dev, priv->irq, priv);
 
+	if (usbhs_mod_is_host(priv) > 0) {
+		usbhs_mod_call(priv, stop, priv);
+		usbhs_mod_change(priv, -1);
+		if (usbhs_get_dparam(priv, runtime_pwctrl))
+			usbhsc_power_ctrl(priv, 0);
+	}
+
 	usbhs_mod_remove(priv);
 	usbhs_fifo_remove(priv);
 	usbhs_pipe_remove(priv);
diff --git a/drivers/usb/renesas_usbhs/mod_host.c b/drivers/usb/renesas_usbhs/mod_host.c
index f7ef3a9f82a4..8caa17282061 100644
--- a/drivers/usb/renesas_usbhs/mod_host.c
+++ b/drivers/usb/renesas_usbhs/mod_host.c
@@ -1496,6 +1496,9 @@ static int usbhsh_stop(struct usbhs_priv *priv)
 	struct usbhs_mod *mod = usbhs_mod_get_current(priv);
 	struct device *dev = usbhs_priv_to_dev(priv);
 
+	if (!hcd->self.root_hub)
+		return 0;
+
 	/*
 	 * disable irq callback
 	 */

base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
-- 
2.43.0

