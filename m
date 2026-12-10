Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861856;
	b=psyHOatl3RpFQPZZdN/Q8Pfj2tp7sxv4lg8uEyEbsrnKtgFr0M+8YQ5pvAlpQPaS8FOu
	 InnCFZ4IZl8k61aK7joZir9U85wepJ2qaYRldeBcjUac41O1h4jQN60nUmdkYbS6aMc3l
	 n1qJgFjXt4zPG2vSqlWwV/WFro1s39+gMEUXWacFhWjQXLfSdx/eVtCl729luLI1I9JG8
	 3UyjCIMF6Zu+t8jnz8k6pIWIS9SNdSxwM8daS1t47aRDY5DHE9Jf2YB3ITkx02mz0vvQd
	 Z6ttg0sKx9SNC7hlakPLlQWD6LXoKYW56vtWUS4DKKbCyeRWzD3vk99Pfrjc3jzFRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
	b=EpoSy2CVQPLRIVulCSJyb+dIbwEpT9uREkP/dFf8B4t0uhczbZCkOqFJl8lpkvL0xUO4
	 NExrFtiKgMtK+jUQf4+C3GU/nrVbT2jn2gcDDzyE2JjBs3B9/8E9N7eMUjJRmtXUkIgBQ
	 oNIjEpwEDtfFwMq/YxcqlqYSHpKykyPeivyoK3e2avbtjwQ3yGMC5izqgZ4JcAyPpGhZa
	 73MIyac8BAR+Onc6zChlxgcXjLbPGdf8qA1qbLqCoP2eqk7CQwrDGgfQBS1Fe8swHAEMI
	 /4k99XTRROxxhvG+KT0FN/PLvwOxogcI/D6bgslCzUhkgPj1eChaezjuCJka4Rp9foQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56951606A336
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56951606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso481234eec.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861855; x=1797466655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=06k927Chd8kCB3r1pvx7L97ri1VbCOvZGqvt4D7FqkuNiQ0uiBjHKTI05wQi63/QAl
         Jh+KzBRDEX4kb3mihGAAoK+OQrJYJBsdmvlgg88lcO4DerUphX9uEFgIR7iJZg0b07PJ
         SNa43njgyP/YsicD2qs7kxT1a36RWNWUA0TJ/3zP1b6qq5xIPOGqElLJyRkNP9VY/Lbq
         9/8XcLjzOAREx8l9YCXk/VY4GgC8YEhRCLLd7iNo32gwchgzVT7/x8pouim4pwzP+Er2
         LWeX3XR/afITmSD3QQkzTfKjy5Ae5skV7fZm0aastA1XUWYTYKnERDIXgxikjmEHbwK7
         ZoIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861855; x=1797466655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=U+D1t/3ksqg11QruxHhMi3p40UxhOvO2RkNIjISxTJIvJ6yAmbKtZyPq9TC9FdqKJG
         mwxKQctOiD0FYDND0mWphT6+A78Xcg7SsiewEWF6+IQN724r6m6a4VO7R/C+xvttBZ3K
         8b0EA1q8cwbSDeO6q5VPIkhQsd2zJ9JiXK7jWBoYygR6CVDSLxy3+M3wKFt3gLbYjz4M
         zm+Nc80pPuNSnniz3lzz2dpwnN9VzLiYVDZ8EyuzouX2tpYIfiSgVpBtfR+i4sSfkvPH
         gRZctzhSfMObzhpud14zOIT/MqSlOxN+4f5RBwbKQ0BaxTvu+14rlj5XTwOssuR1NWCM
         qmMQ==
X-Forwarded-Encrypted: i=1; AL+hErEufupJmzmk+V6HGBlcvy2MsZzK1xteHs0E0Na4492Urqhw9dCX5o14J8nMfhU96NL2+JeOZDP+n7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF35qja40EaTmn7qgmve7eJt+nX2ftsIxxH+o34WyRhFjslQM9e
	YfkLp165kp21ZdC+7ajqrN9RlboonpCCqZASGFzMhwrIRjFk5y6hXdBX
X-Gm-Gg: AZFdTZeHINIsF/TMsHm1UsYQe6QFGa99n7VjkK2+OHISR9lJCxjIFkHeWQrGt7Y+23W
	Qgngqyksq4ln6JIOCIYgm1i2lyZ+E6yzEPAKQNzLLBBAhFduSyOt+849qVnAOjnpRQx9d1gOLNg
	3O2EsrGgRR9hnnxb9dlzxiNgjRMTaMUvdcwwk9MIXiBUfbyGy0wxcHNJqA65iZlUK7Wnp0eiaRW
	W0oESl6JAGkS3uZdhuSxTAzVxiZKFMH1UNel7/J0oDynsTtCWXc4w8ryZAzZPAG9XXEUZt7a8nq
	PBAfW/hmLCXqn7L4LjQmUqb+H8GMAD2ICplQdSEuyq+bR/JuR61NMGIwHRGOTmnLFNyn9qjF+c0
	sFt4hDL2PfFaQ4fFy4DEoBJ7cweVnum5a9pGtJUzgV/7yAc8h1miTpybcHv0piWKZ/cuVqBsQSj
	fQrN4QhqpwPnYKnfIgDdMbzcW4+Ypo/idh4LeNvPvyDGqiZ+U062r8Tg9by44UaNiw2mF11m6KP
	X4dnigsuCN9AdnAmHngtX2k10jF8LPQejpnNqhX/TOYJcSA2sfCyW7F5apEgV31Yx74otehTalq
	0NL5q4vS3+fGpHf6cxZylGoNc3nNk3TNAMggFVwJPUXhVZWl4rQfrGrS1ZaO8NWIuYcl/es1EY/
	1/VjiTay1Gs2NRrzzR/O7xFaLbTOaKQ==
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr1567206eec.11.1796861855334;
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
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
Subject: [PATCH v2 6/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Wed,  9 Dec 2026 16:17:25 -0800
Message-ID: <a2050dfbed8600e51bb80fef282d4546ee383046.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

The commit that commit_store sends goes out with no reply timeout, so the
MCU can still owe an ACK at any moment. Suspend only cancelled its work
items. A store issued against the suspending interface armed a command,
waited out the full reply timeout and returned -EBUSY, the same code a
missing reply used. A profile sequence could be cut between two reports,
leaving the MCU working copy and the driver cache describing different
profiles.

Gate commands on a suspended flag. Suspend and resume take rom_mutex
with it, so a write sequence is indivisible with respect to the
transition, and the delay the driver already documents for the MCU to
come back is enforced. Commands fail until cfg_resume_fn opens the gate.
A missing reply now reports -ETIMEDOUT, since -EBUSY means suspended.

Set the gate before the work items are cancelled and release it before
the cancels run. commit_store holds rom_mutex across a commit, so
cancelling first leaves a window where a store still reaches the MCU.
claw_write_rgb_state() also holds rom_mutex, so the locks cannot be held
across cancel_delayed_work_sync().

Suspend waits out an outstanding orphan ACK so that no reply expectation
is carried across the transition. That wait covers an ACK the MCU gives
straight away. A device that answers a commit only once its flash write
finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 51 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index ecfb179e05f4..7490d8f4f192 100644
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
@@ -581,6 +582,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -632,7 +636,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -886,6 +890,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
 
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
@@ -957,6 +963,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (drvdata->suspended)
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1086,6 +1095,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1151,6 +1163,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1300,6 +1315,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1884,6 +1902,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2096,7 +2118,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2131,14 +2153,39 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Close the gate before the cancels. claw_write_rgb_state() holds
+	 * rom_mutex, so the locks must be dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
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

