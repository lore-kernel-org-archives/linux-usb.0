Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584255;
	b=IZ3YOBaqtN5H7iUM+DrAtDKlFJwamgEIC/qlt+4O+XAqUEpxb6EFRQbZcq3Jmht0lh+A
	 dkrlwOcmt/7efxIqsFx8ALgGB2P4MgVCZi1rb5sCGi58J+FO6jL2rHTNxMA78N0xgvvmt
	 EEOUZPa8tLeU+3uO7N1optq+BEPUWAMqqJIQxXyCa7xQ1O/1bZRi5x9ywwaZ9mjydaj8l
	 jU15hZBUkjF1VmAykxLtvfikbWU/LqP9xKLGuqRAcBmmWqVtCwTttcbuBi8jb+a82Nhv1
	 dd5/SPrp0YUehtsq2W1ipt/XOZTI5sqNyh9M8Cd8qdNp+zU3stmr6KmEVi+DtodlNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNx7tJIsyTbOek0Y92cPh2egBpu+rsCpKw9ixe62aLE=;
	b=PaNHT21uZC5iaKU0UOFulsvkAGpJfcgfgX4M8XDWbrUSilnYJKXymTlxpINl3Tt9E6CM
	 IF3JL/bmzJT+RlqwFLTkq+TUBtVJkflDv+Yjl64Bvfnd/EpC3CXrX8mmRBBEAmXW7TgcR
	 bmsi92pX1uPa+ukUJ4134xY8dnV5MjE3p6xOa73nlABLB39zkh41Y094ynWWZDTnmyZ+7
	 nwFz/oFEtJW0qA7y4bXeAe+2rf+gpqqTzqxw6Ys2sPMEu5I31d4k7FMp0e7vs/z3ONIQB
	 AiZ9F8P4bHK79g7RTy0shg+h6Vcf7/YakuHV58IrZUe/QcfZAwBjBCBIIOoF1WoilYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=sb66RDZk;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0B3606A331
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=sb66RDZk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f3f8e00920so2087785ad.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584255; x=1798189055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNx7tJIsyTbOek0Y92cPh2egBpu+rsCpKw9ixe62aLE=;
        b=sb66RDZkgI6mKhzFhbGLyCNE+vTjOToPsljsSfEADLNPcUdqTsbF1kkwKR1TM2Y/N/
         aPbsPj9AEYzkCvoXeA8EUC9GYiUXTNM2gbPq7nFAD8YnyDyeTVtObme/YvnPQAAtU8CA
         a20jFs5wkWyLpVCR5leAs2I5pR9Fo1xJbaTbDoF+j9m39MJ5tJ2eBOj3c5+LBt+UEICV
         k72lrENrCStDFprQQgWrBwbm4SkhqX3TDt7vux+uqjv5Wk+jNKt7s78JXaX+3Fn8Dmcu
         dnIItHexik21xzMMnnCX/gbXd7tUmDTKUgUppMzC4EvK0HfHj50FsytDXN3D1GwPophA
         j9eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584255; x=1798189055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNx7tJIsyTbOek0Y92cPh2egBpu+rsCpKw9ixe62aLE=;
        b=NzA8HL4eqRDhlwUAL4xrQKjRXpPyVBJzvysnrGYoyl6XienfyvaGyXXiSoe50y5WYS
         G8sZ1BFKuxZ6f3hJvYwqxTGX7IKcOQ8IkYa3PLC0+RAwumxzpfQsPBEjISyEPf5DJWna
         lNHbZJvbahwV8Sj4BpS6P6W1dU+3+KF2ryGKVoFfKez4UUO9I1KpvoxDIAMwqfCu5PmF
         RO0aAO0RAedyg2vHszKLORPvYY8DXKh7Qcs6lQHy1qrgB7kjjty4xRpFZccFEIOhE4uO
         IOsiGScBrAr9NWCzlidC2e6PtPaKqstQxDklRdcpyI6pRMmqgeVpn+o9TvTB+99+xlH6
         9LuA==
X-Forwarded-Encrypted: i=1; AL+hErETDF9Cq8Do9SljkXYRg3feGcGXOYyW31Gr9KRVY7MgVlB+iv1e84UNAoUOgvG4IeL6q1MfeuaHJpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9XrqDu+0zCxyYFetjwlLJUBxAaaC4MLgychfFJTQjVzgMHb4W
	u/cdORQgoE82wiXHrW7/RpKczEvXuaDuDq4xEZ02CPCq4pf3AV73RTu9RRYRHn4N4VI=
X-Gm-Gg: AZFdTZeg9l2qlS1wNMXdT3DZZFzXbKKWyV0tW3JLUcfEP007EIjPv/vWM56dEE4u23Z
	Qn6jgzDFKZ+aPeOCdTb6CI/nIUBis6ZF3Ar4uIvEGaaW6wolAKUQQXolYUwEx3kLRplheHLEEPE
	ZCVRGexDgcHgVwzh4E7AUIXfDzxJ33d9nLmQ+r45XPRTsA8D9kYksdRk0gexhJ9YtRCkkezWnk2
	yWQ0i3IYgXNY3xjeKJ5jnw6S7/iwtD8K5HyoUGgWjwQMQloSnVUaXnAI2VXZ+ODBMU431ko/ZZo
	kQOZfjkuVULUbATvNC2lj6MJFhBa6lXTGIg01cI6OYgnxwDAHIMKglPayaJXemEgMYzyXNRE1wO
	2s6+89BqxcFgu07z6aZF5CQPhvnxop6ivF/cng9egNtuDuF1ndSKiJrsYu/VkCWdmccnnmWhuoo
	jYkRSRsgK0Oem0drhtqUEPcbWK9UE/RgK2r1OBWCGn9NWdhUEPJwBxZfubk63YZbaDuzcHiWjJx
	s37Xx0SkOAeSPKXV0MmHv/IYPX62oBOGHvY9db/3KcUy0E++cPU/YjlS/aBBuoXrsVWw0UanQOC
	6LVaxchUWYybjaQjCZNmGbU0prquyRA4BLVH14ot1hpD3DhBhu4AsivJgG/vu59z160DuF71a3r
	/dMS+QRjMDxUtUZvxmpLc8QxJxwAK8xI/yC0=
X-Received: by 2002:a17:902:f685:b0:2f0:c1cb:c61d with SMTP id d9443c01a7336-2f53b490620mr44426145ad.33.1797584254934;
        Fri, 18 Dec 2026 00:57:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9ca1dsm93308805ad.46.2026.12.18.00.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH net] net: usb: usbnet: clear EVENT_LINK_CHANGE before reading carrier
Date: Fri, 18 Dec 2026 08:57:33 +0000
Message-ID: <20261218085733.3906240-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

__handle_link_change() clears EVENT_LINK_CHANGE at function exit rather
than before checking carrier state. If usbnet_link_change() updates
carrier state, sets EVENT_LINK_CHANGE, and re-queues dev->kevent while a
prior pass is already running, the trailing clear_bit() erases the new
flag and skips the follow-up carrier handling (such as RX URB unlinking or
carrier-on recovery).

Clear EVENT_LINK_CHANGE with smp_mb__after_atomic() at the start of
__handle_link_change() (after checking EVENT_DEV_OPEN) before reading
carrier state. Add the pairing smp_mb__before_atomic() before
usbnet_defer_kevent() in usbnet_link_change(), matching
usbnet_set_rx_mode(), because the link-up path uses unordered
set_bit(EVENT_LINK_CARRIER_ON, ...) without netif_carrier_off().

Fixes: 4b49f58fff00 ("usbnet: handle link change")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: netdev/net.git main (base-commit below; drivers/net/usb/usbnet.c
  is identical between v7.4-rc7 and net/main).
- Runtime testing: tested this exact diff (alongside the independent
  usbnet_start_xmit() close/unplug guard patch and the cdc_ncm/f_ncm
  fixes) on an ARMv7 NPCM7xx board running v7.4-rc7
  (CONFIG_PREEMPT_VOLUNTARY=y, SMP) using a configfs f_ncm gadget bound
  to dummy_hcd paired with host cdc_ncm:
  * Normal TX sanity: 500 200-byte raw Ethernet frames transmitted with
    0 tx_dropped (502 TX / 502 RX packets).
  * Rapid link-flap stress: 40 gadget link-down/up cycles while probing
    via kprobes recorded usbnet_link_change=80, __handle_link_change=80,
    usbnet_deferred_kevent=115, netif_carrier_on=40, and
    netif_carrier_off=40; all 20/20 sampled settled carrier transitions
    (10 down, 10 up) matched with 0 mismatches.
  * 10 dummy_udc.0 unbind/rebind cycles completed cleanly with 0 kernel
    warnings or oopses.
  * Not exercised: originally identified by code inspection; no
    deterministic delay injection was used to force usbnet_link_change()
    strictly inside an active __handle_link_change() pass, and the
    EVENT_LINK_RESET path (need_reset=true) was not hit. An earlier
    revision (without the pairing smp_mb__before_atomic()) also ran as a
    backport on downstream Linux 5.15 ARMv7 hosts (NPCM7xx and AST2600)
    alongside follow-up usbnet TX patches.
- Build testing: compiled drivers/net/usb/usbnet.o on net/main with
  ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings), and cross-compiled/booted the full kernel for ARMv7
  (NPCM7xx) on v7.4-rc7 with 0 warnings in touched files. Not compiled
  for ARCH=x86_64 or ARCH=arm64 upstream.
- Tool-assisted preparation: Gemini assisted in auditing
  __handle_link_change() and usbnet_link_change() (including adding the
  pairing smp_mb__before_atomic()), drafting the commit message, and
  running checkpatch.pl and the ARCH=i386 W=1 compile checks.

 drivers/net/usb/usbnet.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87..99dfbbe6f80a 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1150,6 +1150,12 @@ static void __handle_link_change(struct usbnet *dev)
 	if (!test_bit(EVENT_DEV_OPEN, &dev->flags))
 		return;
 
+	clear_bit(EVENT_LINK_CHANGE, &dev->flags);
+	/* Order clearing EVENT_LINK_CHANGE before reading carrier state;
+	 * pairs with smp_mb__before_atomic() in usbnet_link_change().
+	 */
+	smp_mb__after_atomic();
+
 	if (test_and_clear_bit(EVENT_LINK_CARRIER_ON, &dev->flags))
 		netif_carrier_on(dev->net);
 
@@ -1168,8 +1174,6 @@ static void __handle_link_change(struct usbnet *dev)
 
 	/* hard_mtu or rx_urb_size may change during link change */
 	usbnet_update_max_qlen(dev);
-
-	clear_bit(EVENT_LINK_CHANGE, &dev->flags);
 }
 
 void usbnet_set_rx_mode(struct net_device *net)
@@ -2075,6 +2079,10 @@ void usbnet_link_change(struct usbnet *dev, bool link, bool need_reset)
 		netif_carrier_off(dev->net);
 	}
 
+	/* Order carrier state updates before the event bit; pairs with
+	 * smp_mb__after_atomic() in __handle_link_change().
+	 */
+	smp_mb__before_atomic();
 	if (need_reset && link)
 		usbnet_defer_kevent(dev, EVENT_LINK_RESET);
 	else

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.98.0.rc1.299.g237ac43ce3-goog

