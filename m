Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959960;
	b=aTxNyOPyeuHar2jD0DojxoIBH7omy5nDctRRQD5EDa+pln9L36uEEn37Tnd21qWLyra5
	 EjS90lm3+HTDNXNPYvg6djdrmGNYcRVtgP7e7Oq84+JoahpqscuxpVw92odSMhG8rCTe5
	 mvl4QGLzNMIuaeHTX7EKAP7pMsw6pRXocs/K/PXVsw9OXGyxlTOSmbRUU7agFTfBon1K6
	 1ERexNqq0e6g39bqLyGHM6WrLuljqZ50tUDk8m0jy0fL5MnRH0sskmqnKH2n9T/l3MW0m
	 TBcDEDNYjVWQIgWxkbOC834qzA0LXd/9Kz7CF6mj2S6vPJCwEJNOQn1munAHgu7kwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
	b=O8/Bn/jMlElIQQH8I1mxb9Qvq2W0VyZKvPlodbPZCTgl11wJKqh5Cy0kki0ENlvv41yr
	 +c/Vio8ir1xdhcl9roWEE8uSyNp+jD6gFW96V7ebXsPAjTbEC9AmmqbXw71+NI7DNTmDg
	 N565bzmgZNwXai4kTJ66l8FgBsnGXN5emVCnu1hIPHbKj9FwIXRhpTiXrvxKnOrPn/DwL
	 3tXwnuliDV3zwQem/N9gU1zo9SUfHi8LHL0O13tLdCFxQHQru7s0EXa7zyfIgAFNbhQSw
	 l9E9Ujs9tSXHsK5hlyF5JNrrnXzgwJ40X3bYnIvZKp1C1Wn4l7zA6vWqEO+TOSTKJtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPJSJUmc;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3C0606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPJSJUmc
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so73792975e9.2
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959958; x=1796564758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
        b=lPJSJUmc2SFzfTFDKHHK0VkWAAaL7pwgPPSn7kMfvLSkAe8DdKz9zzACfYO5+vtaMK
         W4SRze7L4itoML9QbMgWB/MSak7b+QSb9YZchbfNg1/8KmsywLVmqGorN2x6S/HzfCej
         hLEqBDE6NI/P+kivkHxV6eUg7m6+Ns5kKO7JNZjYCt+Q8vkUBmoAZtJ8jKcNGTbVBcWW
         bfZj2VlwxuEvmenjrkXesyl3Aq8bnkQaAwZWwIDsvD+zPBzWboQ7dk+QWz1kfz3os02t
         xUtYGAMauDwgqwk7x0hz7KiJuAPZWqrndBM96QhAn1s0TfydihdvLdcVXHoACQTpECUL
         fo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959958; x=1796564758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
        b=Mw3wAK8c5/bxWOocPh9O27dkBV9ADveMBOKuoPrN3GfHkmCjfdu0iM3qkOCKgp1nWx
         YFf6rML1nWfbY/NHDVTAyafzVFMH7a6hS0i3J2hMajP2EVs9breCU3sjIqY+ohAAkNNs
         qSk6pLz+BuvUl3yAbqok+3lLWwxhAxGxKTmuAuN1vzo9CxsxQ9FE2OiQ0oRPlBJHxEyh
         sVr9EeMG8moM9xHQcy0MFCi12RwsiSE0XKlmANM+BaAktT7fYN8zfIGL+sV1W2/tDo+L
         NbqtFFaJtR3PTyF6T9hkgpcG5hsGw+t9mxmOkavOvKsQaNMKWEJqCXaOSfcx2PkyC+q4
         fapw==
X-Forwarded-Encrypted: i=1; AL+hErFpf6j6f7hrj1/OxfgTfUCopKtf5XG9Jmmmvv0eztOgzT76en78fLdVQUuwA0OM2B/Lfksfz2ikYdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ViiuT3UPekIsvjK4YWjhTTKb4vU5l9ERtaKvoQVHRXoyQ/UlO
	DhSjE4H+0Uww+1+wKHLBiNM9yx6FA9Y7UqVKhXPZRCo3LY9BkUdZzf7U
X-Gm-Gg: AZFdTZdL9eFQ0lEj6ayA0Z+B+TOLXB8jPEmkY+j2NTrNVbIzEz3TAEk2JO1FIPEZ2KF
	at3WlIOMkGuBA6A9RTycatrX70k8NMSBnaIS9+reDFqHU6d4adKi3hsQ5CtwFSwzNue93zOvBTr
	bsooNlCB6EVVju8wOcRysrHBuI/n/WWRwDVP6iUqyWBlBtcP24ZNRTxw2xbLvNiU/eSf7JA9tFe
	R0F9D5bgHm4HmVnd93KU9QAg5R32TGJd0o2+sSE0FJz0YeFPUOV7pP0cBXsVb99dbkHvZ1+9xMJ
	DmbBZhO6UKrYEjM1i4ZHTdR5DOwaz7rZlxDthHOyL/YCktwbST+OUjC65aCQ0MGvkP2fDHaJfAE
	AE4DWrLNeAhww1XZkQ9aaCmweHANW5uipmBtazvXnPr2ymxbXfabEUYcVX5wTCQwkP4uGZQDwj3
	RSVOWDVLQtGSHdyzMtMh/yfZx/PQqwFngLH+qGoHNgL8iUoiJIBxMkugxztFSeN8A/wZ2hx3NrL
	FHbuTNE5EiE2HMpukuRcvu229R7C57rHB/SDheKX4GvqAvO9c8puM7x5q5xZMC1qCITlySE8Of3
	ZwljmWOHNrF7uvS5c15QP2uj7dX3Irme5EUZnT7SyGHYEvdGtC7ifQtJgA==
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr604869365e9.25.1795959957855;
        Sun, 29 Nov 2026 05:45:57 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm480676775e9.1.2026.11.29.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:57 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/5] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Sun, 29 Nov 2026 15:44:38 +0200
Message-ID: <20261129134442.579-3-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

The GLINK interrupt is not suspended, so notifications reach the clients
during system suspend and resume. The clients handle them in work on the
system workqueue, which can then use devices that are suspended. On
SM8750, unplugging USB in suspend-to-idle makes dwc3-qcom access its
registers with the clocks off, and the SoC resets.

Queue the notifications, and pass them on from work on
system_freezable_wq, which is frozen before the devices suspend and
thawed after they have resumed. Queue changes of the service state as
well, so that the clients see both in order. Responses are passed on
right away, as the sender of the request is waiting for them.

Clients treat a notification as the latest state or as a hint to read
it, so keep only the latest of identical ones, and at most 64.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c | 192 ++++++++++++++++++++++++++++++----
 1 file changed, 169 insertions(+), 23 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 0e354fcd87c9..805c4ee85bba 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -14,8 +14,11 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
+#define PMIC_GLINK_MAX_NOTIFICATIONS 64
 
 enum {
 	PMIC_GLINK_CLIENT_BATT = 0,
@@ -41,15 +44,23 @@ struct pmic_glink {
 	struct auxiliary_device ps_aux;
 	struct auxiliary_device ucsi_aux;
 
-	/* serializing client_state and pdr_state updates */
+	/* serializing client_state, service_state and pdr_state updates */
 	struct mutex state_lock;
-	unsigned int client_state;
+	unsigned int client_state;	/* last state passed on to the clients */
+	unsigned int service_state;	/* last state queued for the clients */
 	unsigned int pdr_state;
 	bool pdr_available;
 
 	/* serializing clients list updates */
 	spinlock_t client_lock;
 	struct list_head clients;
+
+	/* serializing the queue of events for the clients */
+	spinlock_t event_lock;
+	struct list_head events;
+	unsigned int num_notifications;
+	unsigned int num_dropped;
+	struct work_struct deliver_work;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -66,6 +77,14 @@ struct pmic_glink_client {
 	void *priv;
 };
 
+/* A notification, or a change of the service state if @len is 0 */
+struct pmic_glink_event {
+	struct list_head node;
+	unsigned int state;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 {
 	struct pmic_glink_client *client = (struct pmic_glink_client *)res;
@@ -149,13 +168,62 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id == le32_to_cpu(hdr->owner))
+			client->cb(data, len, client->priv);
+	}
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+}
+
+static void pmic_glink_add_notification(struct pmic_glink *pg, const void *data, size_t len)
+{
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->event_lock);
+
+	/* An identical notification brings nothing new, keep the latest one */
+	list_for_each_entry(event, &pg->events, node) {
+		if (event->len == len && !memcmp(event->data, data, len)) {
+			list_move_tail(&event->node, &pg->events);
+			return;
+		}
+	}
+
+	if (pg->num_notifications == PMIC_GLINK_MAX_NOTIFICATIONS) {
+		list_for_each_entry(event, &pg->events, node) {
+			if (event->len)
+				break;
+		}
+		list_del(&event->node);
+		kfree(event);
+		pg->num_notifications--;
+		pg->num_dropped++;
+	}
+
+	event = kmalloc_flex(*event, data, len, GFP_ATOMIC);
+	if (!event) {
+		pg->num_dropped++;
+		return;
+	}
+
+	event->len = len;
+	memcpy(event->data, data, len);
+	list_add_tail(&event->node, &pg->events);
+	pg->num_notifications++;
+}
+
 static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 				     int len, void *priv, u32 addr)
 {
-	struct pmic_glink_client *client;
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
-	unsigned long flags;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -164,12 +232,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	hdr = data;
 
-	spin_lock_irqsave(&pg->client_lock, flags);
-	list_for_each_entry(client, &pg->clients, node) {
-		if (client->id == le32_to_cpu(hdr->owner))
-			client->cb(data, len, client->priv);
+	/* The sender of a request is waiting for the response */
+	if (le32_to_cpu(hdr->type) == PMIC_GLINK_REQ_RESP) {
+		pmic_glink_dispatch(pg, data, len);
+		return 0;
 	}
-	spin_unlock_irqrestore(&pg->client_lock, flags);
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	pmic_glink_add_notification(pg, data, len);
+	queue_work(system_freezable_wq, &pg->deliver_work);
 
 	return 0;
 }
@@ -210,13 +282,14 @@ static void pmic_glink_del_aux_device(struct pmic_glink *pg,
 	auxiliary_device_uninit(aux);
 }
 
-static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
+static void pmic_glink_update_state(struct pmic_glink *pg)
 {
-	struct pmic_glink_client *client;
-	unsigned int new_state = pg->client_state;
-	unsigned long flags;
+	unsigned int new_state = pg->service_state;
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->state_lock);
 
-	if (pg->client_state != SERVREG_SERVICE_STATE_UP) {
+	if (pg->service_state != SERVREG_SERVICE_STATE_UP) {
 		if (pg->pdr_state == SERVREG_SERVICE_STATE_UP && pg->ept)
 			new_state = SERVREG_SERVICE_STATE_UP;
 	} else {
@@ -224,13 +297,78 @@ static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
 			new_state = SERVREG_SERVICE_STATE_DOWN;
 	}
 
-	if (new_state != pg->client_state) {
-		spin_lock_irqsave(&pg->client_lock, flags);
-		list_for_each_entry(client, &pg->clients, node)
-			client->pdr_notify(client->priv, new_state);
-		spin_unlock_irqrestore(&pg->client_lock, flags);
-		pg->client_state = new_state;
+	if (new_state == pg->service_state)
+		return;
+
+	event = kzalloc_obj(*event);
+	if (!event)
+		return;
+
+	event->state = new_state;
+	pg->service_state = new_state;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	list_add_tail(&event->node, &pg->events);
+	queue_work(system_freezable_wq, &pg->deliver_work);
+}
+
+static void pmic_glink_notify_state(struct pmic_glink *pg, unsigned int state)
+{
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	guard(mutex)(&pg->state_lock);
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node)
+		client->pdr_notify(client->priv, state);
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+	pg->client_state = state;
+}
+
+static void pmic_glink_deliver_work(struct work_struct *work)
+{
+	struct pmic_glink *pg = container_of(work, struct pmic_glink, deliver_work);
+	struct pmic_glink_event *event;
+	unsigned int dropped;
+	unsigned long flags;
+
+	for (;;) {
+		spin_lock_irqsave(&pg->event_lock, flags);
+		event = list_first_entry_or_null(&pg->events, struct pmic_glink_event, node);
+		if (!event) {
+			dropped = pg->num_dropped;
+			pg->num_dropped = 0;
+			spin_unlock_irqrestore(&pg->event_lock, flags);
+			break;
+		}
+
+		list_del(&event->node);
+		if (event->len)
+			pg->num_notifications--;
+		spin_unlock_irqrestore(&pg->event_lock, flags);
+
+		if (event->len)
+			pmic_glink_dispatch(pg, event->data, event->len);
+		else
+			pmic_glink_notify_state(pg, event->state);
+		kfree(event);
 	}
+
+	if (dropped)
+		dev_warn(pg->dev, "%u notifications lost\n", dropped);
+}
+
+static void pmic_glink_release_events(void *data)
+{
+	struct pmic_glink *pg = data;
+	struct pmic_glink_event *event, *tmp;
+
+	disable_work_sync(&pg->deliver_work);
+
+	list_for_each_entry_safe(event, tmp, &pg->events, node)
+		kfree(event);
 }
 
 static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
@@ -240,7 +378,7 @@ static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
 	guard(mutex)(&pg->state_lock);
 	pg->pdr_state = state;
 
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -260,7 +398,7 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 	pg->ept = rpdev->ept;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_UP;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 
 	return 0;
 }
@@ -278,7 +416,7 @@ static void pmic_glink_rpmsg_remove(struct rpmsg_device *rpdev)
 	pg->ept = NULL;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_DOWN;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static const struct rpmsg_device_id pmic_glink_rpmsg_id_match[] = {
@@ -315,6 +453,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	INIT_LIST_HEAD(&pg->events);
+	spin_lock_init(&pg->event_lock);
+	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_release_events, pg);
+	if (ret)
+		return ret;
+
 	pg->data = of_device_get_match_data(&pdev->dev);
 	if (!pg->data)
 		return -EINVAL;
