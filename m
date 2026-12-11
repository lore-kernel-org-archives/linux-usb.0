Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958530;
	b=MF4GfucngBqWIrZB1cWgRhYnJpIe5jMvSVSmjsyE93RZA1XKnp6jKeUzbqw1mz4X1+7t
	 r09CHZLUP7ofX7YrbtBC4TZMauH3UCMshBav5QfdQjeJ/mk+HGVg54J2yi2Dx2giNP8OY
	 W4TM7HKMM0JRTDtCU3J1Lx/WR2Ivospbrndb3dwvvFIreCe4X1DhxqOQ5XswIdQS5o7aE
	 yRzjThJLLP5aXPGa360PyPyfCQKfUqrAs1aZkiRVmuqOcIcttAdk7ZZD8Hc6BKioYvVcY
	 h53Oj0Xt+OCW+xN6KZRZeiRTJhzUdAd5V/4cnlwcq60/+Df9odmd3QeM6AcEa7LClHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
	b=eX+a9RoQmbxWhM7K1L46ZzR/6BNYDZOc7uCTGZV3MgbSoBgOMUj5l+EAkEWQQMl3GkGW
	 48IXdIYY4OwUPf6w65GN02jtCt4/x7IGr0jslp4mNQslVw/T/M++6/9UxR0f1kcd3gI0q
	 wpRpP2RpiWQbp072G1KVRgaR5oEgg9WGz5LBly5eFIncZELdkqI2HUAUl3Y/1ePBEwMSR
	 rE91UhyLPwZwWoAU84tgQPb8QthAkseU8dlT/OXAwama1cVwJPvWr4YpeuJccqBV54DXW
	 1K//JIuVzlp2VNeN0L+8XFUuv2zhoG3VFaWG+xyh8J651yzPLtPzllNCBVhhig7DZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tNkWp/HA";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F802606A69F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F802606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNkWp/HA
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so562247eec.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958529; x=1797563329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
        b=tNkWp/HALYxfXJEhYjBwtI0KW9pDxXVdi0gBnLGK2Nc36A+CZw9EXJXua/z8soVa53
         aWBJ9jbZ/G2HGPq9ooQc0ed7lEDOeD2lGFAAphMaYPldPJhu+oIw3DKFt7YL2YL+1B22
         GSXDa7kQKIacFbi5+WNJyQi/9GIMRLM4V0yt7feKR95/OvZMTBboPMxdBz/iCGwWv5nd
         0a0cN59IGyP6Y+4JQjE8MBZVxTUicXTTB1JY8BBO0tZSe0m+qdHvgd8ve7Av6xGQKMrz
         I6ofD7HE5Snpepm8KH/fc6WuWxlQBBeEYR0OqP0preo9AfKooSmJhYnwXnyYN4QwZZ1O
         nOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958529; x=1797563329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
        b=jf+ohtFz8WGY8tIXpuBNzcOdqgtwIVW4xo8Mg3r13MRqSkAT3Ffy3fDMZcDeYjjFl2
         1YfgU0C2l9A5vTguqnxTVggSjJRo3T7RW2JOddKzNBBueyOkGV8tpK32hO3krIzFPY0I
         iiewYEyOTtpBnEepXbcpaeJwNCg9j6oATVsw53ndkgHAJI7aUWVTbJVZes57whKjSZt3
         T5BOYZQOV7te6/scPvl/EEKOpGjep7bmxDKoAIvwT5lriFpJtfIF94vPe0+jQP6UApGg
         3ew6AuTlt5UzEX85fUmdwvkwuV+twF9dc7f+tkzyh3n+aHW4nLZngUyq0d7DfFZht7Tr
         B7KQ==
X-Forwarded-Encrypted: i=1; AL+hErHeBT40YoDUWtORUSBA5ZTmqzaN1lvFYfGSMpGH9P4pVARtivSJs7CrZqPLzxFb+Z0t0mPMWyoArNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5jum8QoXkVblBrBeuIYmWPTgAxL313ZDM9fORj4SD2gm0qSmI
	XnPnbx+AHiE5iwzgjM65VrgYPX2FVQBLhF8lkkfUw27u98UATSTL+cdr
X-Gm-Gg: AZFdTZei8048XIguYOXGPKM1p8xxGNkTMcaSLjyO8vyAMUdSa7P9XHc/dQuTb2Ygdm/
	Pngg/eBEdtfQNu9/wxdkj7NAZtx+5VcN8m8d8pe4tNOLa+OOuUPziCa3tmG7dsnYJPPwzJQcgok
	IvuJGfNdU/jtnDmlCDj7Dgo6B1UIq7kJz4bTA8VqAd4ugTUUXrMAmJAGTleRJQ1be1XG7hbFPiU
	QGDznNYQWjHldiEuNnX9zvSTTy1t/7BEdw5VE4CJmEgUDRDwQTHFzj6uJTjV/GBj9V3OePqo9v5
	ZWfY+A6aCY8uBo47PEurJ7B7bzn+UaxiRVJWzaFXw1kK+KY64NS5wW+XVoc8WSgiCuXJJMLcOy/
	eaOrU2Y0L5yh9lYtwof+QqpDzZy2ERUorrSHDyFWKkZvjkkbZzg1hfQx0s2kXgl53jh/bkGrr/5
	TvwV2IuxpfHOykm4XlebHubfTvzRD9Qgo4LBySw0GaoVfXEI+GGJ9FpjPoIFFQMoRMxil5frNQk
	Lzj48erXzjIsvIPNpdGz6tCOdedRZge6ijUZqZ1XGO+YVmMOf6Vu786e7TMF6YlD5OrnaDi3yih
	M3L/aleOIAkZJb490WAaFxiB+p+tr1keGHlzQu1L08LLrTaPVpA2b0bNgAFISvyPCLXG2WpX08f
	FBuznShKcA216+Kppr0HXuBo6H9zWWg==
X-Received: by 2002:a05:7300:cb07:b0:384:6487:b155 with SMTP id 5a478bee46e88-389e3639ee7mr1588394eec.29.1796958529263;
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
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
Subject: [PATCH v3 5/9] HID: hid-msi: Re-init on reset during resume
Date: Thu, 10 Dec 2026 19:08:40 -0800
Message-ID: <20261211030844.1379480-6-derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. Reads query the MCU live, but the cached
gamepad_mode and mkeys_function pair that claw_switch_mode() carries in
one report, and the RGB attributes, keep the driver's pre-suspend view
after a device reset.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried. A re-read that fails is retried a bounded number of times, then
reported and cleared so the attributes keep working against the last
known state. Failed attempts stay quiet: KOBJ_CHANGE is emitted once the
re-sync finishes, not on every retry.

A reset reloads the RGB profile from ROM. rgb_enabled has no matching
field in the MCU, so a resync restores the driver default instead of
keeping a value that no longer describes the hardware. The refreshed
profile is also published to the LED class so brightness and
multi_intensity keep reporting the device state.

A mode write sends both halves of the report at once, combining the
requested value with the cached value of the other half. Refuse mode and
RGB stores with -EAGAIN while a resync is pending, so new writes cannot
race the re-read. claw_read_rgb_config() takes rom_mutex so a re-read
cannot interleave with an RGB write, and clears the pending profile flag
on failure so a late ACK cannot land in rgb_frames[] after rom_mutex is
released.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 106 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 96 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d72a0ec08b80..94c9afeb0a28 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -36,6 +36,8 @@
 
 #include "hid-ids.h"
 
+#define CLAW_RESYNC_MAX_ATTEMPTS	3
+
 #define CLAW_OUTPUT_REPORT_ID	0x0f
 #define CLAW_INPUT_REPORT_ID	0x10
 
@@ -345,6 +347,8 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
+	u8 resync_attempts;
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -660,6 +664,10 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	u8 data[2];
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
@@ -1254,7 +1262,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1262,8 +1271,12 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 		data[1] = (read_addr >> 8) & 0xff;
 		data[2] = read_addr & 0x00ff;
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_PROFILE, data, len, 25);
-		if (ret)
+		if (ret) {
+			/* A late ACK for a timed out read must not land in rgb_frames[] */
+			scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+				drvdata->profile_pending = CLAW_NO_PENDING;
 			return ret;
+		}
 
 		read_addr += CLAW_RGB_FRAME_OFFSET;
 	}
@@ -1530,6 +1543,10 @@ static ssize_t effect_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = sysfs_match_string(claw_rgb_effect_text, buf);
 	if (ret < 0)
 		return ret;
@@ -1598,6 +1615,10 @@ static ssize_t enabled_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtobool(buf, &val);
 	if (ret)
 		return ret;
@@ -1653,6 +1674,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtouint(buf, 10, &val);
 	if (ret)
 		return ret;
@@ -1766,8 +1791,12 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool was_resync;
 	int ret;
 
+	/* Pairs with smp_store_release from claw_resume */
+	was_resync = smp_load_acquire(&drvdata->resync);
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1788,6 +1817,21 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			/* The MCU reloaded its ROM profile on reset. The enable flag is
+			 * driver side only, so restore the default here.
+			 */
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+				drvdata->rgb_enabled = true;
+			drvdata->resync_attempts = 0;
+		}
+
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1838,22 +1882,47 @@ static void cfg_setup_fn(struct work_struct *work)
 	}
 
 update_kobjects:
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	if (smp_load_acquire(&drvdata->resync)) {
+		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
+			drvdata->resync_attempts++;
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+			return;
+		}
+		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+		/* Pairs with smp_load_acquire from cfg_resume_fn */
+		smp_store_release(&drvdata->resync, false);
+	}
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	if (was_resync && rgb_ready && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		claw_rgb_seed_led_state(drvdata);
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2042,19 +2111,25 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		drvdata->resync_attempts = 0;
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, true);
+	}
+
 	/* MCU can take up to 500ms to be ready after resume */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
 
-static int msi_resume(struct hid_device *hdev)
+static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
 	int ret;
 	u8 ep;
@@ -2066,11 +2141,21 @@ static int msi_resume(struct hid_device *hdev)
 
 	ep = ret;
 	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_resume(hdev);
+		return claw_resume(hdev, resync);
 
 	return 0;
 }
 
+static int msi_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, false);
+}
+
+static int msi_reset_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, true);
+}
+
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -2118,6 +2203,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

