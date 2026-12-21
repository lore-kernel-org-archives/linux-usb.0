Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859887;
	b=mlvV9HnZJpuOZRrwWWntTCBY4UTttS05BH9UfeWa1dNgXVtyyyG9jfsMwEspyCYYT5eY
	 IAMQfhlRhVIHj84pMHffqmHUsYxLmDALGO3qxgCBvoxQlxci5a0bON/s98//RuUwgTypT
	 hepyvIYSLSKjx8Y9/TtOyKx9Xf30hBDPXrh08WtnFT2/AtZSf+uqNlquu7kZWrl8X/6iS
	 AE8TqJjkA+Xw1W1dt0eaOp++1rywN9WAGe2q5Pqz9ySWNb7rAb6j/JydkThcB5fgn0P9k
	 y/uSFSexEDTVuyjXC7RoiQ3CCvWxULFeU41yySZbMXOOw8Fhmzk08QQuHnNMUTa4jQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=q6NLy7zHqaHLz9+EubaKEyimJHFxeN6f/nUjcqHblC0=;
	b=02K9xzwQvKO7ZXmk41dOTBCJwEx0hOgqEmWcpgZeeh5zCnOegCVto8djuXhjHRMeaqvh
	 SB+ZKRykFf01WUNGJN83yCYsVUiPlGbvdvC7o7jWypY5nAUROTdxBm8u7ftU92I0gXZ6C
	 O7mLGYspK/rnXTNJsC+v5/lz301roFiALqeZnr0X7G1H9XrnPEG0NVgdJeZhV+aaN3dCN
	 SNu5xe7x1jKRdN8QTDqRhhkFB3tM7seUB8ZAR2CIuldCVCcU8HcWtVdWzQNip6loew8Al
	 a0oi/7h5DSCFzX2WZ5gWLhNgPYfauGU8PvFGED55FjaJa5iXZV6wNteyf52xp4rffBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3MkiMHX;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5530C606A682
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 13:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5530C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3MkiMHX
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso2641741e87.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 05:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859884; x=1798464684; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q6NLy7zHqaHLz9+EubaKEyimJHFxeN6f/nUjcqHblC0=;
        b=o3MkiMHXk+WY4/SndDw3pO5K0b2plqyaeRzdDGJS2RCdW1PCMfODwJLsoVWON2BpLG
         kY4GndL01pLS5a/QTAEGmtNaXacIt3iPXFgC1+ru7ho7nWNNglnydf9EVHPLTjYZ0l0A
         cq1RbfBqwA6B1bGtDN0fB9DTZaF9/KXeAQHO/yPjSodx7Sw7UUdOIuuv2v6GAIOvhMil
         48nKWn+M9xi4E+D/kSW5rTGybvoJFmTgD9xXH11OG0XVRIPnR7tFv46OLidux4I9HJS1
         s48UGPbFdY4dhttZpljvBjvZOiBKASVwkwHSDWbtrPkhEcl/JTTwbh9GrzDNeI1R6bK8
         lXKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859884; x=1798464684;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q6NLy7zHqaHLz9+EubaKEyimJHFxeN6f/nUjcqHblC0=;
        b=lQN5m7nJ3l2YRCNaOWLoYVLWtoK1tUZ6VojTEqiIY8aJEkgkDfstrVpOkNz7y9rrfQ
         wOQSp5jiO7qh/j1z/6CjcI9oszSkn8S/XlLgOCFiIg/rU0T2NZ82QI+Kb5WrgSqK66UF
         e0Y0KfVNsr20w8wrgIp5Wz6sU9EVDdIXXOiyOoLXo45XHXhQYxbC5FtU3yyIvc/ByYAM
         0Wx5k98ZhX+ygkvU+CghNujlxRsM3mHbS3QjkU5hqHet0wW0EmW0HjuTcCsJr1lit6qq
         /K/TS9vSjAQlnqI3Kp+GvqdRXdgYpaRxC/5CCDdzZaU0wib9zG0Zu83dXho9EvWKg5Zs
         GIqg==
X-Forwarded-Encrypted: i=1; AL+hErEMzcVuTohPOJkeBlUypfb3XOpLOta9eE+5bP6DkmlRj2rT2Dj99wMHoAhbHWKq/9N/uWNx53ZDfcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhCk/ZMfhASROW3EBX8siESw4wSh2vt8IzeTdGVT9nNl3zVCie
	numZFqXJRZ10OtdVqjIST+sfOZyNEc+Hc5b+ysxCCCE29tZInyNyXfvLzyQImLol
X-Gm-Gg: AZFdTZdKrr83KleoNr8E3qxFj+4OPT9ltZLu6yCIgQlgzJdyLOz02trAj2K6OacgPiD
	DyW/pb05RvIEKzqScd8qyRFi66gjYoi++nwZnJmBuGL5xXxoL93z7ketdli0iexpErB5l94KeFP
	/znDR4/3EU7l8W3A81i9j0fz4oV28u3qnuKmJ8meaCLsdXOPrbNZPOTrzTXtmSivhEnlG8PTqop
	douuiMzwrXtl4uBrVC5/Q50MfhUPvyuXBJhVA/dw9tlDLEQlaePAUZcUs6Ei73e292Bp5ArBq5P
	pW0RmsUe35FMBg5JJSUWMj/08mq634cPp9gmaPLher0g7jW79sbliNG5P++eTrxuUIQpKdDZ3/X
	cfPhVN7aSMTT6RaMQg30cAUhzK5Sur719o9ArO9dTgxM5GVku47ddABlFCQyJtLbRhfCocIHuWR
	rYUyyhNzDsK5GtjeGBIM2/0/GZw+gv2TctUyokID7TNY2wu8pjovLrzziUGdney4WF8OjVab8VX
	dDZukY/zl9/Hda4brkV7Swqyt+ABcJbUzW5o2tu83+NhLVFLYFUUqUYVzoJSd9kIdsvLJ9gcn+B
	76pRy4B3Y11ljzHihuIf8fifbWiUWdhKRw7JCoFGo2NcLOk45mjN298scH4=
X-Received: by 2002:a05:6512:39d1:b0:5c5:7e7d:a8fc with SMTP id 2adb3069b0e04-5c580a7f76emr1281732e87.50.1797859884170;
        Mon, 21 Dec 2026 05:31:24 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5869dfe4csm1113931e87.39.2026.12.21.05.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:31:23 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Mon, 21 Dec 2026 14:31:02 +0100
Subject: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below
 SuperSpeed
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3UCThaJXKS7i96lfaCqJSkG8e
 6NdzjDMgcSoTGiKA5G7Jv2EDPZRQCYfRhrtM8M9XWmds+btNRihVOLp+6qskdMlctDvvXkhcEX
 7l2nrZsp6DXCeP9DAwThtAAAA
X-Change-ID: 20261221-main-cec7caead769
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hayes Wang <hayeswang@realtek.com>, netdev@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859883; l=2564;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=OOcC3ULX7nXCOkXGAIKqr+gw2FZ+Jk2iiHIzWEvF0Co=;
 b=44ytRmpIuP1TJzoJyNrbVtVlxMmVLtXWl+r5uhDA8yDlkbG1jXbm/RzbM/UKnRPWOllOudPuL
 x/xPF09Dtp+A766iq0N49/TuPPOx2IXzsaPWFtMA/ApBSc+1qpq/oKx
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=

rtl8152_open() allocates RTL8152_MAX_RX receive aggregation buffers of
rx_buf_sz each. For the RTL8156 and RTL8156B that is 48 KiB, an order-4
allocation, above PAGE_ALLOC_COSTLY_ORDER. On a small system with
fragmented memory it fails quickly, open returns -ENOMEM and the link
never comes up.

Behind a USB 2.0 host the larger aggregation buffer brings nothing, and
commit f91a50d8b51b ("r8152: limit the RX buffer size of RTL8153A for
USB 2.0") already uses a smaller buffer there for the RTL8153A. Use
32 KiB for the RTL8156 family below SuperSpeed. That is order 3, which
the page allocator does not treat as costly, and it still holds a
full-size jumbo frame (the RTL8156B accepts an MTU of up to 16362).

Found on a Powkiddy A12 (RK3128, 256 MiB, EHCI only) with an RTL8156B
on 7.1: after a system update NetworkManager failed to bring eth0 up
with "Cannot allocate memory", and the link stayed down until the
adapter was replugged. Fragmenting memory from userspace triggered the
same failure there. On 7.3 I could not trigger it that way, so the
32 KiB size was tested for normal operation only: link up, repeated
down/up with memory fragmented, and traffic at MTU 16362.

Fixes: 195aae321c82 ("r8152: support new chips")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/net/usb/r8152.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c..6409b6be9 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -9801,7 +9801,10 @@ static int rtl_ops_init(struct r8152 *tp)
 		ops->hw_phy_cfg		= r8156_hw_phy_cfg;
 		ops->autosuspend_en	= rtl8156_runtime_enable;
 		ops->change_mtu		= rtl8156_change_mtu;
-		tp->rx_buf_sz		= 48 * 1024;
+		if (tp->udev->speed < USB_SPEED_SUPER)
+			tp->rx_buf_sz	= 32 * 1024;
+		else
+			tp->rx_buf_sz	= 48 * 1024;
 		tp->support_2500full	= 1;
 		r8152_desc_init(tp);
 		break;
@@ -9826,7 +9829,10 @@ static int rtl_ops_init(struct r8152 *tp)
 		ops->hw_phy_cfg		= r8156b_hw_phy_cfg;
 		ops->autosuspend_en	= rtl8156_runtime_enable;
 		ops->change_mtu		= rtl8156_change_mtu;
-		tp->rx_buf_sz		= 48 * 1024;
+		if (tp->udev->speed < USB_SPEED_SUPER)
+			tp->rx_buf_sz	= 32 * 1024;
+		else
+			tp->rx_buf_sz	= 48 * 1024;
 		r8152_desc_init(tp);
 		break;
 

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261221-main-cec7caead769

Best regards,
--  
Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>

