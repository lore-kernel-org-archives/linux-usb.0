Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276215;
	b=bRIVcif/DAf5EXtnBjUNqTQWRp+yZcPdJPmFxBWUEYY1YPqjC6QLuPk37cmHFPgYyy7H
	 c3KvKmBsPyokv88WKvXfy0g27uEbTTnA1/WTBokJ83DhrovmcsnaBApQDWhaZmoBDWFAd
	 NSqwLW4l95u8nzmKcPjjXh7NFIVT3UFManRw/+b5cby0BWEG8ZOcl7SeqaGBe2hhyx+YX
	 xkglfhzw7nVOFxmeqMLkGHPWlFHlaPGsqAzdvDFgrx/UNHbywFISAaXO5lp/4v93oDzy/
	 b4P3zO0Dx+aVW8JBQRa51O3Y6kY1RByBgVNZbsA6yObczLfO/s3QEKEQpxbokI32Wpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gqO9yTj6WZs5GbnD1iknt6s4wvQR4jmsTn+YvG5yBfo=;
	b=wChfqcwF03yTlpQwPZg5DHIsoybM1XUQaWDJHo+mrVu6YTTb54ADmzChgLXhKIunSpvU
	 4pv1/aLlf18QNFxdF4dgS0Gm8zksSinYWOveGPXTDDKEKkUJ1cxBCsQNNRLyVUbbvNNc6
	 ooFYRRK8TgB/NgLVbRMAGmTHP1XWOVPqx1d5SuZAEGqBSmV/4hQyTEzqXSlS6nPYGnalA
	 tloURIZtt0GPqst7LrE3owgQJtFjgkTRW/uiIsY/QYEGGxatGykvW/ALKxUeRMaDKdoYD
	 myYwElbxf3Tucyi4mZvL8uU259w/OZxQPclTERXzvt7ZffH8MIMPAONUt+TQ82IfLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9nuM3Z4;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4041606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 05:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4041606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9nuM3Z4
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so8777980b3a.3
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 21:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276214; x=1796881014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqO9yTj6WZs5GbnD1iknt6s4wvQR4jmsTn+YvG5yBfo=;
        b=J9nuM3Z4Kf66/IJZfhHDIWKiqlTYfO7d+ph0LynFRqTqKghE/Om0fKB5umiGnA09na
         S8anSJoSs5mR2Aa0Ktpgx8GwBpdJRYHd+yAA30vYxk2cVsvNr7ogrppcvMaTetBMmzPL
         lr9T4Qq5GmnKLzHf037ZEgRwYY0YcuZJPcAPWEYdA1fh7e19/OqQYDaUEeyAPhNGflBo
         TDftiN83ssyXOpKkEhG9JvTOIBUyvj1LqtSP+lVCtTDozVvcYUAvu4kc48W0iM4df4/h
         x1C03v6GMkrGxbZpdyAiSs/2ZJinUalYr5YYDVj+4aMbWY2anlUzjX68qcUe69+AevS9
         OKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276214; x=1796881014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqO9yTj6WZs5GbnD1iknt6s4wvQR4jmsTn+YvG5yBfo=;
        b=uznfEiz9YU4CsQZbzxkXFUMBN+30bbJgWKBdDeC0nzLfSc118tDDr3b5FkPblLe5NO
         ErQkomWx8tmStUr5FX+03U5/pPPE+fmOJrkovAK9ed61ogohodQ+iq9XaD/qpc6+fFgu
         qX9Q2p45M2Yz82qJjM2eieV5H0/cxkMWLCMa/jUAcsLsdA7hB07MYIItZyJyBxRxsf4S
         ku0ZWYLT9XyTsiz7qL/n1o5ArF5EXqzYUe6F565f5WCU1bKI8qTF7tadA6+EfGwwUS/t
         xXqdsUV6L0LOl6iAlZ+/GNcXrTr7g+eXmjvEsso2UypbanfkkNvJznASfE69iRD9/2zl
         cHhg==
X-Gm-Message-State: APuU4Z+S1YTIMTrlgJzpZfrphGu6//wy+RqtMmMcxeSpxHmuENgfx43A
	Q7C8VI6OLg0BIWNQHVTfKOcGeEL0Ph8J9cls5zUS01WkjXL2HiZdRmqlFEJXKA==
X-Gm-Gg: AZFdTZeEXchrHZlk9XWClOwCv428jy5l4chmOo86Ih6SSbGQwOLOTb/OP2LxBT5iCvo
	heEPlhqOaKfUoX7VIky3pac5DJeSkOD7KbpPGk1GxGRV5p3pg4vtQTUOZ2nnlDh/nxY7XsV3QEk
	wFvCl6mXnUdALEPiCdZQxaKNOI3J0fbdPaadWNMsFLRNqKYWF1FPeGic3u2Ic4ZfP4zI0GCtaBW
	aawbzy16O+M71A7H9BPfclJSvJ2OWigApfSexr0HzWlpjScHxh1imtltq8VHeYVoFp3OGo2R8g1
	MxKQAG3pEU4iy0RyqCicPe1VBVfOYNxvbkW4z+YE4sUZ0x1T17jLQdRlsW4AevQetacJ8ErMkaC
	S/2qcPZ2ifOP5YjjoP0pjrqh3GNxi4q0mcVBNS3IKAaWmEerK6JoaxRnwIh2OvQe3WQOSQGbKd7
	LZqYAnzLgtWUqi6fZ7oB9MPeQnIu6yR1McaFNezIsjK/zasGT2hfO2ej+yqUSjAJ8JiwfN1VNDb
	nvwLPQYMqy9Jf4ipYm8pJyy8QWQJRhQGFzltrEo0tffhLrW1YDDdDEuyoyTUoPff7zkLSeQJ05K
	UrMBOHDOKlH/NHcXx911jf28Tw2v0k1kGOTk9Eh5Ws05/sfk+CoTHJUJna5YcAb0Vyw5Sq8XQRz
	oWYr1rCqY5fvM1I8RlgOgxQ7WydKOVm1fFIudyVO6W1bj1sZW1J2wn68Aw8/Z9OJxrciZbY8FMR
	uwOQ==
X-Received: by 2002:a05:6a00:2356:b0:8dc:a40f:d084 with SMTP id d2e1a72fcca58-8dca40fd488mr1438588b3a.54.1796276214084;
        Wed, 02 Dec 2026 21:36:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm23191158b3a.33.2026.12.02.21.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:36:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [PATCH] usb: xhci-plat: mvebu: restore MBus windows on resume
Date: Wed,  2 Dec 2026 21:36:51 -0800
Message-ID: <20261203053651.928611-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Armada 375/38x xHCI reaches DRAM through MBus decoding windows in
its second register block. They are only programmed from ->init_quirk()
at probe time. On boards that lose SoC power in suspend-to-RAM, the
windows read back as zero on resume, so the controller has no path to
memory and its DMA fails.

The AHCI and mvneta drivers on the same SoCs already reprogram their
windows on resume. Do the same here by using the existing MBus setup
as ->resume_quirk(), which xhci_plat_resume_common() calls before
xhci_resume(). Reprogramming is idempotent, so it is also safe when
power was kept.

Fixes: 973747928514 ("usb: host: xhci-plat: add support for the Armada 375/38x XHCI controllers")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/host/xhci-plat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 6fd595f81a30..94ab45c10c16 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -114,6 +114,7 @@ static int xhci_plat_start(struct usb_hcd *hcd)
 #ifdef CONFIG_OF
 static const struct xhci_plat_priv xhci_plat_marvell_armada = {
 	.init_quirk = xhci_mvebu_mbus_init_quirk,
+	.resume_quirk = xhci_mvebu_mbus_init_quirk,
 };
 
 static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
-- 
2.56.1

