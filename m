Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044220;
	b=07JwxG/GLuLQYh6veoYBy4gXXmuD0INsvXQb+yCjkBel23ivqGtMkBlMy4Yz9oBDBTsA
	 +Q9l8BRFEJ4EddW+PP5n5bVgNX3fm5VHZH3YaTmj7BrzJdHBb92HXYJ4Tp9ZhBHRYviDY
	 Qiev3YSVfI19aR3sWaFXFXfI/ZDCJG1iq5kCsAcP6PaVkYNV2kCXPikRLy5zRIqSH6dYv
	 l/06m61iQyLTwpvMcNsu8vLLxb3y0g8AX7XsDR+iPrTcDFdiQcCsR9Sf7hxkmrepThR2h
	 qzwltp6EqwT4WCwsUuOoalRHpNaIod4EPlCyGmq4vQMIuUezBkAaHQn/Sf5eaNULNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
	b=AhkQWT6QHMP0s3ei28w5B3ruJPsuH54ims76u6NI/tZa4zcEmIcnbrNW74TjLEZ34dC+
	 7ib2TyRnHeCwX6es7ceG+WogTyuxx7/2SCIvDeBtfKwc8mRU0/H50sf8pMeh6TcdfaFP0
	 1g9D8rrjaExJxeVmd8BAoOUYRq3uX0wGLMiYAuVO64JWrhya/yeW8WtPmMIebBhqojSTT
	 1BJb3qQXM09X9VfbpDz9TNUw9ywd19K4c8IqqIt3zP+36/TcbAfBY66C/yYAB53wPWpr3
	 DlDCDL26jsoXzrWyrrzQlYYFXSrtGJRqzPln1P99SGY4shbThFT6ec6Yqnl/9dULEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1bqdFqA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42019606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42019606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1bqdFqA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so15470730eec.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044219; x=1796649019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
        b=B1bqdFqASML6oxJ62nX/F+8DBG9eIb8gAIUQFKF1o2g45PGwZ8Z6oPsYkA+ha9mgtf
         F5wvwefG3FAL/ozzppIxte1LPOpOGrT/vVrCybVqBcAg+nHGXA8R2r4aK2RyV0C1D3JZ
         83lL36G1e6ul8BtcJ2uhsALDa6QlOzDonvSFJbT+RNLS94aTztYjZWtbBDCMgRRcskJ+
         2Y918YZzjqfNTnBGSE8X149TuQPRPcaCKsTBJ9ECUpqWOGPpFPfyVtAxBwpUVYzDXV3g
         NQDYZpJcBqrgEZh6RqrVJgGgWCct4IiWCjk6fxqpbNfQPAH9HoPdYL86fT4UmxeIcMu4
         ZenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044219; x=1796649019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
        b=PVIWoAKxdtucyEoodERudVe6rXykNgnWZu6y9y2Lmix4IfzmPIFJpvglCajOkGnCNP
         TmTYxRKAgu9tb97M4PdANdDS9fiTfCfbnuK1GzCQ08VegE5Gu3w8Ml6DiXceBpzsLszb
         4yWpZdO+I/HA8Pt3sSFyEKS5BNIw34STsA051s2+D0Ka6HmfNs/UCy7INxIjThacHAAV
         va/J6QcgwGgERBZ//kvvMonVJTHOSI81GS9kqMekG81RujstYj39sFMFOVJWSs2Sy7Tu
         hMpaOK7DEJktggXjLGOYSGLt5Ra+D5KYNVXMHm09JVRrE2j8uWg/Dcalz9ND+7Y/rs16
         sLdg==
X-Forwarded-Encrypted: i=1; AL+hErEt8RFJU1AiRNY+Lj7KhsMcmUpcCDeZtXUpUphHgcbGpGMV7P0od8r7qr9d4ewFygaHLST6Xyv3WR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OFP29QSRq/jU+OFyGo4FUgrnpEJdycWWa5QKyVzWTPbt8Ps7r
	hZFLongCID5bN9qdUD0u88Uop+lC/BM3tXMxRL0BZbKEexoxDpLGgxUDTk7j3A==
X-Gm-Gg: AZFdTZcqwk/z4HH5TT2t3BTv84eRl3A1MPTipVc+u1cvGgb2ypxDet2myasu78q6PvY
	Q4xQZ3xvxNeWlCk1hoSgBl6u/Xuw9jPDNIez7F/mKhUSbJ4+5Y6/JBW7Le67VvtXV6r1SxdWycd
	5jkHnZlfyF5bN+WuUDTjeOa0qqyId5XhJIMKNrp+vJTkrKz6kY+jz1ZMq5s+M+pgDfwVv8ceNtg
	R/KUO7nQULm70VelpCulLkwUgZHZcl+l+4LhmnBJZDwz6ZVeJUAPAp47j5EIdv6VmSgvNa2HF85
	nHAECH2yaEgRzvrixBntU/MEOrEKyKz7zGS69xgXON24zdjSpLe6tWInKmB7kCw55AfXpuG77pM
	MAfhQdfN0CfVcxRzYQY8dNUl/XuQsDqE311WNktNRwMKiqTZHFZu8XRF9fu1un5KbL0Rw3cC4DP
	9PYN2oWo6Ukiox+6uFt9aUA1iE8RMsLKL3ydhaR5pFxjB9oq9JLWagjfB7SNUPyFXfvotR7swKp
	hvUX7RnHpqtfhV+e8dNdzyr/vXqTqXKEmRd3LD44GjL+KM2CExFbUNFSiCj36hkOKAOt92d6vYH
	Wrhl99bxLcFpA7eZR2bpTIgKVzHatwcGktpWDp7LfDkThlU=
X-Received: by 2002:a05:7301:6405:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38570254ec3mr36560742eec.22.1796044218883;
        Mon, 30 Nov 2026 05:10:18 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm170035534eec.3.2026.11.30.05.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:10:17 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: udc: renesas_usb3: disable runtime PM on probe error
Date: Mon, 30 Nov 2026 20:10:12 +0700
Message-Id: <20261130131012.2347007-1-congnt264@gmail.com>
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

renesas_usb3_probe() calls pm_runtime_enable() before
usb_add_gadget_udc(). If usb_add_gadget_udc() or device_create_file()
fails, probe returns without calling pm_runtime_disable(), so the
enable stays unbalanced and a later probe of the device can warn.

Call pm_runtime_disable() at err_reset, as renesas_usb3_remove() does.

Fixes: d998844016b2 ("usb: gadget: udc: renesas_usb3: should call pm_runtime_enable() before add udc")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/renesas_usb3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/udc/renesas_usb3.c b/drivers/usb/gadget/udc/renesas_usb3.c
index 0ebea52cbf2f..22d9839ce4cc 100644
--- a/drivers/usb/gadget/udc/renesas_usb3.c
+++ b/drivers/usb/gadget/udc/renesas_usb3.c
@@ -2966,6 +2966,7 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 	usb_del_gadget_udc(&usb3->gadget);
 
 err_reset:
+	pm_runtime_disable(&pdev->dev);
 	reset_control_assert(usb3->usbp_rstc);
 
 err_add_udc:
-- 
2.25.1

