Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201584;
	b=cvhLk9wfXqKmt+VxRBryEoqHPMeWOb3DV/79gon1CTVF+NUre27TSha4QYQjDFthoKTC
	 B9C6ilxb8LXpk7RkjOG9NWAyrvhEnIJ9iUxcXTbEqnkX0e4F1MX7dAz63x3XID93BI23N
	 gy+J671mREaHidas1/6ccT5aK0x1MIEHm5OikPiwwIEyb6St7GAJzTETWha0jURdcYy3T
	 4R3z+3qtVwhfhkzRoPqIuDUx16vkByImOZqvIDcIxGyTT1UxGf27uz3A8mKTxHw8/4yzV
	 6heweWTyOJYeUlvQyri2Cji6CCI5JeuEKIt29rQBmPG82Hnbu7KKqNd6mMF8VNDZ0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
	b=43y3hyhqkSs0ki74Wo51KmTpkWzW4EZKSuTPHaQuF11Tjbk6hBuYxehRRjg/rAJrrGKz
	 Qwz2EgCwZIX3Tg+VsI9UioLY6hu9sVBBjOXUWTMMXl2j3oAubPH8YqGB2rcttC+E1yyFL
	 aM0boo7krfVCjtpYuZv7PWzl6dGpOPWHZ0rKRn/SURmYdOiNqP9Y0N7HeuwgpWn8WKIPO
	 VP4UashT/DrGhGFpqA7HeP38olrSfk7einLmAZPFozgEQEZ0NgmHLcW7XK2DVgekbUpII
	 T/yuyVi8w5THh5NShtKVwihoA/HVxQujjPxdKaMnafqK5huu0sTfnwwNrED9wFbO/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8fUFSV;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440D7606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8fUFSV
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f715bcb8fcso21872985ad.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 04:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201583; x=1798806383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
        b=bg8fUFSVY+oSQ9nfXs/COh/XNBknMQQubwpKePbappMk5KBFjsMd99M7qEKV8IN8uM
         ZNPWtm63TLq+cdwnEMSdUsixs5/qqgNnWTqWRZllPPdt9zXHiYZyGKjv5QKKfJRMxYcZ
         DpunuQRQkJlxjtWau4d8BduiNDD78Oieh4AGsUgAj5FHxhE0sAYbueZGtkMBUjQ8n1fb
         cBYgqU1C3nVPVkaO0ELU6UGi7Bu4sXjBqV2LCS3EIRNNNJCzPAq8Q+DnBUSVqG4rutrJ
         MkhjUbT82yowi7UXSisEikaIhU5loQfw8ZqvjHkloos8uxn6ecI00IxPDA5duUn8UctP
         l8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201583; x=1798806383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwLlgvHNtVgy1roIWHM4USYLEsWDJupy6dBudrTa+3g=;
        b=dqNodocVPCCfjQJI/mFOS+E4XF476vV207v+bTAgq5GVXDuO53GPIyTBTfsjNtxStg
         TsaTnoO2pI4R293Ykx5LRn0x0e7F/Gst35qm6aE+Emc/UY1EDRP4dpLYyLrDjYsXyBg9
         /mbCEEgt8Lvl+nppcpFQEJsNGmEQ5gsSZeu2E8BwQYRD1dIN0vJeXwe5B4vI5hrKP/w7
         vWw/f+jcF9pni6Sn4zVK17HwVg98qNGnREZGdsvdwsd4kgkzmhluJ7NWZDskcCLRYE2q
         Yt8CDuD6EuqwRmqI7UF53BzZLvoz4ioIko2knOSDyVNDwbLsa2uhAE8WVyNh2h8XNTuA
         IkCA==
X-Gm-Message-State: AB4q+uEWqp7rXjhUVeP2DnSMX2qZgB1gyo1hy1FO1REoKWySOBBp2FqN
	nBlO/QrQSFe8Ro/ROzIjP1w7RXiL2OLySL2NzTLaj3A70n0iMzRb8REgtpf6Ia7J
X-Gm-Gg: AZFdTZduQu0YOUhN+7SxVfldu8Yqd8CBpfpiDWzR+8RPqSfIf5oT1VSOPafx+PGoST3
	jXEbEp2OWB0x4UleTJwrsGYgPgVHXDGbXk20dNS4vwEioZWNCfz4phc0gWJz8I6S/u3WxzJ7gEa
	8HFu0W70EhswOjjyfewdvyUG2LLxrfy0A/0zoAsjQX3fUthaAOeXGhX4ZhK1ipY7nx73sNeuqgq
	2rYz1q+OXaYfiOB+oI7oe1O4Xb/YDpoZ82bcGA/nTgxCAzTDTT51BCHCHRX37WnuRoG5hMs+RBE
	i1a1jULkCIfly9G67EGeuih1ZFAJIc95k56Y5wqllELWzpbm6Kp6DUFP3SuvsyvHE/Ur1o4qwM3
	3MJZYFxpqYurGTZ9DmJTZbav54h/o2nu7WUa1KIKXP+OVxCCW+Z1nwVepv1mLJ/8R+a70KF8EzT
	k2epIhm6lvKKgZ3wkgr9OMfZtikC5FXJI6bM+V7UUQ5KvsEY2llRkOOlJNxWZkSnXz7WVVNUeSl
	pDt9pivCGEqANKBx9ay6cbAA6PGQkowptYAJVIrLU4I9RrV5+G85ZKpFk+4TWHFSNhqnsVG7FbB
	rA1VbielbFoEJdiyRP4FjNfjHdCpmJtsskdVlIopqrPmk8CzVgRxTkogrraZnCIsysI=
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr101513975ad.36.1798201583526;
        Fri, 25 Dec 2026 04:26:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm14951060b3a.8.2026.12.25.04.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:26:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: typec: hd3ss3220: put role switch on probe error
Date: Fri, 25 Dec 2026 19:26:16 +0700
Message-Id: <20261225122617.918250-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hd3ss3220_probe() acquires hd3ss3220->role_sw before looking up the
optional vbus regulator and ID GPIO IRQ. If any of those lookups or the
IRQ request fails, the error paths jump to err_put_fwnode and leak the
role switch reference.

Jump to err_put_role instead so hd3ss3220->role_sw is released on those
error paths.

Fixes: f8d2bf7c0c5d ("usb: typec: hd3ss3220: Enable VBUS based on ID pin state")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/hd3ss3220.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index e8b93da9f491..baa2d44a5c12 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -453,7 +453,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 	if (IS_ERR(vbus) && vbus != ERR_PTR(-ENODEV)) {
 		ret = PTR_ERR(vbus);
 		dev_err(hd3ss3220->dev, "failed to get vbus: %d", ret);
-		goto err_put_fwnode;
+		goto err_put_role;
 	}
 
 	hd3ss3220->vbus = (vbus == ERR_PTR(-ENODEV) ? NULL : vbus);
@@ -464,7 +464,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 							      GPIOD_IN);
 		if (IS_ERR(hd3ss3220->id_gpiod)) {
 			ret = PTR_ERR(hd3ss3220->id_gpiod);
-			goto err_put_fwnode;
+			goto err_put_role;
 		}
 	}
 
@@ -475,7 +475,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 			dev_err(hd3ss3220->dev,
 				"failed to get ID gpio: %d\n",
 				hd3ss3220->id_irq);
-			goto err_put_fwnode;
+			goto err_put_role;
 		}
 
 		ret = devm_request_threaded_irq(hd3ss3220->dev,
@@ -485,7 +485,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 						IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
 						dev_name(hd3ss3220->dev), hd3ss3220);
 		if (ret < 0)
-			goto err_put_fwnode;
+			goto err_put_role;
 	}
 
 	typec_cap.prefer_role = TYPEC_NO_PREFERRED_ROLE;
-- 
2.25.1

