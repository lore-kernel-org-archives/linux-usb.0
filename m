Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122361;
	b=XnzzWM+BwNT9n3O1LudzWJdJKxu5EWn9KApy1y+qyuTEjFH9hbPAmPqqP3tWUSFAb44j
	 mTT0iHA4y5p57IKcNBIgvh2dsYZGouCPXhpEfYaO1W9PROdXoJNcw3wVoLLXc+C9boP5E
	 NQSO2r6skV0PToBtaCQSiHg/RJ+2l0YCFJCh8c6GtIJQukuCMNSmbw+eue8cUUglLeKIB
	 fvEXECG+3yU5P1Xq6fValmhqUc3p3H4PC+s0KxW8lEGAdptkw+0fGb9G+W3LXqYDtXHDp
	 heFbYosmZwZPMKDBMw6dJtAtShWO/nAm2CwTd0e6BPTvg71YNB0bxTbjxrR5uMLte0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
	b=wjEFkTYaTDoOlEpxLcFXtQLy5pMTtCbXGWfWV5ura6EzkVjKDSHF5MsL4eMPP4T8IP+h
	 LCfLbljbPjGPRHgZKCPQvEQfoV/I6bUa+UuW9y+zdItlIv3gxtUHcddLeDoKzYXrQcWKh
	 MHp+aK0zAJZHvxK4tQIYdcgNqj9maX6Tbar2VNH4l4X6YjxMKtYPW9oHOBeiI/8vvJoRU
	 i361rl4NGydgWDr21qkwX0RGtDfjcTXbkzOcceOyxCmjhGoavMiouGvwuizleiryxDhd/
	 D8OlGgj4Ob9Lqn5NPnMKjc+UhzDGYO9vdU2er3bjhhU7FZ23uFM+A51ULw5QhEnvJxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8160A606A32D
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 10:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8160A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-51f2e9e6987so8455070b6e.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 02:52:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122359; cv=none;
        d=google.com; s=arc-20260327;
        b=FyS/HHLMyibDUbqkKors2MlzBdME8H8T5RpDwUiJr5Gy7YXcOPiJl9VTqOQiOhy8CF
         ncJLqG+ljr4hXA2Nu8FyKp0YJaaM4Xb1+nmsC1MUPuCAGukpHSKj02Dg97Jb7j31mDyl
         rLplRWuO0bX3Xh29fshLrdWtBHJdqXm0/L94tsmq9yyLrqodHQcRj+DzUAjF9nEDi3vs
         aaf7yH6AF39w0HEDFiDxnKypEvzfALROus1I9+ktfMTNNsix008jvqgkW1824BgadEeA
         1a4JIl3x5E2nFdMoFrztETcfi+F8MyzezroY/r85gqGBk5IyCMuezXNz78elNTTmumrM
         dNtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        fh=WkdXwXOPZ6Fzf4R8q104Vp32SDPXwNR+N8UZ2NQMoCA=;
        b=NLY+o0n03ASLlNqaXgeOhXJnzaQ4nVGh50y7E7mmklEAQN8jcxG/5QmINEEh5ZLCjd
         GS8DV6uO8P8slGLicfW3ulwnjNav+iiuvfzlnyP2fDozb7F6GfQqiDHaN84KY9LsiZr3
         TarN87iQUHVYL4HrsqxqbKr/UM3YZlltOHKlfWfZxnuPs1Qi6jmQiXb9c/sFwNwx18Y1
         eOPh47sVAmHBCLX/B60J73PDokDjOQbJBlZ8a00RjlMZBmtHGUmwND0nLqqPAuwSuyX9
         561guGM9da8lFa56hVjsUqVok47jXL+Wpy0HkW9LsZJIEzvlTl1zFVU3RuV1xpaERbZP
         7G1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122359; x=1796727159; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=NEfla1zWCYRnjuQiDIGWUeBITPGkXZBmZ+OMTNywgLB6BB//+sXVe8bokP0fu0EHka
         e14krFwuAfPRvH5Jfd48gQs9Fazl0SK4/DWFQ4oap86RMMn+PGVeZd5gvzqf3xPmySGc
         ksyUOtwAXpEtYZOxW1f2az+5Zz0nNKAYp2tfhP3GWPPbCAN+0auZkwOE92BH7sOExv2Y
         G/1RfZKjHo4B6SfZ1QKZ6DMNl98ubp5h2SR4Z8NjvD+SBQpPYiQNuHCxvdAkst/N7+D9
         QQMkLGfxmfeVoBrx4oXAy60u5OPTr/t2OZ/xN3L3m0QCgi3Z+7enLQVRQRLX7CvySIZF
         rj7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122359; x=1796727159;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=NLnMukp7oayS4pxfCUezJ8h2Ez6CMR3MAr9/nM3SiCvSU5vdVb8ugAhrD1rKnbCrjR
         dfYLhB0tp2Jrekox7kW31yxk31tEhGN1GEte8EPZCMRf7yV/Wf2gedBDp1xyLdt9QHTj
         3i2fHz26PL6Vf1Y4dDKE5JpQ4PnWEMKff1tEQCjujvbUpMzpsM72JnFBiYjqFvJSA47n
         Bdpe8PZoedEuZOj6HxLOfIXi5wjwEk3dnL0vW/hbFoy1OcWB6BzgjX1pQdMG+LEU+GGz
         /BbG4/Z8tQblOLXAKwYRhAXUXl8I9wfbQy1RnjJ2B784mNWYp3HvHIXgUmKPsYeqd065
         MJwg==
X-Forwarded-Encrypted: i=1; AL+hErELwTyh33AD8AMgXcTFKsfgbwTqT92M5fC33VgBvcZRz5bWMryxT4487CxZOGv/tLuHkXmuz/30GH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9379eNaMeRpjBtjCZRa4kM+BXXQZhUER0f74/hFU2+XIc6oJHG
	8zN6oANebNTsuHBwrJGiUco74yNRxLcVY9qcH0OE4cWY0wDohRwWDtqmG/b0hR1qVEOyHx/Vdde
	NHjHeMEHeInRHZQA3UiXfYSmNKC4CWQE/i1tBFsM=
X-Gm-Gg: AZFdTZejW/r5eOpjplBWzTJXJYL1Y/s168u5POUh9ZnfO1FgR2lskWImcHxNYhK2JtX
	v3YHNWYxJP2q96VjTMUDDzgSVzfr/1PVhUk+Qli9GpPpn5ikF/HwhCAeDimslmOABvE6YSGWgGY
	OzdybpyT7rtZvzhhK5NLHtMfzApY1yAFzqNgVFsKu/+pOvkPdUUZ/gVo4fNfRYiMWthIJdRJMbp
	ThMcHPQU1pI0DjZ1AwWCtgBeaz8A9qdbSzZjwdYhAQP3aT+tm37JxN9UbbaJ9IHPyyDqYac9R6w
	5Kbu4hIQrq3X2gx1rkbLuFAN4kNPx9YSVeUsn3fP7iw19ewlg2ntOQQLtIVQMnX+0YTDOGPOqa+
	fneBMzfE231GjNl8E7/PCAc/885ViIqBhMH1tASr85y/PyZjLGhvL6d6NfP9MH/QTHBqlgLEV7R
	iEXAj9+2wq4JU=
X-Received: by 2002:a05:6808:c123:b0:4b3:3e1:499b with SMTP id
 5614622812f47-57a095fcefcmr22212417b6e.6.1796122359565; Tue, 01 Dec 2026
 02:52:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:52:39 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:52:21 -0500
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 04:52:09 -0600
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Date: Tue, 1 Dec 2026 02:52:39 -0800
X-Gm-Features: Aa3M54omwAYlFMEKwLZpYi1bR3O4EqokubbCr1hrV4Cop-yUBJDcvnNtrMB4PSs
Message-ID: <CA+m4KrAgvrdO6G584aB5MbzA1GssMjTxgNfw3QyW0M+1RyzHvA@mail.gmail.com>
Subject: [PATCH v3 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The EC IRQ thread dispatches both connector and USB events through a
blocking notifier. Waiting in the connector callback holds up the IRQ
thread that would deliver the USB event. The first USB event also
completes every port's wait, and those completions are never rearmed.

Schedule the existing two-second fallback on a freezable workqueue and
return from the notifier. Track each connector independently. A USB
update cancels only the matching fallback. A newer connector change
moves its deadline even if the older worker is already running.

Serialize mode updates and acknowledgments from the two paths. Stop
notifications and drain per-port work before unregistering UCSI.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index ebb58d4f4..f60f3c299 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -8,9 +8,10 @@
 #include <drm/bridge/aux-bridge.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/bitops.h>
-#include <linux/completion.h>
 #include <linux/container_of.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/platform_data/huawei-gaokun-ec.h>
@@ -19,13 +20,15 @@
 #include <linux/usb/typec_altmode.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue_types.h>
+#include <linux/workqueue.h>

 #include "ucsi.h"

 #define EC_EVENT_UCSI	0x21
 #define EC_EVENT_USB	0x22

+#define USB_EVENT_TIMEOUT	(2 * HZ)
+
 #define GAOKUN_CCX_MASK		GENMASK(1, 0)
 #define GAOKUN_MUX_MASK		GENMASK(3, 2)

@@ -80,7 +83,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -105,6 +110,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -333,56 +339,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
+static void gaokun_ucsi_usb_event(struct gaokun_ucsi *uec)
 {
+	struct gaokun_ucsi_port *port;
 	int num;

-	if (!uec->ucsi->connector) { /* slow to register */
-		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
+	guard(mutex)(&uec->usb_lock);
+	if (!READ_ONCE(uec->ucsi->connector))
 		return;
-	}

-	num = gaokun_ucsi_refresh(uec, expected);
-	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_ANY_PORT);
+	if (!num)
 		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
-	else if (num > 0)
-		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
+	if (num <= 0)
+		return;
+
+	port = &uec->ports[num - 1];
+	gaokun_ucsi_handle_usb_mode(port);
+	port->usb_fallback_pending = false;
+	cancel_delayed_work(&port->usb_fallback);
 }

-/*
- * When inserting, 2 UCSI events(connector change) are followed by USB events.
- * If we received one USB event, that means USB events are not blocked, so we
- * can complelte for all ports, and we should signal all events.
- */
-static void gaokun_ucsi_complete_usb_ack(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_fallback(struct work_struct *work)
 {
-	struct gaokun_ucsi_port *port;
-	int idx = 0;
+	struct gaokun_ucsi_port *port =
+		container_of(to_delayed_work(work), struct gaokun_ucsi_port, usb_fallback);
+	struct gaokun_ucsi *uec = port->ucsi;
+	unsigned long now;

-	while (idx < uec->num_ports) {
-		port = &uec->ports[idx++];
-		if (!completion_done(&port->usb_ack))
-			complete_all(&port->usb_ack);
+	guard(mutex)(&uec->usb_lock);
+	if (!port->usb_fallback_pending || !READ_ONCE(uec->ucsi->connector))
+		return;
+
+	/* A newer connector notification may have moved the deadline. */
+	now = jiffies;
+	if (time_before(now, port->usb_fallback_deadline)) {
+		mod_delayed_work(system_freezable_wq, &port->usb_fallback,
+				 port->usb_fallback_deadline - now);
+		return;
 	}
+
+	port->usb_fallback_pending = false;
+	if (gaokun_ucsi_refresh(uec, port->idx) > 0)
+		gaokun_ucsi_handle_usb_mode(port);
 }

-/*
- * USB event is necessary for enabling altmode, the event should follow
- * UCSI event, if not after timeout(this notify may be disabled somehow),
- * then force to enable altmode.
- */
-static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
+static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec,
unsigned int num)
 {
 	struct gaokun_ucsi_port *port;

-	if (idx < 0 || idx >= uec->num_ports)
+	if (!num || num > uec->num_ports || !READ_ONCE(uec->ucsi->connector))
 		return;

-	port = &uec->ports[idx];
-	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
-		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec, idx);
-	}
+	guard(mutex)(&uec->usb_lock);
+	port = &uec->ports[num - 1];
+	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
+	port->usb_fallback_pending = true;
+	mod_delayed_work(system_freezable_wq, &port->usb_fallback, USB_EVENT_TIMEOUT);
 }

 static int gaokun_ucsi_notify(struct notifier_block *nb,
@@ -394,8 +407,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -405,7 +417,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -440,7 +452,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -526,6 +538,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -551,10 +564,14 @@ static void gaokun_ucsi_remove(struct
auxiliary_device *adev)
 	int i;

 	disable_delayed_work_sync(&uec->work);
-	if (uec->registered) {
+	if (uec->registered)
 		gaokun_ec_unregister_notify(uec->ec, &uec->nb);
+
+	for (i = 0; i < uec->num_ports; i++)
+		disable_delayed_work_sync(&uec->ports[i].usb_fallback);
+
+	if (uec->registered)
 		ucsi_unregister(uec->ucsi);
-	}

 	for (i = 0; i < uec->num_ports; ++i)
 		typec_mux_put(uec->ports[i].typec_mux);
