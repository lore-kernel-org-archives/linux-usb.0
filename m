Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519295;
	b=Mpb9VWArvvTwM7E3n/iEI4IKS33vl2uBmltNNlwWI6hRyy6jBMmHmMf3Y2GHSfCdN/QV
	 wU7leFm6joDdk9tiQfrs0fIsmFe6eOhhezXclyrxfyTzN74etT1me2oaOOx/1rydUD6l+
	 bmHqhscCwYSo9DQdOCyBltIa8Pnlw/LBoAd/1eHSJZ7Ea8kWM4aY3M6Yq2gQp5h5ZfK3/
	 DfFnwxTvGhcqLbjx4w+4Ig78kUV02KKeNFlr+np8Fw0R3M9YJb/0keRNK32d6ewv4I8l1
	 huF4edCgp7h/ExuEaednKd10apouN6/rFZb60dJQXSQxe0OtLMCNWHXmvjJAeb6i7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
	b=Zq4FsP06WCCMLL9xKtrK/bb+aNTrcnVAgxgOmn8d+0+uW0r2fRefFQX31OIpMoT3h/Tr
	 FoVwPNND3TmwBKVppl3TGgQfDllJuoAMdfhSK+44f4YPldU5k25e9U/qW/ICywonBcE8Y
	 wGwM0sCeAdRrNplWASwS3EuBiZv0Vk+k0hyEFs3ZfqBBnrEfObTeII5D7jCJRrsHmOf5+
	 F7FINFQuToLmv37xqFBdQqOm9a8vruMlRv4NV9V4GI2kgaGYJE2UWfkySD+mrvMWAJB11
	 kamQHClXPj0wH7ty3IcjOBLJNg/ejaEgKdz+Y7+gJby3E5btQoXAyd72bpUWdcP/VPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD9B606A330
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD9B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d1f92f073so2966108eec.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 20:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519294; x=1799124094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=APXTbYIKrhNdaRVae98BgMUiHk5qtyOOVbgzYhdxe1zmlXvLf+Yr8OpP5fSWBsWjTh
         2XvH4QRqCd59CZ9p+SVnbgYP7TAklmnOTgCcMFi05JfsqNuXZvmgwm6bKVnN0bVGv8nb
         UqSAAC68l8F3/oMzlSmx3n5l+RJFxH2H0f6Nqvp388fq/T4/FzjzEAff1kE+CjXhCBjC
         4sglK9lG0CDa89suy6qGZJql/R+4vyngYW6jRove38d+F59CekE7r0dqEP0bdKvlZuK5
         fsORX+U+BqF2M0QAeHuXf1HufJi0sy6lF5ZBQ5rNpEuwZB3msiC/CXHuh0oPZGpDq3Dr
         Q/GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519294; x=1799124094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=F0GhiNepAmM2+Qgd8rYaFPraCnF3vOrndfz2nzg2FM4ZupskTE26VvHPxUzY6yKEjB
         5j9uT8VuUOFi1z28+NMkrpOlL9U9Ts51M/Z+inGbMmrcss9ZmpuER8e+8N35wKjKy99I
         uhTJHWOTjfC0JwoPADKCMzi3RM4ejSNh59xnKMxqB8QilZA0aHU7rQ8Y3O8YGpHBpBml
         AbrRGBzuNqJzr0pBoE421c7b7JBrNLHUY3H4keY6rJmwC7kZiaqbCluxIqvy8AYx0tM0
         2XSLN+zs2ewZRcWOJ2j9hRul93eL5GadLFQChr8wnjVT2S0IGWeCWlIrPpCuVWjt8W48
         d4rw==
X-Forwarded-Encrypted: i=1; AL+hErHu5O6vR5YJVCzyUjMV3BYbZlbtbpwTtdZqW3Joz0FHRn3CMHS1EpRjEZ+H4pOpNxZBn5yU8QdmIw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVQOhuNVhhVfX6hBQRTQw2gyuw1zUFrWXpwf7vQbe167UrqbFX
	CBArb9ttt+fv9xi6g9KM8Nl7bkDq/txbO6MtMujHYHE0VKyok7G85YX7
X-Gm-Gg: AZFdTZfzNaRPTq5uPOIQY/WsLUNqPsu9rKMEwqucWnCJQ95h1ZcS090LTcWpAL265V3
	00gXLqzU9F+GsQ3UVrc2QbZWvJ/ZQD3nnkGE+gNINnfEDmsmAkTnjU/PbWACD1DNLLI57aiBbXQ
	Mr4C/RAxyrgtQWwWZEONp5Y4cLlKNa9UsDhwyI0JRKsnBmYtQUib7mvqP3BrSDnvONfb3a/ZB9o
	JG7ZT4VJ9W71uvt11xmI27xwUjwJdIqV+KUbFA13kpxGjsMvoSvTSmP7+2It0izL1xz//wLGfyH
	A94ge940Y+vK15GFuhCF37W8/DWyvFOzLRcvxX5YcPeNHKp3F5GV6QsHSOFafr5Xa/wyDlJiJiH
	QesFcnZJP5ki6iC+zyn4eqE0aF65pXrScVuwuTU3bG7Yqiu4lQOyG1lsrNH+OHRi48VFtcKSsOn
	k0H3cBCMvRrT+efuHZ05ry5L4FRbA+MVZ3/xIRlxaYvBzkY4htpULSvJVJN51WaRmedHl4CRoWX
	Lno9pxKkm4mv+Zovqzmy5W2lX7QF9AFC5hn+EGz14MGvAJN/Ilt3cg4RrFDiVVsqDn9BxHfUBt0
	GXC8DDvUWfpTDD465+YNo4YqozlxiH1LVElA0dcKFgM+b7fHDu5OFfQTs3PfD7ucAN5H6n1wgV/
	D0ojhcjCKAY7gvmlcazKeVGvgXx0UWvqjzCjMl7OenambuOunYJ2JH41/EH4yVfOCOOSLkkcInJ
	o=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr23789416eec.14.1798519294346;
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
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
Subject: [PATCH v6 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Mon, 28 Dec 2026 20:40:54 -0800
Message-ID: <20261229044056.600035-8-derekjohn.clark@gmail.com>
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

Suspend only cancelled work items, so a store could arm a command that
waited out its full reply timeout and cut a profile sequence between two
reports. Gate commands on a suspended flag held under rom_mutex, drain
the resume work before closing the gate, and report -ETIMEDOUT for a
missing reply instead of -EBUSY, which now means suspended.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 84 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 74 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 05c5b24192e04..559824f8a64bb 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -347,6 +347,7 @@ struct claw_drvdata {
 	u8 resync_retries;
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	u32 resync_seq; /* Bumped under frame_lock on each reset, guards the resync flag */
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
@@ -591,6 +592,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -642,7 +646,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -926,6 +930,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_resume */
 	if (smp_load_acquire(&drvdata->resync))
@@ -1013,6 +1019,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1150,6 +1159,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1223,6 +1235,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1389,7 +1404,10 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 		report.brightness = drvdata->rgb_brightness;
 	}
 
-	guard(mutex)(&drvdata->rom_mutex);
+	/* Pairs with smp_store_release from claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1583,6 +1601,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		seq = drvdata->rgb_seq;
 
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1626,6 +1648,8 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
+	if (ret == -EBUSY)
+		return; /* claw_resume_fn re-arms the queue on resume */
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
@@ -1936,8 +1960,10 @@ static void cfg_setup_fn(struct work_struct *work)
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read gamepad mode: %d\n", ret);
+		/* A suspend race returns EBUSY and is not a device fault */
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read gamepad mode: %d\n", ret);
 		goto prep_rgb;
 	}
 	gamepad_ready = true;
@@ -1952,8 +1978,9 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read RGB config: %d\n", ret);
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read RGB config: %d\n", ret);
 		goto try_gamepad;
 	}
 	rgb_ready = true;
@@ -1962,8 +1989,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
 	if (rgb_ready || !drvdata->rgb_addr) {
-		if (gamepad_ready)
+		if (gamepad_ready) {
+			if (was_resync) {
+				/* Profile ACKs die with the MCU reset */
+				scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+					drvdata->profile_pending = CLAW_NO_PENDING;
+			}
 			clear_resync = true;
+		}
 	}
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
@@ -2056,6 +2089,9 @@ static void cfg_setup_fn(struct work_struct *work)
 	    READ_ONCE(drvdata->resync_seq) != resync_seen) {
 		bool retry;
 
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		/* frame_lock pairs with the budget reset in claw_resume */
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 			retry = drvdata->resync_retries <
@@ -2116,6 +2152,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2278,8 +2319,8 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2355,7 +2396,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 			}
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2390,14 +2431,37 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
+
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		WRITE_ONCE(drvdata->suspended, true);
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
+
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+		orphaned = drvdata->orphan_ack_pending;
+
+	if (orphaned) {
+		if (!wait_for_completion_timeout(&drvdata->orphan_ack_complete,
+						 msecs_to_jiffies(25)))
+			dev_dbg(&hdev->dev, "Timed out waiting for orphan ACK\n");
+
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+			drvdata->orphan_ack_pending = false;
+	}
+
 	return 0;
 }
 
-- 
2.56.1

