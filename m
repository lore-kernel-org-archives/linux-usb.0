Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=u58DshzzTPUlJfIBPlHde5N/br4RJt6G6h2ngK9NZxfvBheosMW0urlms8jyuHMS0y8r
	 Gn0xXL1/SI0dsWDSD1eoMlKMZtvH4sjsWeow2osJjvLp7UPn6Rlv/i7YnEzIRY4dvotta
	 NEyrkTNpjyr4Sx0Nk7t+UnunZ7Xuw36jT8Dm7qehD+wTvOGjFjbh0WZkqpxFlTQ7J2wHF
	 G7n9dMuTI1y6Xz/GSjldpZbfJCOYPWBrF+l9hKNflXljVEe2w0ZZYb7G/uDXZsNFQ0y0r
	 fkJbvlySepBW73VZK78Y6x6rSY2Zez9fhfLh9yB16Npq8rzJr4SWs6kXm7FeIIzxS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
	b=YrGg8wNYd9Ae9CgxRWL3HBs6AIRqBX02/3Cx4ldPr1uqlIrUqOhvNj4DvRc+IVhl0Fwc
	 qqp34GcX70G8sk32V3Y+Tu6iy+UExDiUIA2ZyDvmaVd11/LcUn5lSCIhRsix8caA2G89K
	 s38XIVNVqxt6hnh+Z82ipQMFxyfLs56mXUHeRu/FpPlyrICWYzhlFu3MGviq21mEC2bJO
	 6fwbryHMJ410fxtJbKle7mdJiC87rwOA7SlP3SQEvIYnWKwH8dp/iu2YdoCj75jEBEWbB
	 YQ/p0q8FUCBBqTMsC9YTB8auDdse//FS7ggvT/FumLtLZKjPzIe57TWOc/yeZg4WWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64A6606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so630318eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=KRu3e5LQfYfNU2oZXenn6Ah+lrL9BGWoxwPRTpx4IS1npuyRVCEUQWkSI7tZW+2NzU
         ML50hqKC4oUtxQc4v3Qwoorjpa/dUZ4gpJZrGRXpo4VjoGqPSUAuU99QrOIFJSLD+h8s
         /Cb1BJ8lwSYw8fmRANOZiC7gUFLJmYnsO7Rn/YON+qqEe8/0vMUWlXHztzK8ikHYH0yI
         LWITq0ytyxTeo64zzkio0FDgCQJyWhzETCfiYUqImZG/JA++3gDdzsF0Sknw32CU9TRs
         v+7MRK1MJaBDg/Sn2AVq24KP6JUCu8/Z2sKQkbgK24jM9Ax7dUWsXwiLkWr5sx+Ln+KR
         3clQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=SkyPXcAqNJ28iTKWnQ0vKL+/c7t7GI1+VLzi2Cr4IkmWPTZqXjWmR/W1xx67TByz5T
         lDD//aD6k5HKiL5EWeguLoIw6bUP8FV+2oOmQIVMK7z1+QDA4HbbmT3z9RDHEgOVJRwn
         srDKaF2qGp5Glx0LnYZW9rX5Aq8hBTuYhr4etSAs2bM3d3WQ8j/PahYAAdZTV1ua8YJ7
         dMhKrBv1bPBhjMOtmCHHK/OA03XfW+B90fTFAlHlopfTjE/XTGOCaQPREKcxDkaWk+lL
         hsVyXGZqaKhlY7nXC2tkFgbcTqYmxJx2DA9VOX/NeltDckTpvr3EoASuwJsDmAe0IcHJ
         NR3Q==
X-Forwarded-Encrypted: i=1; AL+hErHmmbilU84itRikX7jjFXkyfTtyUfPv3meJ1g6RzuDytbGtL0SOlyzz6HZBKWVDHB4RgHGI8D837+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM1dB8N9b/BWVZ0X0TgT2CSdRzTD4R5MmJdUisqVy+BBFdIFMn
	6K96J7kbMTiIjFbQcFZkIU/1kCz+m/rI/vxK8oh8+lEiTQYPkDJKYIP7
X-Gm-Gg: AZFdTZemYOJNN3S0ZP24+pREUaTlTqTP9SlNZJfXbQmYlfIjIT1gny0a5iR7dZRLJ88
	N8UejTRw5OjSuXrctY2suRwoP9CvrvmEQgNCY141+La7NDSR/58wWPPFJbVeRzjqlK/Bw6VTtXk
	GJzt6Clb4NBQGR60A2+d5JSP+Lm1X1yVhhe2q7VjesOAok5nneshoFwwRvMMNs/NW+dkrHWqV6q
	vJyx+QBgjhphqa7ddxVfKP3l0tw6E4eD6duxBnIbMDLQs46nbikhmccIB1a8y19mOXq8/lcRvXo
	TKu8BZ0hBccmmwqBZx9NkRjtGAvQmpKektc8XPP7jY7BiMp7Wiw4bQkZHAFXY9SR+clB6OkTIrE
	n3NerytK32HRoYFekCjY6tIPnLcWwrE0JEUzjMw6C7hVP+l4g4K0vxG9LT2DnTYiirYGcCX77ei
	zZTBy8yLW7EH2q7JgfqBNnmY18BAKkfH3Ia/K9bNkOaBYUmyvqtXykibRLgRUsbI87OLF7lL5E+
	rWvvUfSjWWLkbD8EzhpQKbs6HtM3zoAJwEzSgfDp2HA4V4u+D5H64hbHrDP2c2Dk26ZRNoz+ZLC
	he6jJe1BIxjPpx24N4CjBogZKcySUXMQRB0zR5vnL8izaEfa8l2tshev9YNrQ6SxZ6uM3yx89Ax
	fAacZ4xohwkQU7idAjvmFpClB1j+y1iOAe4190B9OiDI1M8IVd7w=
X-Received: by 2002:a05:7301:9c83:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389e36b25e6mr1233158eec.32.1796958528099;
        Thu, 10 Dec 2026 19:08:48 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu, 10 Dec 2026 19:08:38 -0800
Message-ID: <20261211030844.1379480-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
index 48ce986a056e..4836d4e6490c 100644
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
@@ -1273,8 +1273,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1284,6 +1283,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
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
@@ -1446,10 +1450,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1505,7 +1517,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1519,6 +1531,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1526,10 +1539,13 @@ static ssize_t effect_show(struct device *dev,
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
@@ -1569,7 +1585,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1583,6 +1599,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1590,7 +1607,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1626,7 +1646,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1640,7 +1660,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1648,6 +1668,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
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

