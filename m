Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519274;
	b=No2bcTWLpkmugzu866KFGk8RN8mezkZr4/o3TBnpZK8p5QbMj8KKS8Gp6HRqI93H+bz8
	 2kYs1Z5yKkxbvKmF++MMTZsvXYssGxcqTPQaKr6/9z7Lqj5k67bkUxgR313uishtptiZb
	 b2YK2IOJhbZqHtxPOAyqIed71USC1Rh+2/JHf6scj03yT5GbA491seXRaJksltjXmSZwe
	 0hflgcMQjoNZSCKJEErSadEt+js3LxPPi9PFfw/DLTRTqktfXin5sR0RURB6RvTjJApKO
	 UmNEfJNPiTT+4CHTHfvUQaxqUOg0W37o+g4RsNx1vp+ilfSbkO7/N2sArp4RcdCDBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
	b=O9Pnaz90N16MsZXDzCPrDVvuY3EB6QvFpopWPKSQ5BDWrqPUJp/HSwzarYbIvjV4ZGSG
	 Ph7nmM+EDZvx0Sk83MzLT9tWkVFTljd+J9IP6J6pXywXd7AbDKGN2rhPywblqbmXhp1kK
	 3dviSuRBODNZK2ZNUEFQObtDU8ZjWnJhuA9PkjH9RY7Gxry9Ni9H7Ta5wz84ZEW/bQ7L3
	 1UjrX8H+afnD3u0s3rDMdaf++N5O9LqLkqjQHB8P/RTbdtlkjj7jnGOG92r35Oolqpnpf
	 +Fa4T9xADiKMB8lj6SZs/soig6i3elrLj5f4QZVaxw+rNhcdTNNqcLvX4q8FNkqLJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wsxscu8/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD59606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wsxscu8/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso3981205eec.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 20:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519273; x=1799124073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
        b=Wsxscu8/SaRuwSF8dgmywj3bAySpebGhg1BI7oKiapfnbMbPjV2dGI9H4tWqHoQKnm
         Cbs/gny5r1x8Klb7JRZlsviLKZ0voh/Y6TVq9QDpJyG7bh8jGlRgBKPJFoj2k2e/SSIy
         MOgrMT3UYgtKU2Eh3oHN6vLFk9huu2KgN1JgwOHtpbVwZU82yxAhuVBukwZDgto15zaO
         dUQc7csCOekImsYb1kelUAq5WHDCuKi3wjRvRDlyq6nuCXU219daLA+pMM9DV0/UUvVe
         MAA87XwrZRMC3cAKC+Y55EsuN+1PC8ocyzfxhnFehFgaeTBs5qf/9yeWHhkgjNEEyjKO
         6V9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519273; x=1799124073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
        b=skUeyyfzPmODUltak6imCrUZ44QTIdR3OoHw1P/tHNlLCQPK/V3Qe3nsNU25FRG7AH
         Kllc7BY+Kx+njSidJLPUuDM9u2L3gaO8jA9r5wTBH9VZz2pIPOj0NUYxvAa7A6PvpxyT
         Xbdrt0ZBHEHRjVVMRjYyorcqI+pEHfWVAh0GoRSFG8k7TLU+nf2AsAiDZgbDT3caXapH
         fc/y4AAWBWueGKzcHDpdCgZCtsxAd7uOfJepPy/on+lkg37YxML1u1NlSaDpBmi+T73w
         4a0avVbcBvlR+F2q/k1fJ4gbOTqimlxib7KeNWIUY4oSfITswLF3YrtH/jZE2UG5hfyb
         aMgQ==
X-Forwarded-Encrypted: i=1; AL+hErF15LvkCaHDAdxdfO5STrGmyTX2lYTzogDM41JVFF9pdI+qcUksuyxf0HL2HeFGdeZrSHCaLFdGiL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh2F5iWT4tfodbnequW2RHclR5XgcvOO8LMjKo+o8IhKjiCBng
	3ZELz7baXnPCjPOgA6sr3973op8DJwCSegaK3+Po9LTk2Fl2BbD2TrPv
X-Gm-Gg: AZFdTZfouG9juzL/2rbmtD9wynnI4GrqwAy/y18LYzPVj2X1RoK7m5mvkpBBrnJTLe0
	YAo39zac8onbR6BcnTw/QKZ+pbrXdeTrtFUnLq8cH8KKM5X4+OTjmzWUByGc2lzz5YZBgIAQNEE
	Q8DCTQgqijLUjvd6pBaEzJpgzvZ2bMrezdmLzAJfCfA84PS31U89OZVOP5twb8mTMpeB0T2OtU9
	hCmqBE7cW2BiUt+fAWhG2V70Rbzr7x2Vr2Ny5jVZrpWcU7Z5wu2ahf4hJFMi15mcFr4mK+bZHre
	Ra+jCGN4snVleztb1Um5FQDH75nqeMBi8/L39Xa1grDqjr7aLNIYBMkpVgYYMRVf7ARr2Gx8FDH
	g+hS8uCdDWcPBBMgXBJ9GBQvpUvM7J64slukxYdPNtCnH1hgjrRkq+2u8cZUQDNNXh7q02zmjVR
	5XN9IxCpFDpcoNv6RZR8j+SlTDBwziCg/0dKziswFadhmlsU9bnccyGoDD6Ga7ElaownkhyQK2d
	X4mMp7jrM9uEb5vsyQF+Q3n/IZAHSWk+mCsgsY2Vsq0BRHHSLkn4U7IIfxSWhca4Mr1wkwBx0pM
	BRBE6lujUGIdF1WWuoPQhkR1blKmQ8bWd3alvirBt2sWFIqPJcpV5hqqigegefPP9uTBaBUIHpS
	Uhxob1QAf2NgH2ubgTseff+W8miT4H4qjKpagcbD3Kxm0BXRzAkKbpg==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr37109519eec.2.1798519273089;
        Mon, 28 Dec 2026 20:41:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:12 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com,
	stable@vger.kernel.org
Subject: [PATCH v6 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Mon, 28 Dec 2026 20:40:49 -0800
Message-ID: <20261229044056.600035-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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
index d4128955e4637..e9fe843398a37 100644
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

