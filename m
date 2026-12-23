Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028339;
	b=lvHj5EObez7hjaE3LVpf2hFEQJET6+gRcVeVSyIK/UqFxLewE6YREKTMU3VBUGdCS3zb
	 pCX7XBxpMoQdleavdjJQ9Aaynbw34k5JeTe4eOvn6fj1gLU6H05k6CmofpjwPVLLVSJqE
	 Hh+iFtx6cE+SF1glwhfcPAJ3UdErYd5kWt81nRr4tKg8ZBkZfbPNU8DormnvhbIY/qiTG
	 MRttDg25Q+PyxsvzkRjq4wVidmhqUup0q9EzXfBv0XGBTrQZiNNtnfp2Tx57EBdTUnaSk
	 NvlWGEUGt2p2c10pP1sF7uE1Y5yfDbYXgxlaOqbd2zF9EYLS85bUyGSphdisl17wfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
	b=vRt0O4cpXnhfmmIidN1+KMluOlXYEPC6sdGwQLsrdIwmBh/w3RsluIni4qdaZGdHttgV
	 VyKd+VbZnc+R6uoRXqXSKbeOnYisyDqNPl3Zx55/T6FnivFnvXYrb9E9EkZINrsc6q71n
	 dk1xMCA3v1LJZIUCy2HOpMe2UssX+U9m2ibVfKJZGvvS2ZNNRUwnZZrP+/Gd+w28pTeL6
	 e9KBAUX/6jtujeWEe1IZf7m1MFCmsdxlcSITD0luMEalfS0v778sQzUz0/h+WCCC8ENza
	 w5LysEd8r58ULh4f3jOKzdP7W3xl6K/eMEPXfVJSVjse226r8LRCX9Ny/7YvwYNDIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkWwYM25;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0939C606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0939C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkWwYM25
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso3182872eec.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 04:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028338; x=1798633138; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
        b=LkWwYM25Tk2wc823CbUTdvYM5BqeddfQ3WAc74F3JQcX4EU7MxCKDTmaR1i+feHHLQ
         ByW2Er7EzD50bTx3j5nnR0I/xRZ6XY1mlvOS8JdzuboivSsbn5DLbto82ovQw9P83T47
         8Mb9QdrE++m7PhIsnTaPedCSK+2QiNi94dis3bbgH8kMQxjpi9EZy/YFtIyV9hNsdjLR
         TfgTqJroazVDxdQ8b1U2R/jD8fK/f9a0cMPhf7wpNsI+rUZndM7N5sZgfn6ZB7EApthX
         KOA6TcRJNSNq5lAYWtH5G9n03uK1m5z+Hf+ojKsjvxLEkPoa20BXHUkMyL4+jnxQ4+Nz
         LeGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028338; x=1798633138;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Ae5f0t8Gy2zdfLnj/z59es4QgHNEMmZ0hdOFfDUzGs=;
        b=DwmIop7/YfoW6AKZPQeUCfN+Ot+hOcwlldjMHjWWasy9prGk5KYhlCLPY4Y+hffEnf
         4lDTZN3JFif35gOZqeBmYCT57ZDUr4v/y/2bq71i/vH4XMDrkppHPMpPDhngIljl3CH2
         hInIGL1Ru69bPi8KpkOJZlrAxrQxyXJ0OR9wkB7JVaoT21VcntrpsFfKzq8nJUU+DrCP
         nTurLbe3vGitrrebNx+8UlBrXAAbYFrn3ByhRaQobll7251C3gQsTdjKDvQOLEWsv3/Y
         jF8MpLu67QDqgn/aI9TX38q1AcaK10V1K3iPzfFEN2SNinDY/dyweHadf29aX4Eln7LT
         P5cg==
X-Forwarded-Encrypted: i=1; AL+hErEle4K5QDPul3N3wtRwVyyhEyqg15CwuQfd4y3IDp+NtSZF+m22HK76xtqp2yhAmezGyomaSehYBU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0nMY1SNjAgToxPWRQsWYwoX4Wq9Kg+fnGdAxE9VYYhMvvs2YM
	er832xVtAhAUAJW2+77RPdgLjio7h/zo32DJIry6eAoQVW/9oLoPsMCI
X-Gm-Gg: AZFdTZd2T1gwCZzk4EzpkNjItQIRpUS3I9/vCIr+MNMrjYbO/uSX0G++Lo/mYD2H7Uk
	MYtmAwPp+mVGHtYUn3+XacOrj0Ei9qja7LZ5lKNUo3m7MCFY1a3AT0Btvt5DiDpUD6yGmbjK6oA
	UBt2sp3DtqnDcQHZhGvAo7+esuL9ikcvgcBNxdZ7rEu4UPRd4n3/GixFHHtcOctX9WfiLl1r7K3
	uLdWp/hNvCUTvU6u8FFeJMaBpXZT9xzRHzwBxn7lIbQZsbbuUkBhcml24CM3Z9jUv9YcdqAtNAs
	sATlD7fvP6wnlEnWE0uiiX5mdhAYghINkdnaqJ9M+Idpf7vPuBySjAJCA4oGUK9WH4evE/6D53y
	y1d+tv33DF3vM7L7Yd8rzesfJlIwBpjLLY9imOjoMF/j/d/+iCVZyN9VnXenJm6w4pOAjv0xZQ8
	PJ/u1ZPI6kTTuNQDgidsYQmC/mQXn/kArzQGAJheMGa8YLh12Q+K8ii7faYlZJG7LNb29TYVezi
	zDFoDtoY1CZKSKBLyU8Jqs/aa4YfFjI5VmS4vpRd7s/zJu7/dEZfiW2rB6vBG7c+BedlecR4M4s
	HhGHrf2/QLWTjxEtRb3bSegxqfGTh9fwC2cGv9EA6Q6I6+SafUOqL79K8tn9RQ==
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr7643397eec.27.1798028337604;
        Wed, 23 Dec 2026 04:18:57 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm3997656eec.28.2026.12.23.04.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:18:57 -0800 (PST)
Subject: [PATCH v2] usb: cdns3: fix the wrong mult value for HS isoc
From: Alex Guo <alexguo1023@gmail.com>
To: Peter Chen <peter.chen@kernel.org>, Pawel Laszczak <pawell@cadence.com>,
 Roger Quadros <rogerq@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:18:53 +0000
Message-ID: <179802833309.3379348.2153664168952474357@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

cdns3_gadget_match_ep() takes the mult of a high-bandwidth endpoint from
USB_EP_MAXP_MULT(usb_endpoint_maxp(desc)). usb_endpoint_maxp() only
returns bits 10:0 of wMaxPacketSize, so bits 12:11 are already masked
off and priv_ep->mult is always 0 unless a SuperSpeed companion
descriptor is passed.

This matters when a function autoconfigures an isochronous endpoint with
a high-speed descriptor, e.g. f_uvc on a controller limited to high-speed
with the "maximum-speed" property. cdns3_ep_config() then programs
EP_CFG_MULT(0) and reserves on-chip buffering for one packet only, and
cdns3_gadget_check_config() underestimates the memory needed.

Use usb_endpoint_maxp_mult() for isochronous endpoints, limited to
EP_CFG_MULT_MAX because the descriptor can hold the reserved value 3.
Keep mult at 0 for the other endpoint types: cdns3_ep_config() uses a
fixed packet size of 512 for them at high speed and does not size their
buffers by mult.

Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Only take mult from the descriptor for isochronous endpoints; interrupt
      endpoints would also need changes in cdns3_ep_config() (Sashiko review).
    - Limit mult to EP_CFG_MULT_MAX (Sashiko review).
    - v1: https://lore.kernel.org/r/179801393049.3166790.11491250095247763023@gmail.com
    
    Similar fixes:
    - e9ab75f26eb9 usb: cdnsp: fix the wrong mult value for HS isoc or intr
    - eeb0cfb6b2b6 usb: gadget: tegra-xudc: fix the wrong mult value for HS isoc or intr
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/cdns3/cdns3-gadget.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index 380c4fde8298..a0e3be02f8dc 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2291,7 +2291,10 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *gadget,
 	priv_ep->flags |= EP_CLAIMED;
 	priv_ep->interval = desc->bInterval ? BIT(desc->bInterval - 1) : 0;
 	priv_ep->wMaxPacketSize =  usb_endpoint_maxp(desc);
-	priv_ep->mult = USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
+	priv_ep->mult = 0;
+	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC)
+		priv_ep->mult = min(usb_endpoint_maxp_mult(desc) - 1,
+				    EP_CFG_MULT_MAX);
 	priv_ep->wMaxPacketSize &= USB_ENDPOINT_MAXP_MASK;
 	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC && comp_desc) {
 		priv_ep->mult =  USB_SS_MULT(comp_desc->bmAttributes) - 1;
-- 
2.43.0

