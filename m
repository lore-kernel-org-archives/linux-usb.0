Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224347;
	b=q7f2Tc7KYt39NVVqWLul8C3tP8d0tBm/kKd+QUHU2hM+gqh94n3GDFi0ZYrcvsh1C1lT
	 L9bhAUKdBjxho6vFTgRcY3xlO7OFVSYxMdZ4CjJ2lmkcYrZnmb50UyiXnFw0tJKiz8iQ9
	 c8Bpob9GSTyZx/dSjstGXsEGVAN8QT3ExRq3ryU1r4PWpJnZa1NfhOd/0QHCRTkNYHytM
	 krNvoJtHrBXS/6wA6Exc+QGBJVxXrautQq3xihuNdSmdWLU9wU+FQt7xyxS9xe/RKshza
	 F/Zc/b10ojPwF+VRTe/HgDbbeCH8+uNnRXcHVSt9cacJX5YFU54KYsdNFJWuugkQagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HbSx+sboecdc9igmgEZToahofiwXpXiUJA1oM44oCm4=;
	b=urDvF816n8pGMDe9eLNsgq1q64REvzMfp+rs6+z0ZT3O2FYKybAGLJvkSrIJK2tEe4po
	 Cq/mtIpU4lNeObsLQ1vDr6sUUyE/O7xO0sC5AuQaFE0DGiBOD8qd+D0x6O7PP7gPc4tQW
	 dJZMnmapa4M/sCyVjx6uacz3bSzxSPbP3ALcn1Ac3AoZcjeUJS/nj78djHS7X40+UQbbJ
	 UZeERudGHOTquBK9btt1xumGhEaeVyFsFVfrqvYdpLhRmNKiz93gjqCT8NNlzLu0BpuvZ
	 5zY2vgu/UJ8g/Wg+W2WA/6vS4nxfJgbWJdor+WQBJpXB53KXgQwge6h8nDkeDMMPHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZBr2PrG;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07B6606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZBr2PrG
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so4917105eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 10:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224346; x=1798829146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HbSx+sboecdc9igmgEZToahofiwXpXiUJA1oM44oCm4=;
        b=AZBr2PrG80GF5o8psFMKa3vumeBOOWE5FEj1iE3wEYkp2CE2tm6YYTSL1TMaN+cIUu
         V1emlNf/T5XG0rh4zKIvZOUVyifhoPLouRj3wmYz9mvEKtoaDBzykwZp2FQpsJCzhCh5
         6G7sJkbrzpumrfTULob23jSQYj6297vKkqq7djVRk9B7DeHEgFTS43jb95MQ6lr5+to+
         xc9qdot+JJ80XP7VM0zsZROyZcRQViKZN/crJ/SgdVbMKtlCSE5T5jNwinnt2+/7QI4Y
         AzmnEDb5InTV6MGw2yaxJdCfOw9Pg9T3XhMrm79Bk5HngCuihxvzn+L4ppW8feZUFpcR
         YUwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224346; x=1798829146;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HbSx+sboecdc9igmgEZToahofiwXpXiUJA1oM44oCm4=;
        b=WFhc5eokd7lDS4kX/ctPq5S5i0vVTfXoEkLyGcv34x2VY0RCCqwyHUrr/U7/kfyD9r
         zPnEyjBnUPl9upFxvL2dRLOAPh/lkjE/ooukuRXH0bLVyv9I3r8SB5uxRnZXx+/McK8J
         W1AlCARKo+U1ZbpTmtKd0VuvpUTo9Pxr1I15O/SoQeHjPdGRKsx8ZbBUTs9U+m2QbuIt
         nu/kAlYIXdjOFJ3bjaSDIup3+w0ky1xjizPLR4SwN7+h3bWPTus4HoT8y2ovyt79C9MX
         Ss4OPzbq1mXygU8pYSO64sIqCRPZCpAxwISTCaA2FJbwVcnqbIumzSfvwU665c26yZ7z
         QP6A==
X-Gm-Message-State: AB4q+uFR4/9B1G1f5mMo7mIu2nrQPOZKGBkYP4LRetmEC/+aWLYNgp5y
	PgQNfINuvAsKDcvIE2Dkozsy7Ri9rEdFNJb6EVCu2U5eJHugTY4Kd+c=
X-Gm-Gg: AZFdTZfr4Kz7v7ybJXcJGnDzz76c5LAYL3De8jV3tbs91FlXG/yT+JVTPpdp1CAzBaO
	rvb0WL1u/jV1UQDpmgjULKn5HU18iJK3PF57Px7i/xkyGIv63TFDIAQS5tP4FB7nTH6BOuzCguP
	pmUMuSz7ood8etGr4jTEcrqU2JCPL41Tlm71ThHgIFxM6b1pmsFPNyZzEkx1r29l6KvTj+wxfpe
	sMhqncOrozKFlbmfpIpU13YUQacZko4BmgwmYU2FD1RcWREa/zFhaYDK2VtWgoDcbnVR8LCGa1X
	PD4cmVYlMtLl5kv5cAVuvMFkOYsJLicOdVB7lq6StjR6Q9URL6qcW+dLwQ4N2g0AscrqrYUqyqI
	v+cT+zF3+bVlAPxeh/7qgg7KlQwOC6rjPKGcGcdwNpKGPhedGaHvSV0FONFWBuYSrEqlfCwcoMs
	CbKX6rUH+mLkGzb0zNhIEv65tdQXxRAhcyzFiL8bBFpx6kGnH7eKju4xUkfjmDmR+w2rgdK5Xab
	sWzSkUAu+5rElPLbebuhzEjenS/7qgGOzvxCBxY4mnkmVYliFPe3P7q+2raKLSytaiGAedc0Tve
	6jUS7AMSAtiCynaOC+q5lKnOJ+1+0BomDYAlmOfFWhLEhns=
X-Received: by 2002:a05:693c:2281:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38b18231599mr16463560eec.10.1798224345807;
        Fri, 25 Dec 2026 10:45:45 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm14315821eec.22.2026.12.25.10.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:45 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.8387-4-zeroxjacks@gmail.com>
In-Reply-To: <1798224336.9820-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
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

This defect is older than the series; it is here because the teardown
that the previous commits change is the same one.

Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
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
index 59424ac..96ffcd8 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1487,7 +1487,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1527,6 +1527,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1534,8 +1538,8 @@ static void printer_func_unbind(struct usb_configuration *c,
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


