Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687714;
	b=zogVKIl/VvrJOLVnA1NmYH6towaRhTXtNW5mOmGmvntj0NOrMnmL6807Le61lW3/+eX1
	 V/8ySvQHycZ12uIN8Ht1EOoB4GXHl7LQCqWNaTOkN7uk3mqy34lVx/p8gZY2fr89404fI
	 WVKN0FX15r7kox8NlLelfjY5ryNFfpY1BXnUSBKZ0AdYKUfAN5iDNbbaA0pG/of+ZB4U6
	 4QbrZJ0/aNiIbD9Vnnd1IiXc1It25dao/QogNtZkbOJLccN0aSLvXTJcZuZOlipMh7wuU
	 4w20oLlZO6IAHJnu4Yl+AY/9Hiw/wvYw4CfL7plecIlSxs1zOjUol9OAWyJb9zPQ9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Reply-To:Message-ID;
	bh=E7ebLlJo0Hnmb+u7NGjcvT27r2BoGhesP2d53zA5yJM=;
	b=zHPCCf+Qx4Ym1H2zBjZKg9eppxgLdNnRjlgcugcqu9AREq+W5xJ+2xLfPvDrZ2IDMAr1
	 3q3BmlKn0S5xRGPA18opWItpiokmAibK5jVWGasslP0oYMCej4MAuk78wQevHb2IY3Rb2
	 qIZeT1a8NLJPe9F0BtcumEQWS+1SD1zEF8+qQ+DczCh6nOAYvD4ELbPZykRPGQdg75Ftl
	 gRhOAPRtP2cERteZskrVWTr5fCuCMpDN+Sl8btxjpTtG0S2sMMWdaZr40aZPU4LxdTzqb
	 QH9QQ5JnaU+/B+uvh+6FBUKak8Prrg6EmrEERFsM/s14H+sGcle4se1Fnqj9j2J5REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLLOqSRe;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC68606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLLOqSRe
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso722682a12.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687713; x=1798292513; darn=vger.kernel.org;
        h=message-id:reply-to:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ebLlJo0Hnmb+u7NGjcvT27r2BoGhesP2d53zA5yJM=;
        b=zLLOqSReY5ZvnUV1ICXmUSF5Z6yO9p8XsBsJZtjnDRGVuRURfWDWD2DZGskYz1ewyh
         zrBGYeeFzAhs7BSuMPKNAYim9W+rAeU21NyNgo5gKEPUe1svpvIdop1E2mwYDoMQbFWw
         tKqeHjzORsIcq+O9vwVxIT8HN45mziqGiAgFKV2zbgA87Qdr0KL7gcT+U4sLXo7Kbfej
         pxiBkyR3vWIrqdiqw1wVljwLcG7VffnznD+GRO4J5+PhLj68Pga3wfSiF6e/KSipFUTp
         L0euluWael5tUXz+dxngpEcs9vd6fwVQkWxGKrWpKkoOChPSGjfqtr3onDBKZkrRV340
         bzew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687713; x=1798292513;
        h=message-id:reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ebLlJo0Hnmb+u7NGjcvT27r2BoGhesP2d53zA5yJM=;
        b=nGCsxm+fw6nLiH4Aqd0MnupfGX2FKPvQZTJPO0fcuzD59croq9WzIh/dUz/MbOzNfP
         Ym/p+XTB3m9hqE8f9c13tNwyFYQj/F44/rof7iun2fSEVB6sWyxriIQKcNdkDy9U4vOe
         zwHGzdAqtEB2L+pcnyW8N2/u2F62ASaR+9yeaiFtdaLL4VNT2Er90xNxddRptWp7Rtiw
         Pylhe6PnlBy2ZM3t0Vt4xwz/zWWDsW7ksZsuXiTSz4LmgBZddF04pQtoJgPGx3oFdgOe
         yVXO39A2wjCSfPtg8+ieWxyYtl0crfFrayuAfwcnvSZYj4yW03uSEEmTWMT+Ttj3f/dQ
         jlBw==
X-Gm-Message-State: AB4q+uHQXgKN73JOoTT5OC30CNn9oa7X67ubSdFcHjZer28ez9zyrsnW
	3SgRKPmGGKFwf6Klqpeqbxpc+MFDOiyBNknQL01iJ+k/C3CSnkcSXPRt1NgLQShuYx3dgQ==
X-Gm-Gg: AZFdTZfgUJU2Im6+wNEy8QPnWP4N0SSNtTqvnFJ1u/dYDGgnsLojM4MZ7WdfPsXWS17
	khelzpD+i0L/8ETpSeJADhNRh3TJnt7+YIW4cqLbFOp0YgeP4yM6D9NhoHpwKMZrfYACxrXXJNT
	lLoHVbVM9NaHaIZq43tvp6ZJD9Ds6+TtNseL9l+ceB80zOm7Wi8VDnZkHahBcK99CKRWOXIvnYc
	Mbp8nivPJR9dYZtjMbPCVImfNJ5uudJga6GQpltTpQuJMKvkaxK03WoM4HvyOfF3DVcTAs0J182
	Ah5O1g4qZZrke+kd6Ae8QhFeVJwXnwvQbBY50eYaqlGyG0slYY+7a0n3Pc34OH9IG4R29sNv0Q9
	yKd9V7ulrdWBNnzncEcbvvQO01sMCgODxP3yQ6bFgBwS60M8opIpJkYc97VcIe/rjDCqqYFvVA4
	05D4zm10E19OmrfAB4aFUcyxStswDu7zShLVkRzrAzwwx3G/tsBmfQtcM8tu5FQiDwrmLQasv8S
	sSYJQD7E89Ou7lg9L+svle64U+5fcpbOU+B2YbuQYwnRiund9kxOz5BIb5+stn75noDuJd28Ywf
	U1Q1aI2IzDsb2wQ2JK10FGia1er1yLAq
X-Received: by 2002:a05:6a00:1254:b0:8e3:8263:7cd0 with SMTP id d2e1a72fcca58-8f2460ac6a8mr1578095b3a.14.1797687713102;
        Sat, 19 Dec 2026 05:41:53 -0800 (PST)
Received: from [10.31.1.2] ([2408:824e:4509:a8f0::34e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm1377700b3a.44.2026.12.19.05.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:41:52 -0800 (PST)
From: Alex Ray <rayalexs@gmail.com>
Date: Sat, 19 Dec 2026 21:39:28 +0800
Subject: [PATCH] usb: typec: ucsi: glink: stop device events from aborting
 system suspend
To: gregkh@linuxfoundation.org, heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org
Reply-To: Alex Ray <knightac@live.com>
Message-ID: <8d0905f1-da52-41af-9844-e7a704850819@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

The pmic_glink UCSI device keeps receiving notifications and PDR state
changes while the system is entering suspend. The notify and register
workers then issue GLINK traffic during suspend entry, which aborts
s2idle about a second after it starts, so the machine never stays
asleep.

Track suspend state in a flag guarded by the existing state_lock:
drop UCSI notifications and defer PDR-driven (un)registration while
suspended, cancel pending work and unregister UCSI in the suspend
callback, and re-register on resume if the PD daemon is running.

While here, propagate ucsi_register() failures instead of marking the
UCSI device as registered unconditionally.

Tested on a Lenovo TB710FU (SM8650): s2idle entry no longer aborts and
Type-C plug events are handled correctly after resume.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ray <rayalexs@gmail.com>
---

Note: this patch was developed with the assistance of an AI coding
agent (root-cause analysis and patch preparation) under my direction.
I reviewed the code, cross-built it and verified the fix on my own
Lenovo TB710FU (SM8650) hardware as described above.
 drivers/usb/typec/ucsi/ucsi_glink.c | 82 +++++++++++++++++++++++++++--
 1 file changed, 78 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 1c64b3a3c..700097d20 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -77,6 +78,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool suspended;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -295,12 +297,27 @@ static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *
 	complete(&ucsi->write_ack);
 }
 
+static bool pmic_glink_ucsi_is_suspended(struct pmic_glink_ucsi *ucsi)
+{
+	unsigned long flags;
+	bool suspended;
+
+	spin_lock_irqsave(&ucsi->state_lock, flags);
+	suspended = ucsi->suspended;
+	spin_unlock_irqrestore(&ucsi->state_lock, flags);
+
+	return suspended;
+}
+
 static void pmic_glink_ucsi_notify(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, notify_work);
 	u32 cci;
 	int ret;
 
+	if (pmic_glink_ucsi_is_suspended(ucsi))
+		return;
+
 	ret = pmic_glink_ucsi_read(ucsi->ucsi, UCSI_CCI, &cci, sizeof(cci));
 	if (ret) {
 		dev_err(ucsi->dev, "failed to read CCI on notification\n");
@@ -315,14 +332,21 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
 	unsigned long flags;
 	bool pd_running;
+	int ret;
+
+	if (pmic_glink_ucsi_is_suspended(ucsi))
+		return;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
 	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	} else if (ucsi->ucsi_registered && !pd_running) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
@@ -342,7 +366,8 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 		pmic_glink_ucsi_write_ack(ucsi, data, len);
 		break;
 	case UC_UCSI_USBC_NOTIFY_IND:
-		schedule_work(&ucsi->notify_work);
+		if (!pmic_glink_ucsi_is_suspended(ucsi))
+			schedule_work(&ucsi->notify_work);
 		break;
 	}
 }
@@ -351,11 +376,16 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
 	unsigned long flags;
+	bool pd_running, registered, schedule;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	pd_running = ucsi->pd_running;
+	registered = ucsi->ucsi_registered;
+	schedule = !ucsi->suspended && pd_running != registered;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
-	schedule_work(&ucsi->register_work);
+	if (schedule)
+		schedule_work(&ucsi->register_work);
 }
 
 static void pmic_glink_ucsi_destroy(void *data)
@@ -482,6 +512,47 @@ static void pmic_glink_ucsi_remove(struct auxiliary_device *adev)
 	}
 }
 
+static int pmic_glink_ucsi_suspend(struct device *dev)
+{
+	struct pmic_glink_ucsi *ucsi = dev_get_drvdata(dev);
+	unsigned long flags;
+
+	spin_lock_irqsave(&ucsi->state_lock, flags);
+	ucsi->suspended = true;
+	spin_unlock_irqrestore(&ucsi->state_lock, flags);
+
+	cancel_work_sync(&ucsi->notify_work);
+	cancel_work_sync(&ucsi->register_work);
+
+	if (ucsi->ucsi_registered) {
+		ucsi_unregister(ucsi->ucsi);
+		ucsi->ucsi_registered = false;
+	}
+
+	return 0;
+}
+
+static int pmic_glink_ucsi_resume(struct device *dev)
+{
+	struct pmic_glink_ucsi *ucsi = dev_get_drvdata(dev);
+	unsigned long flags;
+	bool schedule;
+
+	spin_lock_irqsave(&ucsi->state_lock, flags);
+	ucsi->suspended = false;
+	schedule = ucsi->pd_running && !ucsi->ucsi_registered;
+	spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	if (schedule)
+		schedule_work(&ucsi->register_work);
+
+	return 0;
+}
+
+static const struct dev_pm_ops pmic_glink_ucsi_pm_ops = {
+	.suspend = pmic_glink_ucsi_suspend,
+	.resume = pmic_glink_ucsi_resume,
+};
+
 static const struct auxiliary_device_id pmic_glink_ucsi_id_table[] = {
 	{ .name = "pmic_glink.ucsi", },
 	{},
@@ -492,6 +563,9 @@ static struct auxiliary_driver pmic_glink_ucsi_driver = {
 	.name = "pmic_glink_ucsi",
 	.probe = pmic_glink_ucsi_probe,
 	.remove = pmic_glink_ucsi_remove,
+	.driver = {
+		.pm = &pmic_glink_ucsi_pm_ops,
+	},
 	.id_table = pmic_glink_ucsi_id_table,
 };
 
-- 
2.56.1

