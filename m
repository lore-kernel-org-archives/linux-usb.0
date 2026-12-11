Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006840;
	b=dVb3wqv+PhmL9tuKdOhxx3uZjFIJTuBh0NDa+TSyJPn5PowGvWt0Otd48HiI2sfNHMX3
	 ntSGaETEAOUigsAYUARppD2fRykiilzR+SlEf+D7Gk9FPtOSJ/ubU829geMw8K3IDm1xM
	 H2NkDZhLPxXh8xLosRtcYaSnxHEPbiye+pDpkbjQ4v3DKS62G4o75p7s20IKIf1cuyMgn
	 VocM2ARtLn7d0MxXCtLGpTZfh6HcnrP0XccAHqRKyEjlAi9rRwerv5EfK9WomSv5JUOpp
	 w+IINB9vKt0rW2/6SRRJOYPfnUp6PxYOZOq6aFQhkgOnxhl8RW+zsxPcIeNn/YL/aYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
	b=UOmeeePM/eH/GOcfhbIMbgretTYBjiU05YtbAvMhvIYL48bzAiEiWbUDOqjpgYYAs4JC
	 1FNaTJNXyLfe3hHbRNSGvoO7QWJsrzd7/03k2MasyFasWkuhyi3y0S51Ik6V1ezcAfmRv
	 IBj2TfXdkJMwuJWs3afkP14Yh+Gi/lNMVcWPuVsaAlXSmEOolCHJJBr+yIAGz4NoZGWqq
	 dPythUkXAA48xyQVZdAoNhiUBocBeMXt3yobe2Rz+ZVaSQVoy36R1zDwkXOtspBOMuxoi
	 dDkFZKTf0LbaAgzyyWsowRpaSMGIMtfodnkY1Oc4E3D6RPqYkhJRrwzh1AEOpGhkb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu+XC1HZ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCF1606A6B8
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCF1606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu+XC1HZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso1684915e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006838; x=1797611638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=Vu+XC1HZ81OQtXRGO8bfU0LnYjMak1buKox7bQPHC84clHWYzLRoSOtM/A6PL0PRh5
         DSR4tc60KgGYAv9DCz2DeZUnsd3kja6PszJ0sgohPOTvGycdhlpFvKUbICtELgHpOCYn
         F/As2eP+QLKYuVUT1s+F+4HWQMoKBhycnjdomeNiBlLnZszzVBYCAFWg9lrjI0cmJUlV
         qkjTSKvtGkIAGccJqW+/cp42QHq/VGLbCP/9Fe9B0vCsDgXUCTRqwBZ8qki5BbgIV1+O
         7fePRwgARQbRcIvUwkTNpDesRidsvkSyjAIl4Oolq80oYmQkPkw5rWu6NjwenAZH7OzZ
         SzkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006838; x=1797611638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=qyUCh34wSNRNgJiQ7n7RioK6/7ZYRr1Bvt1SIuiDDvk0bfQLqvyss/nFT0w8BJFQwz
         Xc93X5cLiRFLz/t8LWj6N0fP9i9SoArsrp9c4R8NcYscJTxB7hn+cLH40Yjf0X7+vat6
         PEDWVPZ1iNjBNht9l1kcF7MErG5lw9mPEwffpM/NtlvJisj1rp3nKMOG+2fzTP6CNmbS
         RoIOoOcHQi8FHZd5U9yocKzoUPKQU0Gl5gMmSs+1LEOJQerCXaKh7W5Y5iLZ0sSLQvNi
         DjJr6ZYRZk/dSyYvFnGzUebCpSqMHAYcnWPMY4QnFmYcRFuUD0cVfXs1j0809GRMHtFJ
         KNog==
X-Forwarded-Encrypted: i=1; AL+hErFHeWb8IVL1HHvcjoT1eUNBZP4b2WNn6pen4xGTU/6afxPakdbOFolKLGNMgFHaz8p6Dv/CRGrTG+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FdwJJCiAUyPJiiOmMsxGEwYZt0SDyBOXCbotTzZZjpAVAI8tQ
	fh36IkzSDYoRSWW05WavwBqAToLerxJPX+83k96Yd+GPTfvFYGS0Rb52
X-Gm-Gg: AZFdTZfdudnm96zW5nSJG3dNi49a9MIiWHxzjsuN/dtmMCQb/hGF2VgYTt/Qq8RJVEw
	cdbMiiVViu12u+Cm9fxnXSKcUOp1MVjfXjojfniNc02N7R8OaFGSEFVw7SXypD68XD+65nlNiII
	bVdGo3akTGw7l5tusoIGVyvTXzv1I5vEgqg3QA82u90/Tbokd21yhgSTk2pPh5LLFojNozRYsYU
	NvnMZsrYizH4K0t5YUWt0JB9rUNfmx8ntaV0jVxYz9tyY1NhqELVXCW251IywZIsPHHRu37+yar
	9TLvz8Fr4BgGTwbRHbff2bIM9v8XlhV96LHzDdYf/N4HXDQcDwHPa1WFuMm7xJp8l/kRtBnYAzK
	MYgfXNOP2rbefyOoZOEzYMz2ScdEAiZlWbmp6jN6G5bdCrgEVqNwpe+sp/xhYgPikwAjxhHi2no
	LkTHlumXQ+l1XmOVrI+4eSH82eYudEBIoRJnFRWtsKzUetpFp7OJ9SfDBmS1cbEVAMesprkVhF1
	zAnWADAZnlKuhw9Bl10grGD/E55wctnN07btRT85i5xRPGMWzkBH4jSOV8f62Okp5rcXiPlmgtK
	IrjwP550WpIO6pHhYm2wMwTa0l4oqEGNbN+UIJoQ60NQCNlm0UPJGUU3e7EKA2fM1Ew6stqxT19
	1+Qa3/5xfEd4FylX9DvGIlESvPj0lLUJ40oj45ThA0yEW+oebhY353udHA3ZInqpHVA8yXHAGzh
	z7m9HV4lIWFQivIftEj5j8FSmmES5QqVpgEU86XnM=
X-Received: by 2002:a05:600d:8:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bc27a34050mr48536785e9.26.1797006838048;
        Fri, 11 Dec 2026 08:33:58 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:57 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 4/6] USB: serial: kill and poison the read urbs together
Date: Fri, 11 Dec 2026 17:33:49 +0100
Message-ID: <20261211163351.63686-5-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed, and
poisoned one at a time when the device is suspended or disconnected.
usb_kill_urb() and usb_poison_urb() wait for the host controller to
give back each urb before the next one is cancelled. That hardly
matters with two read urbs, but the following patches let drivers use
up to 32.

Use usb_kill_urbs() and usb_poison_urbs() so that the read urbs are
given back together. usb_serial_generic_submit_read_urb() does not log
the -EPERM returned for a blocked urb.

Time in ms for a CH340 with the default two read urbs and with 32 (the
last patch of this series) stopped one at a time and together, median
and maximum. Close is the time spent in usb_serial_generic_close() over
60 closes on xHCI and 30 or 60 on OHCI, idle or while receiving
continuously at 921600 baud, and suspend that of usb_dev_suspend() for
the device over 10 suspends (s2idle) while receiving:

                         2 urbs        32, one by one  32, together
  close, xHCI (Intel)    0.42  0.63    4.9   7.2       1.2   2.4
  close, receiving       0.22  2.0     2.6   5.8       0.50  1.5
  close, OHCI (A20)      2.0   2.0     32    32        1.1   1.2
  close, receiving       1.9   1.9     32    34        1.1   1.1
  suspend, xHCI          0.19  0.49    3.5   4.3       0.25  0.51

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 6 ++----
 drivers/usb/serial/usb-serial.c | 3 +--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..2fe6131ae 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -127,10 +127,8 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		kfifo_reset_out(&port->write_fifo);
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
-	if (port->bulk_in_size) {
-		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-			usb_kill_urb(port->read_urbs[i]);
-	}
+	if (port->bulk_in_size)
+		usb_kill_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_close);
 
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..60da5fc83 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,8 +687,7 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-		usb_poison_urb(port->read_urbs[i]);
+	usb_poison_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
 		usb_poison_urb(port->write_urbs[i]);
 
-- 
2.54.0 (Apple Git-157)

