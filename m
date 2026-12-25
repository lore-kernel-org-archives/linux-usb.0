Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224344;
	b=tdy87x1CKWQAOhOxpctQLg25sQuMcbPogtVezCmkFcS8EO/eDE6gH7gRIhUyDLJyuREs
	 zk/VcMTWOEyYKxx4vsZBCnSItR2AXLreR60CoqBgt+1R1TWxl/KrfBz/0IXIupoMQPjQg
	 H8Tt7EKHdRh+5Sd30gKAAOjGi+eUCkKALgrBpot5XW50oxAeMYcvlnaTjuytrNc+Sh+pE
	 wjZELZaL0CYFZu3xh+iGxz0xseHC6jqbdV60yE8UGnbncCt49mknOVI0rdDjHgbkpeaCB
	 h+iw+IOFJc6ghiFH2gP3SRwI25y07f5o1iHattxrcsfEBzqre7cztCJS1nsYnpYSzEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
	b=hyXtZh4AIU9z5fGrnbKCLCkaKtvT7Id9/tI33hORl1Z0xg15uQH9UWBvxteub6M0CNth
	 vFsceW14226ZemchmpECcPno1slRP0Z0BJ+iIXDcan4GtezsWXZU+aSjxBJi6iBvkZIoQ
	 ddIM9CQiQRy4Fo4IjU739mFWiUVchSZbjwdFSf77wi4bmk7WBOkoAlTt2Qk+yiD7u+K/9
	 drLYRNtIYZ1D5xZHX3i7I7qtzzvhhaam+gkDAD7BhlKVE8/QpZnzLp78AB+UFdUA5PjV1
	 nczp0pws4ZGnAP/I5gijrjWug8QsMxtIVBC9QKYIM/XdDLTpYv12TzxLFovj408NrRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzDxTPLA;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CE1606A326
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CE1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzDxTPLA
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5648910eec.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 10:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224343; x=1798829143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
        b=zzDxTPLARANgn8mBjkp08oskZmHjBCX5QTfabeGVyFeef8xHe7pGajJY8ctGNraq+L
         B+MI2ozT6SqBbSnuEo8sxMTpaxSST/HwjXpsFU6DBK5Be3xHW2uZEPwxcImebwnLcjEI
         96oD3L62naay70MuLxnZ/fHDQzIHN/OUN75zRPLfTF/gjeRmlOVqx+McWIgA7370K6ix
         I5llERlFOaausvLTN4oryMjCHu7JO5KEzKkScUqFT8Vm7w14d3w1WTm8LYCsMgEFsaaI
         8gv0L6bCBSQGGEJvhPZqAhPaKRny/MQ8ie+OwjDu5cll3xpWnKieX2xuF5oywV27ZClG
         PaJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224343; x=1798829143;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5ZGL3oBXfXIBRDUDfot2dlJSwKxdrOsATBNkBJmWQ=;
        b=nXYOq5l4+KTXhi01GdB2qBX+HkUZefgYiIMfaJf+dh6FIHyhoeZa6SqCpWcrTFaIb6
         Oemo095ItJ0Y+rEIwZEh7AeKpUBqG4x7ap48uK24qsNXOwx2iUl790inQGHalLPTxw3u
         fzoCP5lgNBsw45ofW9Lti3PiXGWn06hLaWWzGJIZvXS6jsQ1OlaJ7tXwhaX89820V5pA
         riJQifWRy0jqJ7THT7zTMB9k5mlAD1tQjgbfYnj1AxF+VJRSUBnmJN5hGMXqz5aZdq8I
         WtITpmIdqd0EiqsM46vaeCCBVMt0iqVPYaJr/qn3hmKjr5iC0+pezuoqc8TT1GnK5r9C
         ag4Q==
X-Gm-Message-State: AB4q+uFDgzL6dJQXFyANMEgcG4NM1P4mxXbMS8PmlNe7spaIL8yK6Gdn
	Tg0oddmNb0vzD4BA8Iwf7TzcvA2cR3leTnPpkEUz6xUrGC+R1pWYJK8=
X-Gm-Gg: AZFdTZc5uq/kjPtCIYdtwbD/Fl7tDhxCLbBJwmlxQgbhw2yoGbJfx/QzCngy5ykb88i
	iRYMdTNa07RF0jxTouSf+rwQ/gc1osGfF8hxcPMO2bcujCSO83Dv1C/r7yBrc0KYDiELBSEGAXR
	e9+vUxbQ/BhTXZB2ZDpp1koDfWWKWzs5c0QZYPLW08gPe+G1lVQHFSpxVZMBoD7krO9KeWJdNj/
	eKe2dmnrPp6uSiryPZsiDWgAhYQIiy28rhUvaXsi4SKs2K5UrE0HF4PSJpIUkIeJrxl12Cubm7p
	DjP8XULnC0sDD1ZVtAB9gNpqEwqPG+vGHBeaxSej74rYpwUzSgPmVYtGCD5TvBPpcMqGOJ/mdEy
	b7IDS6TjlZduxMdgVlE+PHhGkqPgD1f5AqF6RGaiZMCNbREDrzA3ufgFXpUIW7mwWBXu3+j7cEw
	mzqtwxVWgahGdacaBR86CJ6SV9/Gkbktos+JcYzuBqL2lbMpTkzwjj2pCqIlIbzIawDSpTcI8ac
	p/CV6MaYnFzmpYo0YDGRVPgNtgRF/TDdTsrVjr4ymo0UyjqSENtOTxKtWA9pWye8oj4imSLlpo/
	sGc9+SAzEDjw9EhekXwm6Byw0CpnbrYTKhj/yZANmOd1FyQ=
X-Received: by 2002:a05:7301:3c0c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38b278d355cmr16042492eec.23.1798224342973;
        Fri, 25 Dec 2026 10:45:42 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm21425984eec.12.2026.12.25.10.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:42 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.5642-3-zeroxjacks@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader leaves through out_disabled with
that request still in the local, and printer_func_unbind() frees only
the requests it finds on a list.  The request and its buffer are lost,
and after q_len of them rx_reqs stays empty: setup_rx_reqs() has
nothing to queue, rx_complete() has nothing to complete, and reads stop
returning data.

Put the request back on rx_reqs where the copy loop can leave with it
held.  The wait before the loop cannot leave with a request in the
local: it is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not.

printer_func_unbind() does free dev->current_rx_req; what it misses is
the local, because printer_read() cleared the device's pointer when it
took the request over.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index e0df46e..59424ac 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -547,8 +547,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, as the write side does above.
+		 */
+		if (dev->interface < 0) {
+			list_add(&current_rx_req->list, &dev->rx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1


