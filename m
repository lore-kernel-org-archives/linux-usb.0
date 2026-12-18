Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571738;
	b=TxcLTMS5xc1fdLFtSWLC4i4GYJnPC+K1En26vZmkdfipwTzjj8pVMC5P9g5CB0c11KQi
	 rBJb9nJU4Sh7kti+a2Y955yIoYlWQkwUt5UlAW/naH+dq/taRsyR/H0B0U90wYDZx1lIO
	 49PzXjejQCHpr9ed8NkjuNhyDMKBPsv/VitKmWAUfzGyYDh3OGR+hOMRcvbIL85D6AGOg
	 lYPbHhzFPIm8uqMeY3ntHzwQm7THatcM8A58CkZeBd+Q6mMIVWarM6E4F2SZ9KpSGQtVk
	 AG9iGzo8JyLYsb6kkkuvbHP1FlIo/ZDmKFprQZlfvSL5E6NkPBcSRGiymmXZVcpw+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
	b=2J/gpbaDFnMhjr1REij93fFkO0B/la1GLSZnlWsn3TvarcRbfuKFNBzH8lZZ6YZdNefE
	 d72rXlE+U7SJBQhQeInIWuUZIpEz9rS//3TH+MklAt0gSgnEGaBZ5XCAPtyffdFX9nBOo
	 t4F4zLes96O/He8lbfo7YDINbG6DhABekgDHZL6fU6zeyRt32s/oVS+RjIbySICn3VLTD
	 9LEA1V4CmIObeBjzX8sxm6xlwHtwOin+hL4olwfmiNllBC1lUPDd03/L4tFkF88cHVxma
	 efhwHhYEXb4U0AlYQI39SCgdd2fXd39raS5SFpCiQeK4zSGpZffa9WU6P4SX0GJKYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItUxOfzl;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FA1606A33B
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FA1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItUxOfzl
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-18818daa3e7so48843c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571737; x=1798176537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=ItUxOfzlaHQzMftYs6p/ChWZdNBmBEqRUYS4P20LpQHU0Dm/DL9PJddyMOm49+hiRX
         G2D3LM/u95SCeUb4XTTwdEn+buDMaFxLcUVfQbIYY4/Oytp98db2zFtlqQEU5LcTrURV
         i4F5yh08pnvEh+aBeiOu+rrPmMIBopq9A+sLk75R9vxStSu97isbjISTiUrlKjcwgo4w
         5+iPXLqJ/V1J/TCmMX3kE3cPGUTAvyrYtRQYHDVlUKSkn8/GUSPiYOnJwx6UZTNfu77w
         nmgUMFoWY0Lx7ZW6TGGS2B13S8PnaQE/KgULyvDSeR12jSroQcOTDZRO2FjiituoXGg7
         3jwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571737; x=1798176537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=UnIkfTP5Kq5sWpOwqgkcytSisDv31r7ttc3QXs43bpaSYL3Us1RDz409lXndF/Wxpq
         u+dgWVtQ5+ivXEprx3PgVsdnrDFVJSrmp5f42LlAlYBPKDiRDa7YdXfljz0IuoAAAVaT
         FCvbSGta31+4T5xBQAv/Jb7sPi8nDx+WcX3BiXdgfR6rn189Iot4VqLYSc0dGPpOyXgV
         iXoOg8tTtE1lJMb6WcxsEaDrH2g/ZdQ0K/Fd7LxuZ/HdixKeCN0poTXNV2JCmhkxqQdY
         81PDKy2vq6Qv9gRKf9vyxN9CeFPMG6gK+uHNr7APf9s5ky8lJZjy17GBotL8BEqsxjBd
         4CFw==
X-Forwarded-Encrypted: i=1; AL+hErF3y+vOzr2no2KQHch5K082tzYgCBc8Kl9jmImN3nCOWWOldJCKIPc/lHqNjJ6FBwLuwwBuc3YFpNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8nPR8PUZS2v+g52ojqzGAVFham2wZ8G5qC0onWeIy3ZOPPVVu
	cx7yFsNSI1D7D9LXofNbfehwSR30aHbNlOvO1dZZSFHxVWs1Xlgn7H6t
X-Gm-Gg: AZFdTZcgmWTWZtOyFuK02WsvUfC1/MyWU0j1ZXcFaZgMW54xpXGt1n8oc1x1B8rRWBC
	HUeyuMhr2FaAmzj2zmudbg3ztONMH9eV5OgiRW/W1Yn/CGNwwzzDVzvFmJAplCHHQcXcNG/KxaV
	8cZozwB0BISifJfhkxSGK0Gqsj50mMMuHSj0cyEGRfy+YStsfHTawJmagbMxicOvewVirEWmqrj
	f+CCppQP61QJWZxRcnD/Cqy2RrYbHfcQ2DMf/oZC9uaiBpJALD1pCqARZRaIbz9EDsYFO2A9nTQ
	7oYaJmkwxtKqWQrZZgZgKQt9wqcb9jGaEH8vjrsSv7YUKplgYRRkwpEF2lnVTFmDopklIYOrg9Y
	s99IzUYG2GmBhrKJMZrn9X59lhBcD076VKufNonh1VEhK8qwcdXWWP4SAgFnex9oTpB8pww6YPc
	lPSbBC7eMTM3b9p6RaU9b53cBOXG6OY46cx8+oHC29Arnp6+6UHyqf26tjygetxJzPZ5pogzGCN
	T9mQc9snLxdvrvrrQvG4K9c7FYsfcXfBJvTacKDvX013SRBsuzHv5zlZ9hd3oZsRYX7raNWa+Bk
	MGZoLOdIwgOkkVg4lvHOtzue3ThBUY4ElvsyLid03jXcQhwB3OJPFhz2ovrbwiKhD6Jb0GGIIvx
	F6eQuOE1H8ZpgvXSS+828yRhegBqfleo4sjfjjB4kSFCEn49y4dE=
X-Received: by 2002:a05:701a:8159:10b0:1b7:735d:e4e with SMTP id a92af1059eb24-1bc04582837mr4056015c88.1.1797571736453;
        Thu, 17 Dec 2026 21:28:56 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:56 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu, 17 Dec 2026 21:28:43 -0800
Message-ID: <20261218052854.3224704-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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

The driver keeps one spinlock per data family and takes it on both sides
of the MCU. The reply handler and the attribute paths use the same lock
for the same field, and profile_lock only publishes which reply is
outstanding. The RGB family does not follow that. claw_profile_event()
writes rgb_frames, rgb_speed and led_cdev.brightness under frame_lock,
while effect_store(), enabled_store() and speed_store() wrote their field
under profile_lock, and claw_apply_rgb_state(), effect_show() and
enabled_show() read them with no lock at all.

Take frame_lock for the whole family. claw_apply_rgb_state() reads the
effect selection before calling the apply helpers, which take that lock
themselves to write the frame data, and claw_write_rgb_state() builds
its report from one critical section, so a store landing mid-sample
cannot produce a report that mixes values the MCU was never given.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 47 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d4128955e463..e9fe843398a3 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -366,7 +366,7 @@ struct claw_drvdata {
 	enum claw_rgb_effect_index rgb_effect;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
-	spinlock_t frame_lock; /* lock for rgb_frames read/write */
+	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
@@ -1262,8 +1262,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1273,6 +1272,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	if (!drvdata->rgb_frame_count)
 		return -EINVAL;
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		report.speed = drvdata->rgb_speed;
+		report.brightness = drvdata->led_mc.led_cdev.brightness;
+	}
+
 	guard(mutex)(&drvdata->rom_mutex);
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
@@ -1442,10 +1446,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
-	if (!drvdata->rgb_enabled)
+	enum claw_rgb_effect_index effect;
+	bool enabled;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		enabled = drvdata->rgb_enabled;
+		effect = drvdata->rgb_effect;
+	}
+
+	if (!enabled)
 		return claw_apply_disabled(drvdata);
 
-	switch (drvdata->rgb_effect) {
+	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
 		return claw_apply_monocolor(drvdata);
 	case CLAW_RGB_EFFECT_BREATHE:
@@ -1501,7 +1513,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1515,6 +1527,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1522,10 +1535,13 @@ static ssize_t effect_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	if (drvdata->rgb_effect >= ARRAY_SIZE(claw_rgb_effect_text))
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		effect = drvdata->rgb_effect;
+
+	if (effect >= ARRAY_SIZE(claw_rgb_effect_text))
 		return -EINVAL;
 
-	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[drvdata->rgb_effect]);
+	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[effect]);
 }
 
 static DEVICE_ATTR_RW(effect);
@@ -1565,7 +1581,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1579,6 +1595,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1586,7 +1603,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1622,7 +1642,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1636,7 +1656,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1644,6 +1664,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		speed = 20 - drvdata->rgb_speed;
+
 	return sysfs_emit(buf, "%u\n", speed);
 }
 static DEVICE_ATTR_RW(speed);
-- 
2.56.1

