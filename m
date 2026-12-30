Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643366;
	b=4LyG33dFQJTmm0exDrND+6QhQbz49J2wJMyo8sXlkeoOP4z3MUVry4FyiaG7lkF1bszZ
	 P94P4Nb1OqsUmc4ZT4vuJcsRGuRnTZNLO0HHLq3K8d5SmBmpV7qv2vFWLavnUOFB4op/W
	 +4FkNC59uNgZTazBkjD4Vvoo5u0LrzkPPhjmgNGlV/UcWXmNhaEtslCb7M9rGO3gpz41o
	 ZeBh/iutdw5EAD2JBhjCsZpO61L6Mmv791vcCen5doRVFNX9Q7qi4hymKq8Yk6JbRI47W
	 x2Z7EOifEo0QENUDQ52bkoUPssIEfyf6PjZmWmr+lsr8dxsQ6PqeUpfzZkon6xFHRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3a3a8RARrE9ZLuZaaFLe/RAjfD97SuQMKffBDcqbSjY=;
	b=USduDD8dr4OTW6FgD50BUpvRxSlw93C3IQbVzvPFrmMshQY9myIyA3KgqmJdcEydDJ3E
	 +BCYw4ub4GBrW3qS903v35YZIvu+7vTJR2ueh6QtOZXfCq+qETxQU6O7tifNS3sXmWpsA
	 sq9OeBUfCK2Ot00gebLtwKVzvbfRgOX1ys+WwcYpbO0xRVsgqoH08EbaCiFSFu/2k29YU
	 smvr0YdqtvdoGxic3bRf7AVMr7m9vKQPdAOIOoRcq5CNYm4npzCcGsy7J3Z37QLD12Ig8
	 G38S7cajQU6JjZJf/nyJZNC26fSeztEjuczPxK9W6tVeFPzAW+wvE32Bj21lg+4YoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8XW2Nsk;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06EE606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8XW2Nsk
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so3573772b3a.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643365; x=1799248165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3a3a8RARrE9ZLuZaaFLe/RAjfD97SuQMKffBDcqbSjY=;
        b=q8XW2Nsk0Apgyyis2Qx3/inYlREgB7ktFlQWd7GWUWk3xUAQd3DlaZQSnf6ggPCE5W
         rVwp5ufgLru4MEh4J/NEA+CX15CzrmH47Mp29jr0lbUlFY5cCAkrXcUeRbwa5KYQ6JGS
         jX4Anzu5SP/YDPI43l6A/JxQCdmfJiSzuHtm/ck/2VSh/qM4Jyh5lTl3kWXxDozWVLbW
         pWQELtFXkiph+Rv8ZV7DB3pqIqRIYHfpl7tFqeMnHhTBhterDO7rmVgtNFVe6sRQFk1x
         4sj+EWZU8NhPz1rlPx+uTCGf1MwtPRwuNUWLp9KPPZZrRRrK3O+P3jVG9+veL3WFcKR5
         93EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643365; x=1799248165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3a3a8RARrE9ZLuZaaFLe/RAjfD97SuQMKffBDcqbSjY=;
        b=DN0AxVSuf5Y5ZGNR6hQQga4NFY1jUzxwe95dMf6wJ/6LV54bVI5IgkpdGZNbwxmoSD
         ZSFrnrBA4L7sitAEbYYu+WwKIBQSgtx09ZhI4GXAP0hBjaDHNlKfGhol8s0Mnf4pN9Vn
         c3CL/W9P9WkQUrmv4OHG75H01HBBuyh3FUjkMaNtlsSRHEDQaDNQbz33zynXe/fv3uBm
         qOf375mpNTXtj5tVfYQsQ0HIWDvuUvmRlsnMxmZMtWg5r6ttmii0AjLu5YTXipCwZeA9
         BLaQX2s9BsIrGtkrDP5gAhZZlNbVxmDa66m4wDJALG6gozgZV6Hs0iTHG8GMOFOFmOtL
         EXYQ==
X-Gm-Message-State: AB4q+uH6S58zopP903KiL7ONVM2yUkKLMbKxAzulWRk+z3WTVDAcBO0p
	iorg8O9xJmrwmVHaXr8fQ2nvZ9+CPsHyN9ORZB33YHlEANuoaipZxzhPnEVa
X-Gm-Gg: AZFdTZdk6mHy6RXF44YVwPvCNW9bBtZIsbsrgDf8ksBPmvQ1TaYjJ5S2YrbEXXZhy0j
	07TiRjzGgr0+EMk0IECoSp3LkZOz0QGTlGgI5yV8yAi96+J3+n4gyhZ46/fDSPdHK1zTZY4A4Co
	dX63dhS0GIrEsC+X5uHfvL4a8vVDIM6O61KZInn9oYGU2eEJo5BJRWlnXg0AVx11HyXVNKO1UmT
	chzCLu1EHZbaKEM9JZiKaN65dQN5mCiR8KoZzUqtjEhJ1gfdkrn/EaBlM8eI9BzEh2JQUDOeDdP
	784o6I0sVmtHvUiEWthjSRPwODROkbOfaJY8ttXwWGCwPZ7GSWDfCp96RcyMOoRtnewTbpZGeJr
	l1lD70isxqjSvBR4pvNCgvFxb33m4EPyiJW0xIl/tpn4bwA99Kad8rirqpH/f1Um5zRMarECoa4
	Zr2DrndoURQvo/VNj4pALuTQ86NtKpx3Ci8T3cqNrEYiTMUl3EUeuuXTdIQo5Ap5O+CdvJhjwEs
	jxb0VgayB+N+vS3yUr00m5n7uKWUeg7tgdOvwJJ50Jc3t4DKxz+W/sE94z6RYJjEXMOZOliowgI
	5vp9jcMoWuDM3hO4WogQcXiAPhTcWX+/huNGz9ji1B5lo7zeFpDQnsP/tTPUBodpc52kGU0aJIz
	XYe/KbOlP6bXc5ng=
X-Received: by 2002:a17:90a:e7ce:b0:3bb:ae46:1297 with SMTP id 98e67ed59e1d1-3bbbb7c1e84mr19223605a91.54.1798643364738;
        Wed, 30 Dec 2026 07:09:24 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c4bf:c632:cc61:87a3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm37699523a91.6.2026.12.30.07.09.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:09:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	xuanzheyu6@gmail.com
Subject: [PATCH] USB: usbsevseg: bound the sysfs text read
Date: Wed, 30 Dec 2026 23:09:18 +0800
Message-ID: <20261230150918.17894-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: Xuanzhe Yu <xuanzheyu6@gmail.com>

The text attribute can store a string that fills the display buffer. The
sysfs read uses an unrestricted string conversion, which requires a
terminator beyond a full buffer.

Bound the string conversion by the array size so the full display text
remains supported.

Our static analysis tool, currently under development, reported this
issue.

Fixes: eb86be5424d4 ("USB: Added driver for a Delcom USB 7-segment LED Display")
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Testing: Applied this patch alone and built the affected x86-64 object
with W=1 and sparse.
Hardware behavior was not tested.

 drivers/usb/misc/usbsevseg.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usbsevseg.c b/drivers/usb/misc/usbsevseg.c
index 89d25fcef..544de0003 100644
--- a/drivers/usb/misc/usbsevseg.c
+++ b/drivers/usb/misc/usbsevseg.c
@@ -167,7 +167,8 @@ static ssize_t text_show(struct device *dev,
 	struct usb_interface *intf = to_usb_interface(dev);
 	struct usb_sevsegdev *mydev = usb_get_intfdata(intf);
 
-	return sysfs_emit(buf, "%s\n", mydev->text);
+	return sysfs_emit(buf, "%.*s\n", (int)sizeof(mydev->text),
+			  mydev->text);
 }
 
 static ssize_t text_store(struct device *dev,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0

