Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618269;
	b=w+7dnWdtsnyQYYKZ/irJP8otoJIy4PPcMYVt3GydXDCOAkOykWxqJI/OUZFvcyMOR8NT
	 50s+Bfmq4ttHA/0Ne+1G5qqSZSa+637wct2HOxY49h6rZmq7wpoc28cPgTTdu5qBFqsWy
	 pUBLXmYthhqG6S4dBxM0xjwdrDgcJN6B/Q7pFRR3ZsqVHwzNlcaJURwXkXa1eo5GrQwsl
	 8cbs/VNF/KzLKVDZptwnzvJwqJu9CHh5GGJQyI7iX3aTGKTYwCXcEbzHy0BwLccaRcf8w
	 cCEyFta/gCbhPKSZkKKzDFwqd7AwGY0BKZlIypieyJxlK1ksub0wM/8/NiKqM6kK5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
	b=nKOpy38Y+kHeD8c0DipcI3W5W1vgxH9YBDxo6aSZ6gqUuIhKpKYI94ARxysJbGiV/BzM
	 80HVgbgeXGxxD3yHGw54ASCop48PivJ6J944QyLYUdSkrdiFRYp0lCQBh2MNPZ/pIk2Ax
	 Tt8HJc2im9JrVxxuwwhMKaWmUGAuOv9tY5dZ+jxx6vAeP+FWqM8Xq0FSfgBaA8iA0o2Mu
	 I9serziKRlJC4Gzm25484tbACkp4nl7ClCWkDa0RhsjmY+zn6x2+Y1M9AyKs4m4oLwELv
	 4IxWRZRGmCPma9FUleYR1r9+HV8Vhlv7Y+exW2QMypoDY6vOMEva00PW6B4rdYYoV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=V5RXOAh5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C818E606A33A
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C818E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=V5RXOAh5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so19740665e9.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618267; x=1798223067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=V5RXOAh59wom6WeicYhKnNYwhZmxtzafnf4lfc8oT6CBEbJOfgxtqXQdv8cb5Heiov
         XIv3Qqx+6rLCEiqUhkybOGh9lHftZj5XUH8+EodAJht0F8qqMfRo0VAvVtHqL/A+G8Q9
         /N4SAN5oaGWuT+GrCnsJ0YFZHGZxa8ArVdLq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618267; x=1798223067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoCJqcGY2JgbqQhIfhAJ78s6i8ASe1dbkUaTUny4+qw=;
        b=JT4lvGFyvleTcSjnDCALvo6xnjwtSJqOkgg1plXl4xrobl3dRFrQnWFjMhi4yNeMdD
         Iq4iN4ocMbzLNU0HfJz1wx1hpmmsk1It5Pkj3xfO/0/R8AOJ9vv27HMRrCCk8WWdwQlL
         lNMZvCNktZKOvUhQ2Ktu5A3g0cznwuChWy3Gi1wV96YDXbGV1fuQi8MkHLo+pIcitD4k
         QTQsDNSREmIP8Ryj8zsKDOso+fQHOQjl2FreGKx3rxoVW9P8H5dZprtSdaq+kAUFdYY9
         yCoGNVLq3w7LlNsBM7w5a1C5WQMT9VJZ7bjnKg+LsBY/hd0FeIqVsAMBnVJGxCEDTqbj
         EFIg==
X-Gm-Message-State: AB4q+uGLgG3pnL2n4kSg7mxRacRYzwOHz9zjqcv+IrrCk2lb2LGPLDvS
	B6RWZAUSLcHUfmrbemVE0AanlA+sH+md6ggo3aqFtFQnd/kTY51FTiAYeGUranjJKVo=
X-Gm-Gg: AZFdTZcQ+hfrBi2xBzPX2dhJ5o39BhsI8n4JTiDTr0qMtynvJlcf5/BUwfoIupMN9LB
	qiBU9F5GZqVdbXSnSs7oOjI5c+90LFWp0+zyeG5fpc5BbVf1h4BhMHSK9X3tA/wSUMBgL0/WF66
	7ClmfFuOhZoJ68r7HDSSKRuUZb3xZhbZ0KQjGn2Y4ZCnEhxvu3zsaTVh/B/ugg2jkLnXhUD7wvy
	oXVGH+GFxtcXO67/EjOUMj/InntLZNHSmAGHkg1H+sp8XxstQq6vCShfD4PMrDV8lIJA8s93yWf
	MC3XrK6lwg4KKkesBlvL77NpR/8twBdDcwvW4ecciJZL7eITFfrJel3rlNyKMPVGvT0DXBp9e1w
	rEToThHqb98VnJt0oeD/swLG83VbN4w1rJafWSL2J/smiT3d7VpTiphWVIGS2TA2Hwlj4yWVfs9
	c1ozeT+kKRLCECetzo7hPMuRrHcua09Fpd+Nip36MxOffD3ZHxWvzBhW7UtT4ZCkatSSJ80ZY/C
	Po23wNAm+ujNBRewIMCJ3f9US7NzmONh5AAI8dtO0m1p4UfDbDLmiKvAOEY2Ax0VM4LbXNzXcXO
	N3G0di/zec1fkLERYTEJn4/s0YhWBcpWnyQvBGb+iIi4ujIGPKfVHAAt1UaZKKxqRCY1UquLp+i
	I4bsEnuTdO6voUOQY2XXJBdISKFdvf1f7otyhnvVcFQkz0Lgw0SjOker2kXtxu7jfCz7Bkf+b2K
	uyWQx5HxNbynn8+ETgAp840mZP5qltWgSiG9hKKrdPLb8=
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr116925475e9.20.1797618267376;
        Fri, 18 Dec 2026 10:24:27 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:26 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 2/5] usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc OUT
Date: Fri, 18 Dec 2026 20:24:18 +0200
Message-ID: <20261218182422.49650-3-vadim@yuzi.co>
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

When the core meets a descriptor that is not ready (BNA), it disables an
isochronous OUT endpoint and can raise EPDISBLD for it. The
endpoint-disabled handler then completes the requests at the head of the
queue with -ENODATA, one per frame, and advances target_frame.

That loop belongs to buffer DMA mode. In descriptor DMA mode the queued
requests are in the descriptor chain, and the OUT token handler,
dwc2_gadget_handle_out_token_ep_disabled(), takes a target_frame other
than TARGET_FRAME_INITIAL to mean that a chain runs. After the loop it
no longer starts the endpoint, which stays disabled, and requests queued
later go into a chain that never runs again.

Return early for a descriptor DMA isochronous OUT endpoint.

Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 2f71a7a24419..4440dc4542f6 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2905,6 +2905,16 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 	if (!hs_ep->isochronous)
 		return;
 
+	/*
+	 * In descriptor DMA the requests of an OUT endpoint are in the
+	 * descriptor chain, not one per frame: completing them here would
+	 * take requests the chain holds and move target_frame off
+	 * TARGET_FRAME_INITIAL, after which the OUT token handler never
+	 * starts the endpoint again.
+	 */
+	if (using_desc_dma(hsotg) && !dir_in)
+		return;
+
 	if (list_empty(&hs_ep->queue)) {
 		dev_dbg(hsotg->dev, "%s: complete_ep 0x%p, ep->queue empty!\n",
 			__func__, hs_ep);
-- 
2.56.1.windows.1

