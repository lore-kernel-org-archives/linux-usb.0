Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591128;
	b=dtFE6ZNDxlUhIBqyw1CuBboKNVKjuS+Iq1OMp/LAQYAVQPPy/jl8FRe13wLWn3NaOR9d
	 hFK1ZP20/0Fw5WsfUle3TSihp4di8C9byI+UtYvYTGCCz7zP+MPHXIWHwH01iQFxQ64Ox
	 WeIMVGGoBWjIs9VMD3Bw0wQKocnIorpxNHcgbWMX+zLkjT4lrD8Sp64C1Xhdjyoe83oMl
	 QSsiEezAR3Y9ESNqotScWGNE7VjY5dbOEvIjpghO3LK1F7pqun/qZ7P8dKirJwgWDRXAf
	 OX8yoKThzSeUzHG3EKZ8k38srhZCnZBi95od3NTGP06F3JOTb5NBAK7krnPjCXJaQKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
	b=Ti2yJl5mvi6rym/6dfMesgePzhob9/ztCZxd5qkJy2gk0u1Rfja3TpR5Px1h+yPD75Y+
	 gd5UUmLnkCEIlmlFq7xoQp+tMTKOUBZ/q+wyN/GFAIviSTMfdc5cpyLbgdcMzXR3+zamy
	 3aLKpFMx1S9CHVfehwI/aNfuFC0AWw/N0SR5EVJHdhJ5dMvY6OxAPI6vw99TBiv594hZf
	 dhpswNMkQFgA2JogI/gMrVA3ejTaWSBz1RWHYvg1NE+FzazI+SInbMMPdo71LUFNv2C04
	 ElcCQtEKmTHli2WemPO7yHnyzLX/QeZNgZuNmwMMR2aZxgsn3v2PRXwOnPSaa+xZznw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthies.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Qtp/gM56";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195AE606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthies.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qtp/gM56
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so3326498eec.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 16:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798591127; x=1799195927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
        b=Qtp/gM56fi54ypLdY9kcFmiTV38HlWDhWVi3mzWgDGruyu4ld0UdqzC4JHzmpy2SmK
         WW04+QzfS1dvn4XL9Hu/7JlvDajycftMLTCuYH6iUj973Qz4/IwLHAxBXxu1xrpit6UJ
         oAIABF7OIkVCe4y/9PAKRNTexRYxobKrolU9pMMhwOPHEoOXiaIyiFRGQjvbbjaI1IJW
         vcv7RuWt+BpL7xyVv/zm93Eap4R6rS2yKSd9hvKB4lLAdGRWUbZjaY70W6jZUso3D8yx
         sEZ1LJwjRbeOk4X7tgFvIL2nBe4Il9hnWvsHQl07O96PXDqGPgo8kc8KbWl5U9lTDBgH
         tLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591127; x=1799195927;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
        b=UsK5v8GbbWeAkGkoTdQwz/l0Dl688o6K9kx0riw0/NhJYURWumuYp78TXlxzuTplPQ
         f+WEc1nPcKBDQzBphYIV/rIaYrRBDoIRumdi4NkaGpl9Zgw+X8xHsr+ert5AUixF+dot
         uO0+g1U/hJODLHwE6veerWEIzOcRV0MHIBgDSIBZ8ldI5II8twKfC9EqnU4zPRTHgAjJ
         jvfGMKPGuVSFXnlGRVr7taI0pGHZIlNyMeNE6CMLnpD5zio8TI4SpHUOiFYaOGn1TjVd
         s5SYREt0HkdeJ/Jn0TJDE9MSofm9mVbapK5RsAHnCnxuaWDtcOTkK2rDvPhlVRA9pwzt
         dxqw==
X-Gm-Message-State: AB4q+uH0rOrC0CrlJmIsXzQCsKkjth1FI+t/fcimJJz+lbpVVt5mi9Ey
	tvF7+ENFkj5y5XCqcbLv0363CXq6uZ6HFZ2aJk7iZQps0mKjb74BSg5VtB4VVZdizWDFJbphSgc
	3BapJiA==
X-Received: from dyjh33.prod.google.com ([2002:a05:7300:5621:b0:389:abb2:79e9])
 (user=jthies job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:378:314:4042
 with SMTP id 5a478bee46e88-38b27893b4fmr38747122eec.14.1798591126471; Tue, 29
 Dec 2026 16:38:46 -0800 (PST)
Date: Wed, 30 Dec 2026 00:38:37 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230003837.2978776-1-jthies@google.com>
Subject: [PATCH v3] usb: typec: ucsi: Check connectors after enabling notifications
From: Jameson Thies <jthies@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Pengyu Luo <mitltlatltl@gmail.com>, 
	Zhendong Liu <yzddmr6@gmail.com>, Vladyslav Tymoshchuk <tvlad744@gmail.com>, 
	Jameson Thies <jthies@google.com>
Content-Type: text/plain; charset="UTF-8"

During ucsi_init(), the UCSI driver registers each connector and queries
its initial status before sending SET_NOTIFICATION_ENABLE to enable
connector change notifications. If a port's connection state changes
after its connector is registered but before notifications are enabled,
the event is lost and the port is left in a stale state.

Check the connection status of each connector again once notifications
are enabled, so a partner that was connected or removed in that window
is picked up.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Signed-off-by: Jameson Thies <jthies@google.com>
---
This takes the same approach as commit 5106dbab44fb ("usb: typec: ucsi:
Get connector status after enable notifications"), which was reverted
in commit 0dc580d4a651 so that other changes to this file could be
reverted. That commit moved the initial status read out of
ucsi_register_port(). This patch leaves port registration as it is and
only checks the connection again, so it is smaller but only picks up a
missed connect or disconnect.

Changes in v3:
 - Keep the order of ucsi_init() and check each connector again after
   notifications are enabled, instead of enabling notifications before
   the connectors are registered. This does not rely on the PPM keeping
   the change pending in CCI and drops the smp barriers.
 - Update the subject to match.
 - Rebase on usb-next.

Changes in v2:
 - Add Fixes: tag.
 - Gate early connector change events on ucsi->connector using
   smp_store_release()/smp_load_acquire() instead of ucsi->ntfy.
 - Set ucsi->ntfy right after enabling notifications.

 drivers/usb/typec/ucsi/ucsi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..9ae5366d298c 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2187,6 +2187,16 @@ static int ucsi_init(struct ucsi *ucsi)
 
 	ucsi->ntfy = ntfy;
 
+	/*
+	 * A connector may have changed after it was registered but before
+	 * notifications were enabled. Check each connector again.
+	 */
+	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+		mutex_lock(&connector[i].lock);
+		ucsi_check_connection(&connector[i]);
+		mutex_unlock(&connector[i].lock);
+	}
+
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
 	mutex_unlock(&ucsi->ppm_lock);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0.rc2.307.g244b56dba8-goog

