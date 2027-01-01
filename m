Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792841;
	b=ZEmjBAwNa0/+qWUYD2e160nfvQeXgdOQxodKKRmznwLP+kun2Oztc8YqY7nLZ389bm3c
	 X7kC8GtZVbcEuHF5iquLaSz2drPMMasAowTSkcRZGiNidH3HuuMQj2BvE1suvECAS0Ajq
	 aNEcWZToQVgxoKiL+UMrNAiBOm6n9qSdQaHYjfYTDmvimcUBOA94egXSBcEbigPg5Od0O
	 sv4fwe+j4ilKS9m6LmKLrGFozQSJciQoIb/ezHMUaKdO24J7dbcmQ5m5Skt5n3uzUaYmj
	 WP9UZIgSduh5k3Gg/+PdOIvRA3cbM/FUmlexIMfoEDbbN8fgJdnhorZ3tw/P2Tfb+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pGHvsAafxIOopsDPn4ig7QyyK7z1U1VwSneiQ8GW6bQ=;
	b=0gTT71BRz8CxWk7gFcEBaOMGiYW9iWd5GpmKYLhz+pIZlhP7zaxknmI9JBsOViiqnw+6
	 f/Ss57z4YOzjcucyPAcNQhxBH3DzkqqPBrpHef7FmH9q24JJs2mB367stJYpB0it3fEEh
	 Dx9zyUaRBbUjem49YKd2V2qM2vp/+2rodRPT2g1bf7WFSrLBjlXedBF9n+VDSV7apx3Eb
	 o/zMJZoyotEYlsFKGrrlMP4g7WU3oBd/sOChMIENFwem1/xuL8DhT2E9AxZ7+TaVGQs/K
	 1HdkXJUJTNXzGsiqL02hjX6ocluVKw6H/zdz4t6RPvrHITm6gEaOdufB0yRhd78t4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBJSa58W;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3E0606A68F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3E0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBJSa58W
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15937123eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792840; x=1799397640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGHvsAafxIOopsDPn4ig7QyyK7z1U1VwSneiQ8GW6bQ=;
        b=nBJSa58WyvhgnIxDXN0RcNgi3ETHt2cm/vUxWuTnqeHtcssuywKrBzZ+oD9m0zK0DS
         uPx1KMAJhbQQEdhE60oQc0pok+cYGBg5COK3kHr7+LJUnD5TCMqCO8p29Fb9SfStfTg/
         2EbJC5rI0J8KfGLw2NLL7B6Kj9e3qwUGiCRNsqBT9+tbZIKTZr2yjKOctCehFQlDoM2X
         gi7ojAfhQsYqiByejGYjtWty6DKo2c3VsAgQ+iVb4rM9gf9fET5X16rGMC/14Vndo+zl
         uTXu2OchUNmVT+VmSu2ZBq2RY5ENAsRUINEvCEuQ7sImabJoWBXhmI5Al71OWgcN7KYP
         qpHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792840; x=1799397640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGHvsAafxIOopsDPn4ig7QyyK7z1U1VwSneiQ8GW6bQ=;
        b=G8zlxEAc2MKMjDKQa8pMBCUm5FkjdbBh6FzlzOtNCa9YvTEvpAB7dwZDamcpFE0QbA
         WUhJso8V4TggGs4dT3isDekShOWmnHtqW/6733VGxXW1EYu2F4iv4v21JsA2z8zxrgJO
         0NjkhUeemCTFoQ9VIbP8b2jf9F2jMJYl6a+KQClAQUZWlSUR0OGmsNvZq8mcAzs2A4qD
         59KCTpbeExfRu5zCKxWRC6evw9hU3yjSp6ymNJXZTaMdn37vCS+vBpGMMAkzzBJSRmT1
         adPv+EAEh8hm/Xjf2wptIT4pTvI5mbBE+AgPbe3ngdfP5pwljWIMDDKRZz0d6mOEljrh
         gMNg==
X-Forwarded-Encrypted: i=1; AL+hErE2z5LVFAaB/xIRtIRlN6ZlKmLWyKm/uMnPD5BAk3tRse9tn72tzTBTx9PlqITOmsWmHziNJ0yMDBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuUIb4FSvt82tc6Lgj1bv8ROIvO2zfKO2B2+uWOH/jjmbkRxjR
	/AedCZ+iCJr9noaeXF2SpFTP84uhGIEICBmz+9f+5mYsruIV3pDF9sfl
X-Gm-Gg: AZFdTZeiNrI9armVUiir0vxNQ8VCv9GPYQtt2Zfq02rFaZ7mDaE/kyPUwlLkzbClBc7
	qyBNsjdE7B1FHSGkmTzXtlM60x5fTsAJVnUV+ZWKMf+snVAXSuPJM3QzwzukiNik1Ye0c0WGOGn
	1I8r2Ejhl3bkT7Yv7re9PiK3fP7RsZ9W4XtKfBAfOmPqrt8BFZmhwyY7vWve2Sv+QoBzobksCH/
	M8HQUIlyqJkQzdug2wJpcakbzQNVUlB2xJ2WestWQ8laXWv3aH/N4Oxvwunq7P7Q//hHiPmhRUR
	tIbI/IrhP6iYoLNLxxJAf2KqhrBbRY5encMiAkIqm1uEUjQnWEumxO1yJopWLINfPv6CAWR2Fyq
	7vmGGBihdSPmITjAh5nb4GVfN+qLeAfJ9Ldll5OS6kBk8sH9l2bY0v/IRzw6l57tx5tqIil+NcS
	eBJgMOAWCd6Z/t1reAF0xoNJZoO4XVUa0cBQRaYRAu+CcYBwvEJB8XKaFThJ88Vz1LzazBE/F5t
	MUoUMITrZA+zkQWWwftyEBbufMnjAdJsysOFACcOM4pyPixlC5Fcv/BIWSG5WWiviK6rHSpWVzW
	Ct7X6EFENQmwjJsm4zQslzwzKvqtS7blmzYd+ckfHF7u3VkT1e1TpIqSolRW2jNEyEcu5Ds0D4k
	05IZVxSBYCXJR88uXgi0GaN4uGcJ1PPT98JWZ49KeoIo54FyHm6BqZIkY7Bs1qFHKHMR4mLGI3v
	4=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr47645634eec.30.1798792839811;
        Fri, 01 Jan 2027 00:40:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:39 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 5/8] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Fri,  1 Jan 2027 00:40:29 -0800
Message-ID: <20270101084032.2345285-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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
and waits for the MCU reply, but brightness_set must not sleep.
Register it as brightness_set_blocking so the core defers the call to
workqueue context, and set LED_CORE_SUSPENDRESUME so the core saves the
brightness over suspend and restores it on resume.

Drop writes while suspended, checked under cfg_mutex, so suspend drains
in-flight callers before the transport stops. Hold rgb_cfg_lock across
the profile composition so two stores cannot interleave, and let the
show handlers take the same lock so a show GET reply cannot land while
a store composes its tuple. Full serialization of the tuple is not
possible because MCU replies land in raw_event where sleeping is not
allowed, so a racing store can compose a mixed tuple until the next
full profile write replaces it. An expected -ENODEV during a switch to
IAP and an -ENOSYS from usbhid after its output path closed are
reported as success, and an ack timeout returns -ETIMEDOUT because
-EBUSY is reserved for the suspend gate.

Close the transport after unregistering the class device, with a flush
of queued work on each side, so no worker writes once usbhid has freed
the output URB.

Fixes: be6d7dbb368b ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 157 +++++++++++++++++++++-------------
 1 file changed, 96 insertions(+), 61 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index da9d89f863dfc..f8a3da883b2a3 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -37,10 +37,12 @@ struct gos_cfg_drvdata {
 	/* MCU General Variables */
 	struct completion send_cmd_complete;
 	struct delayed_work gos_cfg_setup;
+	struct mutex rgb_cfg_lock; /* serializes RGB tuple compose and write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	bool suspended; /* protected by cfg_mutex */
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -474,6 +476,9 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	guard(mutex)(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/*
 	 * A reply to the previous command may still be in flight. Give it a
 	 * short window to arrive and be consumed before this call reinits the
@@ -514,7 +519,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	drvdata->orphan_ack_pending = true;
 
-	return t_remaining ?: -EBUSY;
+	return t_remaining ?: -ETIMEDOUT;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
@@ -969,9 +974,14 @@ static int rgb_attr_show(struct gos_cfg_drvdata *drvdata)
 {
 	enum rgb_config_index index;
 
-	index = drvdata->rgb_profile + 2;
+	/* Same lock as the stores, so a GET reply cannot mix with a store
+	 * composing its tuple.
+	 */
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
 
-	return rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, index, NULL, 0);
+		return rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, index, NULL, 0);
+	}
 };
 
 static ssize_t rgb_effect_store(struct device *dev,
@@ -996,19 +1006,22 @@ static ssize_t rgb_effect_store(struct device *dev,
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
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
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
 
@@ -1075,19 +1088,21 @@ static ssize_t rgb_speed_store(struct device *dev,
 	if (val < 0 || val > 100)
 		return -EINVAL;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      val };
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      val };
 
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
 
-	drvdata->rgb_speed = val;
+		drvdata->rgb_speed = val;
+	}
 
 	return count;
 };
@@ -1167,7 +1182,8 @@ static ssize_t rgb_mode_show(struct device *dev, struct device_attribute *attr,
 	if (!rgb_registered)
 		return -ENODEV;
 
-	ret = rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_MODE_SEL, NULL, 0);
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock)
+		ret = rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_MODE_SEL, NULL, 0);
 	if (ret)
 		return ret;
 
@@ -1216,11 +1232,14 @@ static ssize_t rgb_profile_store(struct device *dev,
 	if (val < 1 || val > 3)
 		return -EINVAL;
 
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, LIGHT_PROFILE_SEL, &val, size);
-	if (ret)
-		return ret;
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, LIGHT_PROFILE_SEL,
+				   &val, size);
+		if (ret)
+			return ret;
 
-	drvdata->rgb_profile = val;
+		drvdata->rgb_profile = val;
+	}
 
 	return count;
 };
@@ -1239,7 +1258,8 @@ static ssize_t rgb_profile_show(struct device *dev,
 	if (!rgb_registered)
 		return -ENODEV;
 
-	ret = rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_PROFILE_SEL, NULL, 0);
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock)
+		ret = rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_PROFILE_SEL, NULL, 0);
 	if (ret)
 		return ret;
 
@@ -1255,8 +1275,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1267,34 +1287,30 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
+		return 0;
 
-	if (brightness > led_cdev->max_brightness) {
-		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
-	}
+	brightness = min_t(enum led_brightness, brightness,
+			   led_cdev->max_brightness);
+
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+
+		/* A switch to IAP or rmmod can close the transport while the class stays up */
+		if (ret == -ENODEV || ret == -ENOSYS) {
+			dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
+				ret);
+			return 0;
+		}
 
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
+		return ret;
 	}
 }
 
@@ -1610,6 +1626,8 @@ static void cfg_setup(struct work_struct *work)
 			"Failed to create RGB configuration attributes: %i\n", ret);
 		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
 							&drvdata->led_mc);
+		/* A brightness store can queue work after the core's own flush */
+		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
 		goto update_kobjects;
 	}
 
@@ -1638,13 +1656,15 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->hdev = hdev;
 
 	mutex_init(&drvdata->cfg_mutex);
+	mutex_init(&drvdata->rgb_cfg_lock);
 	init_completion(&drvdata->send_cmd_complete);
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
+	drvdata->led_mc.led_cdev.flags |= LED_CORE_SUSPENDRESUME;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1673,6 +1693,13 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Drain queued LED work while the transport is still open. */
+	if (smp_load_acquire(&drvdata->rgb_registered)) {
+		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+		smp_store_release(&drvdata->rgb_registered, false);
+		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
+		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
+	}
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
@@ -1694,6 +1721,9 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	guard(mutex)(&drvdata->cfg_mutex);
+	drvdata->suspended = false;
+
 	if (cfg_registered(drvdata))
 		return 0;
 
@@ -1713,6 +1743,9 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!cfg_registered(drvdata))
 		return hid_gos_cfg_resume(hdev);
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspended = false;
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1829,6 +1862,8 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspended = true;
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
-- 
2.56.1

