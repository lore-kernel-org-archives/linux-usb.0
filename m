Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412201;
	b=AXMZJsh6yHrlIu7t77Eq8VWOgTP1iiyhxLI5zoBBdfEKPtmPJhsSEHG1RnN1GMsPQS1D
	 4efQkOn5z89aUNuGdkW79Z2gnIztEI5fJBxk0ZbD2teMV0pJFUyCAlSjgzaPNqKj+cu+q
	 4q6DEkI974zMRyor68v07Vh9bxawF0pdhHyuZQ+mqGt2NM253jL4XwK4YHCYnaUzyET5L
	 c+rQWnqyahneJa2kw6NwsyOjWcatWLvpobzzb0KBNBmvjX4GZeHuEfpMVJAg23sqLBwTr
	 ZLbYFxOMzSxmD7Dgi1kX6kHZM71nlxzfBnbT90UUJRZRAeRuEh1nzG6xsYI4KytltnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
	b=jYzte0u7Ry87cGnHLuUz7wfnmq/fDEM5TM+mC9nK5pChrHkXlAHKvvGko8tsIv1Vzpbc
	 ES2MA6eXmGgPuF9BhvwwZ+Pf7QYRBrGL5VP/BJnYUicD45LwckDoHbUcAxt7NVqt6K47S
	 0zIjA/X1r81lmSLsbfw/b34UAenTEQuEhGvgXmSmHBOjVgUVGL2DjS+9bqfd8AH/nZOjQ
	 qUvdj36k+gudGd40+QJEJXF83n/gcvsxZy1ulYm5Z3WbGOIyeGlwJxksrdW/IKtDWY+Au
	 FAmfKTOao72/PXe9SnJSHaICRbZnPAL+ej/DyIKhfSq5+iwdQgpLNMvqJj4NN0GJlGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViLtlY2l;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A45606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A45606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViLtlY2l
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71d900664so41035645ad.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 14:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412200; x=1799017000; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
        b=ViLtlY2l0Jia9flYhnLijJ5dEfgnMs3GXnvs4A4Sxo9dDr7HIYvSBDw0vNvMgb4Yg3
         bqTASIqoA6W15U3+PZ4e3tG2CgvD3htjDNMjDvl0TTTnM7Y/lcVbh1dS7a8Cb+HHBaRH
         PJzM0AVo95W1Bfag0Arpcz2FsO8Y+gQ5a08zjUjeGsvPNkc3n1w10CzSqTkETzi0kw+L
         bIxrC586sJfDzP4Dkc4SmEV94yYrHkcj+ZzRJbKtP34jKufo1aFtRzfn3y/iaFV111bB
         kjlJQjjNj/SS+juDlMxhkh7D3yXu4HOB4lLXyuXToVng9n+HWITDtBCHrHsyyPQpE0d1
         x73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412200; x=1799017000;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Imh07Zky13b4/VW1SUk9T0fRuCNibpripC1Vi2R2xC0=;
        b=xkwa763EaHYyK8DEKETTH+/0ViqrJKx8q2BXmONeUEv5s4/beamr8VnhqBBqlm3Ipq
         jcQx5YPoMJsv2EnOZcpArEvWF+qd8LsPgnpQZ9nJVbqgrtw5W24gW6+G3gzCNMFZMJ8l
         ZMlWVM5Z1wOFlV6F/B91nUoZTWgFCay95u8cWEGPiV8ANMu7cCBurYlzKX8FBDNE4+q+
         yaMKGCD7Y/og6ddkP4D7Czvi6MZstN4VqxilglB1cFujUMRwoWEijXMcjkosQsVKMagK
         VOvE0oCxwz8mvGIMQy9Ogr+mTG4Jj8Vc2rA2/cJkr2ZGWZfoluuCM4eM+Ew7Lxx4TE1R
         LaTQ==
X-Gm-Message-State: AB4q+uGqFAkJ07UQbCRsVH7KgMW84AzpXGIK1yuvfbvsStKjgLNPZDy9
	N39HJBbxWCAmLVvn40EpgYPF4Wr6fIBK/WMsrYB4srIENb7LdSRItuR13xKpOra3I+oI
X-Gm-Gg: AZFdTZe1SapuinA+6lQHREI2BXtnUr8I2cvYNs4i34P5keWCqA1RxRMWGxcs4LBKf6A
	XB4jQomLvgXO+DS5gy49Cvd6y8WqXcclr/NIYbHFtkflvmOa5YP3VLNwsi6p2OJ3txfSCCJMRlR
	G8hTP15XiPab03ghFfs9BtXO8fA5vnEwanMymqWus1FW2eq8aJOXRmL55A7oIKceYAKINmCKOkT
	c3HsQ4YVmOHM/agVKmN886BYIG38ks1NaXXgYQZbt/f6YDtL1sXu0Y7paKPPViDVtDHJMQeckj8
	miOk1WnGnR7/tPv+ortFgT8V73kDbc64y8+bagrHF2kZzpiKn1FbbiKOI/MbCD00YLmpjEfAoUI
	AWpWtnpwDnlZk/SsovKLkIbBa5194t8oYXBuAaphKnQn53RrpdHy/6RMwbtB+MUqDNwYxktVtE3
	9q8B+Y5O70wya1svMVqj6KOqYCEz64UwU6rLIhODWsEY9bLJ46NGiBztcW4992zt6SehmTIuuja
	6waPdVsSaAw4zPz9sC0eBDbFR4E13quBmrwJO07zFqbP1g1ymcT5K47b1tur1dYjYy1oDZRUYjI
	lSULWz5+zrXlqgu7tW98xVsPjDi3O7SBBFn7TAyWljmmY4hIsPi5I9HVsKIOgNH/lUMx
X-Received: by 2002:a17:903:46cb:b0:2f7:39e5:48d2 with SMTP id d9443c01a7336-2f7722f972bmr142125675ad.13.1798412200407;
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 3/4] usb: gadget: f_printer: clear the receive request
 that unbind frees
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219813.1023.2540624832321129463@gmail.com>
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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

Note for review: the receive side is where the use-after-free is shown.
With usblp on the host side and the gadget bound, a priming O_NONBLOCK
read on /dev/g_printer0 returns -EAGAIN, which is needed because
setup_rx_reqs() only runs from printer_read() and printer_poll(); the
host then writes 256 bytes, and the gadget reads 64 of them, which leaves
current_rx_req set with data still pending.  Unbinding the UDC frees that
request in printer_func_unbind().  Rebinding and reading again, on the
same kernel without the series, gives a KASAN slab-use-after-free in
_copy_to_user() from printer_read+0x387, with the object allocated by
printer_req_alloc() from printer_func_bind() and freed by kfree() from
printer_func_unbind().  With the series the same sequence is clean, with
no KASAN, no BUG and no WARNING, and the read after the rebind returns
-EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.

Runtime, on this text: none.  The run quoted above was made on the v7 and
v9 texts; in v10 the three fields are still cleared in the same dev->lock
section, which now also splices dev->rx_copy, and that was not run.
 drivers/usb/gadget/function/f_printer.c | 10 ++++++++++
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1671,7 +1671,7 @@
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1728,6 +1728,10 @@
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
 	list_splice_init(&dev->rx_copy, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1735,8 +1739,8 @@
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);

-- 
2.43.0
