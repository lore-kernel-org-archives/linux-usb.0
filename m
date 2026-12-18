Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618268;
	b=JM0wTLojgu3vxzjclXifMBhKFua1PKmAdDOw+86fwjjXlrJhsy7PyQriTs/nRs/BUQpQ
	 AgJvoGbGZ/nP4JrPlTcHBLNA/ozYMVhiYEpczTXdY4aR5GtDC9Ol+iVziJaJIPB+W8zH2
	 28yQIcD3yOmxTV8FFF7NuWXIaz7wSLiqP2OhKWUrBqfaZKkwFof2KLlrhi/+0mRNftvPL
	 NKNBl3I6rFqXCkwZXuE/63tbtVmCSXb3xBQedRWJ8ML9NC0VZKUdHDzq90xe2Dx6yCN3M
	 uVG7FT6Ow3i+WNxhb9gsj/2r4/ZQY9wTRnPlsVM6imQHRUeBBVahiNrzvfFdm7o3R3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
	b=pJG5SqRb/2RBZWEqpvbfkwVM2Wwb6mhqjQ/wRQJS1EzwO5T8JxMhYHi6K9xS3yOXd3C4
	 YtmpkPSKzJKAsrjprh2WGUtiOzeHPCizgbWUphIP8I70lxK+q9FHWSN3ZG8S8423avuGX
	 RzhiC9j9Grdrp63jcc5sTBWpjCee4IP/119wQJrPwIFMdqykikjJPZ0nffGHF8xTueuHi
	 AQ4xHqtEYmbGEF1XSfpOtEddgRC9dUYGuwO2+M8qRXDzmqmvkvOz7XS0NR+QbANR2hc6+
	 Zr0vTujQT0jcKtS4nmIgOMTp7sIdQnaiFwrFEpRlxDzgtkhXKlBAtWivjuZuZpPy8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=J5pjsftt;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4173B606A336
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4173B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=J5pjsftt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd999df950so16958715e9.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=J5pjsfttb+PJIGdkLjroZspN+bTenfTmklqnn+8KPnGMlFpcBBuuZTP1PrUhfStoTm
         NAzZycEUZLPPj4/hKFJij6HqgE3wViI/FV/ByP1mr0Erpo8COLVLgAh/67j/MsmHcUkY
         OryRM6Hpz4xxhJTnQwB4AiJRL7wqBbjhy6pS4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cwG7FC0VeLx152uznG2xIVQr2jRd4xd71a0jko3NweA=;
        b=1PReVzdEOhbU6rbUBxeGaWXer9aG+npT3CrcIU5H6xDVDi6eN8U7W6s73lfI0Gselm
         OeyPC4zSg5aOFGomE4XNWrfjzyunt+dso3r+r84QZcb6B+z/mHGOh9w37IKcrmYIEUOz
         HlVIA8M3DjJe4TtP5NtpJaJ7nqpA/yNmgkCXhpA5Wop/6ZpGgeYqhDP06S4pCfBfKWyn
         MlhGNHYhB3/RbbDS+HlCAj1840bsXqiJjwLQsWB9dcAcF48cIMw3sgI54bMnPLW+JwO4
         5tAjMfTy8Yxjb+kTkaecGJyB1aHawkwMUEbGNuk80Op0JQTwLeyNQChoixWUn/dRe66W
         w4GQ==
X-Gm-Message-State: AB4q+uHYDzv248l2m1riwO+PmTW/0BCoRvY3lw4PfwVGtjX24o+Z+Tdy
	nJOQrtXKHoZkzbQar6WEo1HCpsjUFzdVTzA9uyuFpl5t7+YhMBvlBgZbpOWgx5Vv12s=
X-Gm-Gg: AZFdTZdTIlf7bLqj5l33x9maMgEwcdXYBgSOVBx8T/PdwjvJNtlBAXCZS4ljLItRS1S
	U/iaYZh8o9hrWS4RMsA5AZ9ZhAxdr+4zCSg5cKgXDMiFTQAanEGIJLAqrZ+EE87CT+yZYW4NrRe
	z0RypcB2zln9nyo81wkpj74B3yc2YRAqRHOEMYQSJz9vXQE7MyxRzf/Py++bKOGMWxOV52GQbR9
	AcN+/+VyPx05m9K6u0CLKQkip3bgVG+cUqxiZXmSBoAAqxSZEAgqEcCBbmQV+qaHcHcihhPEdPp
	ZStGQIlZ+r5O8iG7YvaoOPPbZ3M8bqqIQduAIezY5CBhbOIyw6Gr7d6Kl7VqIXa068y8Q8gfbSu
	/qf6qQHMreTLwge2u9zXII0uNOv0o2/n2HXIrtVX3vmARz9Yf/2KaJJ1LcdPPHGSoChWeAvhXuv
	pPu8eb7jVIW6DlsAVuqkmZjbGcZ/1mCCPl2zWEfDlIZBrLaT5Kna1iIR4pkiERsLzeRFg8pEg5J
	lGKwEwJI99JqUgvXLSQxMlYAgI8SIs3JxbHuvi2XAyX8rZQbZtNkh64pp2h+0Y4jn1JfMojr+Ho
	FWIcphTlZvwMIbN5JAryzO7EcRCSNAcd7JHfwgNtsSp/RdwnQvgLdrmDp2qFTU5v1iqHuupjjhv
	w463jUxyk2+LQWMUzFoA59VPKI+rm3lvYIw5OVeuqg+L6dww2cC5C+ZUFunVl4sKTAUFQI76tBH
	1IPD071JLEAEqfES+AUMJH6vCARM8w2tITJzPBFzAejBg=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr106383885e9.18.1797618266231;
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 1/5] usb: dwc2: gadget: write isochronous descriptor status in one store
Date: Fri, 18 Dec 2026 20:24:17 +0200
Message-ID: <20261218182422.49650-2-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

dwc2_gadget_fill_isoc_desc() builds the status word of a descriptor in
place, starting from 0. Buffer status 0 is "host ready", so until the
last step the descriptor reads host ready with a partial length and
flags. The core can read a descriptor of a running chain at any time,
and after a BNA it keeps polling descriptor 0 of an OUT endpoint.

Build the status in a local variable and store it once, after the
buffer address, with dma_wmb() in between. Do the same for the host
busy initialisation of the chain in dwc2_gadget_start_isoc_ddma().

Clearing L on the previous descriptor stays a read-modify-write, a race
that predates this series and is left alone here.

No change in behaviour otherwise; this prepares for restarting an
isochronous OUT endpoint after a BNA, later in the series.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 0744dcf33165..2f71a7a24419 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -913,6 +913,7 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	u32 index;
 	u32 mask = 0;
+	u32 sts;
 	u8 pid = 0;
 
 	dwc2_gadget_get_desc_params(hs_ep, &mask);
@@ -934,29 +935,28 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	dev_dbg(hsotg->dev, "%s: Filling ep %d, dir %s isoc desc # %d\n",
 		__func__, hs_ep->index, hs_ep->dir_in ? "in" : "out", index);
 
-	desc->status = 0;
-	desc->status |= (DEV_DMA_BUFF_STS_HBUSY	<< DEV_DMA_BUFF_STS_SHIFT);
-
 	desc->buf = dma_buff;
-	desc->status |= (DEV_DMA_L | DEV_DMA_IOC |
-			 ((len << DEV_DMA_NBYTES_SHIFT) & mask));
+	sts = DEV_DMA_L | DEV_DMA_IOC | ((len << DEV_DMA_NBYTES_SHIFT) & mask);
 
 	if (hs_ep->dir_in) {
 		if (len)
 			pid = DIV_ROUND_UP(len, hs_ep->ep.maxpacket);
 		else
 			pid = 1;
-		desc->status |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
-				 DEV_DMA_ISOC_PID_MASK) |
-				((len % hs_ep->ep.maxpacket) ?
-				 DEV_DMA_SHORT : 0) |
-				((hs_ep->target_frame <<
-				  DEV_DMA_ISOC_FRNUM_SHIFT) &
-				 DEV_DMA_ISOC_FRNUM_MASK);
+		sts |= ((pid << DEV_DMA_ISOC_PID_SHIFT) &
+			DEV_DMA_ISOC_PID_MASK) |
+		       ((len % hs_ep->ep.maxpacket) ? DEV_DMA_SHORT : 0) |
+		       ((hs_ep->target_frame << DEV_DMA_ISOC_FRNUM_SHIFT) &
+			DEV_DMA_ISOC_FRNUM_MASK);
 	}
 
-	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
-	desc->status |= (DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);
+	/*
+	 * Host ready is 0: a status word built up in place reads host ready
+	 * before it is complete, and the core may be reading it.
+	 */
+	sts |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+	dma_wmb();
+	WRITE_ONCE(desc->status, sts);
 
 	/* Increment frame number by interval for IN */
 	if (hs_ep->dir_in)
@@ -998,9 +998,8 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	/* Initialize descriptor chain by Host Busy status */
 	for (i = 0; i < MAX_DMA_DESC_NUM_HS_ISOC; i++) {
 		desc = &hs_ep->desc_list[i];
-		desc->status = 0;
-		desc->status |= (DEV_DMA_BUFF_STS_HBUSY
-				    << DEV_DMA_BUFF_STS_SHIFT);
+		WRITE_ONCE(desc->status,
+			   DEV_DMA_BUFF_STS_HBUSY << DEV_DMA_BUFF_STS_SHIFT);
 	}
 
 	hs_ep->next_desc = 0;
-- 
2.56.1.windows.1

