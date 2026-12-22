Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909802;
	b=bOgSYpo5mrVvH1M+7uNhS3o1E1czxt2xCG4o2gS4hVu/LPLKbXP31L+9F4z7yHRGjWju
	 VIBlMN/zsMBWSPxmoCKwqyMpSvfcaACwSWwdq2A6Tk1Q3x3A5WSCSJ2bk6QR8oyzSm97C
	 chbsPs4jNGYX7zpXI8NWR1nltLMFAVJQwg5vx+mmmB8u5Xg4KHFmN+6cOfh+Pf0ctd6cl
	 d0wk9Gha3SNwuz9S8jeUjqDPWtpwkf2Rd7zdxl7GurQbVZnKExfgBzEwbRjyr5kPln3rW
	 NwbmlOiLfVcGciGhnbPI26p+IsMu90XfYXQQedpcw7ljMkRKL/u3G/J8rtbGQlLqXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vxH1M+7NKa3nfIkR0sRPU9ocS4+UPfwLRrbBcLs/yJ8=;
	b=OjMU/MijV48b2S3WzU0wVAERDNPM6POOgXpzb4DgMPVeO5CJO97k63g3BzwKDDuUSLoU
	 xC6bu0btByr9xAh7RIHKblvUfWCwrBXUuKjhpd8sZ376WOCmcPQWU6Lr8zdUyqcUgsmou
	 6NTBNEY/xC6UbVILKDLa6VMjb4IEn2caVRYYrV1AHl47AhzWgnEbTH4a2hpBCGDhQWS99
	 6knwvAK55rf4xR+5eH3umE9qzsbi5OSh+OnvGUOwtgvGnnx5Ka601AOgj1+de04wxaGDY
	 spLKlJnKGgysiuQpvedMwLMZl2dNp50iCOPZojwd7csbxqY6W5LVg0MTZND9tp9l5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwmNgE3P;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB97606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB97606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwmNgE3P
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so249088b3a.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909800; x=1798514600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxH1M+7NKa3nfIkR0sRPU9ocS4+UPfwLRrbBcLs/yJ8=;
        b=LwmNgE3PYfcqZ17u47UVCDsivb1jv9RlywpXM7tzTaaFrfEOzXgcCayF33yz/NY4xH
         6+ZAxKdhJNXC/nQdNZFqg4mSOWIrQwTtTsGpBlMterP0WmB28K+b1+GDzWLaaHcmyOAz
         FsDg9yRkY0xQ9xOFygUKpNIn/WuXRFyVw3CV391rxtrbDu8fsb4YoqCnil7qL33js7ZP
         2Xk4fF4qjztSx9uSUtCGMXbHmf04s+gyXU+Fbc56wV8l8eA2MX0z//N1WwNcmJ+3hwxF
         2I/m1yM1RVEO7zOQNtl9E2a9Hs3zezAXPKdFAsUWl3+oim3G06HZyckHg2HD6USSh1ju
         Yc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909800; x=1798514600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxH1M+7NKa3nfIkR0sRPU9ocS4+UPfwLRrbBcLs/yJ8=;
        b=n6GmXe8BIp72tSXFN6mBbbcGunhqjFjZqevNLGnJIRk0Mu0hDY7PXciMLNYER3dM59
         U8nRoXk5FYEgTNbc1K+gAn2Q8eec83H2sKbhsrXT9FCYb7GX1eqbDOKtgnZOtvy9O9HP
         0F10tManGNKyL5Uw+G69uvpCh4SFuKH+qOrenf4/Yv82gTCzJvtYhdqELmCUWW4PJy6n
         Ci6wqo10W+nFIN5N7uXmgAM0H5ToWc1Q8WxFjzbUZWieqYGoxzq+vfWDeyXjoqqm0mB0
         MmHe2JySy2BYYulAzbX+T2vfFT+C8nKbv5fxBFU4WPVbUpPj3GrVe3fs7aU0jJcFcV8G
         S2/w==
X-Forwarded-Encrypted: i=1; AL+hErF1j4jEQ2+mc0+/TGIuYo1dvRQUFVNKVnOqqdHdsS0R7/TCSXqWA9oTf7XieUKkou9WXNmebi7VsJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uETIR2/p+qAXYx8IfjaFhPF4H/Des8FwREx4+C7OKmi7BMylJW3
	R+130Ziyx5IAdTmLbuausFn3YoaMt/rMY1ohlLFr3DGZDaNkb2v2K4kc
X-Gm-Gg: AZFdTZdV4AQIWFOHv1x8rEvcPK02xGV4eVE5qoKHh1akOMUXr9WyUOc9q/pOvhn6+bv
	RsPPjsx2HyA6SddjWEWOjcRjEWSw+mNPW3LIDcgfXDMHjkuu69spM4D2qCZyo5E0ZmWuUJRYWdP
	1F+fPfzbx1VDLvsgP5ejOChrxbmcrIGExyrSag4EopmmnXQ1oEQNQNBDwIyyjhQUTyDlQLEDXxw
	jzNRUTdL3TGDi5kVbFA3oDIahpMyh/w+OEAVda0SrtxSTvGc3TRUSJz3xqz5bd0PjxBiF6RqWkb
	ptRXkJnp5XzOb6x1HCbdDb1R1AlMR0wnNr3iLB52duOg1IbtkEgHQam571upEd7q4nwVpx0gIdc
	yyZE5+JhfMPI6dhEjnj2N53/yQzTOgaNAp2irhcTEw4cNur4EDfpX1j18WacLfE9yrC1aM/bgiK
	ZIYrOO+LcXmudcGC9aW+TNCKZmbt6PoVxF4LVCqwtPC/3rbOs0kg1QKYxRP3cIHPZqjNM4CO4nf
	xar3tMQ7SKxgOUwEY+uKNBRVboTUz4BfbsSMEnjGOsoKl9n/CoHvFWz1XXglTfmaV/lWvk3zMX3
	SYgVbdpG7iYkB5Ich/HRrxbJtQswmennPTQj1TWEHPV6GF8pzBZttn61Li7q6IxeqQqpfxwvQCA
	RsiRKc+4B3ug69of3HgBqzgfmaFIYL/Kc3Zt8LrE00IDZB0p9esaJgK7EUcf6IsiuqME9upEMDs
	nnuwhqxbc3ikLI3O+oYnUmA5ja1oU0CA==
X-Received: by 2002:a17:90a:e7c3:b0:3b9:b95d:262e with SMTP id 98e67ed59e1d1-3bbbb7d4a22mr848141a91.44.1797909800368;
        Mon, 21 Dec 2026 19:23:20 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm14236960a91.11.2026.12.21.19.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:23:19 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jeff Garzik <jeff@garzik.org>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Eren Chou <manbing3@gmail.com>,
	syzbot+c9ecf60a8adb7629821e@syzkaller.appspotmail.com
Subject: [PATCH net] net: usbnet: don't reattach a netdev that is not open on suspend
Date: Tue, 22 Dec 2026 11:23:03 +0800
Message-Id: <20261222032303.1466957-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.34.1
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

syzbot reports a WARNING in dev_shutdown() because the TX watchdog
timer is still pending when a usbnet netdev (net1080 in the report) is
unregistered after the USB device is disconnected.

usbnet_suspend() detaches the netdev, stops the URBs and then reattaches
it so that runtime PM can later wake the device on transmit.
netif_device_attach() arms the TX watchdog whenever netif_running() is
true.

netif_running() already becomes true in __dev_open() before ndo_open()
is called. If a runtime suspend runs in that window, for example right
after usbnet_open() fails and drops its autopm reference,
netif_device_attach() arms the watchdog for a netdev that was never
activated. __dev_open() then clears __LINK_STATE_START without calling
dev_deactivate(), and because IFF_UP was never set, unregister skips the
close path as well. Nothing deletes the timer and dev_shutdown() warns:

  ip link set usbN up               pm_runtime_work
  -------------------               ---------------
  __dev_open()
    set_bit(__LINK_STATE_START)
    usbnet_open()
      usb_autopm_get_interface()
      ->reset()/->check_connect() fail
      usb_autopm_put_interface()
                                    usbnet_suspend()
                                      netif_device_detach()
                                      netif_device_attach()
                                        netdev_watchdog_up()
    clear_bit(__LINK_STATE_START)
  ...
  unregister_netdev()
    dev_shutdown()
      WARN_ON(timer_pending(&dev->watchdog_timer))

Only detach and reattach the netdev once usbnet_open() has completed,
i.e. when EVENT_DEV_OPEN is set. This matches usbnet_resume(), which
only restarts traffic for an open device. For an interface that is not
open there is no traffic to stop, so skipping the detach/attach pair
changes nothing except that the watchdog is no longer armed. Suspend of
an open interface is unchanged.

Reproduced in QEMU with the syzbot config and reproducer, plus a loop
running the command "ip link set usbN up" inside the guest: the warning
is triggered within about 10 to 20 minutes without this patch. With this
patch applied, the same step ran for 2 hours without triggering it.

Fixes: a11a6544c0bf ("support for USB autosuspend in the asix driver")
Reported-by: syzbot+c9ecf60a8adb7629821e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c9ecf60a8adb7629821e
Signed-off-by: Eren Chou <manbing3@gmail.com>
---
 drivers/net/usb/usbnet.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87..e587311f8a6a 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1959,6 +1959,8 @@ int usbnet_suspend(struct usb_interface *intf, pm_message_t message)
 	struct usbnet		*dev = usb_get_intfdata(intf);
 
 	if (!dev->suspend_count++) {
+		bool open;
+
 		spin_lock_irq(&dev->txq.lock);
 		/* don't autosuspend while transmitting */
 		if (dev->txq.qlen && PMSG_IS_AUTO(message)) {
@@ -1969,11 +1971,21 @@ int usbnet_suspend(struct usb_interface *intf, pm_message_t message)
 			set_bit(EVENT_DEV_ASLEEP, &dev->flags);
 			spin_unlock_irq(&dev->txq.lock);
 		}
+
+		/*
+		 * Only detach/reattach an interface that usbnet_open() has
+		 * fully opened: netif_device_attach() arms the TX watchdog
+		 * whenever netif_running() is true, which is already the case
+		 * while __dev_open() is still calling usbnet_open().
+		 */
+		open = test_bit(EVENT_DEV_OPEN, &dev->flags);
+
 		/*
 		 * accelerate emptying of the rx and queues, to avoid
 		 * having everything error out.
 		 */
-		netif_device_detach(dev->net);
+		if (open)
+			netif_device_detach(dev->net);
 		usbnet_terminate_urbs(dev);
 		__usbnet_status_stop_force(dev);
 
@@ -1981,7 +1993,8 @@ int usbnet_suspend(struct usb_interface *intf, pm_message_t message)
 		 * reattach so runtime management can use and
 		 * wake the device
 		 */
-		netif_device_attach(dev->net);
+		if (open)
+			netif_device_attach(dev->net);
 	}
 	return 0;
 }
-- 
2.34.1

