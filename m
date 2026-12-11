Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005811;
	b=TWzuBT1TuAkPsNkJRNIpQmsrKzhSTdKEOdTcKbXDbxeGsAg6xdPNkI8OteAPrNRoA18y
	 fr2HxQ4baYrCX/QzMEmwiYXtRZN3M5Zclvjk8tK8e0Oe7GRAMgoTilAguczuHCP9PNBCR
	 vjlNJ2wQ+uRg9unZRZSTvzNO483l9Ui9b+/r3Ea90Fb7gS3qJlgafS6EDBExH2bEy/qo8
	 fy8Us+s3LiIu84LFUy8vkyG3QC+1qO3QqGAP5M+poSnqWrpkfxV1ee//lrUe6BkRL6kU6
	 6p85w2MmaH7Vk1RO66gxuxTGurVNo5K0WyLS6XrgGgRZcGArVpTdhHacH7xbbzfTzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
	b=O6RVERvkBGogh3awqtIq1rclTF7moojB9DjJYpHPEaQfhUn7XTKS5W8ZfcJZtM1IUyEA
	 JZCHyQDwNCbw4mRtOfn1wT8+y3B0kwWFe9guJYJuyQ8Uql1prZPx27VV/4971zMtuj+eD
	 isD6S2XETU9aW1aS3euoXHpULFXZxDOGfOF7JuMpjs4rnUtBKW7Yi0csLrbF/TbP7Ih4y
	 wtxxrbMw2lSyKBUItXWJTLUvnqurSj68cj0Mdkd8znycFaS+jHB7jAyKZ6ZduC7ATNHuV
	 ygYve5lqzR2sMaYTJnp67evk8qRLqXmcWRWP3UP/GKO91A+iibrWbQ9i2N33ClAR7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8TwIFG1;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259E0606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8TwIFG1
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso9932005e9.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005809; x=1797610609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
        b=V8TwIFG1Cgi3SZ74c23Ud25KULvIfBoX0THhrAEgAoFlUGKoVE6xNnp/J3mZG1KByv
         7H48bhLYmdVdjep/qDaenIYtkQ+KTC8gWomT9p6xE9z995KTJHssiremLxRbCCJ3YvJx
         RoJvKz5xJFbUIyA0Ptp6GdUbs9erkC9GTLEwFU3XREM+5yYF6hlJE3LLVj1JadvWA4J1
         dbkLpRyttrUu81RbDdZuEf4pXetfvSDuwrrfaqCeLnGJFHF/jHVZIKlOs9hELGDMEV6t
         CcKucTUw8fsFTwvKmP+MLTE4HWSj5OmPwrfKLwY2UM942DYTu+4eobo5HxnFtnhWPcmk
         3avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005809; x=1797610609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
        b=EEMe+iLLvC+yCLy5Rj3z/6OLga/5N3ZWxKQSz1ayG0JB4zKVL8u9leiWihdNCeGg5U
         ffQYgKbLi7V//rpVfOEEnK6sX40CmiDQcdtyPLK4xHsBJ43PnGMn8ZCpAmOvE3HehkPV
         cH3jK5cn7Ldl1aMIA3iHtp/myNKbdXCeJdH3ZVWOPOGPQxa1W4xbMLnZZwUkZm9jlqCX
         e0lk40scZK7kvplAOJCGjApXmfHwhb3dqPpguarHyM+uFIZFR68P70RsBuNV22K/evcc
         hG6uQ3vdGm9CTHysGlSqVMmfprfEXQiitYQAq7Pd8tpAjEGwtqDU6ki11XM1wc0+d2Wl
         +y+g==
X-Forwarded-Encrypted: i=1; AL+hErEoZhiJvzhnFYZHJ5wcup6j5lp6NnbMUWpBhnOA0DY0bbNtOZxZXMKH7+dDwAjh7i63OuoToNSe04w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NqofM9GuKQH6/E+8vPz/PmB4sFGSR3QtrIWZEkXqmh4OSaC+K
	bx9KISuwtcI1pwWKpb45jiU8p7QjHEBvDwDw3pAgkUUKxyhiauXY2oPv
X-Gm-Gg: AZFdTZepwYNb8BcAlRJEyLzHp19s/EAFLaeBqg81GM+ctpU7YMzQJIJnVDWP6zsVlYk
	8VaryI0zDHw4aM5fldBQCtMhMIAMQ9xgCm+7uubmAHyHR72T/Y/OOemlWKITuY86fQtJOemBYtk
	Uzn3Tlf3EJVdjY0uHx/JlpoEVvSxwtLuxendYAu/EnOq4QTxwnIA8qhr+g3aWb0gmiPoYAlmYg9
	rZWPgiPccwQLsy1uHWhpwVJxHtsnIjIzlePj541y39pPpMg+yBBs1VM6Rex+iL5UXnetJfmPYHO
	FQhJPlwoenehqmIr2dfbmaNBS353smzapJb78mz2OHKCViqTkZTRxYNhQJI2M4vI9gXwlxYhvfi
	rD0ad455Wf89WYiI9jyR32TeOXfV8Xh+Wx4mkBddSMiK4s5maKhq4+EdvF58F1uHr6Ox1vYEQxF
	A+ysgmE7oUiNCeMqNrKpW7bY+yG+BrYk5DmRH/FyijqDSWPoZxYU26gz3ZUFMDxG/jcQv6xZ0wZ
	vOWEcAxiEvpPLNmuSj1ndHZLPSgIejrZ75+hvjotEnbBx3i4Yf0LnXi2YKhKzFY+kmKGXaKLZUw
	g6piyoGonVo6G0ErYp736kxZbzwh/WBpSPvyzKnBDl4+I7wV1yTEjJN3z4ctEuV2zSt4YWjYOQ=
	=
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr68050795e9.12.1797005809415;
        Fri, 11 Dec 2026 08:16:49 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm58712885e9.0.2026.12.11.08.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:49 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 18:16:02 +0200
Message-ID: <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Clear all three on unregister, and serialize ucsi_connector_change() with
updates to ucsi->ntfy and ucsi->connector using a spinlock so a
concurrent notification cannot schedule work on freed connectors.

Fixes: e32fd989ac1c ("usb: typec: ucsi: ccg: Move to the new API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 29 ++++++++++++++++++++++++-----
 drivers/usb/typec/ucsi/ucsi.h |  3 +++
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..ea8a8972317d 100644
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
@@ -1561,7 +1563,10 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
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
@@ -2140,7 +2145,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	 * enabled below, and ucsi_connector_change() indexes into
 	 * ucsi->connector, so it must not be NULL at that point.
 	 */
-	ucsi->connector = connector;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = connector;
 
 	/* Enable all supported notifications */
 	ntfy = ucsi_get_supported_notifications(ucsi);
@@ -2149,7 +2155,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (ret < 0)
 		goto err_unregister;
 
-	ucsi->ntfy = ntfy;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = ntfy;
 
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
@@ -2162,7 +2169,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	return 0;
 
 err_unregister:
-	ucsi->connector = NULL;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = NULL;
 	for (con = connector; con->port; con++)
 		ucsi_unregister_port(con);
 	for (i = 0; i < ucsi->cap.num_connectors; i++)
@@ -2365,6 +2373,7 @@ struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops)
 	INIT_DELAYED_WORK(&ucsi->resume_work, ucsi_resume_work);
 	INIT_DELAYED_WORK(&ucsi->work, ucsi_init_work);
 	mutex_init(&ucsi->ppm_lock);
+	spin_lock_init(&ucsi->ntfy_lock);
 	init_completion(&ucsi->complete);
 	ucsi->dev = dev;
 	ucsi->ops = ops;
@@ -2424,6 +2433,7 @@ EXPORT_SYMBOL_GPL(ucsi_register);
 void ucsi_unregister(struct ucsi *ucsi)
 {
 	u64 cmd = UCSI_SET_NOTIFICATION_ENABLE;
+	struct ucsi_connector *connector;
 	int i;
 
 	/* Make sure that we are not in the middle of driver initialization */
@@ -2433,6 +2443,8 @@ void ucsi_unregister(struct ucsi *ucsi)
 	ucsi_debugfs_unregister(ucsi);
 
 	/* Disable notifications */
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = 0;
 	ucsi->ops->async_control(ucsi, cmd);
 
 	if (!ucsi->connector)
@@ -2444,7 +2456,14 @@ void ucsi_unregister(struct ucsi *ucsi)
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
index c695b7e7420d..0192ce0c02ae 100644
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

