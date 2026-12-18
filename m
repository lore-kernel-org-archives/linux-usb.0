Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571744;
	b=BGTiWc87Xch2TC+u1Pcp5mSMILbnpfUgvJlGbMpmzCyBGlRS1uWNyydGUuNq2V8lzsVB
	 osjPnwz5D+VmJnUJI3ggItXkHRCZOs/O6ZI3KQ5Ktg42+25zGLRu8YXN0hRUvQDI7/H6q
	 ebNE8KJLn1EyqtlyqvhDWxiL26XIn+NyYfNIoU6uyCSMfqIypIYZTvTtlM6NC1oPwnnWw
	 BvX/IDNe6n9wTi43TtAaD9Eyn2LX5hZYstofXNPQ+rdWAsXfxNiwab6ub4DYKRAnHKSrm
	 lJAZ0iQi2ihLzVKyoG+/mEul/ZANHUSI52YIJKQiusml0Ew+Eww6XRlxXUGxjUd0VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
	b=SWSWh+/dfYA3M0xDJ3wXWefjNxzxchYpnpCjj1WkTaEERL160bu6Jy30ZncN4EWlbHBM
	 9JSzo5P0PTD9ZN2CSuLSzDTD100+xgNG8oUX8TSRg0IStroDTdHmXps1OW4hFe0vz5DTo
	 5mO7dv/wVx4myWv69nGjM7nnGlEJOOjU3hxOAgE2ZzyRWpLtWyyADjdvS0cSvev8dVCOS
	 NQXxhsDXNjLWPCoqpDuh8Yn5rOnJeJfamd9pAx5CQR5trg9bPPB6KoTlbvVOVPugvQbYq
	 nvKDYkdIiwkHhMzB3rc1oJuHLIeJLL65EKwTDyWM/mLAoyK18JTmWz8M4xJIFsgPqOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dWELy/D2";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7DE606A698
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7DE606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWELy/D2
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso3635290c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571743; x=1798176543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
        b=dWELy/D2cwyvZ8hyBz0bTFYcyL9tofuobt7umVTK5KUy2Dpe/efK8H+oewxXGbOXaX
         Qk3T93pzxf2exWCnKhuhsZervnUJg+l04LNpUWw/9A6qWfhQ4mW/mYSDy7FBeBkehTr1
         w4mdRqrJ09yIJQYPbG4nhM/GuSwl4/ckAhL6jLOgoi94zJCqqn1g1NLpRxlIZO4rLr7h
         lP1BK+cGK9cbzNQ+50LkEhGcTNWp6EtkACWWA4jkxK1dLhfKx3IjmKrXOr/EZOh70CGx
         32kEKEB3qVp+eEGSc/K2VJsX4w0hpd9MUN5C3jmJUvp2YL5u5pUd0o0iqNo76ixTBO85
         7qWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571743; x=1798176543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
        b=bG0KbsiovjwxP1c49/TY/pF0/RKxBXNUN8Mrs09QRi55cUOxITy5sYrfKTyWQc0jXl
         XruwHKIlnIjxNL5Cu3HWdaIk9lmj+w0kZxAj8rQpzWYyKHIK1NoZgG7aOZ3M0h2Q+/sj
         qUdP4RqbskM/V4XCYA1KfasOYmP+hxcYMegzD395SyXQ+xwFNH10d9TTTqqmWs/qsHRF
         7+YvJEfBUGtCg15cYwzjqaXpMXWxDLU0WJdAEDrt62XRfhAyR+sXtXD+bfKd78AgydFQ
         qvip8TsNEJ9CrfeGbNDNTrNpkpvmYp75aklGfK9E5Vgc8Tz26QA4juvn3kTK/1m7tm4y
         3rhQ==
X-Forwarded-Encrypted: i=1; AL+hErFpnyEbBMrR87Jba64sDxtYEJWZNYbkXn4RCZ8DAXquvqvY8TPKModxx4AvIKZiFqwS1jVC3uee3z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbs49EVwc32gJ/8bKrxhdZViLdvRjzVIp19s2zui7klhlldiA1
	fQm/V7fNdY6hS4Mnka8GpWIDewIE3Bz9Mkafa+99+dRxWK5BOaMlaZebYwxdRyUN
X-Gm-Gg: AZFdTZcz9tLBQMofSzL5/x9OnJLL4d7FNfjCYoRJKBJD6tMtsIC64c5f6LtF/6ND26j
	T1betXL4Pl8RDhT+FYcXiWT04Qbnqt41SWRvjHzgyKuBhRK09E5WFOz0IQ5AUyIKpPomIZBR3FT
	+eGLqtBaDwbOK5F8X2iQ2+2Cpor0WLGyyucKz7kdwymbATESw/jHByXwWR60Vz/JZ60/tVKNxEi
	OB66vZbZs91x64lEPzYuQGFPEa6DkVX/dFZINhW0wsP3B3IewLJICYEFVZHiMKE6B3AWccVxk2K
	xCQS1sImP6mFW2Jvrt+n6DeX7lDYzFY34omhvP346Sy/ko/jnhkMc1a/JB3n0xSgLkAPBBKmeLg
	Z1a04DJ2gCkwYikMUWUPqsb6Xo4cJchyRGEee5EDcZWXSFnuCCH2L4Um9zANTP6gt05lep/LG7d
	CMSE5wo2jb5myVgMOJhTKfmUZHX23sP26vjU0BR6RLQbckGBWgfIRH/nsiACoaq3KeOcXQ7axnZ
	zlSOkysId2jzIXjbnoT3HyrqATioD/hh8cSxfXTD6RJ/+evjeVDR4o+oApdaq2wmv1FFg+2U8fn
	CaytHeakgDfYDhUkzoREQzfGOjTNtWfOWp5W9QZeWf0wMw9kz1MXnAG95Vf3T2M9K3KgldLWDxB
	7EcZBf2qlVP6OS1YFTkf8UjZ+txPfRcJrRzcoKirQr1SbACQKSrk=
X-Received: by 2002:a05:701b:45:10b0:1ba:bafc:89a2 with SMTP id a92af1059eb24-1bc0501f7c0mr5001961c88.3.1797571742511;
        Thu, 17 Dec 2026 21:29:02 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:02 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu, 17 Dec 2026 21:28:48 -0800
Message-ID: <20261218052854.3224704-7-derekjohn.clark@gmail.com>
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

Suspend only cancelled work items, so a store could arm a command that
waited out its full reply timeout and cut a profile sequence between two
reports. Gate commands on a suspended flag held under rom_mutex, drain
the resume work before closing the gate, and report -ETIMEDOUT for a
missing reply instead of -EBUSY, which now means suspended.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 63 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 2de8488ca723..2daf47c19eb0 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -346,6 +346,7 @@ struct claw_drvdata {
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 resync_attempts;
@@ -588,6 +589,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -639,7 +643,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -899,6 +903,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	if (smp_load_acquire(&drvdata->rgb_dirty))
@@ -978,6 +984,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1107,6 +1116,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1172,6 +1184,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1334,7 +1349,10 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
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
@@ -1525,6 +1543,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		seq = drvdata->rgb_seq;
 
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1979,6 +2001,9 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Pairs with smp_store_release from cfg_resume_fn */
 	if (smp_load_acquire(&drvdata->resync) && !clear_resync) {
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
 			drvdata->resync_attempts++;
 			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
@@ -2015,6 +2040,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2177,8 +2207,8 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2248,7 +2278,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 			}
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2283,14 +2313,37 @@ static int msi_reset_resume(struct hid_device *hdev)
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

