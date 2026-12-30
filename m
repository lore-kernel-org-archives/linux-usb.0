Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643372;
	b=H9xV1NUgCVWaLM3rD+T205AtDonpXmlQV9jW66l6Ba4LNOmgJourhn2QkN5m8swf1THq
	 s0GbalMbbcnSI3hOy8/1hZ4XqnQ28M9iPbkVSuHaUj7RmKd8faHUUIBAKiijbQe1uL98e
	 Q5dh3V4hhfXYPH3lpI5MjnuTueHGsybiQfSYz4WOgboJm3HWtLWCdWrGkNGWctQXFe8Zq
	 jLbj2khfa6tSCgqMMf8K2IFDJVTavpUvOJcxub6zcObikdV6VuHena4N2DOu2HKK0Xhma
	 9CGmsqOZCza8DIfP8SUiNphvVU1YDTr4R3xb9NQDaMKBG0+romXLJMKlnLhQLu0gNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TSbm9TYsgSAHbgNvPjr9ZjaYrxO+f33P4XwQWVOfRBg=;
	b=3pqmwn6QcQJYLCjA6yaLocmIxQbnOtFMDBUpCFjPeqPD7EJxgNPDH/ZN6KJn7/EVP/7N
	 tJo43xlhi7ejW/guiAw3Mjrh8ju6x2Rjx9hhObGAeOWsawXpJM0n2srgVVYVYpCWWCcWH
	 ZrI+8sgLQ3D7MoI5Wrq+wh15GeM+YUjBmRlFh5jNXRLEBncouNRJJlfe7Q6kkGVtwMnZe
	 DUDGVV2uokEpwJQPMBQpVq1kyo32tWjumFeXepncg6AlGA4delXT7sfTi/V0Qc6v3PVZU
	 QIou53GMXuTGeJ4OkLjaKZuY1YH88RfGozXGEMcOnCQ6GQRwmrYojSgs4dZyXUSXpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syIQYHXr;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC96606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syIQYHXr
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3066447a91.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643371; x=1799248171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSbm9TYsgSAHbgNvPjr9ZjaYrxO+f33P4XwQWVOfRBg=;
        b=syIQYHXr095SjOFObAp9I8U//+UGg/0OranMWK1S3ILJvqIHn+7eggBZkWUIPI+wNy
         1aH7DlneDrKOeknhJnwlI2yfn7JgKQRy022s0wM+TZetg3wR5Nr0J5kzvV48hsXzOLgV
         7u4+R0EWF9CcwVjuhMBgyxacNxOZXtNjN0kLX+RMObJGoiAicxg/SYEY+ICqr9Mr+zUD
         lV/3tuBbu2w+3YLAaWlaC0NlrFvhmCcSt4tXpqv1g8RpCJuS5fwPHxSuorsyxeUZJ/Dm
         pi1WCq2tCMEysKrBW9iV7NlRfRotFKuTpmEWfXbbCg7GoszVQG1T1cpL0ZNqdBJHEMva
         DHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643371; x=1799248171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSbm9TYsgSAHbgNvPjr9ZjaYrxO+f33P4XwQWVOfRBg=;
        b=sCDImMfAc6iaN/g6M+IH53Sw1MfwhumkBLChVVVGuqyiPtoL9NvQ9U0vbgGkjhRFYh
         bkV5lWEnMOCsw860Y6BueKEsErTv1vR9zr6W0o3X9dZMF4ZeurP63IcMtyrmUpWbvPvC
         nCBBCoB0638cAI+m8+9GWCZHxDaUCeNB24b1aGOBcgbO1KLTzSLHn/Zg/nAlZAnCnqzN
         ztP9tWCxWL1HBCNKNKeafWBMiHXF0RsQaBEMyNMDhuspM+NxIWhabMDBa7v9Tew+hiTc
         oaRgoxdMPCb1PadHlFrIDZa/SsePOel9YoDc3yAsK//OOfF19iCD93zPoNrVqGc5NHRk
         /SrQ==
X-Forwarded-Encrypted: i=1; AL+hErEgWumSdGC780i2X6vjVsO9ZGTniYVSZW4LZdwWA8yDSeO4y6uxf6Zbh+soOKKBeNpxbFGCsybOX3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXHCX5u8eahH5ZTvTJMGL/LV7F1aYHRFcm1x0x3UnCB7hHN0BI
	Zp9AgAxSkJ2Q87+BIsUKpPplr4BN8jaCZ3TNtVMsJ/YkapaIkMQFCVc=
X-Gm-Gg: AZFdTZeF/UBQJlFsECK5u/oOeXc1qzvsVMwvat2NrLXHgJ8urMrJFWDKM+br8na4R4V
	cdI1lSB97GvHRglXmIC9fMyBbeS4JRMOZUEQSIUsSyyq+3CHvMzawPlWYRhq8gFD6TIxdJfue7E
	upljiZRXNvXCypLsiMCj3Ge1HXmKpjCWi2f198MfhXaRN+tIU9eQrjE99s4Fi3TslkGSX5cDZMZ
	+01g0r5Rt/i7DaKZ2WVDnZlJ9SfLSIDAUiSNnP7Io32bUCn9I/Re3er8cYTcfhIDKm/ImZ0BvlG
	lAeCCBm5nrWq8CO5yOSX7tpAcIsHikRUgS7oKQt8e9U7nwWjg3EHN2xHaK7/efU7PonRW5sGaKU
	qBPDjBr5OX14RBY4fEw56CYmADq0573A9gq/61nuNYhJoO2eLlIPhasvd7nqLroQKM7jJOdniK5
	XQhNugJi8uztThE2ucAE0VGj6cSg644fNcFT9/i1E0ZFGZXhn2rfHofISgml9igzXqeFyw4SrOi
	LfzH3/b8geeQW3Gad4/axwVccsHTAm5naCPlAjD+SZ0tnyFLzBK6dCTM2V6w0KGMi5UdLxv7Ebk
	S4hWWHdytFSPcUhihL8iFa8HhckDDs6Y1EV/gJJ2P0ACryL+tMRjVZdl860i5IZEmkedKfgUqS+
	fMRbdPP0TLJuQFg==
X-Received: by 2002:a17:90a:38a5:b0:3bb:c083:e817 with SMTP id 98e67ed59e1d1-3bbc083eae3mr15123858a91.50.1798643370761;
        Wed, 30 Dec 2026 07:09:30 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c4bf:c632:cc61:87a3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm43685674a91.11.2026.12.30.07.09.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:09:30 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: johan@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	xuanzheyu6@gmail.com
Subject: [PATCH] USB: serial: spcp8x5: program the 9600-baud fallback
Date: Wed, 30 Dec 2026 23:09:26 +0800
Message-ID: <20261230150926.18013-1-yigejiang86@gmail.com>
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

The unsupported-speed branch reports a fallback to 9600 baud but leaves
the baud encoding at zero, which selects 300 baud.

Set the 9600-baud encoding and report the selected speed through
termios.

Our static analysis tool, currently under development, reported this
issue.

Fixes: 619a6f1d1423 ("USB: add usb-serial spcp8x5 driver")
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Testing: Applied this patch alone and built the affected x86-64 object
with W=1 and sparse.
Hardware behavior was not tested.

 drivers/usb/serial/spcp8x5.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/serial/spcp8x5.c b/drivers/usb/serial/spcp8x5.c
index 3ef7ca2c0..edb603906 100644
--- a/drivers/usb/serial/spcp8x5.c
+++ b/drivers/usb/serial/spcp8x5.c
@@ -317,6 +317,8 @@ static void spcp8x5_set_termios(struct tty_struct *tty,
 			buf[0] = 0x0b;	break;
 	default:
 		dev_err(&port->dev, "unsupported baudrate, using 9600\n");
+		buf[0] = 0x05;
+		tty_encode_baud_rate(tty, 9600, 9600);
 	}
 
 	/* Set Data Length : 00:5bit, 01:6bit, 10:7bit, 11:8bit */

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0

