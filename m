Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325014;
	b=tNyQs4Ij2/VCu1j/LSGDMpGvV4hqR31UiUKJw+1cO4WdKChoA5Bq0W4M8BmgVriUjRi3
	 kTp6PpxYzdrb6IE32QC3Va7FTXku49qbdjtQSj0Ah7frEOao78we/4jIeVKFiB+yWNJ6B
	 BA13RssiduWCUtgYd1E37WKxowbE5UJn8ARH9MAoynDi8XqtAxIOE6xxj1eBdeQdKObvq
	 KJ0jI0eEKI4CIqO/4l7njIkfuoZNKD+xCLj0YuZda8YnwUK63xaj7/LdFnYmL2YLcRWJ/
	 931KI9wTMQIKr915IJ5cGYw4xGyc01OEY1q626qBvdQamEt83uAvzZ6r2qwzXwt1Z5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:Received:MIME-Version:Received:In-Reply-To:
	 References:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
	b=BFk9U40/TMkKNuG98ZltqH1DT7oE8zmAjFKMaNBx0Ghjn7fj0D8qFyJMevLnCjozpMaS
	 Ad3YPzM6ABIRe8TOqJlST+v0W3poR2PESdFdHMxGDlhY5Ch2H1HJOLQz9lE7E91MJhjHw
	 q8cHlikbM2BJ4++YzZewPnraaEsJ8oWgIcZc1qJXL/XsBJOPp/MuY3Jv2rNTuGkt1gwIM
	 V+NvaiVV+Z2NDCnytfiyXn/62D8Sib3zKAskbPfal0L1b9glzMtp1LhQnKiobzeuW3M/6
	 CTYqCFLErVLB/BKthySsf9TvG1t3M+yKtkCfLoUL5FLICeQ6J61CwJzuPEPYrVQsXZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H/PDFufT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB65B60A260E
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB65B60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/PDFufT
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67583c777abso211538d50.1
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 11:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325013; cv=none;
        d=google.com; s=arc-20260327;
        b=eR3Rhp3H9V9Y0qSuHChSr19YB95isP41av28rRf7bvX4bnlSjfBi5wXjHfaI+J6yLA
         mkEJ7oBHaN2oKYDKDblFkHMkS9fklbNHxoudrsJQ2sc23zJZxN2UTmIkhVSXDEoKRYkm
         /2Di+Sx69XcdBLNcDQAsQfCOekkX3URS6gEKFfVPxqSPrrwbfCrf9YwSEycrwTbXJnL7
         umIzzRij+yWtIwURBGTk1RTvtSyEh911zP2H06C9jbZ1wcOhm+IilmqGVxTKDLMPcKLa
         yj6sCP5hP+uYSVEKpUeQ0uIyt2tdkB3aLSDvxLyJHImHckNOpIdWkOanvslUX74OY5lJ
         HVPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        fh=ayZfM1+a7m6jqSSil2PaL0nKEyedpwXV2eoIAdtm9JI=;
        b=DncPWxcLPgVTOui5D92/OacVkJMFdR8Nrw7sqaj0a5wtNzp0GlS9XBGvr8Yha0dU/q
         bWKDJJTxJkmO6Qqekr/S0PuUVBDCFQhUI9ZHITF2jZnMjiYe3MvZN5IFfRkvP8IMYv5x
         jOcHGYjokvGMMOgS8ShasKhw/ds8392WeFoDziWCxc+CsUwV9+QRnkezv1QSSFe3LVqL
         bJEwVtzyL7Q0e1DbU7NLsn+UjSzY/Kg7zxdxnRQqcwJjfK4iAMviS1XRCxtoI6FaXVBS
         +zC+fbrrfYMz9fhlK2cKcTc2nZrgsTvIImkuhGENQZONyKaQkz5VKwA3n0aNvtFiCRwS
         P3JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325013; x=1796929813; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=H/PDFufT1dhURyLEYArv61Gr1xSA5xfDm7eDRN/eGXeFwVGKR//eF1xXnl3MU3D0oG
         OiwJ0EdlikspFm18Gw38Bg2P4/nI5XNm9rfq6G0ngvddDR+RGNpi5AZxEs6CAlhESOfx
         AS+kbGoK9306ETqLIMLSZSf48dZ3nM3HfgphfDl+yeEhetnzOqGCTEVFabzle2IZLV2b
         dgFEBnSEf//Hflbv3PJiGDXAkBAN96wNALxAQwcAGhC6b6WXCFZoacazxfNaUXuU2q+s
         E7eCG/glenJNcPKzkQe7JTyLle6tDlsJsjNPRtCAcg0zUniaFUqgPUhk/h7d0s8o2aR7
         J2xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325013; x=1796929813;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=Xwby7cHm4AxFHl50OZJ7H19ePraILAC03mOAXa87cz2YX9Ow3MpsA5hsUHbmZ3UKNh
         yA2XPM3nOlpycEokGQSJr7sGidUkNTA2tdOX2Xq/mfvWV21WCdWCh86k7/FOIb8jinU1
         kZnSBJTtpmnxjXPVq4tgomIatxWqu/zuRJWrXSlX6d1uKzGsANAEl+IxMZhl4ngRcW2l
         MheK2ZFiGb0pq2Qg8GPQG72orBWUV3rkYh6U0KQrak3/uwFzG9sLLjvakHkkWUy4CVyX
         Z1daNlORpK292g7CzJE+IYESHHifZMMbb/J0lgWXrPuWMhXIAk9c7MFopv42AhZeOojM
         rk6g==
X-Forwarded-Encrypted: i=1; AL+hErGTMNqgGDy90c89wm5rcyZTf3mJ1V50i3nEKkhY3+ZMjnld8pUAkRpPHX0UTamMsC8Ketohvep9/hk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ko/xrwgUuJ4cZtoaBXVuaKaCkQjQkhf4WkXO4uukhC71ACc/M
	TwCGLY2lzYZwvrwmOVQVGg+IDkwGNEIuwBAE/QyBPJ3e//7wvno/h928gL7LcsBnHZeVfUTQ2+7
	OL9QLV4MSiz9CUmN9D+n1uKfP5cG82Ts=
X-Gm-Gg: AZFdTZfL7y9v+leaNAo9T2sbXbmVmAwKh9c3SqhY6tDMLLFuqDmU3dVtJViYBw2X8pt
	olWoHXQ9GTSFAfHK3fglCtYMTY9ehLNDrDGnCT15MtgRjjqwiTIL5f5/PbwTdZgcjx1oylpPkcR
	6ojiGzaFWIfpGBre8dT441thtsquKvd5cY74hRs19WEJ2i1TRky9JRggUAfbLx6Mcu+LI6XcH2d
	aEye8eQG1QVwDfdFAhOHdIV/c5dNzp9r+haCmTbDTPFFMt/PaypM6rVWlEmG/XxQ3tEyy9xnmyT
	MRSPbEDzqJOpVcwXT3LLhIuYrszwnydi9fYpuBXAovr1Pp6dDMxMeSl9qSpCJOd1Ts0mQED3y3Y
	5Z+dFbiWhvcgRGqrQ1lKp3U/oKMdDsAYS/YJLgmMCgBeHr7/v+0VjfKOz8+E1AAu0Lw==
X-Received: by 2002:a05:690e:11ca:b0:67c:2350:f9f with SMTP id
 956f58d0204a3-67ecdfa56e4mr1474470d50.45.1796325012531; Thu, 03 Dec 2026
 11:10:12 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:10:11 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:09:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:53 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:36 -0800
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
 Thu, 3 Dec 2026 11:08:26 -0800
In-Reply-To: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
References: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
From: Lee Youngjoon <getfeus@gmail.com>
Date: Thu, 3 Dec 2026 11:10:11 -0800
X-Gm-Features: Aa3M54oiaATvQDoz29A7hI8avY5KyJ1ZJVzH27SLnSz7SxjmEAoWMnaYqIxKnuo
Message-ID: <CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com>
Subject: [PATCH v4 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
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
index 22ffc13c4..3ed39c90e 100644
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
@@ -329,56 +335,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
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
@@ -390,8 +403,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -401,7 +413,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -436,7 +448,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -522,6 +534,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -547,10 +560,14 @@ static void gaokun_ucsi_remove(struct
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
-- 
2.53.0
