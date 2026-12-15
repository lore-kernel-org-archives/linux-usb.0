Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377804;
	b=tuvzOBWAj3OQKlGpPzXspHAh5MwMARcfpulcDoPZhmF8sqx/ghaL/gsy+SKnxu7i1JlD
	 tdmEgQEQRHYGYCn8Z3ACaH7qzm1tAvvJ69NzHGi91GzLhqPFcSqH/DOoIJVZnOAbPqhPj
	 WWjoEHmVEVs2oyec0pVWmQWEFz7sCK+7r8Lu5xbJIbqhSFTYfXA2VFi04hF+CPB2nohLJ
	 gamAknsYNDuGeDxPy7rilmpLGT2+RGPpM2AL4yaDMDumq4n945dzs7mvPJ6aSIT1ZryD8
	 neoBw/MTtTFeosz45zuxyBJs/r+Wp96YD2uzkbUSrdVb/8mlBRl4IQbt1ipa5Z/PtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
	b=I5cTsAt/WfVYsj0VtSu2oxRlQ9qcar09uCsuFPUUdO8txeQZ6xHkZJ2VoTqk4Z9zzraL
	 B/hr+wjK7aSPz2DLtH0f/PRxqwBTUE1W8uj1CTXUjhRpf2l6yu3rGNsW+0kUBVYDSfkoU
	 HZSfGTFi9yGbtjlTFqpI4jBkc8kCM53yLZzosY0BcOyuqmmCGO3v83/5Grdg23frN+kE2
	 xKWsKD/rhHSxQ4f4hm/aY/PZaUsQd5bjPdrH1tpp+VVlhNGtBBGxoiGWq3JvVen58qUqt
	 Wq7Sjr9/TEv9lUiJBecv1xIsFMCUB/Gs9ZkoMtOtpMkXaiGoOd6bEFbEf3lvW4pRoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXhdzW2T;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF572606A336
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF572606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXhdzW2T
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1295726c88.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377803; x=1797982603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
        b=hXhdzW2TvPgz0NaSO1+sfN+vUHADFxe9qWAEulZPwEEghiMwWPHL3EuR3TqQkekMAx
         AJzT829TCm2J/Izuv0f8NA5DOY6Ej94o7MIuolVDWa+H4nsGmt3qlzRwmbH0V2iPkkc4
         l0RXjNlQF36PSWNb+iCs6KZ2UPMvqbl0Gs/lTS5XBL+GsK03ujhZ5K4kHg5lL0ap11ys
         aCVgkAdoLuh1nz6dM/47mEuNvNIqmmyeIFlNAUU/thyq0W03cHf+ncON0CfU5/hwFy3E
         mxORUD8PcwT1q8F17QPEKGJg1EwizP5oGyWn9bNyTAUuPjmQJQ7OYb6KzjxSHvcUc6Xs
         e4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377803; x=1797982603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
        b=HtMuA5vBvv7b8B1uxIHc3srGBZWqDfPjfgHTXQGVUjozmbOdsyGGCtweI6khR21Q/y
         q9wE0gZ7ewwXZ8s8UX+F+8Z+k6kZLMJhGL/B6O/5LfrIx4bIe0ZtRIYWBrQIQjTldBT9
         gGmiSCon/RqjfsgedpMisErY//Rtg0DHFpEtY2MpZ8swWOskHQoaSTvnuOFxXPAotNA1
         kN+JHqoqyETWFkCYBNxjKinGv6+NSFr2Xa4Fr97Rz46JiAshRoqsf8SNOWzpaTcV2xNI
         ZuAdsk3OS+q7RQxHlQ2cZMPWBRcwKB19VSAkXbDJAfnN6KOGPmdGPWZBQcl3yT6tNYm2
         Tc1g==
X-Forwarded-Encrypted: i=1; AL+hErFNoZUIXG12rAyprpgAMu1fuPd4Xj9AnqImpAhYr9qSrnmX7trwWktkre3jqRBCoFp0G1iBX+95XD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCpY4jUr/ykjZlpuuIC1Qu+nrvVZmbbL1GNrBTQKeb5JvbTBNS
	VNcqFUIddIyKaKZ4hinjebDEcOHyCpC3KsTzZ7CDrvIkO1ZAzgdjaC6Y
X-Gm-Gg: AZFdTZc8/CZaM92xUqxp6OggAc5SUQserRNeGTku41L3MlRCvdenhUK0hSptyHmDt5m
	quXLqpnl7dplhPWtdO0D8D5FeOPIX1akwlxeunqh3ZKpzkdnlq8mIOEHu4K8zUW3GrrALfUubW8
	u4+9oW4J6F2q/NGdxF1y4y39xfcHaFmkrpFVAIXVnhy4WGIu/HJ0CMFTOwFdLK0WLvVZ5LceCzD
	ulrr2/AM8IXpGZM5Fjs+IqJO2aQ7Yd7Fl8Ud5R8YZmkbvrGr6+5M9MxBKpFT1Fv65GlXAZNfoZ4
	4Y++kMZ9UIon9XhtM0+31UZhNCBf3SXSZod+Yx3+FLpG1PSvbCuCTgQJUEDdTsL+QTD8DXv+ksk
	cpXWbajnFCv6a6tvpVGwGGM0AKFhtG2MtTxVqlVJeZWG3In5dh0k0qKhGM5WGUH37Fp2iF4/fS8
	GlKLytZDCH4678F6hLoW+u4KKV5yZsCxpzBF76MVuhkglUiHiwdupJst6N/ICW2uGTRzUJC+MW+
	65sUaX7q+o6CIaoyPmu9cU7rhXYlkWcz+iYWewT+ABmvQackMEuuFCHrNj9DKNohrVlbmxkmF/e
	h4dJFWu10AMIJtEuBkERHgunv88BcfiWL+PIgI1sQhUJCDnLdUQgFJVms56NFd1RqC8VTxBQgKg
	EvP2O61oVcYn8EnGe2KVQai02s3gGuA==
X-Received: by 2002:a05:701a:8148:10b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b85913770fmr1028381c88.18.1797377802647;
        Tue, 15 Dec 2026 15:36:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:42 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Tue, 15 Dec 2026 15:36:33 -0800
Message-ID: <20261215233634.1433248-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

The RGB brightness callback takes cfg_mutex, allocates with GFP_KERNEL
and waits up to 5 ms for the MCU reply, but brightness_set must not
sleep. Register it as brightness_set_blocking so the core defers the
call to workqueue context. The sysfs store returns before the MCU
reply arrives, and the core reports failed writes, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success.

The workqueue path needs its own gates. Drop all MCU writes while
suspended and drain queued work before the transport stops. There is
no replay, so a dropped write leaves sysfs and the MCU apart for one
suspend cycle. Hold led_access across the profile composition in the
callback and in both stores, so a queued write never reads a
half-updated color. The lock order is led_access then cfg_mutex. Clamp
brightness above the maximum and publish the applied value.

Clear rgb_registered and unregister the classdev before closing the
transport, so a worker past the flag check cannot write after usbhid
freed the output URB. Both are skipped when setup never registered the
classdev, and the later devm action is a no-op.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 144 +++++++++++++++++++++-------------
 1 file changed, 90 insertions(+), 54 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 3692d6d5d23b..70b94649f7db 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -39,6 +39,7 @@ struct gos_cfg_drvdata {
 	struct delayed_work gos_cfg_setup;
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
+	bool suspended;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
 
@@ -472,6 +473,12 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	if (header_size + len > GO_S_PACKET_SIZE)
 		return -EINVAL;
 
+	/* The transport is closed while suspended and writes are not replayed.
+	 * Pairs with smp_store_release from hid_gos_cfg_suspend
+	 */
+	if (smp_load_acquire(&drvdata->suspended))
+		return -EBUSY;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	/*
@@ -997,19 +1004,23 @@ static ssize_t rgb_effect_store(struct device *dev,
 		return ret;
 
 	effect = ret;
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	/* Compose, write, and publish the effect as one step. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
+
+		drvdata->rgb_effect = effect;
+	}
 
-	drvdata->rgb_effect = effect;
 	return count;
 };
 
@@ -1076,19 +1087,22 @@ static ssize_t rgb_speed_store(struct device *dev,
 	if (val < 0 || val > 100)
 		return -EINVAL;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      val };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	/* Compose, write, and publish the speed as one step. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      val };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
 
-	drvdata->rgb_speed = val;
+		drvdata->rgb_speed = val;
+	}
 
 	return count;
 };
@@ -1256,8 +1270,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1268,34 +1282,34 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
-
-	if (brightness > led_cdev->max_brightness) {
-		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
-	}
+		return 0;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
-	case -ENODEV: /* during switch to IAP -ENODEV is expected */
-	case -ENOSYS: /* during rmmod -ENOSYS is expected */
-		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
-		break;
-	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+	/* The early-return path of led_set_brightness queues an unclamped value. */
+	brightness = min_t(enum led_brightness, brightness,
+			   led_cdev->max_brightness);
+
+	/* Compose and write as one step against multi_intensity stores. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		switch (ret) {
+		case -ENODEV: /* during switch to IAP -ENODEV is expected */
+		case -ENOSYS: /* during rmmod -ENOSYS is expected */
+			dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
+				ret);
+			return 0;
+		default:
+			if (!ret)
+				led_cdev->brightness = brightness;
+			return ret;
+		}
 	}
 }
 
@@ -1644,7 +1658,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1673,6 +1687,12 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Drain queued LED work while the transport is still open. */
+	if (smp_load_acquire(&drvdata->rgb_registered)) {
+		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+		smp_store_release(&drvdata->rgb_registered, false);
+		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
+	}
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
@@ -1694,6 +1714,9 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Pairs with smp_load_acquire from mcu_property_out */
+	smp_store_release(&drvdata->suspended, false);
+
 	if (cfg_registered(drvdata))
 		return 0;
 
@@ -1714,6 +1737,9 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!cfg_registered(drvdata))
 		return hid_gos_cfg_resume(hdev);
 
+	/* Pairs with smp_load_acquire from mcu_property_out */
+	smp_store_release(&drvdata->suspended, false);
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1830,7 +1856,17 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Drop queued LED writes before the USB core ceases I/O. There is no
+	 * replay protocol, so a write lost here stays out of the MCU until
+	 * userspace writes it again.
+	 */
+	smp_store_release(&drvdata->suspended, true);
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
+	/* Not initialized until the LED is registered. Pairs with
+	 * smp_store_release in cfg_setup.
+	 */
+	if (smp_load_acquire(&drvdata->rgb_registered))
+		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
 
 	return 0;
 }
-- 
2.56.1

