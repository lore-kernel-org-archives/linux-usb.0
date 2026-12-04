Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378950;
	b=Ur2qBvsJhCRwPoS2FU/a2KORAo7hiBuB8NHviqda2SuBCNGJ8/xOc0MVQC+ehMPlM7Y7
	 Zg1wHtGMAbUPEF8gVaXnS9ZzGiP2Qe41EXOQJTGJgpRO7t45tu0GxDdNdwZRmEvc4P0J1
	 EnPYZY3i3F0nmroThVgOjSg5hLZhn3DkLDkG6wXB7+RiLYiUhE3vpfP4SqAoUeks+ZEss
	 ZmanD4H84+ghR9XFlXLA/IVbyjmHuB/6jSY6pv+y/zXcTHLg3l+VC8Lh8KvV4ETHChIkK
	 bE8jEcpeNcdndMU55mPLMrlX7sbI9A7JoaJZ4OkOTHQqdkg6nxNuK3QZt+34xB59AMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
	b=ZKVkgK5iK9KS13CuaZM0wxAubuW6cVv3jJ7F47rq/McER6eVk5RIB7NIN2O3HeaymLTi
	 X3A+Xid9w1Tg0vvYxBOg2Zz+z+0Y76Tkix8UbqFR9xEl3htYa6Gcck4mOSNRRkkh8VWNu
	 UBL7eyl0unNzoQ03hKxLTYj/vA4Qe8urgVjw48/zLiEQziu2+SmO4UStvwqIJxattyVXE
	 aZDuhLVJnXlZvllnWQ3zzA2TsKUHkxP2B2LX+DFq/5URbEVp6yXO54UHcQ0E5n6tZpnNE
	 uMcbHbr2nUUylVYhqIKX1Byvd7AgiTeiYuUTP3zdsQv8lQxUqVynq+ebX9oPrDzeamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjVTt3W;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC2C606A32F
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 10:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjVTt3W
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so1228191eec.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 02:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378949; x=1796983749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
        b=xRjVTt3WKCJZS5Ky82XVGSnx6oJD0jGYTC4B2ZkErXXpS6JHBFDk3jt86bhX2TvRVS
         aa9NZIqG2XkPi6KLSQ5eTOUvrfaT5x66gPxuMKzCqyhBpIVezBdEYlFeb3aEEf7W9Uc+
         wAk0xGZAgCGZnHWGU06YrGpTPdWK5EpJZpO5tKrO5aCXgaAULsAfyClT0wjttBHvBuLE
         kEnL67/qforS47VmWrxNc9wTax08VWQcMFFM2XlKPnsBTkmKK0ovkAt7iTqsW0E1p3p3
         NnaLLPuDxbURnSyGEnKctDqkdEBFx+C/iaXJC5ZpuaWOk48nE2yXlzp8wpbJO1Y+Yuh1
         kbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378949; x=1796983749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
        b=gGjmOV1gJondM1F1D3jHB4bOiHUaiiK5UqbO0jfPQIw6US/Mwa2KlYBnYAnJPUHQhb
         fqGfJH/spiXTZYpRp9h4vBzuVJNNR01BWQw8pjDnoKH7hr8B9rM9TQHJP+/ymGLzmZ9b
         4b1pSpIvjcUkLCxaHPLfbRYDAwEOActlJDbKSlOR+KqApr5C+Bk8HIYBmpbrBk3QfXRq
         mBcu8z58D8/3jvEthzL0LE63AnkbHDqT+han93VUMIAxGVOk/yyMBj487QKFSmU2NFqY
         AS4o6CHGS6DYG4F0olQznA2/I9tfMVtaji7dNjt5RP3iQ41I9dg08TwKEb3BOO9685Re
         mj6A==
X-Forwarded-Encrypted: i=1; AL+hErFR6qSVNY0mzKD7IfCLeHewOzsvhaZU0xmgxEprHSfDzbmityIDwG1QC1YysYlI0yPSsZzLPdMbOdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S61jDaUVBo87VmpQ54ozVQD0hFmVVebhrDLODHXbN1XKy8iBk
	b2KCH2ssOmlESmWWSxsJD6PxvKdfWwfSCvqUGwiYsP5L8bWlmI7Z2Yby
X-Gm-Gg: AZFdTZd7Xj93Z6lnSixdpLhGNP3oUVzUlaodjopLe8yObIXf9vINXlUo8XG6I78+YmY
	8WCn0YFyJmXN7OSMFYPRrqDmeGDfoBU00LsRZl8SASCet3Fgk7NEjUQ4isUD5gBk+K5zyyw7hbx
	MBkvsyF47oSCR8ZD22n2eY07HVBud1fCU7cGQvJ2L2NqzsTNf+ygE83hLCdbb4uBOZ4sWSRaagg
	NCnqC7WAX9DGjrYsTOCHvzaNunpQvKt7rOrTAYQWrSYjDvr0MYQXWdqk2nCSj81d3D4lEmaRfya
	2FKcojTrHNUbZWOmsN7LSBkWMsOhdrHSvMZFcq6pAU/34uUUvq4HjWREXDjWBISWMgSheDzrLAX
	qA5NFGua2fMtW40QaPk9+/XAsKTJSj3QTvD2HChYSRYXHOvk3xYZekz8OE4oyCzy0qTEH4ITTvF
	79qDFxivyCRQzDcFP0TqfSjudzC0i8ew2a5pOx5kCvKaglJ1+yJaRAkH+uNKJp0fbi1L3XrXI8O
	t5+9VY2+8rH4yD5FgSPwFVu64BsmWoFhvZEaPt6EtPD/6oPgSEnZ/17VTtih20jGcZLQtV7SuPg
	agee6VTjwXsfZ+7hG1wj220aqYGe9AtkHxg5unUlwJqFJNVCEIDaTyOSfG6WoNDPUtrkDHlk31x
	7ZOGsBeLzR60yukJ+Ss7KxPwI374yjkNdjkDXmbtNriCyazVVPxKhfGSiNK51ZwVsb5KPJQ==
X-Received: by 2002:a05:693c:881b:10b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3875211c1a9mr1731377eec.24.1796378948852;
        Fri, 04 Dec 2026 02:09:08 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm6358648eec.15.2026.12.04.02.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:09:08 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: tcpci_rt1711h: unmask alerts before registering the port
Date: Fri,  4 Dec 2026 07:08:47 -0300
Message-ID: <20261204100847.45323-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

rt1711h_probe() masks all alerts before tcpci_register_port() and only
writes the real mask after devm_request_threaded_irq(). TCPM starts
looking for a partner several milliseconds after the registration
returns.

The ET7304 (RT1715 compatible) does not latch a CC status change in
TCPC_ALERT while its mask bit is clear, and setting the bit later does
not bring it back. If the partner shows up before the mask is written,
CC_STATUS has the Rd but no alert is pending. TCPM stays in
SRC_UNATTACHED and VBUS stays off until the cable is replugged.

On a Radxa Cubie A7Z (Allwinner A733) with PREEMPT_RT, a source-only
port and a sink attached at boot, 6 of 12 boots ended like that. In each
of them the mask write finished after TCPM started driving Rp, and in
each of the other six it finished before. With this change 0 of 12
failed.

Write the mask right before the registration, so the setup before it
still runs masked, and drop the write after the interrupt request. The
interrupt is still requested after the registration. It is level
triggered, so an alert raised in between is handled once it is requested.

Fixes: d6b82dafd17d ("usb: typec: tcpci_rt1711h: Unmask alert interrupts to fix functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
v2: rebase on usb-testing, as Greg asked. The context in probe() changed
    (cable_comm_capable); the diff is otherwise the same.
    v1: https://lore.kernel.org/r/20261126195059.1139494-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/usb/typec/tcpm/tcpci_rt1711h.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_rt1711h.c b/drivers/usb/typec/tcpm/tcpci_rt1711h.c
index 0fc583077078..a5688876a06a 100644
--- a/drivers/usb/typec/tcpm/tcpci_rt1711h.c
+++ b/drivers/usb/typec/tcpm/tcpci_rt1711h.c
@@ -338,6 +338,15 @@ static int rt1711h_probe(struct i2c_client *client)
 	chip->data.set_vconn = rt1711h_set_vconn;
 	chip->data.start_drp_toggling = rt1711h_start_drp_toggling;
 	chip->data.cable_comm_capable = true;
+
+	/*
+	 * Unmask alerts before TCPM starts looking for a partner. The ET7304
+	 * does not latch CC changes in ALERT while its mask bit is clear.
+	 */
+	ret = rt1711h_write16(chip, TCPC_ALERT_MASK, alert_mask);
+	if (ret < 0)
+		return ret;
+
 	chip->tcpci = tcpci_register_port(chip->dev, &chip->data);
 	if (IS_ERR_OR_NULL(chip->tcpci))
 		return PTR_ERR(chip->tcpci);
@@ -353,11 +362,6 @@ static int rt1711h_probe(struct i2c_client *client)
 	if (ret < 0)
 		return ret;
 
-	/* Enable alert interrupts */
-	ret = rt1711h_write16(chip, TCPC_ALERT_MASK, alert_mask);
-	if (ret < 0)
-		return ret;
-
 	enable_irq_wake(client->irq);
 
 	return 0;
-- 
2.43.0

