Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571739;
	b=QqlXgOC5qt//p3iLIKSNqsdNjgK0RWIweAEc3l6cEjCSnBljDDEn/hJWvGPpm43xo6QD
	 /Lo57aXl7oRqVk7K3+X1Mx5V3fHIJSrUGX4b5eDTwa3Uoqz9vIuqWRJeQj7io1bC+2L0x
	 DL+Quwqr43voGrDXz8rLumGbPo/pNqNpvYobghKTDhCN07AqYdzGqEgzrgUsf837Od/eT
	 LX4962uDOSdI6rStYOi7cziAc4q1U/JuarzdL/7GM31ROnK7Pls55XxfpSMXo72XmQskc
	 o8twAaqe9kXER207XljsppdvnGvg/FyUW2T9SCRuKtF4oDoH+DVvlGDTp2oPYsTtCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jabTxb9+9LiH9DLcDk7jniSDDHPOZDe/mNDoQu8ZZJQ=;
	b=27XmRmn/z6YauUD84ydqlghT/Uog3488nPzHFD7q2Xx1yn18MJEIW5osx+SRmtymAjUH
	 HWs+dxj7xGRCJpeTotGA7tXunqGl3/JG8CB/gw3I/444Ib1mi11lwrYHosqBxXVGyIvp/
	 cku2++I4MAbSUNw3h55kyWeiuuwJebKX2NRGUYpeEAjI2bAhhS4Rf3m01JHTGxbdtUH2Z
	 hX3o9zom0hOWAayA4tbBBTqWiAB6M40gGw1uTwQ210Ndix8cprACjePDn3fyOLX3Ua3gj
	 +J+cM5+0p8oh8becgt/1Rfxy3IcsTETKwo5qMJR7miGnic1yy6zTL1tvzU72HzONnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmIOhi5R;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BD4606A337
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BD4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmIOhi5R
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1920020c88.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571738; x=1798176538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jabTxb9+9LiH9DLcDk7jniSDDHPOZDe/mNDoQu8ZZJQ=;
        b=pmIOhi5R4o7o0kWLzeo4SY6CcJdCjKlNuV9+o/hv0Js68q7ZyCu9VfKy9MPn5Y326m
         Eqp8SjCIpHhJalBZV9VTdqg+Fr/VadTBWuwBRuDR0Nae4AjTeQOU9yyUJXqUMRSB5ndI
         DtXvQ8oC34qP84bq4lpTn/bOjWMpwNMQDj7oTsv5/LfEOPmoWh1V1B1fOm3e5E7yheXS
         szDpyGDk+UjjVKwL1CWFCKngnafsf+B+j+/CcJzEYI57RwizT961/+PJzzq4nitbY6BZ
         +69xhoF4/SYTmctYxd3bC7JGw6XJqi7+qSihcmwjyA6/N5eKthncpBqFkkJ5JzpTquY+
         +dXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571738; x=1798176538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jabTxb9+9LiH9DLcDk7jniSDDHPOZDe/mNDoQu8ZZJQ=;
        b=lsB8zHslhvgJNSrrb39EBWvbeTKNOvoIri4bkd3zg2GnuINDiP402llDIdUmxeyObh
         et5IEZc55w4lc6bataMRUg280UVKYU8RxPIub+SpMaxf52BmpWZMTVXpFtBm3OC3n8us
         r3Ck7Mp8E94+GsZo1uwaiI74SLPvj4ZwkzDqcd6N8X/5xfC/ijUUSVFx1q7T+WEXvEiu
         tkqTJ2AzHIkjhZZ/EZ/Mtr6nJMykhLqctkJ6Ylxx75wgAn8Eqo54/mmvF3alYq8/Lwe1
         OV3PqqZJxl2GPeVestlTi5t4pX4uniPNzaUikeVz8l8kcK6cOND4pJ5YRQLw+vTvi6X0
         OXhg==
X-Forwarded-Encrypted: i=1; AL+hErGYKZ45uP4dRx3mSH7IztoygnNM7FcPMzG8Oqe8Akc6m1dyNKqEwFhutNd8PcWsHuIBzsW16WHUg4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrEW82gHoJtfNqi7cdC9aiLprKKtwLfmRPSKD1rgt7XfJ5Ogof
	NorRMnQZlyD9sJI1bqMk/VNsVhJQi7G1HWBmmhyhWJXYYmQ/1EvtaXrH
X-Gm-Gg: AZFdTZdfdxDxL/+rqU35XjIplKPWGl+fGmsv/3fWqeT1zZVjjCVmZ2CqkPfis5/jO6s
	qLHT4tKmBIhY3y1uNn2a23Y6QBvaZ2pzhyjTaSXkvUdwDGNbnhC3o4vLWBSAlNuqU0hMM8lbkYg
	NUwxWx7IbmHup5gOl6g681xuURQzEAgJOLNkyZJnAdeujUrQIllaG2uT7GLko6NUoR59xrJ22DG
	VI3zxn2NlWN5YGsfLU93aQ3fTBwwNtgaPCVvqBsvDtka8XRqLRxNlrGqp9RycIr6LtoixLXNBg4
	NdZVK8a7dtLxqAHl1d5pMD3/YMrDDCbIJlvdkKCfzOErkCDMjmyUjVj3XShMHPO2xjOikOgCZFL
	z/XyRXw8t/x0+cjA7KOI2AQpjiu+2/hf2B2fVgB0J/PDsNf15SUMpV4fmW9u/gs5L0y04D5cOfa
	tBVScbNPUPhSM3bPFx8O1EuX6r/w90Q0kpldXY+aJl9vE1R5b/ar7TmTrQJb30RCtEVCsw/rwE1
	nwWDhd6cm132YVLIOn5CEqwl4rQ02K7NBx73mLbCGY+aPRUBl+aM9Yj6iqENhMjRK4NR76zQ3rx
	G1tP3MnTvzvkKETR1KTgv6AuCiUEzyCZfq02sk3p+CPb9BTKp/TOwKhhNrEVTzEjDsyLU/5XO1e
	Z6fdogC1/Ctm3XR+eQYJJIXVwlVz++ln1dllSsaqZ3cSs5LXHatUp
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1bc09484698mr3881108c88.19.1797571737537;
        Thu, 17 Dec 2026 21:28:57 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:57 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v5 3/9] HID: hid-msi: Keep RGB state in driver memory
Date: Thu, 17 Dec 2026 21:28:44 -0800
Message-ID: <20261218052854.3224704-3-derekjohn.clark@gmail.com>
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

The brightness handler ignores the value it is given and the frame
composer reads led_cdev->brightness 50 ms later, a field the LED core
writes without a lock the driver holds, so a blink value can reach the
MCU. Color has the mirror problem: the composers read subled_info[]
with no lock while multi_intensity_store() writes it under led_access.

Keep driver copies of both: the brightness store clamps and queues even
when unregistered, the worker snapshots the color under led_access
before composing, MCU reports land in driver state, and the probe
config is published to the LED class so the show paths keep working.
claw_remove() disables and drains the work item before the LED
unregister, since a plain cancel lets a racing store re-arm it into
freed memory. frame_lock may be taken under led_access, never the other
way around.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 77 ++++++++++++++++++++++++++++++-------------
 1 file changed, 55 insertions(+), 22 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index e9fe843398a3..f3285a6a3974 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -364,6 +364,8 @@ struct claw_drvdata {
 	/* RGB Variables */
 	struct rgb_frame rgb_frames[CLAW_RGB_MAX_FRAMES];
 	enum claw_rgb_effect_index rgb_effect;
+	struct rgb_zone rgb_color;
+	u8 rgb_brightness;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
@@ -453,10 +455,10 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 				break;
 
 			drvdata->rgb_speed = frame->speed;
-			drvdata->led_mc.led_cdev.brightness = frame->brightness;
-			drvdata->led_mc.subled_info[0].intensity = frame->zone_data.zone[0].red;
-			drvdata->led_mc.subled_info[1].intensity = frame->zone_data.zone[0].green;
-			drvdata->led_mc.subled_info[2].intensity = frame->zone_data.zone[0].blue;
+			drvdata->rgb_brightness = frame->brightness;
+			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
+			drvdata->rgb_color.green = frame->zone_data.zone[0].green;
+			drvdata->rgb_color.blue = frame->zone_data.zone[0].blue;
 		}
 
 		break;
@@ -1274,7 +1276,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
-		report.brightness = drvdata->led_mc.led_cdev.brightness;
+		report.brightness = drvdata->rgb_brightness;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1331,11 +1333,9 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 /* Apply solid effect (1 frame, all zones same color) */
 static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 {
-	struct mc_subled *subleds = drvdata->led_mc.subled_info;
-	struct rgb_zone zone = { subleds[0].intensity, subleds[1].intensity,
-				 subleds[2].intensity };
-
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		struct rgb_zone zone = drvdata->rgb_color;
+
 		drvdata->rgb_frame_count = 1;
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
@@ -1346,12 +1346,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 /* Apply breathe effect (2 frames: color -> off) */
 static int claw_apply_breathe(struct claw_drvdata *drvdata)
 {
-	struct mc_subled *subleds = drvdata->led_mc.subled_info;
-	struct rgb_zone zone = { subleds[0].intensity, subleds[1].intensity,
-				 subleds[2].intensity };
 	static const struct rgb_zone off = { 0, 0, 0 };
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		struct rgb_zone zone = drvdata->rgb_color;
+
 		drvdata->rgb_frame_count = 2;
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
@@ -1443,12 +1442,30 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 	return claw_write_rgb_state(drvdata);
 }
 
+/* multi_intensity_store() writes subled_info under led_access */
+static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+{
+	struct led_classdev *led_cdev = &drvdata->led_mc.led_cdev;
+	struct mc_subled *subleds = drvdata->led_mc.subled_info;
+	struct rgb_zone color;
+
+	guard(mutex)(&led_cdev->led_access);
+	color.red = subleds[0].intensity;
+	color.green = subleds[1].intensity;
+	color.blue = subleds[2].intensity;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_color = color;
+}
+
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
 
+	claw_rgb_snapshot_color(drvdata);
+
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		enabled = drvdata->rgb_enabled;
 		effect = drvdata->rgb_effect;
@@ -1679,16 +1696,15 @@ static ssize_t speed_range_show(struct device *dev,
 static DEVICE_ATTR_RO(speed_range);
 
 static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+				    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
-	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-		if (!smp_load_acquire(&drvdata->rgb_registered))
-			return;
-	}
+	/* LED core blink teardown hands over an unclamped value */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_brightness = min_t(unsigned int, brightness,
+						led_cdev->max_brightness);
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
@@ -1722,6 +1738,19 @@ static struct mc_subled claw_rgb_subled_info[] = {
 	},
 };
 
+/* Publish the driver RGB copy to the LED class */
+static void claw_rgb_publish(struct claw_drvdata *drvdata)
+{
+	struct mc_subled *subleds = drvdata->led_mc.subled_info;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		drvdata->led_mc.led_cdev.brightness = drvdata->rgb_brightness;
+		subleds[0].intensity = drvdata->rgb_color.red;
+		subleds[1].intensity = drvdata->rgb_color.green;
+		subleds[2].intensity = drvdata->rgb_color.blue;
+	}
+}
+
 static void cfg_setup_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
@@ -1775,6 +1804,8 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
+		claw_rgb_publish(drvdata);
+
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
 		if (ret) {
@@ -1870,7 +1901,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "msi_claw:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->rgb_brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
@@ -1972,11 +2003,13 @@ static void claw_remove(struct hid_device *hdev)
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-	if (rgb_registered) {
+	if (rgb_registered)
 		device_remove_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
+
+	disable_delayed_work_sync(&drvdata->rgb_queue);
+
+	if (rgb_registered)
 		led_classdev_multicolor_unregister(&drvdata->led_mc);
-	}
-	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
 	hid_hw_close(hdev);
 }
-- 
2.56.1

