Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=dUOBOzyQsjgmAQ0/sgHiYeD9bUB41Yz6HMtj5KMX50weZszwNUXuCebYaiaW4+B+1oKA
	 xMuw1WODITbSJOheHyYPyNSe4r02L3k7qa+oumuBRpL+oqEYpGsEUevAbFFRdP2Y/X+oK
	 PCEb0K5goDoP/MsyGXvVGQrApzhinQoRgbNYFX9U+bOJlxSVdOofuA8ZXz3/qpNbRDRHM
	 M9X5PKaGpu8r/07I7afLYCE+MeMMY4BS58bIy7XzqN3N81niQEMUUfURw28dGk4g1CSLF
	 X81CnVP5HjYg/8dalY/1lrXUPq465pp7IBFCcwZYGH3huEj74snYmt373oOpbRxHQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1MW+ZJdCDLRjoSfa8j0nc8nYgGlUXiNMMmEL2bPyzRo=;
	b=CVkJQF1kvDfiMu3OUZhPxDct098UJkSApmAOA3Iyfv3r+Omi4LJf6WS9N2IQOnRWvNOX
	 WkF9F9uMNBXburTyZjYPcuhCNH/bx/zjct68q9d5V4UmXCyVWgY/sp1CyVBLD1zN8+F8R
	 OIcJpzhsuwg3RM40hCHzukhUp7kdAhxCgJ6VYB2PjOJ3X+0ABFUiRLbkRPMcAes/AudbA
	 c2RrJkxtZsZFKP1LyQLa5wRXN+k/EmkytAok3jCHvSOLYVEGKzL0g3u0LtiHg2wrRB+aC
	 cQyqScejBzCBwMqwEO7FN+zDZHwgPifm54v1T7oBAPV1KTc0Kbl/2gwJ/n3x2RHHvjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihCmR1U1;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FABB606A68F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FABB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihCmR1U1
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so627419eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958529; x=1797563329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1MW+ZJdCDLRjoSfa8j0nc8nYgGlUXiNMMmEL2bPyzRo=;
        b=ihCmR1U1L5Sl6OqRdxlnqhYlFcgXz2omOpL74JuHj4Y6uIcSyM2Q4Ye2x2+HZ5/8vD
         AyED5/Kb0UgX3sNun57heI2/MwxrHeKT2mPgbtT8CqoX3Zd82hIHdzLewq3FrCJQkuYK
         2AikDkYyyJej9MhekxPJYxuSIAtu8bjOtWLQ2CIxp2+s2fvFkgoyXMSx/pWEu2wfQ+sr
         evLVFO7x5J7Mfprp7JakuIlsXUlfmfKh3kgIvZMo5ZuJLJwWjQExcoF0TlrfxxlG27gT
         qjFYF1RLyqZPEYrGZISvoOwbjqZETEqckQ9x/IXaXcAFoeA095pNuqZ32hI5sjp+SXhr
         dQVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958529; x=1797563329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1MW+ZJdCDLRjoSfa8j0nc8nYgGlUXiNMMmEL2bPyzRo=;
        b=aw0QKAO6rfSML366KQceyQYcdFhKUkoZV4hZs2oDk2+Cl8ojaQ44OpfIGghJvOn4s1
         k5HRNvCC+MHMDSR5m4Ccn6zrTUTYvy+EgVR2qoo6cQIrBEbxLGcjwLV/czqysJqrMFMl
         i7oNveBQO67EviOwRcU28Qae6fRWg/xucMH1iyIJYDSf3Fh++bExCTf6WkHzh/ETnULY
         dIh1oqzh2BpLurxSA5cwFmYC2OLaCXptr60eDQ9GC72LRzYtbV97/Cj9YJebdhk7Ru9f
         NXg2li+NyndG3V+ucFeEUHoXcusGubyM3+1I835DiQLCo2pypmYDFidrcGY+bU4CUGJP
         /mtA==
X-Forwarded-Encrypted: i=1; AL+hErHda8aQXFOPexg/Vfoauxx2AjbYjj5Qas3PeEgze+J9ZvMUe9S7jYcUxYjbtTIvuRyyfXgGMly1rWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx3JmU5p711QvUmm2TZXfdnchf2QhPb1iM0HOswy4WqiiD9utg
	H1D5GXU2xnt4v+xQhEG9Je71/3gg6/u3zL6NRzLhTb/i2r3H/T12hTS8
X-Gm-Gg: AZFdTZc7L5aVbLAUufuqGLjPpCZfzqMxSrwZHs4pelQ+Uic987jS6zGSczGlRpwFikO
	to6eveAXxZQdnRmctFrFqRinKHKxw00BWFsgRxeyRUz2LWafypm/DTiML9uU/dVOCUFQks+aGjT
	DKBiq7xXSPf7Fbwtp3oClF3JIhtOZCzBP5mJw5qccYkPb606y2ZKOOmURi0O7H1TLgkXxmyWfzs
	D+A52BcoBvXOfE1yuuzOdpV10pIFuCYBTBEL9yZTTU/Y3rqAxtZ/S/kcBpfEYte6+sehyBELLA1
	vqV8Nnx8jw+Sbu9/JvxtsDRaebWTXhV2tqN27HRP7HllQmNQGva6SjxSgP8gsBr6JoxkJh6JJYo
	I+7yyr2ry60A4E5EpjgmOWbhYgxg8RcSos/nY9rXuTcGBI2faK3L6S1+6Z2an7IlvLgJsRAH1Ct
	Wd2UOiBNdBtqGdcZq8ezmwwokP3tnJ4swO4HXwpuQZbkNox9f4j+I1qtdBb1mMKjJAAuV/MqTt1
	3LLutlsxfke7ulADRs3PAvK+pqQfF01JTmU6TNw3P7I17CbC1aDYoamR13+3gQWAqiSLhf6mSQn
	pKinBkL3ppcH7Tj4PxO6sArzuJl4Io70jQZv9Klru38nn3bIjYVTvO2mOShCO/vd6O8PNw6P6uu
	FFkPr4UdG7JGU4rQ347oba9rt8FUqCvJK4OECLxZx9YHs7OU1Bm4=
X-Received: by 2002:a05:7300:3c24:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389e366129dmr1296911eec.35.1796958528658;
        Thu, 10 Dec 2026 19:08:48 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:48 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 4/9] HID: hid-msi: Keep RGB state in driver memory
Date: Thu, 10 Dec 2026 19:08:39 -0800
Message-ID: <20261211030844.1379480-5-derekjohn.clark@gmail.com>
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

The RGB brightness handler ignores the value it is given. The frame
composer reads led_cdev->brightness 50 ms later in the work item. That
field belongs to the LED core, and led-core writes it without a lock the
driver holds: led_set_brightness_nosleep() updates it from a timer when
software blink is running. The frame sent to the MCU can carry a blink
value instead of the value that was requested. The LED core can also
hand over an unclamped value while stopping a software blink, so store
the minimum of the request and max_brightness.

Color has the same problem from the other side. claw_apply_monocolor()
and claw_apply_breathe() read subled_info[] under frame_lock, while
multi_intensity_store() writes those fields under led_cdev->led_access.

Keep a copy of both values in the driver. claw_led_brightness_set() now
stores the brightness it receives. claw_rgb_snapshot_color() copies
subled_info[] under led_access in the worker before a frame is composed.
claw_profile_event() records what the MCU reported in driver state
instead of writing core fields. claw_rgb_seed_led_state() publishes the
config read at probe to the LED class before the LED device is
registered, so brightness_show() and multi_intensity_show() still report
the device state.

claw_remove() drains the work item before the LED device is
unregistered. The worker now reads LED class state, so a work item still
running after the unregister would read a device that no longer exists
and keep writing to the MCU. Disable the work item while draining it:
an LED core callback can pass the registration check just before
teardown clears it, and a plain cancel would let that caller re-arm the
timer after the drain, leaving a pending work item in freed memory.

frame_lock may be taken under led_access, never the other way around.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 73 +++++++++++++++++++++++++++++++++----------
 1 file changed, 56 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 4836d4e6490c..d72a0ec08b80 100644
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
@@ -1285,7 +1287,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
-		report.brightness = drvdata->led_mc.led_cdev.brightness;
+		report.brightness = drvdata->rgb_brightness;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1335,11 +1337,9 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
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
@@ -1350,12 +1350,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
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
@@ -1447,12 +1446,30 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1683,7 +1700,7 @@ static ssize_t speed_range_show(struct device *dev,
 static DEVICE_ATTR_RO(speed_range);
 
 static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+				    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
@@ -1694,6 +1711,11 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 			return;
 	}
 
+	/* LED core blink teardown hands over an unclamped value */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_brightness = min_t(unsigned int, brightness,
+						led_cdev->max_brightness);
+
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
@@ -1726,6 +1748,19 @@ static struct mc_subled claw_rgb_subled_info[] = {
 	},
 };
 
+/* So brightness and multi_intensity report the MCU state at registration */
+static void claw_rgb_seed_led_state(struct claw_drvdata *drvdata)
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
@@ -1779,6 +1814,8 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
+		claw_rgb_seed_led_state(drvdata);
+
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
 		if (ret) {
@@ -1874,7 +1911,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "msi_claw:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->rgb_brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
@@ -1976,11 +2013,13 @@ static void claw_remove(struct hid_device *hdev)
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

