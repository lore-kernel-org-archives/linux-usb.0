Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396616;
	b=lAG/p47C5gj+I4CCGRnABy9KLTMvT+ldlrSlkpJ4IjtldlIM+a8VGlJPliXzThfDhaoz
	 uMfpIyTAdBNDDHTMMH3wZRDcKmzufmmbHVgO13M5VSSe6CRkaUqCZuc7Jvu8VddGfPauR
	 8Pn4fRJrXnh1m++V3oZhhuyxojhyOXU4XkxUurav4TyYQmTKGdYCOGGdUoPwH96Fy7ZYw
	 l2PcqNwV+tzmB12+prNZj0nRlN5WRbBUL3WtpTnRXGwBXBEWFTQFDM9+qxj3719dn6Aq4
	 m7sxwOapjm0n+ljbNO0C5+6RnDt4kK+24m3HBT9ETdkFb7xF1wRUQCR3jZKL2mi0Lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
	b=MpFO9GzzeONj7RaVp4rJXoD9pE7CPqBuUZlUskibrxrCBF0rw2D15WDwS7adHTZYRCVf
	 GORK3/vBLIZJAhQKOHroFN8N5QEE1LZJPJMStH1ccKEc49ZNRZ5PKmvG/fSd6clkZZL3L
	 50kmw8hUwtavVUgmWLLYbHWzrFfQNgUn6g+2uifYvtfO2u1JVvVdJRMWyBEbWEm+fPTUF
	 ZoY1AqL+lPHqjA2Tu6jayU0UcX+mt4pJfjSw9RzdWKGwtv4OGuGTlA88vU6AGFwbm1VCU
	 tl0r/LoojMylywfMSnjjTyiq/ElWXdp5nIfd1FKZtFSWNZx2+mtuCT2b86NexYO6vVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0OQhXxz;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B1C606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 04:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0OQhXxz
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1088478b3a.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 20:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396615; x=1798001415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
        b=J0OQhXxzD9ilWnPFSeaRiHbsDo3cnbiElJmZm10fwh/vHKhjwehA0T2MbZeb6O+csA
         z7RvVwUMoMQjjl5VIIdJ4FEcjUi3ksWGYSFcv1WbnKS2/kHjwcyKsr8P5GyV4T+SzO2J
         0k63k2OSBvpKVeCvtfJ76ODtUVd3DdgtvSr2g8mG4YAVGrGJvFChbZRYFoiTd1Ys23fZ
         Wt8V8nk0l0pwrppsRPKAv2oQjY0NZFMADNOqPcKlVgSnz/SQwtW0oPFRKI1tHGP/Ujpx
         cf/UVwt1hfgQChtzWGMOAb8zd034n+Fptj0AUXZT20gJNHOMaa1U07piMgSkg3lGYxJb
         G9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396615; x=1798001415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
        b=WyvJzq1bdYAoQzOCH22y600i/uHPGHJrsixIaONcoZHrbEoTCRqFPhZdVfYXqnBtdg
         sDIAXJyzKxqkQP/o348BMV4XX9DtKyMdEMxtCYEdbR8DBpVEOIw8Tv/QfLTy4dcc5aBy
         bJcmMg2E8y3aebgvPaoTtitbDXB2CLjrn/vP18Laeuo/lZDB+zn1FqG5NULM1zqN0ciJ
         O5ySezTdt+RswUw/Yj7rxXsYyXk14PqKazQV40cEyn7VY5EFVNgvd095WO7Onhn6ssg3
         2pPQczv/NNWW4wr4zkg2d1wcRWFTbHqCa/zFFGBPVfzGt0UEGy3SatHSPBGjc+odSbFs
         Bd7A==
X-Forwarded-Encrypted: i=1; AL+hErGQwXQU2eH3pf/6CCwZdqjo7q1jdDM4upyTdaBv1ZhLlQdzpoNloe/6jvujNHbxYxXtpNNFWDSxvG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnu4tJtnzVUsCbVm/Uq/FoUBgskNzjV0SHQYmZTYTWXjdLmdNt
	N6Vimh0fxh5Ml4Nr+Y5vQOrS4Y8oG9EdX9wRayyfYxcOkUpiMrT8XYFj
X-Gm-Gg: AZFdTZck7WcNeRwI6UAx72KeM8Wvgq1cMargDeQmvsUfXvYoUw2CjmsLfCH+EfE6MOP
	2FhD+KbySzZc5RzSFzdz140+AkRiBTb8CEWPF6LRnqlOK3Hq0XHcEBncjlooFW+LAW0X2eSAlvd
	ZuqN2vlbDyloFCYDv+Vsk37HVh4627PgTpw4BjMI0yv3lKAmZl3abnpWA+zxZ75JKT5ufhMlq3B
	yyUinMIyIR+a++8eIZHaVTp4OTcUSWYNIHa+of9OgWcN91gXtoUSmLLxxDMsJ2x0roud8PNPU+N
	iaZobPtEuXsXntzTcx4xqn/q8fGHXSJr268/4cP/LedjBJSomft+xjicXKcFYbfxBacVkKJE+XX
	IjJVCwrFZ1nFGCBVVLCn6eBtEESvZhEXju/R+M553bL3qyAQKSdVvI2Y6fa4Hpd2L9ZON7GLfaW
	VKjJLZZjHqgGoJeZ+bFSFrgLu7JOTIsIKkuOwekEV7K3SekaItaMZREzx7CFUMrMIXKK9TAiho0
	Qaz7UMV5gJKXb/tWwwB4oXIpyBeRQeslim2DN5UXPfisgFwcpZv6p70IMbUTo8xKmnhZ0Dog+dY
	o6Lo7rYl+N/imU/JCMndyRzD096TGUge
X-Received: by 2002:a17:90b:3ecd:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b94619f8cbmr1401280a91.43.1797396615196;
        Tue, 15 Dec 2026 20:50:15 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm7253856a91.17.2026.12.15.20.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:50:14 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Wed, 16 Dec 2026 12:50:06 +0800
Message-ID: <20261216045006.2076332-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
before tearing down the partner, so ucsi_con_mutex_lock() sees the
connector as disconnected, the altmode work bails out and
cancel_work_sync() can complete. ucsi_con_mutex_lock() reads the bit
without holding con->lock, so use test_bit() there to pair with the
atomic clear_bit().

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v4: Use test_bit() instead of UCSI_CONSTAT() in ucsi_con_mutex_lock()
    to pair with the atomic clear_bit() and avoid a KCSAN data race,
    as suggested by Heikki Krogerus.
    Carried Andrei's Reviewed-by from v3; the change is limited to
    the reader side of the same approach.
v3: Removed the comment from the code, since the commit message is detailed enough.
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index e117bd7a1e61..a5532ea87922 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
@@ -2358,7 +2359,7 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 
 	while (connected && !mutex_locked) {
 		mutex_locked = mutex_trylock(&con->lock) != 0;
-		connected = UCSI_CONSTAT(con, CONNECTED);
+		connected = test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		if (connected && !mutex_locked)
 			msleep(20);
 	}
-- 
2.53.0

