Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001634;
	b=J8lL2xAbTX3mEBqo9CkPXvHvt1GPOHn0IXLEebvrj4zhBOxyef4V5LHDtob+bmYhbUk3
	 6PVKOahyem5UjLQUSTYrjmKOgQs/5AwTv957QATwR0QjE7FFElvffpjKPK+DzqDwNYySN
	 EHtbFx2qyEkn03RavbheFeGwdCVH/spGva1Dp6EfhoVygMlaaoBoBOhhpOAehRG8mmUm7
	 Q2W2tBiHz4yCrfHl1H7L5HpmR44A2w3Rz6IKnXPgAH7IGf65xyGBCe7YpJUNLaxsihWiI
	 YjvTgnbMYkA7cAbYUnzYRwiqfJ9OryXYBe/wcHbgn2s8kNQFN+xFRjajZZFG1PHYb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
	b=azeclVluTIvh3L3XxjdEBY8Z4ttPgrqUDlw0+tX3JSz8O6kzK2f3VP+pd59vx+X2Yccp
	 z4+qp1qz71CxLYnnzRBHI3GVLEj3WyKIk03N3DvKYkOLgZLJlMBsDK/FNfybEEDgwfjJq
	 1msa2VgLuZOzscg4ZFhNBFgaFVfkytxWo42ZGCsaBX/eCU1gSdksvbKPM3WE1VU6SwNcx
	 W/uRhw6IP/W9aQaNoCrNnjci0MyOTmjdr9R9PmHUV++ICoRqqPl+ZebgBziXJSPIzJzNe
	 JyPepn2hNQZITQS9mPhGoWl3MFK1zucCqol1E8Vx+VuhfCJkCzbvfRCHqCMSnZn+OrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUvzCPV;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495A7606A686
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495A7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUvzCPV
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so2276777c88.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001633; x=1797606433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
        b=IrUvzCPVYHl2b6mmUKcs0SQCGmO5HuUNviu7Dxf3g7Wm8SLqQYf/HMpeqegVT1jnQU
         62/UhIhyd5dsCNxL/hWYoN4BFmBd6/EzAGmx+G21veZw7jqWKt95kH2JgpOsiDdWtusT
         i1WBaQLLfhC4jwTOLVL89eSHrE1CxQqqysMMGRH4ClkmQS4ca6XQRfIMcOK0rwHBggxF
         XAtqB19hF01pSduXQIc8wqiYGZz8ejSwwgL4uE7aZSno2TRbZsHjYrYD6l4E9m1UGPxw
         vdGIeYwJYVI5mtzU+3Pr+wWu2msDUp1MmEMu/utGPRMAf5Dae2Gj2mxLtlQRF69xWyJq
         dWrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001633; x=1797606433;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
        b=n3kbppfEprnGFe9563YO99cx52sgcStwS0FHkmvCjYSmci8pRjaFMvB/1eULi2eWAP
         LPVLX8xTseT8Cff34uRiRW2r4/pkMmOJWfqYkPL/z2B5ZIDFsrrmiI7NWv5OPy9rNcG6
         cz6utIjRK5lhJYarEuRyRonrg5M01uYBGaH+1xXoQsc/J4gZDZw6ZMKMIz4kg9SRPOTt
         pTyZMTZWuc/bFqTqke0UGaC5rlcIix2OxSgdtdwzT9napeT1Ri/NGcqgYjInWA7jT1u3
         Fy36nzPcXmD1GVuVFrSlMruJQd+Z552DtqYm3FUn0gKrlImlEAtAWRt+Rw+937xvRpyw
         OBWg==
X-Gm-Message-State: APuU4Z99BabETWZLZ9fUvGgPdZ25D2ga5ylPoELKAYVS/wmzuLHVydER
	riBwyaUPi/b6/PUEIUL9QS9nz+oOh9qVpxLsTHNynQWrMd7QmT1jOjcTqUqYVQ==
X-Gm-Gg: AZFdTZdWgE2QluAPGKLQ98JdyCIW8lrFWu3DEFbMUUBZMfPKTpnHIRkf+PnKajDGUCX
	vp5oRFK2yvybQkhv02i6RuOAcDjGgIc8MvoOa8itm9oVbWE1X/sv4yolsriEj8SdPRn07OpSHDP
	9R0ECp9UlXLlIdwLS9choboF0+wRhY8XhtAp0AA6VJXxkKvtQVrg/iv5krIfTpsCY83XIL2ZC0k
	FcEEkNqdN1rkS/EkbxUjp9vl2IS2/KiHUvoXpNkP4L8A7ojKTyB88cVj3zrLjijVPUsZLwh3VMm
	P84s30+YZL2YQOMkTpH/uSRQnlTiDTknqHlU29w2iaUExd6urklDIYo7EXA39BqBk2sur2T63/Z
	hqEESdIS3jRUSSXjlXjISZwE+qpxf2A+gOXFc2R88d/iSlkLyQK7MTz/U1Tv/DW5nxEyP79zD5M
	5IemZlCzVJ2jGXgz+Bv4ObglCyqyttwZiorkhKxpmBmhwL4glayB6xce412Gzh9jxvBlzYA7E2o
	RHyfgsVF93VDtG1FRtbathsLW/JNXHFcqDAgR9LvXAD2ERb+WsaWUcu7hO8v7LoQIjj8cKNPuMD
	E3OlDjlRqA08WAIRyAAbJTQ=
X-Received: by 2002:a05:701a:cbdf:20b0:1b6:1ed4:a11 with SMTP id a92af1059eb24-1b61ed40b0emr70463c88.28.1797001633191;
        Fri, 11 Dec 2026 07:07:13 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm6821264c88.1.2026.12.11.07.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:07:12 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Fri, 11 Dec 2026 12:07:05 -0300
Message-ID: <20261211150705.2915536-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211150705.2915536-1-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
before the wait returns, so a cleared connector-change bit comes
back. quiescing is private to this driver. init does not write it.

remove() sets the flag under notify_lock and drops the lock before
ucsi_unregister(). The handler stays up: completions still run, and
the connector number is masked off so ucsi_connector_change() is not
reached. The handler is removed next, which flushes kacpi_notify_wq,
and only then is the instance destroyed.

notify_lock publishes the flag to a handler already running. Holding
it across ucsi_unregister() deadlocks: that wait is completed by the
handler.

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v5:
  - Correct the Fixes: tag. 8243edf44152 introduced the remove order.
    f56de278e8ec kept it.

v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..9529613d1389 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,14 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * notify_lock publishes @quiescing to a handler already in progress.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals. @quiescing itself has to stay set afterwards:
+	 * ucsi_init() assigns ucsi->ntfy while that wait runs.
+	 */
+	struct mutex notify_lock;
+	bool quiescing;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,10 +298,20 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
 
+	/*
+	 * Keep command completions. Drop the connector number so
+	 * ucsi_connector_change() is not reached.
+	 */
+	if (ua->quiescing)
+		cci &= UCSI_CCI_BUSY | UCSI_CCI_ACK_COMPLETE |
+		       UCSI_CCI_COMMAND_COMPLETE;
+
 	ucsi_notify_common(ua->ucsi, cci);
 }
 
@@ -328,6 +347,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +386,14 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/* Leave the handler installed: unregister waits for its completions. */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->quiescing = true;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)
-- 
2.43.0

