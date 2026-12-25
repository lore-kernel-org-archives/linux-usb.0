Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230771;
	b=OxzxplUIjYyXAAT9iF21hV0Kixdn4gszVg88YoRgIEwSEYtitmefgOa4v+SwZ3PahyvJ
	 zLJLUg2stP5G+LdMoXRQbK0jKNU5BY5yw9sbb5pPSAjj9QDuqmSgYb2apHOkHCkaOTXHN
	 53ZEwUsS46EVdV2t81o2WIn9DKOhQOQR29okPJmxKNYymffXIymRkv692v7h+aFlKCeTN
	 7mCmcj2KDqT7H6+cafPqpCfpYw2pU45hrxhaqQNq3LCo2D62R7weDk9QKaH4Kl4CHNv7z
	 vDHvKzXfb52HzcoeUW4c4RJkNZSY2EpibHLanGkYldvcmfq6udoSd9D7uXzptm1UpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/RIfaTPKbcacr/u+5PcHMGMmoAJhFznrAtjhC13EY4=;
	b=J2WslhSLK7QPIbZClEvdRGo5AGJbmygK+YvdacRB0JViPiIbUjL6fAGM1rr/CX1fhCns
	 j3pnvYwimSEmRn7SRdU4xGW3MKKnkvJlsFVB0VWxcpGt5cF/ji79SGP/yjWXT7G4WhWNN
	 xs+J6yQ2VP3Cu6Zi79WMu+GLXXnDY/QAgF8k3icU3ZYzMNjAsxw0wtJYEh75Kv3uWjGBb
	 swVP2rfbDg2iEd9hPdZuY3Lc824UeJbtAAj3EZfLjF9DtQe+/3FVTYcDCdaLOH1eHWAiO
	 C0JjoUbWRn5MoPArTh24MbGZBSvkvoJ+7xgB4lBAtCC9wzkmATIyyFjg0DmT9AQkWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ludYZic4;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D11606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ludYZic4
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2302652a91.2
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230770; x=1798835570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+/RIfaTPKbcacr/u+5PcHMGMmoAJhFznrAtjhC13EY4=;
        b=ludYZic4BcK+I+XGxaQ/La/Rqh2io7RHsZFL1VmZgR6xohUePwGXz6c4Xb0kHappBI
         CEMJsjAZxjO7mX82pBZ0+sBzvJquwHq+BeY63GG7lxFqDdyXnMc1qGIRHCc10QIdUBCO
         aahvPY+PEerUpEnOZFLEm76TklSfLZzpK6AyhUYZNHSJNW3qMM0avA6uNeOOpwrcsJn+
         m55d4wRKBl2Wi99IVX2PnsLSTveKNU4pD5Y++PubSjIL69ANGgcEyfxBDoqOZTQdk/Xa
         Mmkefp88GMOSLziRs1VWjJ4TVWDyETzVmTaqitYYb5kBsMAZMZwEZ1FUyusWVZBzs4XX
         STBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230770; x=1798835570;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/RIfaTPKbcacr/u+5PcHMGMmoAJhFznrAtjhC13EY4=;
        b=avwbupn2PpU93u0QQ85mTCNZY0CIC4QHXFc9y1AvQA6bJpS/CZtubMftcmAlyyFHcL
         DaptGetLg69W/wFUfHNmYTrHi1cbAbs9JZokEPzJbAeJdVPwgKlA2y77g2C7D7p1NW8o
         jWFFdtcYLh2l49nvylPiAQhbW6SpMh1C5EDCm9CmMRajh0DUYC5LkLK3Zf6jFgAfvQiz
         i0whQgC8QDS4C/jZSjYrWn386khYef/MiHy5iiTu8BX6avW2fNW4UituhxuZ5vX5JqkA
         l2PCJt2qkIUAnqnYnm6buUaVwvNPRJLdj6uJ+Sq/cNBSfyU/8iaZVFuj1KsWcMWTZRmL
         WY/w==
X-Gm-Message-State: AB4q+uHWAwtC6EWOnzIB3wXCNTtawVm8AgxkP8L5colO45AwQSeyeCSv
	zkwmMrxyFzxVrtD6V2XTSmQa3yD++zlaZyIqBfzzo3pTdPUUihdYbOA=
X-Gm-Gg: AZFdTZdlq+53TWQHzTIkhVPyYyYiUJSezVXFiAo2w4K7L8b39vMekjmNNkFslUQoqmA
	fvqkym/vdKjtzj0EgL4mfNd4dOoLmTwQfqKqyPq2Qv3dhdDXtyQzvQ+6zUVAQ+XurCKL7il1pZP
	mEsMi5pg9s31AlraXgI+hR8+i3w6+olSA8gXngEzawSY41s5nVS0oHiJx9gmwx9O9zF0tcnEfdz
	sy56BacHUERS8GMDf6lZpqpDWYa/+CpJ9xJDhT8wk7oqTK6+waM4RIwI5J5CHADRyFVRpYiTcS+
	q/aiJC65hYmFveXzLQ60qUhF68BTuZ4XJ8I+6iocTwSgPVhAm//UJZkUaO20WbSASvay7OoPslu
	GdgGSuVCrvu/fquYFFW5hrRJmmaZ5t4FU60MZVhnkdvhJeGS0wEdnh1PFbGPetsY1OZEdnahrFM
	wXgtbjXgTzUtI2G5nSImVRXN/BohUQhzk40Z2T76nmyw1aaAKpbYY3bWNcIUOpyGWTOFsSUTt+U
	STtAQbp5TlnW0Lcj1chqwkXrqHzxBSisKWW5IzaV96L/FrJQabUVwUIiXAQPbRQ0qJGH7zlA6dU
	DBZWugWic6AsMJk7HWeBPwFtYVdc0QMr19bNl3uTtLaPmI0=
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id 98e67ed59e1d1-3bc283ff795mr3347813a91.19.1798230770289;
        Fri, 25 Dec 2026 12:32:50 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm11072710a91.0.2026.12.25.12.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:50 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.5958-4-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_func_unbind() frees dev->current_rx_req but leaves the pointer,
dev->current_rx_bytes and dev->current_rx_buf in the printer_dev, and
configfs keeps that structure across an unbind for the next bind.  A
read that stops with data left in the buffer, on a short copy or at the
end of the loop, leaves all three set, so the first read after a rebind
takes the freed request and the stale count, finds data that no longer
exists, and copies to userspace from the freed buffer before adding the
freed request to rx_reqs.

Clear all three where the request is freed, under dev->lock as
printer_read() reads them.

The three fields and the free that does not clear them came in with the
driver itself, and moved into this file unchanged when the function was
factored out.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

Note for review: the receive side is where the runtime evidence is.  With
usblp on the host side and the gadget bound, a priming O_NONBLOCK read on
/dev/g_printer0 returns -EAGAIN, which is needed because setup_rx_reqs()
only runs from printer_read() and printer_poll(); the host then writes 256
bytes, and the gadget reads 64 of them, which leaves current_rx_req set
with data still pending.  Unbinding the UDC frees that request in
printer_func_unbind().  Rebinding and reading again, on a kernel without
the series, gives a KASAN slab-use-after-free in _copy_to_user() called
from printer_read(), with the object allocated in printer_func_bind() and
freed in printer_func_unbind().  With the series the same sequence is
clean and the read returns -EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 9a73003..df9b862 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1510,7 +1510,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1550,6 +1550,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1557,8 +1561,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);
-- 
2.34.1


