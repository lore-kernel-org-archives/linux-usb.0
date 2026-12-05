Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440396;
	b=T83pkEqT8d8YSRf3zWhtv2iaoTDve+KjEp/74rWGVok60wCjUFBFAAHfIpSQseCsC13b
	 in5887fOl1lkPsJq1S/V7DDuK6AZwK9uSr6dbfHxQGQPAD34Dlrt2P2VXg35Ra+heBljq
	 fiIPoHGdsy2c0qg9QG21+u4+mKX+5NCEqUXMj6sciv0ttnVC1YbUDj7z/SukAOFm/fHBJ
	 2eV0we+NCTqAukxCYkWkVr6/S/7qtLKBOKJaxc5KK7GEW16T9lGaPzRr4uLKxkdubjVlo
	 RF/mQDXW+pwnnL/UemPH/SToyWhLbDz9DB4+hcVkcfmGZ8UAzXlAWvmhaHWEGnMTaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
	b=bq3aL2F1zKQ43DtE4R2foIUd78M3IAYbWpDUPRFlLC9sQWutf37eeRf30K1L4nDkIZjv
	 9aeK40DCCTIx/w98/xgFq5fQkFY9tq5U15h37IqSjUAPKzF/GSf6MYXeISz0oMdxWMIhL
	 lyYyydOt2dFDXfc75bBah3LmopO55J4gZltS/DNkcwu6V6LhBS+PyMZvuW7JoFGMLC+WM
	 hPV6OGF3At+V2FjYhyh0Znlod+gUOO3jQiUtJd/T1oeblRb8DJIj+DdvmYNJzLnDK5dJn
	 e5sKbX5+9oceP47mwwhwQdlRNtj+ymEwWYfFJ+mNE3h4FXy8LJpws1iEo1anSCOD5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSY5J69M;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D617C606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 03:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D617C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSY5J69M
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b3559d2968so3592857b3.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 19:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440395; x=1797045195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=uSY5J69MMVonXit12af1TfyVd8JBHr1lCOwLPcISAi03NR3Zfk5sWax9CLfMO536B3
         gM1Mb8HdHa1K4lIbfgv+dvxwOnQgQpWMwLqCD1OuI6Q7CjHQiS/9L7OehIfByWacqek1
         MeRDobtbZTs6ynGqmdXG2VnIXv9BMzrbPQhc2Q7UC6NAQpuZz4I4xGthcUlfOqqGc2rE
         ciPt3+3nktiDhLa/8t5NF1CTwhTnOsR1xTNNlYMnIRsZ7Nv5/FPHxPNqPOE0N0s06Cc9
         c3XGDS4H+0kSzeStxs+s4uxVaH/6eUUiTAztUWX1gR+NTvNaKW702HoFu1V46lD86T9h
         02Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440395; x=1797045195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=lbULnN72Rro849Jm1r/U7QGjK/DOJG4JiwsPHtdb/+JA9ZO3E5UEHNMlsFAZwgXWOk
         Y6hhg2ajIbQwffLRUrf+T2Sx5WpQ49ToXEGSZVp9+jM4nap76djzjmQwH/au9zOxIZJd
         pTo9HZX5iqtMALnA/3SXkWer/tfWMeM4yivE3MmOrWlD89VxThUsZuvQfvlJ5FFpm9dr
         3Ez9IeeBSOZGa2D9nW8nJO4IpEdpUH3ffu0EXvlm1JwrxAXDURuBZDUxkxswzfG/IryS
         4K8DWkCAeKUbNPVor8ic5uAEoYr48ZxKytIK1v19Cm6sUe3Es3+yyWV8Z4BPsJtVxTBy
         oaUg==
X-Gm-Message-State: AB4q+uHgJchfiUJnNyQaFq/8y5MLVJDJ2+Dnu4qCpvS6JgUt1atmRPKT
	wm9X+Ro1yV/YjnrtpdvY8dPWEemWo/MLopUR3Sqoc8xdvfTr4vut/e2UGCzXk/yP
X-Gm-Gg: AZFdTZfWdPWRA/pPSstw2ZWQh1w9EP4QK31klZPOYHjmYdFkWQWGtEw/bHp81Uax3S1
	erYfocTuxaH5+MXP9Ny5DmqQ5R/HriuY87VEDEQ9lDFaUoK30/uKPcJceGe2SwobnQPyW+Ov5wA
	6zDfQPQJj4ab13es2d9NjIRz41335DDWzjx5XqXmnVfnabfXix4rGxIParmqrmdL8/6E24LNbwe
	qF5nwgjtcRoqor/RHB3B+TJ5WEj+RLtlFghVGMqSEcGsXU0Xb4VbAlKC4SLd6XCjrmJsGTOIgnS
	G3bDIWWKkixFq62yNK+dZRhNUIQ/rUDFHs0SQa0fMKiEPAYGbjMeLQj7da0WGqIpFmT5YaSZETV
	b1I1EUVdu5Xmwacnbo8NAfma3AeQNW6ddHp/ncyIheBJX8fWnENywD9Et0XrrZ9XlY2lJm1yX9J
	tFibMhyMXj0qi5cGYAv+Lxmuz0CDgPmOjA4ARx0qw+wbLTWz1MEVu15NDGlomTuQOYEWgqipWmB
	mTCrWVZZCNfG/jiGcvwKHNPhXTsPUg1DBw8Lj/v7aSkE5xB4jQv8Kj/zC5/0JPmb4690Vu4/dGC
	RWL6p6ZylmN41tX1kFDPZCouRLzayK37JrJ/Vxf0FBPtwspHqhVU96ha5X3Kz7qsMkz7LrzsoLp
	1rCT/Z4VcFZ9isWEqUdXydpaPCMvi
X-Received: by 2002:a05:690c:740a:b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b659dcd00dmr22577077b3.9.1796440394913;
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10f01sm17833757b3.41.2026.12.04.19.13.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH usb-next] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Fri,  4 Dec 2026 22:13:06 -0500
Message-ID: <20261205031306.25065-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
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

req_done() explicitly disables local interrupts around
usb_gadget_giveback_request(). The completion callback may acquire
spinlock_t locks, which become sleeping locks on PREEMPT_RT. Acquiring
such locks with interrupts disabled can result in a sleeping function
being called from an invalid context.

Follow the locking pattern introduced by commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
by using spin_unlock() and spin_lock() around the giveback. This
keeps interrupts disabled on non-RT kernels without explicitly
disabling them on PREEMPT_RT.

When pflags is NULL, establish the same interrupt state using
spin_lock_irqsave() and spin_unlock_irqrestore(). Otherwise,
reuse the caller's lock and saved interrupt state.

This preserves the original locking contract of req_done() and
leaves the endpoint queue locking unchanged.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 drivers/usb/gadget/udc/pxa27x_udc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..774e50d00d09 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -672,13 +672,15 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
+	spin_unlock(&ep->lock);
 	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
-	local_irq_restore(flags);
-	if (pflags)
-		spin_lock_irqsave(&ep->lock, *pflags);
+	spin_lock(&ep->lock);
+
+	if (!pflags)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

