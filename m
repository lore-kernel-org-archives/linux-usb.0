Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584257;
	b=hAkwfDvApuqfW+Nh9WOHIZgy5YXsBTd6hVO0q4W/JkKtU8rBE6eVcpP9qNfK7cH/t2gY
	 N5UEP8barAHA7KRaULkX9I+AQ4NbXN/T3tGv4MhxJOBOZPbGgx/i9AyJqgAxUQygOQa3w
	 dQw3/e6tWvANhlGmXA3Hfsz08YuhNR+Azhl+ZxG935Oz9u+AAT3+LN3zRmmOgSnSbvM45
	 Fq2c5kFuCY/agr4iwifhsJciWNhUYyOP+e3SucDmyx5Cnh/z+88R2mEoSEpzC70WH3Unf
	 8Jf5nGx4vhHh/KyWp+3TNczDXlws1e3cTdYgZepBtKSblDWzZOxvHF3nswFA/djDKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ORn6S7A5yCy/MA52+UZ0wzsJcHkarQo8SOZy+ySQTg0=;
	b=Jf9zkCa0LlcRxQWsTlMZeLd5MHEuP4/3liMEpQDtEbec+K7xT7kKq/OYbV0hLulHBEw4
	 eOcJx5GLH0U5U6OtmM86Vp0H1n7DU6s8kwT0xmujBz3EaQzc0xptP1brAI4b++20BbVKy
	 SWk/YKjQ73Cys3iBd9K4blrsg7eiwX0aWxORsVNEfFKvfqL+vtzwakQoBrh1AIpiJoxKg
	 +rq3giK+BsUaQqL8pFFy8xWXJkz9YUQ1mHAxoqvZOvjFELhvYafCSmZlFLZVewMxEXEnX
	 dwM4pqnD4xwveE4jRqQ4nVa+fsEWEbD9wbWTheoI9aoUqWO4j2KSIXqbGcEl4vdRIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=SX0deXDv;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD1A606A689
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD1A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=SX0deXDv
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f55eda5cfbso5036955ad.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584256; x=1798189056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORn6S7A5yCy/MA52+UZ0wzsJcHkarQo8SOZy+ySQTg0=;
        b=SX0deXDvPpgVengmj1m32vnlOYbLSdvxa3ZXOTZjzasikETF/kjb/phe2Np+5jMc63
         VNpfiv8PJdULJyrBBqtK9yfaXrpjrzXKokj3924WlnMRBNsmWlyL7h1DTCkEpNU1Fbha
         PfvQsKkxoOuJgKxXvx6ViIl07kfntcHxoz3nmEhQ9B0D9e+uhoM2FjoI8Y8jka/TVMcg
         3ydEvOGporxiXrvL9K4rgCykszUgohLPZHjF0doMDuYMAWldjrX1T4qc37ffNUznBZ80
         1rB4aHrEtN2P8V9GZuLANlQonRh1zRTCUUkCfbYUMnUOqLIP5IW7B7nY7LYHZj8QeaUu
         BHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584256; x=1798189056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORn6S7A5yCy/MA52+UZ0wzsJcHkarQo8SOZy+ySQTg0=;
        b=KR7MzePyuKMNVSRlJVan63MbJGpVscY3OyTf31+K0zX/B4D//dmiOJJGCzbuaMQaOU
         oLjUTlB0KH27F7ZtvHHY+25t9G2VBeYyxVCqfrNVBy9/9KRhOkCfqTZ+9MwnSpz61qj9
         5sKAFaV3WcqW5zo+mEy+6TzG7J5kRNQLDsvbl4tcIKQL3FQd4Sl6rW1fWDCXt54tepZH
         dV88bYavHRA/OPjozW6IYNdIx8Kdq6fEIzPS2eJXE3gtikm2WYuSLkWsaZ1vxqi1krDy
         fP4gWGEHB+jWpZlSj7Nrcu5cXz1MGci358CI9wL1xAZ8uZSlI6cvvH2MoKZmhSMHAneh
         aROQ==
X-Forwarded-Encrypted: i=1; AL+hErHMdNPQYDkUdOoUott/qd+AHJGtW+YyGE34ry6Ozm+AqGgmOtRkMdPp22dKK9T9iEHMEo5RtnEupUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFikodtkoTSbdraSisTq0QcUJbeKvI7hKDJmlMNbmZTF0jI6/RX
	NXRJxC4BKZjcPBvmjRMEqJ87ix9AMM2+/z82Ktjk6LCe3BMN/8UaCKZbRKyWhaVqVTY=
X-Gm-Gg: AZFdTZfaMopXSabfdG7NtZbCsFxeLdaVCrVI52BF7ZLFyr3PoAnUVZ2vh+vtthqrlFJ
	qC2Sydxb6eBulojH/mcpKx5DpaQfWD4x5BxD+YLDTX9cF/dIJGLvRqdkKwK61d4MK2r3grsX/K8
	+1vSl1cAm1SVEejQeQEOeUpBYUriwS0bZ5v07K7FhWCti2dPf9ZhheJh7R/xRgheJm4sKH0/PWY
	OHkemenH2C7+NajsTBxChn+7MhTKv2qbTCHzvp/pu0Kx3NId8bpZhks4Vj9fqyQ8vojcB8uX/Y4
	DoiQAO/Dx5495uM58D6OCD8X4Vvd+9C+9JukvjqwR6PvFw7D5oQZ3ri73xqJFKLz1NuPx8VhjoY
	i8m2KM8fC9UoQxlROuYxVe903HLZZTdDwXrDF3TV0+iZXQeSvfbjy47aqTHh4pk/D0d18/bxQim
	dltzNCifW9Fn5oHIP/R2R0i0OlBidKbXTYi6cc1mAHpYpresfulCNArrFyW1iRaR/gwEh4++vYK
	AqZuzvFxBeRsr1N+ttv9GCDPCrq5eBhNdrd/xAFKh+QEmTP+wm9dw2sn1DzChRlvZGbDOZvS0tt
	ABp9aNJozAU4YHHSu2WDFN1drTyriE6BeFfYki5Xq0wtP+q/nsMsmKDmONeP7cubeaL6twJqpGE
	Wrq5LVuvKFYZvzFwp/oSS+fKlmevQpm3OBww=
X-Received: by 2002:a17:902:e88e:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f56b65fc03mr13600405ad.33.1797584255936;
        Fri, 18 Dec 2026 00:57:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d4412e1sm33835215ad.58.2026.12.18.00.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:35 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH net] net: usb: usbnet: guard usbnet_start_xmit() against close/unplug
Date: Fri, 18 Dec 2026 08:57:35 +0000
Message-ID: <20261218085735.3906298-1-william@wkennington.com>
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

usbnet_start_xmit() currently calls usb_autopm_get_interface_async()
before checking netif_queue_stopped(net) and does not check
EVENT_DEV_OPEN or usbnet_going_away(dev). A direct caller such as
cdc_ncm_txpath_bh() racing with usbnet_stop() (between
clear_bit(EVENT_DEV_OPEN) and netif_stop_queue()) or usbnet_disconnect()
(between usbnet_mark_going_away() and unregister_netdev()) can therefore
submit a TX URB while the device is closing or unplugging.

Check netif_queue_stopped(net), !test_bit(EVENT_DEV_OPEN, &dev->flags),
and usbnet_going_away(dev) under dev->txq.lock before calling
usb_autopm_get_interface_async(), matching the EVENT_DEV_OPEN and unplug
checks in rx_submit() and avoiding a redundant runtime PM get/put pair
when the TX queue is already stopped.

Fixes: ad70411a978d ("usbnet: fix kernel crash after disconnect")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: netdev/net.git main (base-commit below; drivers/net/usb/usbnet.c
  is identical between v7.4-rc7 and net/main). Independent of the separate
  EVENT_LINK_CHANGE patch.
- Runtime testing: tested this exact diff (alongside the independent
  EVENT_LINK_CHANGE patch and the cdc_ncm/f_ncm fixes) on an ARMv7
  NPCM7xx board running v7.4-rc7 (CONFIG_PREEMPT_VOLUNTARY=y, SMP,
  usbcore.autosuspend=-1) using a configfs f_ncm gadget bound to
  dummy_hcd paired with host cdc_ncm:
  * Normal TX sanity: 500 200-byte raw Ethernet frames transmitted with
    0 tx_dropped (502 TX / 502 RX packets).
  * Close/unbind concurrency stress: ran 40 ip link down/up cycles
    (usbnet_stop) and 25 cdc_ncm driver unbind/bind cycles
    (usbnet_disconnect) concurrently with continuous 100-byte raw TX
    bursts (500 us spacing so cdc_ncm_txpath_bh() timer flushes fire).
    Kprobes recorded usbnet_start_xmit=6568, cdc_ncm_txpath_bh=6459,
    usbnet_stop=65, and usbnet_disconnect=50, plus 10 dummy_udc.0
    unbind/rebind cycles, with 0 kernel warnings, oopses, or refcount/UAF
    errors.
  * Not exercised: originally identified by code inspection matching
    rx_submit(); no deterministic delay injection forced
    cdc_ncm_txpath_bh() strictly inside the usbnet_stop() or
    usbnet_disconnect() window, and runtime-PM autosuspend/resume while
    the TX queue is stopped was not exercised (usbcore.autosuspend=-1).
    A backport (alongside follow-up usbnet TX patches) also ran on
    downstream Linux 5.15 ARMv7 hosts (NPCM7xx and AST2600).
- Build testing: compiled drivers/net/usb/usbnet.o on net/main with
  ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings), and cross-compiled/booted the full kernel for ARMv7
  (NPCM7xx) on v7.4-rc7 with 0 warnings in touched files. Not compiled
  for ARCH=x86_64 or ARCH=arm64 upstream.
- Tool-assisted preparation: Gemini assisted in auditing
  usbnet_start_xmit() and its callers, drafting the commit message, and
  running checkpatch.pl and the ARCH=i386 W=1 compile checks.

 drivers/net/usb/usbnet.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87..409320bd302b 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1493,13 +1493,14 @@ netdev_tx_t usbnet_start_xmit(struct sk_buff *skb, struct net_device *net)
 	}
 
 	spin_lock_irqsave(&dev->txq.lock, flags);
-	retval = usb_autopm_get_interface_async(dev->intf);
-	if (retval < 0) {
+	if (netif_queue_stopped(net) ||
+	    !test_bit(EVENT_DEV_OPEN, &dev->flags) ||
+	    usbnet_going_away(dev)) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
 		goto drop;
 	}
-	if (netif_queue_stopped(net)) {
-		usb_autopm_put_interface_async(dev->intf);
+	retval = usb_autopm_get_interface_async(dev->intf);
+	if (retval < 0) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
 		goto drop;
 	}

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.98.0.rc1.299.g237ac43ce3-goog

