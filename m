Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962258;
	b=sNqQAx8IXOQZDO33fePaKiwE/tzSReqmyOw7M0LvWRpkH+II1rBtjjPs5mbv3UOdfRuE
	 +yUVcrBwRpYGTH8LJBTw7D3TlrdutRi8x0mKEtdvPGi9ausOx8Pnqk0fzJYduBTkzL7Dj
	 OgCsYxwIeTN1Y8QWpeV0NuGomCKKALBH/q5LQIdokvTGctcFfxUYo9579+0otRDqduAtr
	 3Bm7bSKTy/g9P/MenHGEiEGqhB8UZ7BSMIbTK+1gG2jymdSjyLPbjdLx6yHLRj7afGlES
	 U8FdM6kZC5xPnpw6qu9s2g5URW9MXeyb2sWiY8hnW3TQDeMzP0ub2W8//ok2DF+azFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
	b=EUMCQhu1IAWnhD0SCpVnT+lKrDISumYNqaSVkEStK755pbJH4E4oAf4IkAHuTvTx30fR
	 YORVa1fpBKu0wSABZrWxrYav7K1/JyKz+6hUTDJNBEdx25IzPRJtMKZ9ajKf4BBFcjFt3
	 bjUPAs5kdaiC3ic6wHc1TZVPo2uqSC7vTrITW/re+Tm/tEFe57shlUsFTgFXhN0ln3Qoi
	 JOyH4tRQSCA00SEMHW6DVXXmKgC4jolR1hs8ZOv4yebyr8M62mNmw32cr606KaQziGBi/
	 ohdZ/+FjR/vHHaQ+KpSJByQGgcP1oTX9cN6xAMhdF2yUw9vHuLvxBzUkKKj/Tme/3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evWNwwVZ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C1D606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evWNwwVZ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec860521d9so849558f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962255; x=1798567055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=evWNwwVZIVJeb+1KBY47/wZKB2ce+YDXsheWCBTAJPBCXNSMpZP/XBUtGHMem+1b6W
         MqmXNjb4eGex1/cgkpTZxIb2aVkojM6UHkpUL1czRl0by7z8wyKm5cBpg7A5gyrsqxLp
         DN7XoRpEZL/koOuinfT2fK6Omv+oI9N/XlXH4ZzaBYoueJqA2mhy7MpQKmTY868xv38+
         /m6WFFOxFwXfiygDWxoQF+B7X1lCxxiuiG8VpVbJE3KUCQ5V8mGFy1E+sx/HI/3lNtk+
         KzSGT0EtcczQhqZUdCqtYzohK1WkDFq6DLRI3TwNNEyDAYrRhjePF7mwBqHBrMfRzfPF
         6b6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962255; x=1798567055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=qjIcibZpoC6ItV/6KKP+CWGVGtXyfGtirGwswGdvtVofLKxAg/p/TBTV/xqDxXRQrk
         LtVbbKw8fT/+/oXyCxpbSYmuLcwhGXRDkwvilxrBD1NfAQpYCr2Tti7lXJ4tpWj08fb9
         j6uryKCQYW0PLcPnrFBf4tPmlKDGnxW1PHVB3ZKN7bzN615gZcpA0bpaFDKMqtm/FBs/
         ReTcQFo3EMTt2ljRrmBciKOCjV6ulvkSpTB0SWZgyZDZ0yNrBv1amv8H57kxPw527xyI
         Fi0NkjoP5gmC5Uvyy0qJDFJmVz6xF853tBAX6PXiRkgPuBfrwEYydNIMlL3QT6TFiLJr
         5ezw==
X-Forwarded-Encrypted: i=1; AL+hErEMvJNjBJH5jrxvbD4LQL9dYxiC4JBQPeDStf+ZYg+bI/PgWh30gRJcn9luPIRyv2Juv2OGcsbxYvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUisV8SjNo45dbsitC4q985GEKDpae/IPwq0O+PyO4ljEV1Vyv
	xkY1tDYNJQLdfTasqBZ12PgJURMJ1GyQT6fQFIbJxhXTuJnia8Yd/rxe
X-Gm-Gg: AZFdTZe0nEkC9C2Lc1Ziy2t6FsepoqyDCMKTm6QRDenn22RgTUk7KanS1MfJuQqRgkI
	br92JEg6SXjf0H6fEwxg1l+8x7X83U9W8tiBemdWtlZyUT/esvett8mMLx3G2bygj8PWa+irO3f
	VbthUNqEHz5jIOCSvdfygEUJ/5UJIkKnVvthbEqwysq/HGkm014doX7saTUnuFEbm6DzlISeLjn
	ftp2Mw8e9u3ZN3Pb06iffgAq76I/z1xN/DuS/rAkeywG7jL75GWEImlIaPYp6XVGfj08FISCbye
	OBnDu8YPcUF97V3gJiRZxot218iMsLG3Xag2IYOI39baGqhqTgIi+EMPXSvE7IamT39bR/bh2bO
	BKbON5My9DPxGicDnX0Z229ae+6NyteFa75efOSQ0o6kjvSgjdsz9Tacps50DBH8g29U+6GIlxG
	vMz/ZpR3LXKVJYXF8l8tGb7I/pW4xT3k05zQlPU78suHNl1NXrRVyfIpqd0J4QVkFek5PFd+wYY
	TsTTQmRZv0dY660k7SHhQNMKFuUABBFeKLoNWbNsnQMb6aB/ccYw+204AR0yRQ3qE252sNWOq16
	m/BgqrmynrOy7dEz3DsSKeBWbT5FCKvw9ipnVVsZWGapxbUzCqhqRioSkrGWDx2LmoveugXP2Uw
	tFqmQP1xw6Ohg+WyilDJvA/TbQtzigUmUMfbhxtjGQrQwfdYw0OsOqGr3FkPnbfN6PZTfxyaJyG
	PGImm3LkW4yq9EYem2JWJGATDKK1rBbMA/1G95Yz1hOXWu5kgZBrflHVD2PqUE
X-Received: by 2002:a05:6000:430e:b0:4e4:eff0:3df2 with SMTP id ffacd0b85a97d-4effb74d577mr5839388f8f.0.1797962255368;
        Tue, 22 Dec 2026 09:57:35 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:35 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 1/7] USB: core: factor out waiting for an urb to become idle
Date: Tue, 22 Dec 2026 18:57:26 +0100
Message-ID: <20261222175732.58496-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

usb_kill_urb() and usb_poison_urb() both wait on usb_kill_urb_queue
until the urb's use_count drops to zero, that is until the urb has been
given back and its completion handler has returned. Move that wait into
a helper, so that the next patch can wait for several urbs without
open-coding it.

No functional change.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/core/urb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b50..ec302a61c 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -681,6 +681,15 @@ int usb_unlink_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_unlink_urb);
 
+/*
+ * Wait until an URB that has been blocked and unlinked is idle, that is
+ * until it has been given back and its completion handler has returned.
+ */
+static void usb_wait_urb_idle(struct urb *urb)
+{
+	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+}
+
 /**
  * usb_kill_urb - cancel a transfer request and wait for it to finish
  * @urb: pointer to URB describing a previously submitted request,
@@ -722,7 +731,7 @@ void usb_kill_urb(struct urb *urb)
 	smp_mb__after_atomic();
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 
 	atomic_dec(&urb->reject);
 }
@@ -772,7 +781,7 @@ void usb_poison_urb(struct urb *urb)
 		return;
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 }
 EXPORT_SYMBOL_GPL(usb_poison_urb);
 
-- 
2.54.0 (Apple Git-157)

