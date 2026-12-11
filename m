Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958531;
	b=S6nqCuTGUsmTDc+QmDW+FfpItn05ziIOWkRzhtZbbkhqbYrRiJ74yxy9MJAVOeeuoCi1
	 D8RYgBMTkMsMKG6P9RFnf8iBYxn3hXv7SQ9lHvyfHEA38a/7jzKs0zcFgI0Gec/GyPHwa
	 dGUSJ+Cvpe1cnl/hIldE5irsiy6wAnTS/cmjrP5ROSWKXzo2j5lnvlWDc76fCC/V+YHjg
	 gNo0Uj2IzR0GrXg4uBfAdtHZ7i4TVGlHYZXs1B9Hj+iPN0JxWUn/J78Ff/AaF6COWjKMG
	 IJOFBPDs5a9WUVcsCttOryKkAyVpWDv7EuKxzgnLyNRpxTLjEqYffN9HOOJQGuQACrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FoNoBSjfiMYt/ggBQO9QywPodGvINuhayHEvAlegvgc=;
	b=0KkcmsebrsfBXWMuDb9LjJVf6eNw3xkOKyoGDuhVdBD6JifXlr2JpHZAsZ+LmM4sGPRB
	 YujJBxYpgoSeO5jK6R9PvDqiBq/NNWKDCVDudsK1Djs1jmBAF7HZ47D4WrYzSLSNHqlHW
	 HcpeR6rINwjUsWmwLLd/vHsMTDzUdXXFPVeKovgiMDcua+lDrQVEYbtZFWI2m+F9axX6e
	 1EEO+kWGdU9siTp5JVn8txrtm20w14xyQeCc/gtiROUTkeTUyG/Fq2sl/fiEu9p55He8q
	 Zp+te/yTsodkpleuPt0Qp40CUfnhPM6brmF7GnEbFlwyTCB3BPOwKKuGtAR17bZQaGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCerVFRF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F18B606A6AE
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F18B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCerVFRF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so649577eec.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958530; x=1797563330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoNoBSjfiMYt/ggBQO9QywPodGvINuhayHEvAlegvgc=;
        b=VCerVFRFkGO6Lq72APhYdVNDY3UGd/GhqY+ORswy5qibI+1GYEJ92vkNtYsEwrysiy
         YhaFYsD2BbxBAm1ZrZ1bPMUrhKnIhDArrriG9c3xVuHuDpoFmZ5i3HilKVQgCBAEQ4Aw
         K5nFjac7okyFiEFsNxwOPueyHU2Jz8qVN4WDCzWz2fIQFqZJ/NJawPAgeA6R5YzkkjX5
         qe2rRtrWz4V1NBRNyN/tFLpgrZ2Q1fDhqgdTEJOp7qU4qY8GYxDpO2+vo52DwZV/YYUX
         m199UMLktoFPTucsvQth/BiFPpEXObUyFvP3v6YNp4cCYpUaFxyRhNO87oQEQER1iEIp
         AFow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958530; x=1797563330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FoNoBSjfiMYt/ggBQO9QywPodGvINuhayHEvAlegvgc=;
        b=Wd5gS/mYb2WjRBbNtgGZnfREvWJ7G/K119T1LIZxM2E3dMBMGOW5k93ypPj29B2/qE
         fUk4i1CgsiWYNADeI2VaFWbkfCdi6wCA3vxUYuO6Fuzj+pj9RzJpiY6UvZSbCSAiAeEu
         F80lSr+zqcYiE0/UwsPFNZXzPrYJ3hhqWnfjhh+rVLLuuRPL58G01fHyj9yZDOCjLmSF
         NnwdIadEXjafxmYPlBnZAnNBRnGRSf8V66JGj2OOk5zP36hUX6I2WqOEZvsJB03vf8v6
         6Qd9ESrwpbQ4feb1Gn2e5QbE2nhybK6L4+dqmWqS7ER5ImEAGXGcprqDNKH8Z6cO7Qh+
         1nGA==
X-Forwarded-Encrypted: i=1; AL+hErE+l+/aYMcTah2igebWyMbljeScjpzL1wU4x8+FDHdI/5E/A00xB6s3YSG2T+M76klGvWrg3pZWzdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlm+YQ6/MWGOhnMtc4RsmeTp+Q3PWzdYH8hXfwqYAKUCfOuH40
	rL9bIst7D8rukbIJE2L/9LD2uYzAePTre3z6zyEkqMbMEJNMjU6ep1Wh
X-Gm-Gg: AZFdTZcKeUYGRQUyOzIzgnNNiq1yCEEoo/WQD5t6kRF5gJ2Ov/IhoUogXcGNOok6WMV
	5Z2BQqXC21i6aZno+xJPmVVqq07jULtElOs10QoE4l6QziWNTuxcusD2Uz7yXo3RH+1fuK0AQCx
	iotKSByGOCsd9ijCLfK7dfj6aS7aZAZ0MNTjodpwec2ShnnEPRfoMwor31JZKqJpc2WpufnSkcV
	3sNF3XQYeLh+KwDGEAYT1duqBrq6tDiTX/TaWmaupxEFK6VnSeyY145BgkL4uwEIbg/E3sx6ahf
	KLLsGwl5SljP4809xB1scZJQ4xQvHD4ec5Q6ojQ2b1WGoBEBVpE4brApbbZVNbPBn6E5qTnGE09
	SCmV5nwC313VecFWt3dWtmq6c/w2SyWOMV+vR/1bo/WbTpSNA+B6GbBgcldkh5zZgj7BIsp8bFZ
	XD/mZ+E8cih7rqxB8/YtOZsv7xdCgMVHVpCsiKLO1oX/v0F892VyI1OJYjVi229vNp64RJjTr7e
	AJabaMzZQ/csXBUbXOM7ss2MxRiztQR8gaJhQK09lz+h2OMSgTb+RJb1uJPjkgPyKA9hmABUuVk
	454TP6KQ8wJn259okC1jLPAnQwv4mC+yZC0IzIn+gpXCIVw22c7E8EMfOfF2+J1yEtY3BvCV6mg
	dlRH/CjW4lLg2dbU6aV81la/MSbHkvw==
X-Received: by 2002:a05:7300:220a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389e36b2253mr1282544eec.41.1796958530352;
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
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
Subject: [PATCH v3 7/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Thu, 10 Dec 2026 19:08:42 -0800
Message-ID: <20261211030844.1379480-8-derekjohn.clark@gmail.com>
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

An RGB update that arrives while the MCU is suspended, or still coming
back after resume, is rejected with -EBUSY and lost. The sysfs store has
already committed the new value, so it reports a setting the MCU never
received.

Track pending state with a dirty flag and a generation counter.
claw_rgb_schedule bumps the counter and sets the flag in one frame_lock
section. claw_apply_rgb_state samples the counter before it composes
frames, and claw_write_rgb_state clears the flag only if the counter is
unchanged while its frames were going out. Sampling after the frames are
composed, or clearing the flag unconditionally, drops an update that
arrives mid-loop, and if suspend then cancels the work item nothing
replays it. State left dirty is replayed on resume and when setup
finishes. A replay only arms the timer: routing it through
claw_rgb_schedule would bump the counter and set the flag again, forcing
one extra write pass. claw_rgb_schedule takes no mutex, so the LED path
stays non-blocking. cfg_setup_fn skips the RGB read-back while state is
pending, since the read would overwrite a newer change, and a resync
restore of rgb_enabled keeps the pending user value.

The commit to flash covers the M-key mapping, the rumble intensity
values and the RGB state. RGB is the only one of those paths that is
queued, and the only one that spans more than one report, so a pending
RGB write is the only state a commit can miss. commit_store reports
-EAGAIN while state is pending. That covers a frame write that failed
part way through a profile and a store that races the suspend transition.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 124 +++++++++++++++++++++++++++++++-----------
 1 file changed, 93 insertions(+), 31 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index b68415fe22ec..a8c36e7ab0bb 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -377,6 +377,8 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -893,6 +895,10 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	if (drvdata->suspended)
 		return -EBUSY;
 
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
 		return ret;
@@ -1300,7 +1306,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 }
 
 /* Send RGB configuration to device */
-static int claw_write_rgb_state(struct claw_drvdata *drvdata)
+static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 gen)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
@@ -1333,13 +1339,25 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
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
 
+	/* An update queued during the loop needs another pass, and a suspend
+	 * that cancels the work item replays a dirty flag on resume.
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		if (drvdata->rgb_gen == gen)
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+	}
+
 	return 0;
 }
 
@@ -1353,7 +1371,7 @@ static void claw_frame_fill_solid(struct rgb_frame *frame, struct rgb_zone zone)
 }
 
 /* Apply solid effect (1 frame, no color) */
-static int claw_apply_disabled(struct claw_drvdata *drvdata)
+static int claw_apply_disabled(struct claw_drvdata *drvdata, u32 gen)
 {
 	struct rgb_zone off = { 0x00, 0x00, 0x00};
 
@@ -1362,11 +1380,11 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply solid effect (1 frame, all zones same color) */
-static int claw_apply_monocolor(struct claw_drvdata *drvdata)
+static int claw_apply_monocolor(struct claw_drvdata *drvdata, u32 gen)
 {
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		struct rgb_zone zone = drvdata->rgb_color;
@@ -1375,11 +1393,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply breathe effect (2 frames: color -> off) */
-static int claw_apply_breathe(struct claw_drvdata *drvdata)
+static int claw_apply_breathe(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone off = { 0, 0, 0 };
 
@@ -1391,11 +1409,11 @@ static int claw_apply_breathe(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply chroma effect (6 frames: rainbow cycle, all zones sync) */
-static int claw_apply_chroma(struct claw_drvdata *drvdata)
+static int claw_apply_chroma(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red     */
@@ -1415,11 +1433,11 @@ static int claw_apply_chroma(struct claw_drvdata *drvdata)
 			claw_frame_fill_solid(&drvdata->rgb_frames[f], colors[f]);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply rainbow effect (4 frames: rotating colors around joysticks) */
-static int claw_apply_rainbow(struct claw_drvdata *drvdata)
+static int claw_apply_rainbow(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red   */
@@ -1442,7 +1460,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /*
@@ -1451,7 +1469,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
  * Left joystick: ice blue -> dark -> fire red -> dark (counter-clockwise)
  * ABXY: fire red -> dark -> ice blue -> dark
  */
-static int claw_apply_frostfire(struct claw_drvdata *drvdata)
+static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* fire red */
@@ -1474,7 +1492,7 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
@@ -1498,6 +1516,13 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
+	u32 gen;
+
+	/* Sample the generation before composing frames so an update
+	 * landing during the write keeps rgb_dirty set.
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		gen = drvdata->rgb_gen;
 
 	claw_rgb_snapshot_color(drvdata);
 
@@ -1507,19 +1532,19 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	if (!enabled)
-		return claw_apply_disabled(drvdata);
+		return claw_apply_disabled(drvdata, gen);
 
 	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
-		return claw_apply_monocolor(drvdata);
+		return claw_apply_monocolor(drvdata, gen);
 	case CLAW_RGB_EFFECT_BREATHE:
-		return claw_apply_breathe(drvdata);
+		return claw_apply_breathe(drvdata, gen);
 	case CLAW_RGB_EFFECT_CHROMA:
-		return claw_apply_chroma(drvdata);
+		return claw_apply_chroma(drvdata, gen);
 	case CLAW_RGB_EFFECT_RAINBOW:
-		return claw_apply_rainbow(drvdata);
+		return claw_apply_rainbow(drvdata, gen);
 	case CLAW_RGB_EFFECT_FROSTFIRE:
-		return claw_apply_frostfire(drvdata);
+		return claw_apply_frostfire(drvdata, gen);
 	default:
 		dev_err(&drvdata->hdev->dev, "No supported rgb_effect selected\n");
 		return -EINVAL;
@@ -1542,10 +1567,24 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
 
+static void claw_rgb_schedule(struct claw_drvdata *drvdata)
+{
+	/* One section, so no writer sees the new generation before the
+	 * dirty store.
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		drvdata->rgb_gen++;
+		/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+		smp_store_release(&drvdata->rgb_dirty, true);
+	}
+
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+}
+
 static ssize_t effect_store(struct device *dev,
 			    struct device_attribute *attr,
 			    const char *buf, size_t count)
@@ -1572,7 +1611,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1644,7 +1683,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1709,7 +1748,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1759,7 +1798,7 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 		drvdata->rgb_brightness = min_t(unsigned int, brightness,
 						led_cdev->max_brightness);
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1809,7 +1848,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
-	bool was_resync;
+	bool was_resync, dirty;
 	int ret;
 
 	/* Pairs with smp_store_release from claw_resume */
@@ -1825,6 +1864,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1838,11 +1884,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
 		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
 		if (smp_load_acquire(&drvdata->resync)) {
-			/* The MCU reloaded its ROM profile on reset. The enable flag is
-			 * driver side only, so restore the default here.
+			/* The MCU reloaded its ROM profile on reset. The enable flag
+			 * is driver side only, so restore the default here. A queued
+			 * update holds a user value the MCU has not taken, keep it.
 			 */
-			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
-				drvdata->rgb_enabled = true;
+			if (!dirty) {
+				scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+					drvdata->rgb_enabled = true;
+			}
 			drvdata->resync_attempts = 0;
 		}
 
@@ -1923,6 +1972,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
 
+	/* Arming through claw_rgb_schedule here would bump the
+	 * generation and force a second pass.
+	 */
+	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
+		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				 msecs_to_jiffies(50));
+
 	if (was_resync && rgb_ready && rgb_registered) {
 		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
 		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
@@ -1934,7 +1990,7 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, resync;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
 	scoped_guard(mutex, &drvdata->rom_mutex)
 		scoped_guard(mutex, &drvdata->cfg_mutex)
@@ -1943,6 +1999,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1952,6 +2011,9 @@ static void cfg_resume_fn(struct work_struct *work)
 
 	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
+		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				 msecs_to_jiffies(50));
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

