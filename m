Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772677;
	b=qiMO2H9Xi7OznEQNI2QQ+AsZ+yjMnJ4j4XPxwSmBLlbHXFnTYc0QxMaAH9FqEu0DFUDq
	 eqLwkJuN7bKLL5M1Dy+r89gYIp6uvJhKICpMtwHFKAnkDOQOsjLIrkl7LiJBKnMCFSA4h
	 bEIDo/BDI+2NvC8flfqV/ha5V2WzIkapYo22mKREwWUlcXuFswGu4TL0eFr+TqXjrD/KG
	 fPO1ItUrxXQs4jSjIvmVYN3wXMBUfD3hti5Ro+x3tuXv9B5Jaj57v32YfDjXvEtEKmCjT
	 D+aJNGDRfwtw95fPiFR/UzESzNAw0Xme+89YlmXiccwZpy2KEFPNqQiyTWsypwn2lIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
	b=tuT2AtL+5h4gLxpKw6sItLn01YJF2p7ybMr28x3eQPshfIYhViZY+Wwa5ddZ5a5iuujR
	 RqaevSARigy2bBwU9AhYchF5vJ6OVSaQ0MXkz6S06wFnNrCcI0jyhxU1b2qlRACJ+6ywf
	 3e8pqid6AC7uPF8myXXlI3I/XNBBbhCUKmNco+d06KxiulXgkYeN5CjTZr+HsD2cP+FG9
	 8NfEHsLB69dIhGGpkmTeXibWgrQ8EGmJG1zgYCt1LoJjWJ8yLavfYuaox0Sd/U3cRkaH1
	 QAhr1+7eTyJGdsX+zv4pdE6lZ7jevVuDfrTAUh02+GpS1kBZ4feMq2En+rk4h/JWD8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3AD606A336
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3AD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso52034c88.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 15:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772676; x=1797377476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=OrZFW+1Skl+BLslzlimIS9m+YVO0btGZJg6jKYGmhjSqjVMjvbk5j7DiYvX/zdrc9t
         R3wKLdjhCY5ogOnxpg+wtgCYSANCT8GxWYMFs2rXXcR76Sbe+jcGp5EiNhUwfSHW/Q8p
         AfmOvqGJGPD9Zo7SGZiEMRToNjSHCcMgBpV2ax0V1Y4j1fhPVKjYysyuWDgIDNMx7vsN
         Qfm8irG9z9VaJIowP2azN5nVa/XnrKC/hHkPHVhIhmdiYoo82/E1rPkKelyGNNOl3uFr
         sWnB1FVGpsuktcCfAS8NcE9dVM1+WVrQ46VQIWxLi5eZLsCYkoyz2gTpxKLiQnBUaqGy
         ATzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772676; x=1797377476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=TG1fZ3pXWPFik1OH2RDTogbhffBQ6yczfYJu/tWtOSkYgu/KUv4Py4GXqY8EngTwxQ
         PVAdMOzJfmesXZS/iF/xo6CgNfIPVghAxhXJ9j+5b3dIeSp8DS95hjqgXNNC56nZHpdK
         JVjjHQteylDn/xKBDZQkhG/ypTMhIs8BaPQEQCdAi2V7y2gUn/EvHHziWIT5lOh7m9Lf
         i/oXZeLgLb6Yf0ZEbglZDLpJZYEYoGoiS5hcWkfcdiavapxqXWASFisGBzismuPeZmCp
         LKr93fGWDgM7QiM4kPIC1zYarO3t01obDF/+eq8s2HH85PaVQ6HdiV2b6rsISXVTAhkh
         ckpg==
X-Gm-Message-State: APuU4Z+NYBn2/ehhPenbymgvVFqDtfLlFGl/yj67GWHX3bzJg5LFh+MZ
	YtHyQsa+YtgQcNnqlLzRj6K8Upxwb2bMILXaEx1+clAnEuyyeCuaXyIhlgbQfg==
X-Gm-Gg: AZFdTZesxcLpPcBZbw/cNA1FKbVCkkJjMJo5Lowgu+yzEyWmXbsu/5sySI8GqplfW/q
	jjURV88Sizv+q5WaaH8pOBJ6DJVfLHfAqtqvaT5edU/LzBDV9NRbgn3e2JQ6Dj+/CoC0CkgOFgu
	hn5dWcWM5xGBJH7Oakv0PJOolRaOBuaJc5KRC/wNT/MhNk8/kr8iFPmfDzQsR4YqmztNFtOOziC
	KoFVGRtx7fWyYYCkapDmjfNOYQUTXZdFGP4ikYWzIyk/q+Gu3Wi8xceAJEOpTQuq2hnmzqbe8xW
	RLpwWT95MKtJ8eYCo7lq4+Ib+DuJT38zKZFfxq/3SAbDG9mbUGrxUTVAUyf25xQqEsbzqqFvVnf
	dxAlirZv8gzk9jOEVMNsbsJyiXmII6MlIsxhZHCimtdCHXTOt07zh/WAYJCfgdMeoKbJk5O+pVS
	08zmmp+eX6crCI0l1DPL8rwdbjfrB5tjMEnT6hozPwgFeRDO04l/Qt4G6gWSqwExzRJ0Mm6o545
	yCW82BAvCRcTz3djurgRNW5RgG/ITymKTAlCBonhvLs6UCQqdUkFgmAcoPpmaiRdyXvkgRWNzOJ
	ogKVsuJSjcSVEA8tZsPC+WQGnJZxfHoU94e3FFnpMYki
X-Received: by 2002:a05:7022:b047:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5fe846b10mr570674c88.26.1796772675934;
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:09 -0300
Message-ID: <20261208233109.1134380-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
References: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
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
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..0b6602ce5aed 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,12 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * Orders notify against clearing UCSI_ENABLE_NTFY_CONNECTOR_CHANGE.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals.
+	 */
+	struct mutex notify_lock;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,6 +296,8 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
@@ -328,6 +337,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +376,18 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/*
+	 * ucsi_connector_change() bails out without touching the connector
+	 * array when this bit is clear. Leave the handler installed so
+	 * command completions still reach ucsi_unregister().
+	 */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->ucsi->ntfy &= ~UCSI_ENABLE_NTFY_CONNECTOR_CHANGE;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)
-- 
2.43.0

