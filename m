Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510321;
	b=KRc8w12Jcvv1WC+s43gXUiroFi1h+TZ/cJa3U6GRdVsEHmGqaWYUhwi6a/AycJz/OPQ0
	 WrJN96fzhqWA7gQjsO9VDEqSneVCli8gLuPLp1DE/S1q50m2PW+oa0vy6c0KnOczn9UF0
	 GJxAio9P5LW10MRZBC309cUwav3BIr8O+acWeXmWTtXRJTQfYirPdwmLME6rgYvIaWJgx
	 dOfl2ntxleVvjlB2n5s+wWJ3pRqkAKE8HS965qLjlDabZGGzW4QrKNKmd36m0m6PjLUdL
	 uysaB8p66LH4CvCEruDhb4ITCCGe1uWNuzJCt9tSBxKQE4HtvQc9KODDpzKbP3PM/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YqDUMasl3IFWcpDeFzZ3HMeD3eRXLzBh/E7txuDshpQ=;
	b=2hP4FD6VGYAcBV1lzUO8OkoOSqa7J+18iwcGWy88vBO8DVA2/iyZsycrt8e0VkrWwpex
	 GmkUzEDNOOYhejpfvkjVAdI6HX2UDoxQu3uDsWPU1LJ16gASATGylubk73cSqEfM1veQC
	 Ilxce1NYG4/sCUglkXttbQrtXyldegKMF02dDaXAsV3tGcIByeSgEflLhzqM1nh5r+MG4
	 hTmW9YpjOaevMHWs8gzbByn62hZf+MCyPU50aqDhlF2DYTwUe/lmGJlModD+jk2HzQNcB
	 BfndHGEk0LvX3mxIMm38tZoaLyQpnv1yt+kcEqwONHA+Uxt72kUmiq8vblrMFhsT10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFGgHn4C;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC40606A683
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC40606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFGgHn4C
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f721f49a7eso32136235ad.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510320; x=1799115120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqDUMasl3IFWcpDeFzZ3HMeD3eRXLzBh/E7txuDshpQ=;
        b=UFGgHn4CK9FRuSPvpeOxIT10l8R8ZLeyHd9ksMhM6eGDFD7weUgli1q2p1Rt0a2ts/
         mQS3e6PO3g5sPDQdQ9RM2+7nNmL06OUs6pWmZDyWulXcYpcDtZwJPpEBTME+PqCLVgDA
         s5cgfd8+Z4E2D5JrnZzDUay2bSvd7iuip4x3hXH9OM4aYqGnMu9j60iNGhZTMUeybfwX
         v3dv3ofXBcGMpogZJMajDTyGEtcpG0kvNOWhzf8HXWvsgKwuen+ywOdYrOAFETX9+7FZ
         jqgIs7FsF+fsPTBzRYd6vebMGCytqO5X4pGHaxBBNYyK9KgRk/J7JXkQECoCm38nvzrQ
         7CSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510320; x=1799115120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YqDUMasl3IFWcpDeFzZ3HMeD3eRXLzBh/E7txuDshpQ=;
        b=AJb61vF6MN5+kn2atRQr5W9T0FlZeXSVqGxAM9Y99vEljBdd+icfYmcjLVQ9en+neO
         oX8U0HcI45GF4nVZUf8X0gE+mwNvNtXUxGC33h7SNyWRwRKNieB8EbXiOD6KylMaSl+x
         5L6C7wrSDco7QxVuP4dCpkDXpJm3oOvXmQUV1VRIXEnDUY9q2mMcuZqdNY08iOydSHqp
         8R8Oguik2jwI/BfdgrOX+VqF0dDtEUXUlISA3eHMDQcgGx8AsY5J6TnpZYn1+YscYseN
         Q46R9CZbqbYClSytVAsMUuApsBYxiaxNe80D6vP2jcYHC2sFsapxS53SJU3c2nQFRN4I
         37nQ==
X-Gm-Message-State: AB4q+uGcWZbP/jn72cluxOBgIZLVo22Ts1qJoehF7GQ80Td7WF0GRXiM
	w8SoveGocKoqzH5HsGIRj+WgUc/VYpFFbwPtsUKGiLm2zu36BQ/L1sg7d76IFLFJAYCD
X-Gm-Gg: AZFdTZf1Zc4re5sTgbblfOfWsbK7Ypeq8mXGtOVTtiSJYb7y/Hz9HNRea9lSQPkKZ5S
	67l+ghzBzgWDC08sEwK7/0Muple2PPw3XvBeqDIxm8MNBngwLRPi+JDcQpUZjhL9eovAxnLPc3M
	3D49D1NLwCihvo9XWmG1UsJ5DP2YvsdsOjLEawJZ646GKZ/3BQAatXaamyrYlJn9u/sdmwFngij
	SZZSMwDAOfXMGw+Cs+J8AK4Y91JB7xUmT5HUQzZFW/mBEwLK79D/N/wr7eJQH2Ba+MRdcnxW1VM
	FDqVBS45deE0t7EQJadDDq8sAwbopmZVYgvV9FpX73BDIEstqyTWhzK8Au5e9getJzpOk3MCl2i
	kOgsGI6C/V872bfOSvo/BHwJ8glegA3gke6lR20uBgjuShqnHSY+z9/Hqj03C4RR81WBdFKIJzG
	B68Er2wnA3rLmYZVag8CAlAooKfJDMWKQRqWHJFmuIuSoGrskoEbMweuHipZY5rV4CRIgoFeWmG
	+EoxRdkmffhe5VmwxPWu365X/aznl7JU+QzwWEWSuz71SwAJ3ZUCbkEsz3FS5BBytAo43KQ9qpH
	23zUXEPVsjbCAn4CzyOFCwrQxjic7Q0zGFDfS95l35Vz8Z0TadKnZURWfxmJzqmEipmKO1Mh6fo
	phZ2kQOel2q28PvCrh1+vioI/bjLIh5aVFBGDiX7ht4gyne8=
X-Received: by 2002:a17:903:3d10:b0:2f5:2b17:7354 with SMTP id d9443c01a7336-2f7723a4ca9mr179689435ad.43.1798510320458;
        Mon, 28 Dec 2026 18:12:00 -0800 (PST)
Received: from codespaces-14eeeb.x5gaokixv0mufkyoda4j2zltif.xx.internal.cloudapp.net ([4.155.74.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm4302195ad.71.2026.12.28.18.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:12:00 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org
Subject: [PATCH 2/2] usb: gadget: f_printer: leave the queued writes to their completion handlers
Date: Tue, 29 Dec 2026 02:11:58 +0000
Message-ID: <20261229021158.1243-3-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229021158.1243-1-zeroxjacks@gmail.com>
References: <179841219812.1023.10450969136779101254@gmail.com>
 <20261229021158.1243-1-zeroxjacks@gmail.com>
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

printer_soft_reset() drains tx_reqs_active into tx_reqs while the UDC may
still complete those same requests.  A queued request is now on no list,
so the drain has nothing to move for the write side: usb_ep_disable()
completes every outstanding request with -ESHUTDOWN, and tx_complete()
returns each one to tx_reqs.  Drop the drain.

A write that reaches usb_ep_queue() while the endpoint is disabled gets
-ESHUTDOWN and puts its request back on the free list, so the window
between the disable and the enable needs no list surgery.

Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 800c92bc0..873c3e33a 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1195,12 +1195,12 @@ static void printer_soft_reset(struct printer_dev *dev)
 		list_add(&req->list, &dev->rx_reqs);
 	}
 
-	while (likely(!(list_empty(&dev->tx_reqs_active)))) {
-		req = container_of(dev->tx_reqs_active.next,
-				struct usb_request, list);
-		list_del_init(&req->list);
-		list_add(&req->list, &dev->tx_reqs);
-	}
+	/*
+	 * The queued write requests are on no list while the UDC owns them,
+	 * and usb_ep_disable() above completes every one of them: tx_complete()
+	 * puts each back on tx_reqs.  Draining a list here would race a write
+	 * that is between the unlock and usb_ep_queue().
+	 */
 
 	if (usb_ep_enable(dev->in_ep))
 		DBG(dev, "Failed to enable USB in_ep\n");
-- 
2.56.0

