Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232875;
	b=eECLCuqpxj6mhMduLbLlUFk22KS3irr8yhHAIZr40uluQemdkrw0RFigzsdjH12RpxGd
	 NOrM2Olh8sD0jdLmuf0hOb12nZB+oRfnRqMk+KM0tOygHqHcEW5RG34y6bkr+/BhxF+w7
	 pWkrgA8acQLH4QCdJfWh5aM0PaVYVjDDAzQ8/vCSGAI29HMwY3kCBBGjYx4pBCKuN/MpT
	 ERl9B0HanK3x8XetqGESFc/+CF5XM8MCOihdmG9HIxX8k4MocTf7LK4aG2F61qpA2Vg1D
	 TVe6EKRQlampFIjAOlPZy0nUNBo+4TV5e9zQKCuMB2T9ro2e0MLPnegiLX4VDOOgLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
	b=0Sjp8G9uc5xu4yLZHBpNf3edE1WAvi/ljsHnKpON+6VgTNEYsUlm7wYjJQ78o5ey3fmg
	 vl4j1OjzkBJWok5KnuzUacHRNwWekFmSXA7Vh3BnGCrcSmHvW8lESsSW3tZu4rm1Eh4DJ
	 Iw8gTrSE5+DHybZSKDT0/h23zKgNCB+EQZruZpoWfDL2LXMpjsPFBjz8/Jh/jgK3cnQp+
	 IA9nlXTXNXasS2TcbuWx4If3pt4c6oaI5WcYOjuwhKE3p3xPQzIce4ymM8p+KQf2cyv7v
	 1P6ZZrCzUuoazBMQZ1/LlWougT5rG/JjIU3uwVO6Lfzjo7V9iGqeLO/eGW7hPMI2xRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deWFqz55;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A36860A2604
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 17:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A36860A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deWFqz55
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso66562eec.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 09:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232874; x=1796837674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
        b=deWFqz55Y1HQGjLmzgxwCLlTzQweBlo2AbFcdg05YSJ/t7Yy53ISYGtNwoGIxHlyQb
         MayId1/0hb02KyJhhtJR1l5PGBLsuuL9fQP9ZoE0aqdUGH6/4Hly282Vv2hULCzd6+i+
         TYnq0Z5N+ykakZP1sCg5/OoZ7rjWheXz04CZ8JQl6C6A8gv+PRBX6FpSWMuLdY+0z+F2
         Z541EGHN35eDajR3WWyg5vAe+iF7QIdBo/aH+VGJpVEnAUIshY5rcQspjq9YjjkHY6uB
         orbxktHB10fzzTwoZFVCc3oUNLp7GGJFqqlCjvB8HvX+sxyHlSLI7J8QS7/ufVvLZ0FO
         jrhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232874; x=1796837674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAFr4QO6f09LRhYWPrAJ+Don+FpUr+oxyoRtnyWAmfs=;
        b=gMJpdF5bD/pn+lh79qWHDqayfJHN1GZ/L+DaaFruyEuLa7ASDP1DiEVk0hCd64GMrJ
         HEHLGwLFFRrzQYJNk4ng2ImVxz0qw7N2TFWNBGH5gMUTug5EXDDKdG2HcaotPkNDn4jN
         xQMvWX6HsslSefp+zuSCjUTPJ2OT4S530MzlsAHcFpcWiTL11iS6+c/5lobkky0dEfGf
         zkPTKTWnbM7ixJwVVDuKee6JQlZ9qNG4JzgorR+rbA7wJjtBqdL49/cfEmgIykZbY/Yk
         rvLCCjxVOQKhamk4iJkRv+XxzU3OQKvy+DKLxBq6jRgECyMfgjyjgXsqlomCUqxNDCmd
         8/ng==
X-Forwarded-Encrypted: i=1; AL+hErG3JNR8ekVQL9GH3U9h4guwWNnZ8vFEsRh8AYmTNgQgTP/PsrYQizy/iGttzN1KJ9XOUDzaeM6tyMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gqNWNBhm49ymUJAGgbYX0aTNnJCiCGVjqDm9yAghr7RQr+hMu
	n641TXrzjuEhVOpgb5VkMu4hDEMfieX5MrZM2jbyMD2bOIQCsSZ5YZ/x
X-Gm-Gg: AZFdTZcNAfMEK/b0TNCKqRklG8v99duuUZjeP1Yr9xRnYpdDdU8hcGl5agKnJQckZp4
	oD2eHcnmbPnqTd9kgWDHk/D5famW6HCmjKCbNIb8NYoW5Q6EN0Q71c9rEsvICZ/RaC6PDejSz7M
	yWmxazOf2tm2I9Xl2BewO/h09Nv74EBYjrgRbd/3sCuyHN9brqWArcp8BesjQv+ZXRv7GLHtLBw
	wUlOi4aaYEvruaimnadPFnlWuYR5tDlw0jczcWz3Hlohb/J8UuhwdUYlYPjqrdeqB2NBh+9TdBL
	Bhme37Z8KQUe7qNPzBzWPldYr3giKvAH8xj+E0czBnDOBM74H34WnkN+GS215R8+cP5ZElDx01I
	hPvqKutXKhtULl9KQsimzMqg6DRMbgiJ1o/y0dsW6xXB8TZqJS3ZzT90cPI+o9p/PvtanSnkcNm
	9bgA7ZCO/5tVW3eXOppFom2YZ9zqIP+jce5bPziqdU5tzA/BgwTw1iw7ej7Ntz/tU1zgvsWWwt/
	/IETKcMgRWhTci5FMFcnyKjYZ9CciXEM/VAsvKj+3aHp0fCljsipJkRleTC2kr2psgkXHe0nbBO
	rYlFDGtYYFg1bkrNH42AaJGHuEgkrCouphUXL3LjzcGG5mU=
X-Received: by 2002:a05:7300:a228:b0:386:6685:1492 with SMTP id 5a478bee46e88-386668523cfmr39814664eec.12.1796232873407;
        Wed, 02 Dec 2026 09:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm102804968eec.1.2026.12.02.09.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:34:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: rt1719: unregister the port on probe error
Date: Thu,  3 Dec 2026 00:34:27 +0700
Message-Id: <20261202173427.3634324-1-congnt264@gmail.com>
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

If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
error path puts the role switch but never unregisters the typec port,
or a partner that rt1719_init_attach_state() may have registered.

Unregister the partner and the port in the error path.

Cc: stable@vger.kernel.org
Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Add Cc: stable (Heikki Krogerus).

 drivers/usb/typec/rt1719.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..6e1049167188 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
 	ret = rt1719_init_attach_state(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	ret = rt1719_irq_init(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init irq\n");
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	fwnode_handle_put(fwnode);
@@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
 
 	return 0;
 
+err_unreg_port:
+	typec_unregister_partner(data->partner);
+	typec_unregister_port(data->port);
 err_role_put:
 	usb_role_switch_put(data->role_sw);
 err_fwnode_put:
-- 
2.25.1

