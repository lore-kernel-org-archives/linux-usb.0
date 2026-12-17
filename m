Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532275;
	b=rqaMYnRMm9s8jQFqsF0SWb2smFswL1ltmk5qElnQRf78TH/A6rGMNcoSqNppGzWxllQO
	 XGdyt2vh1aUL2hkoLK9XekWQF72Og7InxBfvX/hmkAES6rX4uiJ6MIWzWK0cc1vkyWoTN
	 iPrgmhT45ljA3iQ4gqqcS1cFqAcYRizQx9vRpLqpZN8e1b0/OPJN+txs6ba5jXzC+HmSe
	 nrNK91Sg+ZRXEWHAewdyJtIrfiPsAlSbvgnwaq6Cso+KtcFn65sfdyyV8IeqzWNOaT0JI
	 3q0bvJg4ZQ1Jhse5C3U5c0CmPdaQs8kQqjqWI/3A7hu1tcvUGOjcgRT98+IACatwITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
	b=T2GEoLTjJQ4MyDjkbSfyvnVQFk6maL+xoERHmYrj4nk0RbDK11E9fli7DI9HtOCkWinh
	 MMeCrbao/3SbgJQf/+Oy0A0SqqGgGKDQugJKaFHQ5TghuaQPUXWQ6cz0ce6/EaeHB10M1
	 EoPJdEoRSJje7T36zWxWbJgV8lEo74dgP+t250vWP9K8/OR2ewBLYds2jiXkv33OCVmb1
	 7evZurHA9Cf3xh+NrdpXtEa1NgQ/NkV8DAK7e6As7hfQltozv7T+8HT79SSXbugejnMIZ
	 UVwobchtzlTV6hJJzLDxnnVGz9rFmvJcP37lfcrDzXUQWNZg+YOlUY3zIF6lTwEP9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftVgh143;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F64606A337
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F64606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftVgh143
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so495638b3a.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532274; x=1798137074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
        b=ftVgh1433SpOn+6qzgJZLLDjtmFA3e3/wOGOhZpU8Lf3DvjGgUKt/lXhXOAA5JSGST
         XmLVPCSjXRGf6EX6iXJ86TC9mWzxhWcC1KSlgcGgFUDDpFW/pCPWuvHHdYd+uSLJcaOU
         npiXu7daJlOWBbv14QxpQK6PUm8jagknpzi60b0YcxiSZL+MHMZBOM2QIhojOqsUyGC5
         sD2r6Bnq++omN8ipngPl5mH3YlRHLhiFwKD1vwismssy7U5n9XsBvPZtjRG7jb72vJcJ
         2G/IvE2OhQ+LJmIMDhlWLF4TpAzx35YsjL/87cH02Pqj+kWucTF7DSPhQOs6bAD/ZwAh
         k9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532274; x=1798137074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UqWWPDev5aZDvD59AImzs5B1RgcSwwrrj7cD+mGW7jM=;
        b=Ib72rxzBYftgV22ev9ORqDImz/BxZmaIsqcot7wieNzbnSpTvhf+aD5zvrAFxyqBZ7
         gPOxErPBsXGAkylLgwmlLFNpoJ+581Zb+yBU4hkcqijnBs2JirdkyAl3joFs3Kz7mIfn
         TuvJ9/1AmkjEtyAKmGoITSt8IvzPmEXzqDTLuzkRvuPT3CAeHPEtaXKZ1TBGm6o/E3o1
         0Aj5A7hjHhG+f2oUMxoR0gSPNg1p/o4oB1M1BpH9SV6kQvBAWvCeHP1Yb6QIz/XHUQno
         Ick4qXwWXq/oegUDGEFeWxKTweZm6qk70N1O3H9149HiBkATjZFhzscIzSHZhM6xXLcv
         7BQA==
X-Forwarded-Encrypted: i=1; AL+hErHO0QiSr3pe+BWzMXRd0b/0HracHbbNinLikV07NUl2wjeHFkj+LCk4xEr9rPcCrHN89dvptw75awQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdbjyGNEUZbT24VJWtcoZupSTGkPFdt2oS7lKnohv2uGCblHSe
	qB0uO1kyXKo847y6TbzsEdtND/Szetv1IoczyxdWyY8zk59kJYpxQWl1
X-Gm-Gg: AZFdTZfVbJstCFHE0Pm1KmBugQrqpV/eQaXxqub0S0X2ZcofNAnY1YQvOJf/4OWrTHf
	CfajbvsyvW6pKLHxirplkHR1XYAJrPktNgfdpZTw+YHxby4sN1O8ijrvX7TSYEp7xIG4HmO0HKR
	DV2NEsXwjDXvJQRZIUe72GJVg87pATInIVxS8T/aNcuKAMnv+Ytw2u3dCgCxDwN7Kh88A8QbDJW
	XzZX9VvNZsohjjWuBleGrPIs+bc/VXXNRH8YR/w+NysK8zlprOPZADoRIUONyXFh9GX/Lvb0FEM
	G0d0XsgQ0xpTRm8mXm7xSJzEbHR5ezStN2d2xvu8mATHp2OXEpRFIvDvs5uUABxytDVt0WpEwqF
	3/YNUOlNYgfqgm1IdpyMPpu2CoD/BzpssfU/BMprOmp03xg5u6XJZkESbM8eO3Nu9PQywI6lBvZ
	TjniXC7Oz5U0YEBQ4QZ364GY0dSYeA1FLAaL26uVQTY+zoff6eOzHg2ngm2GivXW2u73lpmZuMV
	5Ew6FGlaNVcQWEmxdop0vNCHKKhNX0YbgJRWAa98B5bZ+DazLWClRWe/3OxLK/QLhDjOGq9py3G
	yBYUEEkJ9XdpOsVqhw2x63AkwaT4J3h7xpKWRVptwWiq0jXFih4xYoSuQKudb8OG+XY+DIkEAFQ
	wncaunPE=
X-Received: by 2002:a05:6a00:23c3:b0:8e2:c860:db2e with SMTP id d2e1a72fcca58-8f211319515mr1990763b3a.54.1797532273987;
        Thu, 17 Dec 2026 10:31:13 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm7300652b3a.9.2026.12.17.10.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:31:13 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] usb: gadget: f_hid: reuse the IN request on repeated set_alt
Date: Thu, 17 Dec 2026 18:30:48 +0000
Message-ID: <20261217183048.550497-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217175938.485373-1-vineet789thakran@gmail.com>
References: <20261217175938.485373-1-vineet789thakran@gmail.com>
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

hidg_set_alt() allocates a new IN request and stores it in hidg->req
without looking at the old one. composite_setup() calls ->set_alt()
directly for SET_INTERFACE, without ->disable() in between, so a host
that sends SET_INTERFACE for the HID interface again while the function
is active loses the previous request and its buffer. hidg_disable() is
the only place that frees hidg->req.

Freeing the old request in set_alt is not safe: a writer in
f_hidg_write() may own it (write_pending set, between copy_from_user()
and usb_ep_queue()), and set_alt would also clear write_pending under
that writer, so a second writer could use the request concurrently.

Instead, keep the request. A repeated set_alt has just disabled the
endpoint, which completes anything queued, and the request depends only
on the endpoint and report_length, neither of which changes while the
function is bound. Allocate a request only when hidg->req is NULL (the
first set_alt, or after hidg_disable()), and leave write_pending alone
when the old request is kept.

Fixes: 749494b6bdbb ("usb: gadget: f_hid: fix: Move IN request allocation to set_alt()")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (review from sashiko-bot on v1):
     - v1 skipped the free while write_pending was set but still replaced hidg->req
       and cleared write_pending. The bot was right: a writer then queued a request
       nobody frees, and a later set_alt freed the request a second writer was using.
       v2 does not free or replace anything: a repeated set_alt keeps the existing
       request and only allocates when hidg->req is NULL.
     - subject and commit message reworded accordingly.
    
    Tested in QEMU (arm64, KASAN + kmemleak + lockdep), hid function on dummy_hcd
    (report_length 8, no_out_endpoint=1), host side USBDEVFS_SETINTERFACE:
    
     - 200 SET_INTERFACE in a row, then unbind and scan kmemleak twice:
         base kernel: 266 reports with hidg_set_alt() in the backtrace
         v2: 0 reports, no KASAN/BUG/WARNING, write to /dev/hidg0 afterwards ok
     - two processes looping write() to /dev/hidg0 while SET_INTERFACE is sent in
       a loop (250 sent), with a test-only msleep(20) after copy_from_user() in
       f_hidg_write() to widen the window (not part of the patch):
         v1: "BUG: KASAN: slab-use-after-free in f_hidg_write" and 637 kmemleak reports
         v2: 0 KASAN/BUG/WARNING, 0 kmemleak reports
    
    Not covered: real UDC hardware (only dummy_hcd), where usb_ep_disable() is
    relied on to complete queued requests as documented, same as hidg_disable().

 drivers/usb/gadget/function/f_hid.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e95..18e729661c3b5 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1067,10 +1067,13 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 		}
 		hidg->in_ep->driver_data = hidg;
 
-		req_in = hidg_alloc_ep_req(hidg->in_ep, hidg->report_length);
-		if (!req_in) {
-			status = -ENOMEM;
-			goto disable_ep_in;
+		if (!hidg->req) {
+			req_in = hidg_alloc_ep_req(hidg->in_ep,
+						   hidg->report_length);
+			if (!req_in) {
+				status = -ENOMEM;
+				goto disable_ep_in;
+			}
 		}
 	}
 
@@ -1119,7 +1122,7 @@ static int hidg_set_alt(struct usb_function *f, unsigned intf, unsigned alt)
 	hidg->disabled = false;
 	spin_unlock_irqrestore(&hidg->read_spinlock, flags);
 
-	if (hidg->in_ep != NULL) {
+	if (req_in) {
 		spin_lock_irqsave(&hidg->write_spinlock, flags);
 		hidg->req = req_in;
 		hidg->write_pending = 0;
-- 
2.43.0

