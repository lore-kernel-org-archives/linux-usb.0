Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354069;
	b=Jn6PQAsa+GTY03kgCoULqcd6A3OuAkivEq3xCXbfE98H/46Lk4XJoiDdULIxzoFoy50f
	 /eSOyKiFF2xCrpTzSq8gxsfCRt/LIQCegyitTqfEYCk6G0N67oqARfdxyfD1oVRsFGN5z
	 3qqLL5HEsfxmmduvTWct+5N1oUDMPwJb2rSD84lJXCMMt301NPIxWWzvgiHsM+5/mRLAd
	 uuXSlW1t+iPRRojJx8fZTNgzehggl5rOzSeLs068hhtS/g24NKSdfZX9EO9Hq0phpAFoh
	 LrAgRt1mZKr8+luldyCLCwKYpRB3zGW4cgdxZcL9ScIJlA68GbWxmQjGbcbouv9A7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
	b=N6NuA30G3Tv9zPcytbTNjbtRCKjC9QcIIlZxEwGhGwADcZ3WkV4Lz5fwIKrOE/MPBbNX
	 l/n910T8HyEDrjTy87Wu3m5qdZWwYlzppeZVQHR3p9bBrGwPqkC8Yd1sIBaw7xWUnOBpF
	 zRIZGT+lbcSMGu8/Fjmb73QAVJ+dXf0y39jzlqb9zv4ZR74sta4zp5dv1PzpG02acx58A
	 pWp+y2XJguNR/OBuX+tsW2pNrdjTsfEXEU0uuoors2q1Fpt1MY1lxJa4ZRo8XX7a9EgrR
	 St7hlifva7zWSXVOISPVR0SdVrE+o5v82rYwIIrN5CPbKICvs6dMHe1wyDKVgdi8S8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Emxnz3/r";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEBD606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Emxnz3/r
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so851087a91.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 09:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354068; x=1797958868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
        b=Emxnz3/r4iAlH5THfeynP9Ud5hMmVI0guF1W34pCDG3A2o6d9kiABkP39L8q3m9Uk2
         qMIXNtERZuZSS99BsN9YuvvvNFuoRoyDtiTRWBMOl/5g+ft1zzOez6UiR96AKwH9nkYj
         +Kd5M9MeD6QrkGhGtqN/Zt2eOqdHP1AUJMN9I5sGhfOAnB4xCXAZBtzjjWjgUTazjFEb
         KdoQKtVoMZ4V6yfgB2aye7tzm/TxD+jXRTcMXiGbQiMXrufeQoU2aUtEWRbOS43bD3QM
         ENqlURZEj2MsOHxGLFfR8ZNBk77vbYvoraspH39kcyS7o5NEBYQI14cxwtFtVMCu23xV
         ZvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354068; x=1797958868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
        b=f+NvO3qzC4XRG29jjlYhn+yEQtx+4Wkwoq7ekGiyaAGrhsvry3ooLXriWGmSI0Tpo8
         I6q4+wkjJH4+AYBEJ5vzMjK3oSTk3AQiCBvLcUZPE/El+3BTj6xK1cCR+bHJAA2sKuFp
         5ttBsE/Qzk86glWKwtS8EKiqTjarf/uCNY+Dc4QJSdNsP46nwIzFqumSpyYzFVK50R9V
         MQ5Btdflu/IAAH9LcqhKP6vu/79ypCqs3i7/DuLZ89CcI5GGWxPehl85tFxfQlxBxp9h
         WR5omqxRo/HLViTHAYAUFrus4YUMylu/e/tRrtNf/N7t572kliBU771R6LGNyP7ml7vL
         nFrg==
X-Gm-Message-State: AB4q+uG0IN3qNR3BiUQqPnUZZEWMBTKhqtdNnhfohLKjLrqhLuLfeCag
	p+fmv/5NL19FrHtuvs/yn+nxZ4xByoBKpXBsMucj6FjLSjeWMcIPwpDu
X-Gm-Gg: AZFdTZcPGR5GL3FGVHf6ArCWAuiZWyh0sMl2U805zQPbH+KM6NK/L1p7PdQdqEnHH+X
	I/YpHYj9wWgHPa+qCM+ZPE4Zk1T+zDYfZFzlRVlalYTxhxpnWIrA6Yo9g2gV6sZTK9JJTJXmZtO
	YLNu6X/7UXliMHD+O3Sr2i1uTwOx4h6tDZEoAZBPsodURmxQtT89uxux37QGS9xCJTKNGhllMUe
	JwhMwkuMyv9aCMloXh6m3JVuc/PMuBOEX7mlfldrdqoqUqnlzPeVTEN9bhlwCEV4GDdtKGMQya4
	7ayAkstMvJB5vjDdLuUg67+LMxlbjQYKcnm0Fl80ETOCQZxuCd/p8kCG/05ZPPZXa6DGmUho4/O
	m1UqLEg4mHeNApBhKHhJXKUQcyzkL/rLryoXfUTchHrlNvK7vZgySCKR83+Kbr46bXdiDacaBFD
	8RTJSmPOfX6J0n9nYcxNhtZe5KYkLbUcFalLODHIbN4ymTL6uZqPgSDYxzh3kL9DmwyZhs1ZJat
	KO2nU3IPHAQkVX8DfE5QB1EX0iBfELL+yHfTyd7iUsRdQ/ge/w3aI0GmKUmPyz1wESz9Ex5oHv+
	EX8RC1KLA6zW+TerI8mDVNASCT44WNfX6Qv0TbGYhtabxtqHeX8MHc0yyxIu5TWNmiP8G4B+4NQ
	=
X-Received: by 2002:a17:90b:3b82:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b946175751mr110995a91.26.1797354068313;
        Tue, 15 Dec 2026 09:01:08 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm5128758a91.8.2026.12.15.09.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:01:07 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Subject: [PATCH] usb: dwc3: gadget: clarify event buffer handling
Date: Tue, 15 Dec 2026 22:30:53 +0530
Message-ID: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Document that 4-byte event processing and ring-wrap behaviour.
The current gadget driver does not use Event Data TRBs.

Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
---
 drivers/usb/dwc3/gadget.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550f5..18c959a20646 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4671,16 +4671,13 @@ static irqreturn_t dwc3_process_event_buf(struct dwc3_event_buffer *evt)
 		dwc3_process_event_entry(dwc, &event);
 
 		/*
-		 * FIXME we wrap around correctly to the next entry as
-		 * almost all entries are 4 bytes in size. There is one
-		 * entry which has 12 bytes which is a regular entry
-		 * followed by 8 bytes data. ATM I don't know how
-		 * things are organized if we get next to the a
-		 * boundary so I worry about that once we try to handle
-		 * that.
+		 * Gadget events are 4-byte words. This driver does not use
+		 * Event Data TRBs, which produce 12-byte event records.
+		 * dwc3_check_event_buf() handles copying data across the ring
+		 * boundary before this loop processes it.
 		 */
-		evt->lpos = (evt->lpos + 4) % evt->length;
-		left -= 4;
+		evt->lpos = (evt->lpos + sizeof(event.raw)) % evt->length;
+		left -= sizeof(event.raw);
 	}
 
 	evt->count = 0;
-- 
2.47.3

