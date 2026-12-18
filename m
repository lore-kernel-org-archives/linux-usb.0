Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571740;
	b=o2k9f+iVwCW68KgQvGrkHrgN6hzSoeBP5IDb2bdrmQxIPK59ukJ3WZYj+K8bKIKvY2X0
	 aaRRxmM11P7w1+ufrtPzbxUTkT9QUQdYhb+WruQRYCjHGIbd/fIX9xWQmlLmSBTCpYIf0
	 gcjUcvBie6fSUt451hnFgWSYWQegH9DikeGWpmNmR+wSDcmKOV7ZfBg+O0fMWvDx4BkzV
	 rzzCaGk1Wq3zwq9kcD3ADrP4/oq+5+/1bBs2fY6t7POs3mdg3Fd06X1tj5pU514rAjxW7
	 JcdKIAmGuyafKzFjAOJJVzVoJXpYWqgvMewKDlcPlf9fRuzK9VrlNKa1GH5T75i9+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
	b=EXUmjFQIrSmux1HToH9ksvyzIKWHIjW850cDkO06edQ/donkeJz9SH66dM5t/fvv6Mzi
	 UlZr+/0PTLOQcS4lAIHKceCO4hht9zz8uSi+G6RjTa/D75GW9vB7tPLzfw9C+gKNiy7DQ
	 McEL6edSoX5/qRmXxxKh4jy9hFhj3VOL4S7XSYGAtoy8koc9t+G55L6oFfCxgrZY8barb
	 DP5iAS6bMMkpGSMmxfrPNTkF4C7NfZHUAnUkFCi+XYsk3haYOfy0sxdWuyRv2ZXXOg6Xr
	 Dn8n1DJ27kFr1eRqBlF1Uwh5CrpR2Tqe7tPTwpxlazMh9mnZu+VTJzeJU9X0KIscLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwUy0b5;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14114606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14114606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwUy0b5
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1913313c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571739; x=1798176539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
        b=ZqwUy0b5FaACGqn5AHiSmKf1XMgkCGsGcPmhlh+C9xIVFF+t59K1T4Ez2cQcCUjbg3
         uHRlVs/aHWMwmkIegMwG0PBgF6163vv1SaCsTEClbA8jb0JV5RVlCo6M3OlC2VKhyYNj
         UZTqAGMDDVXJlDR88R63jbE1uHRUf3EbxzuTZghtQBuvmiJXxJ4qM3Zjirji+CL9I++B
         jItgWCJXkCmy6Zqsv+MeOFHuY4EyMkgos4V+vnzPOQs6B3fzO///sWdDfueUJpYv4wQS
         GIeSSOs7GDo2iMptztvm9vn7c8Fr3TQNsQZZJm9JyHqdd7SPS4hB5Z8EHVg3amaGogqC
         aLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571739; x=1798176539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
        b=hZYEzhEKp9M1/hne7aFlRvtOO2q1lzeMtnn5tZu3de4LYGRqYBpwnLntvLW4jBBRwU
         zHvEjeHJ/W8W0errrUN5WuFjjee44D/tY4zrJaEbIMRytmyxlU8RSk1xjCtXjVERGw/g
         rSHbLdMSyXShF7QvS7VNugqurS/4NR2jcJpSIRCFvkf3q7nal8hUreUEU3So+uCe915E
         EaZU6z2mAVyBXkVeYTQbWsjrBchvUHK2AG6I4bpuAVoPSVJ1HSup5oVinOB8L4L6wzb1
         bcuqWnOChAY14JSFHMvoxyJV0YPYY6dOsVxMGSLjquBgQ3I5uJJ8DvuMVNsWrlsnknsV
         K/1A==
X-Forwarded-Encrypted: i=1; AL+hErHUiZmoToVrle1Y/rZyHVXIiQLRf7naJLxD0In+ulonv2d7L/Zn4sSJZGEME4bSCIQaAbf61e5/3pA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhjpumFMTBXosy2XWUppOIWYOV8uCWdHyytLn3bZ86KifhCjsu
	NNNBqq/QdAs5lurGFnYaV9XbOCvpHaATYY9N1TwJqOAQFgITSfTe1nhk
X-Gm-Gg: AZFdTZfda6sqHCFdgXfL6ykaQv+iCRLnTt27Q8OxA06b1+2S2TaqpARAzuySIcgXa2+
	fW26/UypsM9VdhxKQpqvg0L9BSIYm3cqTot9x6m6K51OVm8GMU7zfTA9FVIcZJOul7f0Ao4GctS
	j6iHQh9r1XNU+ci1I1A3aXDbgx7OpbV+xfcgXwjaXOv6smb6LoZ+QWsXohX9JcVVujLGulMWit/
	OrjX3WjSVvbNBODbA9h8VXzemH9S2W015JViRHltJnoj2MEJFOi3kbDwVAkgJ3r3EPhKxMH3YHG
	QPIEE1A33XP0Dk2Qvnvr6h5yAQSF/xCIMsVZzjbsiyBbKMURaddXbRhpxleqBJi5RRMC6l7OXxt
	yv6TPwLoW0w9agdl9ueBF7aAFYmwfV8aRwSGZdyUcD5Md1qfzB7+xrLg6/seo9T5BSKk2NVoP0L
	wWVU8do+g04A6u3PVDPIFhQ2rBy8c/moiRNZLVNT2D+6ebkmdWnXeFqQHOmld1soSWUz4ps4iHe
	KWDsWj2qmXStFStKx8x1lNM0uCk7r9BgiDBAWoTtCZyt3QF2xnhqcmmiLS7Yoa1/VyGW+7OyJpX
	qGmvcvkSD/CYVQUS2VYKPUfKhnQ8KAajhXw/L8BcEN3I/8HATRFFDMHJ2G7sKgn9kTWsgidEZo3
	Cd2kRBAYGfpUISOfzhnTKIO0J0Ru334FJdQkPU4arlAV9l5ZyLbI=
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr4299518c88.0.1797571739000;
        Thu, 17 Dec 2026 21:28:59 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:58 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 4/9] HID: hid-msi: Track queued RGB state with a dirty flag and sequence counter
Date: Thu, 17 Dec 2026 21:28:45 -0800
Message-ID: <20261218052854.3224704-4-derekjohn.clark@gmail.com>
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

An RGB update that lands while a write is in flight, or while the work
item is cancelled, is lost: the store has committed the new value but
no pass ever sends it to the MCU.

Track pending state with a dirty flag and a sequence counter. Stores
bump the counter and set the flag under frame_lock; a write pass
samples the counter before composing and clears the flag only if it is
unchanged when its frames are out, so an update landing mid-loop
replays. The worker re-arms while the flag is set, setup skips the RGB
read-back while pending, resume replays, and frame 0 keeps its bytes
but skips stale assignments. The brightness store ignores writes while
the LED class is unregistering so a rollback cannot wedge commit_store
on -EAGAIN. The resume replay needs an early return, so the
registration condition and its pairing comments are re-bracketed
around it, with no behavior change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 125 ++++++++++++++++++++++++++++++++----------
 1 file changed, 97 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index f3285a6a3974..c2f3f7242489 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,8 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -454,6 +456,10 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 			if (f_idx != 0)
 				break;
 
+			/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+			if (smp_load_acquire(&drvdata->rgb_dirty))
+				break;
+
 			drvdata->rgb_speed = frame->speed;
 			drvdata->rgb_brightness = frame->brightness;
 			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
@@ -1261,7 +1267,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 }
 
 /* Send RGB configuration to device */
-static int claw_write_rgb_state(struct claw_drvdata *drvdata)
+static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
@@ -1291,13 +1297,22 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		if (drvdata->rgb_seq == seq)
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+	}
+
 	/* MCU will not send ACK until the USB transaction completes. ACK is sent
 	 * immediately after and will hit the stale state machine, before the next
 	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
@@ -1318,7 +1333,7 @@ static void claw_frame_fill_solid(struct rgb_frame *frame, struct rgb_zone zone)
 }
 
 /* Apply solid effect (1 frame, no color) */
-static int claw_apply_disabled(struct claw_drvdata *drvdata)
+static int claw_apply_disabled(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct rgb_zone off = { 0x00, 0x00, 0x00};
 
@@ -1327,11 +1342,11 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply solid effect (1 frame, all zones same color) */
-static int claw_apply_monocolor(struct claw_drvdata *drvdata)
+static int claw_apply_monocolor(struct claw_drvdata *drvdata, u32 seq)
 {
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		struct rgb_zone zone = drvdata->rgb_color;
@@ -1340,11 +1355,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply breathe effect (2 frames: color -> off) */
-static int claw_apply_breathe(struct claw_drvdata *drvdata)
+static int claw_apply_breathe(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone off = { 0, 0, 0 };
 
@@ -1356,11 +1371,11 @@ static int claw_apply_breathe(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply chroma effect (6 frames: rainbow cycle, all zones sync) */
-static int claw_apply_chroma(struct claw_drvdata *drvdata)
+static int claw_apply_chroma(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red     */
@@ -1380,11 +1395,11 @@ static int claw_apply_chroma(struct claw_drvdata *drvdata)
 			claw_frame_fill_solid(&drvdata->rgb_frames[f], colors[f]);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply rainbow effect (4 frames: rotating colors around joysticks) */
-static int claw_apply_rainbow(struct claw_drvdata *drvdata)
+static int claw_apply_rainbow(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red   */
@@ -1407,7 +1422,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /*
@@ -1416,7 +1431,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
  * Left joystick: ice blue -> dark -> fire red -> dark (counter-clockwise)
  * ABXY: fire red -> dark -> ice blue -> dark
  */
-static int claw_apply_frostfire(struct claw_drvdata *drvdata)
+static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* fire red */
@@ -1439,7 +1454,7 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
@@ -1463,6 +1478,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
+	u32 seq;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		seq = drvdata->rgb_seq;
 
 	claw_rgb_snapshot_color(drvdata);
 
@@ -1472,19 +1491,19 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	if (!enabled)
-		return claw_apply_disabled(drvdata);
+		return claw_apply_disabled(drvdata, seq);
 
 	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
-		return claw_apply_monocolor(drvdata);
+		return claw_apply_monocolor(drvdata, seq);
 	case CLAW_RGB_EFFECT_BREATHE:
-		return claw_apply_breathe(drvdata);
+		return claw_apply_breathe(drvdata, seq);
 	case CLAW_RGB_EFFECT_CHROMA:
-		return claw_apply_chroma(drvdata);
+		return claw_apply_chroma(drvdata, seq);
 	case CLAW_RGB_EFFECT_RAINBOW:
-		return claw_apply_rainbow(drvdata);
+		return claw_apply_rainbow(drvdata, seq);
 	case CLAW_RGB_EFFECT_FROSTFIRE:
-		return claw_apply_frostfire(drvdata);
+		return claw_apply_frostfire(drvdata, seq);
 	default:
 		dev_err(&drvdata->hdev->dev, "No supported rgb_effect selected\n");
 		return -EINVAL;
@@ -1509,6 +1528,20 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	ret = claw_apply_rgb_state(drvdata);
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
+}
+
+static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
+{
+	lockdep_assert_held(&drvdata->frame_lock);
+
+	drvdata->rgb_seq++;
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
 }
 
 static ssize_t effect_store(struct device *dev,
@@ -1530,8 +1563,10 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_effect = ret;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1598,8 +1633,10 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_enabled = val;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1659,8 +1696,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_speed = speed;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1701,10 +1740,15 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
+	if (led_cdev->flags & LED_UNREGISTERING)
+		return;
+
 	/* LED core blink teardown hands over an unclamped value */
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_brightness = min_t(unsigned int, brightness,
 						led_cdev->max_brightness);
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
@@ -1756,6 +1800,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1768,6 +1813,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1832,19 +1884,36 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (rgb_registered && smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, rgb_dirty;
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	gp_registered = smp_load_acquire(&drvdata->gp_registered);
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+
+	if (!gp_registered || !rgb_registered) {
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+		return;
+	}
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
+	if (rgb_dirty)
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

