Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704056;
	b=JeaG0zAdZK/4DnUd2Z26YIbtZV00/Le+gMIBEBN8KNzA62Kpd5T7vF6LI9vphsmy3qWE
	 eJ35qwafm82kq5cMyz5LCBK3taU93JYdJi2FeUt7ZXViE0i16rfuP97S1CMj20UcsMkZP
	 KHwd2OQPreeDTVO+oRZzKWTWR6SzCsM9jyPyX7k0sdIQG5PVnyAOEHRqhwmN7RkgzcH53
	 1T9eSTuQUn5izEQbbafiK84z6Bw/O1IqR+Q9pg3v0yKsMrBdcMbPTCkbC4m3Y4q8hokXI
	 0nKmtifjDCQbOSAYpEu/vc/xuJKsnWQMfj+/s3ilgXFxgbdmD5jt1Ly6uMORxLwklsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
	b=g1WMQuRV+QmNVIl40wtu6/oVkquP+jSJdlA/89S5gZweQpWo4JBICJTP7kkoGJXO0hGP
	 YccOnr/j/yXM+8svyMoHv6zW0TNorH1SpXmN/iJodUKCPqANkaJpBU/7Tvomf5t1YwXnm
	 m0/vHCqE4mRUTgHe1INaXwmZweB4T6PRs1dUOIeyXMIyL1eot2W7OeMDFdaM8U1Ni8Q1H
	 xYNXrgREa/c/Hy3EmdHmO7wJNPkYeZOp9qBmi1qo0GX66IF3FRJYH0e2M3waiCKtihP2y
	 5dIZqtuHRuHKR2LIUYVE/z+KAJlesmyNV3NwIrX/iptElAfM8STjqdwgjBqI7bDcr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjGz068k;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DEC606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 18:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjGz068k
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so7475280eec.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 10:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704055; x=1798308855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
        b=ZjGz068kZiqZvL8vp66LretLJfehF9co2cIcXK+Zy6YlblGiS2uZkyuh6/W1P7s+H6
         SrK5ol7CaXT4f8q+ipOdEVWGmJkDmfNUBCdsjQ6hK4E7Qlh1R0HpWDDFWoNhz1XXH2ZK
         /55jBS+nnJK7CMjv2g9j4teuY49p0mnsQbcpTnbVKiCaTDQLoasFUmpu2MWwvB2TThpD
         WOvqZ3vGndex1+/17HDjiIvuzFgWmdbGklb4Ed+LSrysVeifMK9U+MGnRQ5+TIoHMW3u
         wtJTCf5+W0f9uwpudC5ZGU+xlDmnHVVcXOKUjgo45mXFKRfnFhBFg5oLNY899iUiwRJ6
         Oi8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704055; x=1798308855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFGDzy6Z4gXkX2hd29sFF5H+u6038Kn0nInyIbElmBQ=;
        b=MzTFWIPCLiMFp29gt9b7Cb/11T54nLX9madTulIgnBnto6AZp0Wl/FCSggJ/71/YY4
         VOnGwKi1I8Wa3tEYieFODAhzfEXEqI18HOyI2kay5m7OhbbfJk+JynwlckKMS73RuDsX
         2zI4FH584+rDo9LRHJgjhiFE2ClSIwOmowvlsr5ygLYm+Rr+6JOx78abDOkVwUoBszN5
         vOqcVBO8u8uA3CjSam5fcMN0OUKVdX0LJkcPDIG2GKeNS4IOUtiB+3U3h7xBnyXEnu3S
         dKMjWFTlLbm7cVKZpcwdBTktEYPu1bWBc7iDuDqxRftfcNhdshUPWdPXImX/Zt/NJzAQ
         4HlA==
X-Forwarded-Encrypted: i=1; AL+hErF1INFTy8DbIl4CmdQrVp98zKfCMcKfjuDmcjR/AxdJSDuHFln5EEbhCw/JaXq1YLhl/m+KCtAPipE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiueeGvDJJ1uJjk2AHn78eyW7S/EzMJPhJX+1ST6ztp38FWjQN
	wzQ3ucEvSIbx65TaYLYgLNsKEBW/3UKdsZeRp9inz0WoNxoMYRZVRUQ4
X-Gm-Gg: AZFdTZdpevJaN78dfQZI2jvOf9PhZBkmMQPokXtClRF3z/IIxdDrxWI0xS/Voyhc5Gw
	8tJAoMJcM+fts3NtYQ6m+3J0Yivq1YslXWQ4hXZgQGV/Vzw8L5Fhg+urqq0s4q5KD9D5RSxVdkd
	GK+jKoH/gKZ3K1gv/uQ++vBDXX1/aT0uIo6LEWIEFLJD2dZLh9ejM+6mqxFkUnMo+BSjLh987Y4
	qdfvzerts6y89roChuGOz1ihr1vf4QzN1X+xLryNA0Ie9y8kchfuq6kaVrbwk8OHvmjggebi7Ji
	GDbzMefWLezmTo2pPviWhJj5mSApmvPlNXh7yswI+4rFa4itVlT32UYu0UkmS/Wf9NbgJ/p2x8V
	h0StOeLr/LTaWyh6X2B8UMvhAvsoK8As4N6zYr/5zdkBqM9fCYLA7YD0gHoh71bJ5AfxBA8iZgA
	Rncf4F69wDD6JPYLg0gc76Z733c7Sn5soQ5VXDd6Nk28UjGKszNLxCitxXQ9mEfoAW8yNfEO86m
	hrqakfIsbZQFgXF0WU/4Wtuv5iLNkalRZG/rwl3HHz2AOZj1PMQrJO9rn6BnFjj+LQr9Lj4h0NV
	CvT7mOrwqkA1FGeTWXL6CYOc+tWLxVn6UvlZKvKgU2iwCLWIsYDlaeGwoJaHfw==
X-Received: by 2002:a05:7301:408c:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38a9a3a54b6mr3371454eec.20.1797704054774;
        Sat, 19 Dec 2026 10:14:14 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm9803139eec.24.2026.12.19.10.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] usb: gadget: f_eem: don't sleep from the echo-command allocations
Date: Sat, 19 Dec 2026 18:14:08 +0000
Message-ID: <20261219181408.349083-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

eem_unwrap() handles an EEM echo command by allocating a request
buffer and a completion context with GFP_KERNEL, then queuing the
echo response. It is called from rx_complete(), which the OUT
endpoint's completion handler calls under dev->lock taken with
spin_lock_irqsave(), so both allocations run with IRQs disabled, and
on dummy_hcd also from the hrtimer softirq.

A host that sends an EEM echo command therefore reaches a GFP_KERNEL
allocation with IRQs off. Every other allocation in this function is
already GFP_ATOMIC: usb_ep_alloc_request() for the same req, and
usb_ep_queue() for the same transfer. Use GFP_ATOMIC for the two that
were missed.

Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response issue")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Reproduced and tested in QEMU (arm64, KASAN, lockdep, CONFIG_DEBUG_ATOMIC_SLEEP),
    next-20261211 base, dummy_hcd + configfs eem.0 function. Host side: usbfs
    USBDEVFS_SUBMITURB on the data OUT endpoint with a crafted 2-byte EEM echo
    command header (bit15 set, bmEEMCmd=0, length=4) plus a 4-byte payload. The
    network interface (usb0) is brought up first so u_ether has OUT requests
    queued to receive it.
    
    1. The bug exists (unpatched kernel):
       - 3 runs out of 3: "BUG: sleeping function called from invalid context",
         in_atomic(): 1, irqs_disabled(): 1, in __kmalloc_noprof, called from:
           eem_unwrap <- rx_complete <- usb_gadget_giveback_request <-
           dummy_timer <- hrtimer_run_softirq <- handle_softirqs
       - lockdep also reports the same spot as "inconsistent lock state"
         (fs_reclaim taken with hardirqs disabled), same call chain.
       - the kernel does not crash; it continues and the host-side URB still
         completes (the echo response is still sent).
    
    2. Root cause (confirmed by the trace and the code):
       rx_complete() in u_ether.c calls port->unwrap() (eem_unwrap) inside
       spin_lock_irqsave(&dev->lock, flags), so eem_unwrap() always runs with
       IRQs disabled, and on dummy_hcd additionally from a softirq. Its echo
       branch calls kmalloc(skb2->len, GFP_KERNEL) for req->buf and
       kmalloc_obj(*ctx) (GFP_KERNEL by default) for the completion context,
       while the other three allocations in the same branch
       (usb_ep_alloc_request(), skb_clone(), usb_ep_queue()) already use
       GFP_ATOMIC. 4249d6fbc10f added the two GFP_KERNEL calls when it switched
       the echo response to its own request and buffer.
    
    3. The bug is fixed (patched kernel):
       - 3 runs out of 3: no BUG, no lockdep warning; the echo command is still
         queued and the host-side URB still completes with status 0 (confirmed
         with eem-test's own report: "status=0 actual=6").
    
    Not covered: real hardware (only dummy_hcd); whether an allocation failure
    under real memory pressure is handled correctly in this path (unchanged by
    this patch, each kmalloc/kmalloc_obj failure already unwinds and drops the
    echo response, same as before).

 drivers/usb/gadget/function/f_eem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_eem.c b/drivers/usb/gadget/function/f_eem.c
index aec8c89fb122d..06cba6a1ea14f 100644
--- a/drivers/usb/gadget/function/f_eem.c
+++ b/drivers/usb/gadget/function/f_eem.c
@@ -450,14 +450,14 @@ static int eem_unwrap(struct gether *port,
 					goto next;
 				}
 
-				req->buf = kmalloc(skb2->len, GFP_KERNEL);
+				req->buf = kmalloc(skb2->len, GFP_ATOMIC);
 				if (!req->buf) {
 					usb_ep_free_request(ep, req);
 					dev_kfree_skb_any(skb2);
 					goto next;
 				}
 
-				ctx = kmalloc_obj(*ctx);
+				ctx = kmalloc_obj(*ctx, GFP_ATOMIC);
 				if (!ctx) {
 					kfree(req->buf);
 					usb_ep_free_request(ep, req);
-- 
2.43.0

