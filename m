Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343535;
	b=v9QsPREPSfR9O0NMajhtC0rjO6/JPFma+yozJShz3Gonsv4nq2BbXMiS/Dp4g1Yj1dlC
	 /nXmqAD93e+bz/YgBcyM58dfF7M6lSn2bxwDTOgwTj2H3YfksjqDXcLY6m5MKC4QXPtAc
	 p+GbWrYfcwTcKSvtHLU8+oB2imdZMSj80jrgV8YoBh/w1pcRzsFrKjVRT6PatUYmAsk6P
	 XGjbryuK9zdPQlOkh9SzrwlTr6XkcVphZGN1VoTn0U72G7G3sl6EhfwzOR5iL7UrD9Tlg
	 yeSCiCElnWsdTm9jQuHWr/T2ydA2H184KnXwKBQm9NLxsEQ/G0EgvWmEqB1Hl6y3bxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
	b=2AJP1R3Go1jJOVPBFcXQSZdMKRl4nUS87wYqWv++tcuQHfCdjniPIJCHV5M78WbOy8uQ
	 6vUNT5dCO7UMlsjlGH9Jlw5jhoHYbyEyqSlFiZkcpaY1vCoZz2oaOrXSrYd3Ie+GTA7k/
	 dBaZKnivr+OoRQoMq5IjL2aCXTQh4aVXLjyeKVR/Llkxeq+XBz1kd5NWMIRaP+xqWxDMj
	 2xbxSN118I7O5w77OW+eCgwUKMRWn4T50mOXeAqhcl3yEdQAacCqgV+WVYWHSmHleaJgO
	 I5g1WHjqK2sISSjYDGaAFfTnpRaxe0MRTsOwVtx5C7whia3+b2boq5RQtfHKAS7Sttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A325C606A6AA
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A325C606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so118424c88.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343534; x=1796948334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=brhQdMfg2D8PnhSUn6PK/kxUla53eyQA8+zfkIerVUXJMqYJSgl2EWyaxyRpsyNCmB
         z8cI4rKpet2twE80i9a8ZwhRWqJlt2zRCc8AgIfQKmdyv6eSw9YzDp5tYO0/zq4IZ0+8
         J/qeo2sEh+EQPYyk6Fw+Ay47fdcCqdquqW5aUzIFs/KrlXcjnaZ4mTdBIyh5rZFU5ijh
         nZ39aYKSFczPivioAOxwk0CStQaYqByVv1Kz3o606IpJIKNuygE2BzUNVEx1SOw5q8A0
         vVzlN1GHMkT3IgF2Do9V224a2eE+RLreBg5QL9lMzKiAd47q5x1u28smk2U76YJcTw+y
         vEGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343534; x=1796948334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=UAaLunFdDuubUDJO9wHfqv9+o1jmxjVJ/I20i9+UCvt5zgP1JvRSdksynzPzLlcIVp
         ltfucSdxKoX6+vAY2ARxetQwEKiYydaeb22aszamppfqfXDdtapBOmuDzZ9BJlGG5r39
         1UCUmtVeRVeMw8xdIgd+s3iXw6AJcUntNeOeG7+13rFvwipw+IsAd1318iBgfYkKDDl0
         jclpWMeqCSNN+txQUyMtm2gZrjMBBq1htOKjEDbE+bnd+iBHYLGFRNujh47c6o1EFIwc
         CYQ/uIr17jUvqHC6OwOx3d5Z9Z+ULIZh3cYGDVKia3niWxt62AaFX0SqeOmy6v8M1jwG
         dVFA==
X-Forwarded-Encrypted: i=1; AL+hErH5mItS5Td56H8maDu1g2s4tDFlsY/VJySLNh40L/vpWNWq6YxwPlQCebdpDsUGDxqAoPaJGBtRZLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iPoWcYsvs6qB2jxjnpFAhqob96L0jh9dNzwZeCEvzVLOEEgOR
	eOG3X5k3cuEiUrv1iqWLjgmDtJUwpq1kLLYzVNRIHVzmlq+/GGOV2YYS
X-Gm-Gg: AZFdTZcIwxP6YioajzkXiaMU0pj236qJ51GMZjVTN5QYW2SohMUZPX3yOEwSib9mliZ
	mlzC/HSpP65G4H7Fqj6yAScp1kjcjSiDsfJmZ8TjW6VchJEVZqNpiCGiLyln3jT9gana5Lx0dkl
	0Qj17HbsnSDhaMup6S7lMJ7ylOuoegKheXDNZgWeaPxBTmG4dQeSsg18RfS1QvStxHOQ8znrxhQ
	dr3WHQIdrJNWyc2SuscO9LZ/k9T51Yja05ip6x5PE8BmxqH3FZfM950a1yxBf63/MzXwndnaFO8
	xQuTcsX2egn7i1hwnhqO+ISQ6MpBDuqRK/huYhAMTvthRNRy0uq34PbpYkVUXim/khqYR2eshKP
	49Kj3vMqMKYqKYOHHKREn6bb2yOsKenYeNw8muzmdWD2429cyEvwmVVDqOZdvP293x2tCxQfO1K
	rfk+V+TPqFcKgLQ3l6s3Kqjv0GRqd4+7vD6tXjw4NtqSRVgKDAUK3bkwEf4Gsh3dlyc3S0YMt9V
	L7cZmKiqTpBpncNyVWvFCei66Uiwy1cktG6C9Y8ESgS3HDigRPMkvU8Sg9HOU0sj2NhCOopRKWl
	e5Y53onGsmPij1pvgakuEXRSGvTnm0Hret9WCD0enuWGRv4nn+UGBofARs4u9ahMQsIlZNXrKH4
	KErlx1HL6KKNFm4HfRDkxDCv1pET+kg==
X-Received: by 2002:a05:701a:ccd8:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b5d72690e6mr429131c88.36.1796343533614;
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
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
Subject: [PATCH 6/8] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Thu,  3 Dec 2026 16:18:44 -0800
Message-ID: <20261204001846.3801336-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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

An RGB update while the MCU is suspended, or still coming back after
resume, is rejected with -EBUSY and lost. The sysfs store has already
committed the new value, so it reports a setting the MCU never got.

Mark the RGB state dirty when an update is scheduled and clear it once
claw_write_rgb_state has written every frame. Clearing it while the
report is composed loses the update. The suspend gate sits after
composition, so the state is marked clean and then never sent. A dirty
state is replayed on resume. claw_rgb_schedule takes no mutex, so the
LED path stays non-blocking. cfg_setup_fn skips the RGB read-back while
state is pending, since the read would overwrite a newer change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 49 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d6134ff310f3..d2cd0d7397aa 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,7 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1319,13 +1320,19 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn. */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	/* Pairs with smp_load_acquire from cfg_resume_fn */
+	smp_store_release(&drvdata->rgb_dirty, false);
+
 	return 0;
 }
 
@@ -1513,10 +1520,18 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
 
+static void claw_rgb_schedule(struct claw_drvdata *drvdata)
+{
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
+
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+}
+
 static ssize_t effect_store(struct device *dev,
 			    struct device_attribute *attr,
 			    const char *buf, size_t count)
@@ -1539,7 +1554,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1607,7 +1622,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1668,7 +1683,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1713,7 +1728,7 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 			return;
 	}
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1750,6 +1765,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1762,6 +1778,13 @@ static void cfg_setup_fn(struct work_struct *work)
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
@@ -1828,13 +1851,20 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	if (rgb_ready) {
+		/* Pairs with smp_store_release from claw_rgb_schedule */
+		dirty = smp_load_acquire(&drvdata->rgb_dirty);
+		if (dirty)
+			claw_rgb_schedule(drvdata);
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, resync;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
 	scoped_guard(mutex, &drvdata->rom_mutex)
 		scoped_guard(mutex, &drvdata->cfg_mutex)
@@ -1843,6 +1873,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
+	/* Pairs with smp_store_release from claw_rgb_schedule. */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1852,6 +1885,8 @@ static void cfg_resume_fn(struct work_struct *work)
 
 	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
+		claw_rgb_schedule(drvdata);
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.0

