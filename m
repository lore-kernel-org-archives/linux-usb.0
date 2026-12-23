Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026325;
	b=Oo3qPnQfUEGNbFcUZCWLr5z9NpHtOMw8xJ/v8zDiGaRw7MFyN2Qs2xa1laCE2vs3v+DS
	 LOI7iQeoF2I7ZvRtfDOM26VGGs9MuGDRzfLJPlLrTmtUaFmg9SuoKm3J3H+0mrzKQHHQJ
	 PQXcuHy/imDbdE6eY77/zvzbO0ux3FR+rrlfSQxCXXDU5hwiVRn2ENeBAnd2Tm7YW7xBa
	 dqsiiMWfBaYDVsnS4EaRyBlyjH237jUC2ZlUhThoU5nCRVP+hl7mELAW68iEx/Zk3Mvru
	 zuebOM7T2ZOvBWFePavabN3gQFg/KvVkFJfPp8tm72Csef00HpNr3cQ/E67uGVlvjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7RiEXXUdmfuqDnpW5RCnbkwp3OaerYd3q20U2/KE0M=;
	b=GtTc0/tpveL2v/TNWx/4UD+JSFW7wuOzCMk6JIA/ntLjTm6yOcQc/y/lOquLg3bAEC4f
	 30mPSBnKDrKVImKDz/4NYstokeeG+V3H5JDtroEAV8V+IEgYUDTd6f1Vca7rDmeTL6xp6
	 LVWrQR4UQyHCmw0ZtwZXMhqhYQHWyOlNFK1tmb7UJvIgYUZiVSM4GSI8SWRGiZEgXr/rX
	 hkp9YiomRsyPsJahp5xgyYmY9K9rcCeb9tLMNmf72gpULQYo3hIRzNKQ3xlVHPoy2VHTl
	 FWgp3axpsa2Nktke1vEj15J46SI3tkQSUCwRqUDWIduQSAlBNHFhuk7jaeI7ktA0+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TU2n+VTT;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B57A606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B57A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TU2n+VTT
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso939070f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026323; x=1798631123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C7RiEXXUdmfuqDnpW5RCnbkwp3OaerYd3q20U2/KE0M=;
        b=TU2n+VTT+vJSDa7FfCjLvV76nEKUfnPFgUTbI5oVhMfMxV3gcWcHQBPui8nUARORa5
         S/cZBdzNjQeR6bdD25v01NzIdvDsfRDAvCZnBT3/qGceADw7038j9GnhemobCPv/N06b
         //cTukikcmHca2g0KXS4jA77E0ClSC14L/dXmbsgHzABZ96CX7jjjefcxvAfnvw1agFF
         PsF2imFX9ECK7zo3x1qwmH0XLmIfWK+ygYwAWTwjaRFkvhBA5Ch+cu7RGG+BXGYwZWym
         lXIdKL4m9PdzYdlSW1/wL2F3xJnHLh3Tea+/40E+WY5wSPgv7CsI+W35HH+R1rlXUBct
         0wIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026323; x=1798631123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7RiEXXUdmfuqDnpW5RCnbkwp3OaerYd3q20U2/KE0M=;
        b=ROnyRecBX8/Jt5gArxtzNddRjLDTxzrpgS5t0rpSvxcNMhiRu5MXJXXDA/3DDVnmNh
         NCluyOiFHc7Q2+XpeiGu08YuEr5jNyj2EXSsO7NqpU5q/g6hQYhLrcP9D53N9KIcT7rA
         kOXsZdLWiCV7qtmRv4yQEfWd7par4Qhr61l/dCAircOX5+QE/ODQBRqKrr+xfu5msMg1
         h9qqgNA9TlVQN1pLpN99j1cmTKskNei4oZ6TOE8G3PLuebK+J4wQnri79heBKO72iXca
         ZzVvWc47KXe19hdB2QAZ/2o6ViUt+4GocW97liaAlJIniY81L8Kfq/EeZtEklVSSVMWQ
         IC9g==
X-Forwarded-Encrypted: i=1; AL+hErHHPGiESZLndJRPyY3NBVlQehGNzYQ6QDQgL8phmWVjsN9TzUddRwXaGRVjLJedovSz9vT6yMWHjtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcxruDPD8iHrlYuwKEn3C/sXs2M1IQDmacoVN5lNMes5QT0k0G
	xS1LiC8fY1hhhqI9ziZzFqtDcxIl5vMpG2qGyq7jRg0uPburj+eBcmEw
X-Gm-Gg: AZFdTZeOyf0ZvX1ee53e8fKdwqXz8VZlq1tKzq4umx8jSPcoTi1s6AYm9GYvcJSr3RQ
	sv6SlBolXDfFCTRla/2lcWddsGC6B5BCXlrFU9XsMHxnnkjlHEbj4fYMggTlsq4bQLKtGMHym2q
	/40+dlklIeeJxCgPmZ0DBbep8si4U6rkj8o2/IJHImM+SthAN8xa2elT17u3u2A97MTd46HVkDQ
	Ol4JqXNTYFZ9KjVmkZ/TJBOCsZJ0FSESoBFhzzxttiFBxW9VQDc/K3+ctdlN+gs861YB5UB8Ktl
	qKycAX+1rpOoMNxr87jLjHX9806mx0BWZ86KC7Cp2QwGeTSlAhJ1fltcc2L3J5sr8T5GoMLnecI
	R0j4fWVUPBTq7ezVD7Ax5IkFVoUVjrS6jQzKwOGPI5OeYquCAwiaJTMOTG9sRnylankY61D6Ars
	mIs8yePob19/k9DZ45ecVCocOUnTrvUGILpQlHyia4gXrPLY0kuQG6YBvs5tOg6+vXaeH7TViCC
	WHjSuJCC+V47a2419MBBXJAri75N4R+sEzQnjju38915wttLrQ0vo4kgtlvA//AsWG1Ah6vcBsU
	UbVEgXNtO6Frc4Y2raJ0+8KDieiTUmFxDod1GmXiSIRGOTMNwN//JE2qi1VK95oVl7v7somiO+A
	JKLmgtT6OgRoJkS0H2tH7dtCGtwlfj5AmokWpbZBb
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr8207715f8f.23.1798026323293;
        Wed, 23 Dec 2026 03:45:23 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm3822648f8f.14.2026.12.23.03.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:45:23 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Wed, 23 Dec 2026 13:44:31 +0200
Message-ID: <a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
same UCSI instance again after unregistering it. ucsi_unregister() leaves
ucsi->connector pointing to freed memory, ucsi->ntfy set and
EVENT_PENDING possibly set, which leads to use-after-free, double-free
on a failed re-init, or dropped connector change events.

Clear all three on unregister, and protect all accesses to ucsi->ntfy
and ucsi->connector updates with a spinlock so a concurrent notification
cannot schedule work on freed connectors and recovery in ucsi_role_cmd()
does not race with unregister or stall with notifications cleared.

cros_ec_ucsi can also call ucsi_resume() while the instance is being
unregistered. Clear ucsi->ntfy before canceling resume_work and let
ucsi_resume() check it under the lock, so that resume_work cannot be
queued again and use the freed connectors. Do the same where ucsi_init()
clears ucsi->connector after an error, because an earlier ucsi_init() can
have set ucsi->ntfy. Connector work can be queued there for the same
reason, so cancel it and clear EVENT_PENDING as well.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 64 +++++++++++++++++++++++++++++------
 drivers/usb/typec/ucsi/ucsi.h |  3 ++
 2 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..0ef695cdecea 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -6,7 +6,9 @@
  * Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
+#include <linux/spinlock.h>
 #include <linux/property.h>
 #include <linux/device.h>
 #include <linux/module.h>
@@ -1583,7 +1585,10 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 {
 	struct ucsi_connector *con;
 
-	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
+	guard(spinlock_irqsave)(&ucsi->ntfy_lock);
+
+	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE) ||
+	    !ucsi->connector) {
 		dev_dbg(ucsi->dev, "Early connector change event\n");
 		return;
 	}
@@ -1708,12 +1713,17 @@ static int ucsi_role_cmd(struct ucsi_connector *con, u64 command)
 
 	ret = ucsi_send_command(con->ucsi, command, NULL, 0);
 	if (ret == -ETIMEDOUT) {
-		u64 c;
+		u64 c, ntfy;
 
 		/* PPM most likely stopped responding. Resetting everything. */
 		ucsi_reset_ppm(con->ucsi);
 
-		c = UCSI_SET_NOTIFICATION_ENABLE | con->ucsi->ntfy;
+		scoped_guard(spinlock_irqsave, &con->ucsi->ntfy_lock)
+			ntfy = con->ucsi->ntfy;
+		if (!ntfy)
+			return ret;
+
+		c = UCSI_SET_NOTIFICATION_ENABLE | ntfy;
 		ucsi_send_command(con->ucsi, c, NULL, 0);
 
 		ucsi_reset_connector(con, true);
@@ -2176,7 +2186,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	 * enabled below, and ucsi_connector_change() indexes into
 	 * ucsi->connector, so it must not be NULL at that point.
 	 */
-	ucsi->connector = connector;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = connector;
 
 	/* Enable all supported notifications */
 	ntfy = ucsi_get_supported_notifications(ucsi);
@@ -2185,7 +2196,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (ret < 0)
 		goto err_unregister;
 
-	ucsi->ntfy = ntfy;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = ntfy;
 
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
@@ -2198,13 +2210,25 @@ static int ucsi_init(struct ucsi *ucsi)
 	return 0;
 
 err_unregister:
-	ucsi->connector = NULL;
-	for (con = connector; con->port; con++)
+	/* An earlier ucsi_init() may have set it before it failed */
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = 0;
+
+	cancel_delayed_work_sync(&ucsi->resume_work);
+
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = NULL;
+	for (con = connector; con->port; con++) {
+		cancel_work_sync(&con->work);
 		ucsi_unregister_port(con);
+	}
 	for (i = 0; i < ucsi->cap.num_connectors; i++)
 		lockdep_unregister_key(&connector[i].lock_key);
 
 	kfree(connector);
+
+	/* The canceled work can no longer clear it */
+	clear_bit(EVENT_PENDING, &ucsi->flags);
 err_reset:
 	memset(&ucsi->cap, 0, sizeof(ucsi->cap));
 	ucsi_reset_ppm(ucsi);
@@ -2230,7 +2254,11 @@ static void ucsi_resume_work(struct work_struct *work)
 	int ret;
 
 	/* Restore UCSI notification enable mask after system resume */
-	command = UCSI_SET_NOTIFICATION_ENABLE | ucsi->ntfy;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		command = ucsi->ntfy;
+	if (!command)
+		return;
+	command |= UCSI_SET_NOTIFICATION_ENABLE;
 	ret = ucsi_send_command(ucsi, command, NULL, 0);
 	if (ret < 0) {
 		if (++ucsi->resume_retries < 5) {
@@ -2272,7 +2300,9 @@ EXPORT_SYMBOL_GPL(ucsi_suspend);
 
 int ucsi_resume(struct ucsi *ucsi)
 {
-	if (ucsi->connector) {
+	guard(spinlock_irqsave)(&ucsi->ntfy_lock);
+
+	if (ucsi->ntfy) {
 		ucsi->resume_retries = 0;
 		queue_delayed_work(system_dfl_long_wq, &ucsi->resume_work, 0);
 	}
@@ -2401,6 +2431,7 @@ struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops)
 	INIT_DELAYED_WORK(&ucsi->resume_work, ucsi_resume_work);
 	INIT_DELAYED_WORK(&ucsi->work, ucsi_init_work);
 	mutex_init(&ucsi->ppm_lock);
+	spin_lock_init(&ucsi->ntfy_lock);
 	init_completion(&ucsi->complete);
 	ucsi->dev = dev;
 	ucsi->ops = ops;
@@ -2466,10 +2497,16 @@ EXPORT_SYMBOL_GPL(ucsi_register);
 void ucsi_unregister(struct ucsi *ucsi)
 {
 	u64 cmd = UCSI_SET_NOTIFICATION_ENABLE;
+	struct ucsi_connector *connector;
 	int i;
 
 	/* Make sure that we are not in the middle of driver initialization */
 	cancel_delayed_work_sync(&ucsi->work);
+
+	/* From here on connector changes and ucsi_resume() are ignored */
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = 0;
+
 	cancel_delayed_work_sync(&ucsi->resume_work);
 
 	ucsi_debugfs_unregister(ucsi);
@@ -2486,7 +2523,14 @@ void ucsi_unregister(struct ucsi *ucsi)
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
-	kfree(ucsi->connector);
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
+		connector = ucsi->connector;
+		ucsi->connector = NULL;
+	}
+	kfree(connector);
+
+	/* The canceled work can no longer clear it */
+	clear_bit(EVENT_PENDING, &ucsi->flags);
 }
 EXPORT_SYMBOL_GPL(ucsi_unregister);
 
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 5e08ecd62bbf..e6c6cfc373df 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -8,6 +8,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/power_supply.h>
+#include <linux/spinlock_types.h>
 #include <linux/types.h>
 #include <linux/usb/typec.h>
 #include <linux/usb/pd.h>
@@ -498,6 +499,8 @@ struct ucsi {
 
 	/* The latest "Notification Enable" bits (SET_NOTIFICATION_ENABLE) */
 	u64 ntfy;
+	/* Serializes connector change events with ntfy and connector updates */
+	spinlock_t ntfy_lock;
 
 	/* PPM communication flags */
 	unsigned long flags;
-- 
2.43.0

