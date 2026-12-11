Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005941;
	b=F4e7M2QOJezIVTXUWCRNy7nILVtA2VNXQPjsGbOx1aMc+rJm/QRSP+zXUfZtJE/A1uoL
	 yhYJIErVvwnk9GzvwiXTk77k++oNTKFoVSqC+TVdZZWyMnnJzSUmdJl2onCrGo5z9Q8Sp
	 lTOFgzZ76voLR8zDjS3T7a7iKfhQjgxqTp41IIfKngXAQ2aKnlgYh1SGpMjmAiMljGLi2
	 woL4g/BzeF5GhEGVzTocVAZy1k9Wy+40AA3xUdz15C9fX3zbgJy7dNGGXdC7XO/9Ck7ui
	 cm2pEVsG0q03V86Gj+pFljhc/tA34yOe7QaN8en6+GeuaFYEy2l3HkOAOKS8P5e3mDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
	b=DA0oex0gyx9kyUZdFnmPT7WnkKdUGx1LK6xHAyR17ItLdKAWJXOi+nJln2+ePPhSkGUN
	 OJw013YZNSql3+FFWUBsKkQF+DaaY6pSw4lSY59LpBdkVq/YJ2XEHBEAbbSrpVwp7Tr6o
	 ATKIvNWKkg+ufK9p7NdaFuqmEkAWleEiFLhqHT2AQ6jrK8IynyUN+MfQbjDZ2JlTiMmo0
	 6CDxWmqkScSHIU+2dAHBtjOAfTJW5IN2t8SNHfKEo7iDQzv5K13QvHE8vQnjYhvvSBb5o
	 8/EMFJEIB9UD+9pAcaswW/TBaRC+gqZUjdZfmTD0wu5Nj3M6ecIuBhOkNSZAjh6lB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45B7606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so784087f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005939; x=1797610739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=QAI2uDEhD3X+InEpaMHgzi7FISwDod7WAST0ARvRxVIwTDTQ/GBIqFZMbsJeitknH9
         +BqCrwtZq9mDruCYsyS/wQxfqkdBYUtJUMFn7/Oup2UG1HH2Rj2UpVKFt938tCEOdhUg
         3/pYjQoS83oikuU7COJIFj0O8kEbGf/hTulU85aa/XKBzI4sg6eCGjOO19hWxWBg2kQc
         waX0MkEvxzgkRjNmHVbpnzHUkgWOm3qUtfcDwj8tJprhUfi3CjqNQaBKo9vT/R7QvwpW
         7CoVan7iOeaNVjmHUzaLUkzcpuiXZRMR+l49oc3rKHHwx+YAh7fTZXOSU3VmNxvH1msm
         3qCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005939; x=1797610739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=PXV8SP6qPKbYSIHV7xkOjizH1R/7ckWpef8lAH+qd2d4CN35xo06M7ZM7leRXnHZ6X
         SCIyKCjODLcvQA3WxGeLG5ufPBlHEofJAk2xiIxZS/2b+GyX7cga30gIS1QuTzGS6z0B
         Xdlkj3DMb3hz9i4s2axsuAMOUlQAIFwoqpH6K3d4IjWmaUShHEnpMeS7VZeUuM93BLsH
         +5AvlEePk3FFzuw+JhYGl/yuu9tV9zgC5yW5PwWOqUYiXBQJDZdwwON8u+GBfkLD/1I/
         9z3q7zmdUuN0v1aG4VCH7QhRCiQvgfaJxoKSVM3CityjqN7m1BWvxn/xA3K/waAwo9Jj
         fECQ==
X-Forwarded-Encrypted: i=1; AL+hErE9G5LwMv/i7K78BwRDDspwTHPdTdvU5DysUJJ2gWchj7uQYKresJ8LIiFTDkmHUHxAYccSHDzqvgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K+hO3TxstmHMNq/0sP2oRfokkdcgUf3oxrb9PYBRv1vJ48ltF
	LecGNz6TWo7c+Dk/UhbBoEXmMKM38tpzpD4Ema20rj2J0iU5WZpcGHqf
X-Gm-Gg: AZFdTZc71y75xXKncbY90J5MBBQGfkWyKOTCajDhwreDJGNDOPQMvk9eLMSXw9f7DOa
	l2rffBhd+YJfleOczQ/WqT3NNbP77lhPHa9jRMRyXxriO8eKqwUeJZRoK35iJUD0vRouLKpYYdT
	eVnQ9vcprgQ3NpFaFpQbLnb7i+58sCwJZ6u8jVw2U2xKVbZJB5/N0soXEDa7l14qPE49Msf3Tqn
	8xxLb0pBGuzCFBpr+1AJtNi9DJjQKJMdkThRGxJG5Eq132nBHRd5e/HKPzfIOBTXJ8EFkLU37+4
	2F92Zz9Qx1hbNSoi29g68sdDCMqqgZagIORn0SQdQiDA/CM8XwCBh7BBjhoQxTYUq9QUsyYmEfO
	s7tvc/yf3giUAySm/EEc1cn4AUnkA6xfaI5Ph0IfDcxzYRTXdvkAKW1Tio98xgKpIc8nJ8vvEYC
	Cw69ttSKikwu1dmEGUstXA0fPhgNzFF7/CNZuKDKx4fUo+b5g5nQPw5u0xnEEDHsj6k4uFavbmP
	ndoX23zY+c7CRbSOwu0XP333OdQu9DpuU6eYFyagdG+5DmZyO1pg84iuFyxDbYAPN8gCHNMnuvv
	sMErTTIHpFbbnYFx7FegqKzg8lPQ0TYI8J0ov4HQMTKkMPGMRXLUqCB5WZTLOxHSbqMjygAf/5j
	Qy153QueFM2YnjI7GpXI=
X-Received: by 2002:a05:600c:8b17:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc27a17a65mr64641475e9.19.1797005939133;
        Fri, 11 Dec 2026 08:18:59 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm87130085e9.8.2026.12.11.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:58 -0800 (PST)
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
Subject: [PATCH v3 5/7] soc: qcom: pmic_glink: Report wakeup events on behalf of clients
Date: Fri, 11 Dec 2026 18:16:06 +0200
Message-ID: <20261211161608.1773-6-tvlad744@gmail.com>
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

The GLINK interrupt is not a wakeup interrupt, as most PMIC GLINK
messages must not wake up the system, and the clients get notifications
only after the system has resumed.

Report the wakeup events in pmic_glink, when a notification arrives: it
is a wakeup event if the device of the client may wake up the system and
the optional wakeup filter of the client accepts it. Use a wakeup source
of pmic_glink, and keep it active until the queued notifications have
been passed on, so that the system does not go back to sleep before that.

No client enables wakeup yet, so nothing changes for them.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c       | 80 +++++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_glink.h |  2 +
 2 files changed, 82 insertions(+)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 805c4ee85bba..a25d7967629d 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -9,12 +9,14 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/rpmsg.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
@@ -61,6 +63,8 @@ struct pmic_glink {
 	unsigned int num_notifications;
 	unsigned int num_dropped;
 	struct work_struct deliver_work;
+
+	struct wakeup_source *ws;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -70,10 +74,12 @@ struct pmic_glink_client {
 	struct list_head node;
 
 	struct pmic_glink *pg;
+	struct device *dev;
 	unsigned int id;
 
 	void (*cb)(const void *data, size_t len, void *priv);
 	void (*pdr_notify)(void *priv, int state);
+	bool (*wakeup_filter)(const void *data, size_t len, void *priv);
 	void *priv;
 };
 
@@ -96,6 +102,22 @@ static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 	spin_unlock_irqrestore(&pg->client_lock, flags);
 }
 
+/**
+ * devm_pmic_glink_client_alloc() - allocate a client of the PMIC GLINK service
+ * @dev:	client device, a child of the pmic_glink device
+ * @id:		owner of the messages for the client
+ * @cb:		called, in atomic context, with the messages for the client
+ * @pdr:	called, in atomic context, with the state of the remote service
+ * @priv:	passed to @cb, @pdr and the wakeup filter
+ *
+ * A notification for a client whose @dev may wake up the system, see
+ * device_may_wakeup(), is a wakeup event, unless the wakeup filter of the
+ * client rejects it. Notifications that arrive during system sleep reach @cb
+ * once the system has resumed, only the latest one of identical notifications.
+ *
+ * Return: the client, to be registered with pmic_glink_client_register(), or
+ * an ERR_PTR() on failure.
+ */
 struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       unsigned int id,
 						       void (*cb)(const void *, size_t, void *),
@@ -110,6 +132,7 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	client->pg = pg;
+	client->dev = dev;
 	client->id = id;
 	client->cb = cb;
 	client->pdr_notify = pdr;
@@ -122,6 +145,22 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(devm_pmic_glink_client_alloc);
 
+/**
+ * pmic_glink_client_set_wakeup_filter() - select the wakeup notifications
+ * @client:	client from devm_pmic_glink_client_alloc(), not registered yet
+ * @filter:	called, in atomic context, with each notification for the client
+ *		while its device may wake up the system; returns true to wake
+ *		the system up
+ *
+ * Without a filter, every notification for the client is a wakeup event.
+ */
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *))
+{
+	client->wakeup_filter = filter;
+}
+EXPORT_SYMBOL_GPL(pmic_glink_client_set_wakeup_filter);
+
 void pmic_glink_client_register(struct pmic_glink_client *client)
 {
 	struct pmic_glink *pg = client->pg;
@@ -168,6 +207,24 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static bool pmic_glink_is_wakeup_event(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+
+	guard(spinlock_irqsave)(&pg->client_lock);
+
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id != le32_to_cpu(hdr->owner) || !device_may_wakeup(client->dev))
+			continue;
+
+		if (!client->wakeup_filter || client->wakeup_filter(data, len, client->priv))
+			return true;
+	}
+
+	return false;
+}
+
 static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -224,6 +281,7 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 {
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
+	bool wakeup;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -238,8 +296,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
+	wakeup = pmic_glink_is_wakeup_event(pg, data, len);
+
 	guard(spinlock_irqsave)(&pg->event_lock);
 
+	/* Keep the system awake until the notification has been passed on */
+	if (wakeup) {
+		__pm_stay_awake(pg->ws);
+		pm_system_wakeup();
+	}
+
 	pmic_glink_add_notification(pg, data, len);
 	queue_work(system_freezable_wq, &pg->deliver_work);
 
@@ -340,6 +406,7 @@ static void pmic_glink_deliver_work(struct work_struct *work)
 		if (!event) {
 			dropped = pg->num_dropped;
 			pg->num_dropped = 0;
+			__pm_relax(pg->ws);
 			spin_unlock_irqrestore(&pg->event_lock, flags);
 			break;
 		}
@@ -435,6 +502,11 @@ static struct rpmsg_driver pmic_glink_rpmsg_driver = {
 	},
 };
 
+static void pmic_glink_unregister_wakeup_source(void *ws)
+{
+	wakeup_source_unregister(ws);
+}
+
 static int pmic_glink_probe(struct platform_device *pdev)
 {
 	struct pdr_service *service;
@@ -453,6 +525,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	pg->ws = wakeup_source_register(&pdev->dev, dev_name(&pdev->dev));
+	if (!pg->ws && IS_ENABLED(CONFIG_PM_SLEEP))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_unregister_wakeup_source, pg->ws);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&pg->events);
 	spin_lock_init(&pg->event_lock);
 	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
index 7cddf1027752..786d2f35a9a9 100644
--- a/include/linux/soc/qcom/pmic_glink.h
+++ b/include/linux/soc/qcom/pmic_glink.h
@@ -28,6 +28,8 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       void (*cb)(const void *, size_t, void *),
 						       void (*pdr)(void *, int),
 						       void *priv);
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *));
 void pmic_glink_client_register(struct pmic_glink_client *client);
 
 #endif
-- 
2.43.0

