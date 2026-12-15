Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358378;
	b=1sK57qEXQAKhpMYI5WSWTebDzNl3CbDpSHuSOCFYSiisdvAj9zhE+qimfzgl04bdoskJ
	 aEHj/WLBXvD9Hts0FfC//Sl+fA/jh1SG9h0JJ/u5+aJgv6CBl1rWe+015Ngsg5COLa9+l
	 3HKNz5bzmsmygU6Jb3+D5vh3jLi9pBvE9YpqIKsD/8KSbRo1sZMrhl0fsx99DcNxq7zne
	 qKAnaa3rD6qQjQnRLRDEWN1xhWKQFPWjA38X1hTloB1ToiOf74xZ1DbLF7q9tsHlYsxD4
	 UH4ZLvGmsvEQIiLQ8+W4vWYtVxSmzVhQ700cOAd9SPv9T3zYByofGNUdpwuxaunx9Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEnsS26KQrJCPCAgITIkq0xgNLXofwt/Mhn1KZZ659Y=;
	b=gGbJ6Q3n2TgNK0/yArkCJ812LV5wnVQJ7uH26Gfs46BeeAhQqZuS79Nfo76wqSlqAmBm
	 f5nQYg35k2xn6rjfHFLGiRI1hnqLTuFNBjT0TztVozn6Roq5hslC3UcDd3ZfuHoHMNdUX
	 8wIyMX0hyYUrkFOTFO5T9wZrYumwWpZuQoeMHtCxhNvMacvUWXEYQHWswRwZP9IRUFYIW
	 0X1M//g2sLeHLfhgYHDJuyNhPehr6vdaQiwQnXe5ebNJ9W865r9Owmeo7WxdgTkKPkCWt
	 SZGKTGRGX0njGxuKvWj4lJiAVi+3G6p0kM1/pBA4tqOOpTY+ySqF+Whtft3KtwAdMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+AgNKc;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C397606A337
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C397606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+AgNKc
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1964170eec.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358377; x=1797963177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEnsS26KQrJCPCAgITIkq0xgNLXofwt/Mhn1KZZ659Y=;
        b=PJ+AgNKcwL6jInq50Q50047LVsJjkVJqSjHOWsHbrciipHg+2atlrbdZKmiukg0hDP
         0JHOwtZoxlirkMAUncObZnGwadAadMdnh1clkmJrTrV6p6lgIijJ5mcbSGp3xOsno2FJ
         yvWY6vLvx1AjUzUPqqHslG1c/HWPNjDZQJTrbB6tqqf38823J/m3lsKx1ojVVzxDkxfV
         4gVnklBgL3XOJoEF6ckYWNK4uBvMPdKyRGEE4hG/LwexEKw+WFiB3CI3Jy7CK+5RybpB
         Kyd2W5xUML3e8C8yAFtcED8JcNpR1gCqgWrF3v/zNMC+qTLW3JWQ4eOMeKjpDBU9+uJr
         Si6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358377; x=1797963177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IEnsS26KQrJCPCAgITIkq0xgNLXofwt/Mhn1KZZ659Y=;
        b=Ggku9HrsqWqf2PEpUlAR39RepylgbN2277K87b86kjTIh7DwZlmAS+kRVF4sYRYy88
         3D94cQBFYakBE/tmuP5ExZ5tWI/Ho2pUXMSnlwM4uRq2nsADcaTxD7HHx5gGeY/28pdK
         2VlWzeEj28u4NwM+x7J2PE9M9ic/tOoDz6Qon0eUIHUSPvp95MAD6FbfZNUicLh/UbgB
         nkJtVWc0M4pfF+3sm9CSWy4T/ge16JV0XfXMzw3F0XRh6jqpGmM1RpwzU19lFQeNNFn4
         7XyQI1rC82FYIPnusdyf7nJQdh4ZyDxogmSz1cnsDzrUm2BuHKxJPv5UuiimSQ2xuCN7
         +lLQ==
X-Forwarded-Encrypted: i=1; AL+hErGVhyOappHHwTwV6WL6NF/aLrSzxA9E+fo9BsRBGQ3xBb6wFdfR5iKCkTvfG0XUG7HyQ9MX6cMDYeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxZVeNAUGr3vtH5Guwk+wND+0+OEQy7b7KoDiK8nNfG3UcTscd
	SWJrSPolmvzavwSb29h7ZlfwhQhPwQiXLfeQj00bgFP4gb+BFPHyLzs6
X-Gm-Gg: AZFdTZcOhOyeENe7SfduxJIAF1PQpjInnBuZyFcOfu4h2X6FAq1kW2WQxZEzP6W7VwT
	MMDmlGrrVx6fGX3q9IfML0gI/SEkkIF/4FgdoklLNhNnmUJbmhc8GuV53Gzvz0jt/Za5995iQC+
	R1xh0+iIPty7U/7DQrfWCsF3DXRgPundHudO5/dzUToYM6AILvwpDWl1FzuyDzyNR5rux0l76aN
	rWeDTSfiKcGW2tyezffiWQKI+EA0GSZrlwiHsLEXKEGEbW8meeeUECJQfjdhEg1+Jj5CN6SOTfA
	8NdlmoLqOZmolcHmgG06s5UMv1M6lnmwPi5pEcQFpbaFJd1bKiGoQe7PYt/QS2tk2aKowNnf0Fg
	ZG3NJKLycUwHby4z2G3DVHF8wYcAQybJ4WgcV76G9mvlYZKE7vMGpeVc2Ggh3pi+ryn1PhGyKMW
	mb13ZaLq97Ycm0rwcZfVlREMWisMRErIEQ+2U4k9/wORqEo39vdQm4KmbWRfee0GoshZr2KCbs/
	TZ+6DLuH2pID7vYMXMqj8Hr5dhRL8HILmPm7ccwibdHyFcCrYB1EApw5bf9Le93CNXiQjAZ19iM
	Vutmn6sC9JG+HAVhn+ZglTD/xgbh4662XyouoqXa36KE8jaCZ2Ynm0hFIISZAKsjjeBi+ANKjbi
	1k+TbM8TvSATWmi1GeDAWrrW+EWzhcg==
X-Received: by 2002:a05:701a:6981:20b0:1b3:8814:8383 with SMTP id a92af1059eb24-1b857c08696mr240947c88.9.1797358376852;
        Tue, 15 Dec 2026 10:12:56 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:56 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 5/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Tue, 15 Dec 2026 10:12:47 -0800
Message-ID: <20261215181251.742256-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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

Four write paths end with SYNC_TO_ROM, the command that copies the MCU
working copy to its internal flash. They are the M-key store behind
button_m1 and button_m2, rumble_intensity_left/right and the RGB state
write behind effect, speed and enabled.

Changes to settings without SYNC_TO_ROM survive until the MCU is power
cycled, so a write on every change adds unnecessary wear on the internal
flash. Add a write-only attribute, commit, that issues SYNC_TO_ROM on
demand and drop it from those four paths. The name matches the write-only
commit attributes documented upstream, qat_svn/commit in 7.1 and
/sys/bus/cxl/devices/regionZ/commit in v6.0.

The attribute lives in its own group so it appears as soon as either the
gamepad or the RGB interface has registered. A device whose gamepad
interface never comes up can still flush RGB settings to flash, and
settings that can only be committed are never exposed without a way to
commit them.

The commit refuses -EAGAIN while an RGB update is pending: a queued
write has not reached the MCU, so the working copy it would commit is
stale. The replay path that clears the pending state arrives with
"HID: hid-msi: Defer RGB updates while the MCU is suspended".

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 119 +++++++++++++++++++++++++++++-------------
 1 file changed, 84 insertions(+), 35 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index f81dba86e9ba..8426cc85983e 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -340,7 +340,7 @@ struct claw_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /* mutex for synchronous data */
-	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
+	struct mutex rom_mutex; /* Serialises profile writes and the ROM commit */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
@@ -370,6 +370,7 @@ struct claw_drvdata {
 	struct delayed_work rgb_queue;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
+	bool commit_registered; /* commit attr is exposed once for either interface */
 	u8 rgb_frame_count;
 	bool rgb_enabled;
 	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
@@ -863,6 +864,45 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_WO(reset);
 
+static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool val;
+	int ret;
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		if (!smp_load_acquire(&drvdata->gp_registered) &&
+		    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		    !smp_load_acquire(&drvdata->rgb_registered))
+			return -ENODEV;
+	}
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	if (!val)
+		return -EINVAL;
+
+	flush_delayed_work(&drvdata->rgb_queue);
+
+	guard(mutex)(&drvdata->rom_mutex);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
+	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_WO(commit);
+
 static int mkey_mapping_name_to_code(const char *name)
 {
 	int i;
@@ -929,12 +969,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
 			return ret;
-		/* MCU will not send ACK until the USB transaction completes. ACK is sent
-		 * immediately after and will hit the stale state machine, before the next
-		 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-		 * for ACK that ill never come.
-		 */
-		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	}
 
 	return ret;
@@ -1065,15 +1099,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1139,15 +1164,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1240,6 +1256,16 @@ static const struct attribute_group claw_gamepad_attr_group = {
 	.is_visible = claw_gamepad_attr_is_visible,
 };
 
+/* Commit works with either interface, so it gets a group of its own */
+static struct attribute *claw_commit_attrs[] = {
+	&dev_attr_commit.attr,
+	NULL,
+};
+
+static const struct attribute_group claw_commit_attr_group = {
+	.attrs = claw_commit_attrs,
+};
+
 /* Read RGB config from device */
 static int claw_read_rgb_config(struct hid_device *hdev)
 {
@@ -1319,14 +1345,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 gen)
 			smp_store_release(&drvdata->rgb_dirty, false);
 	}
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-
-	return ret;
+	return 0;
 }
 
 /* Fill all zones with the same color */
@@ -1816,6 +1835,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool commit_registered;
 	bool dirty;
 	int ret;
 
@@ -1878,14 +1898,14 @@ static void cfg_setup_fn(struct work_struct *work)
 						       &drvdata->led_mc);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
 			led_classdev_multicolor_unregister(&drvdata->led_mc);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
@@ -1895,6 +1915,27 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
+	/* The commit attribute serves whichever interface registered */
+try_commit:
+	if (gp_registered || rgb_registered) {
+		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
+			/* Pairs with smp_store_release from below */
+			commit_registered = smp_load_acquire(&drvdata->commit_registered);
+
+		if (!commit_registered) {
+			ret = device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group);
+			if (ret) {
+				dev_err(&drvdata->hdev->dev,
+					"Failed to create commit attr: %d\n", ret);
+			} else {
+				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+					/* Pairs with the loads in cfg_setup_fn and claw_remove */
+					smp_store_release(&drvdata->commit_registered, true);
+				}
+			}
+		}
+	}
+
 update_kobjects:
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
@@ -2069,6 +2110,7 @@ static void claw_remove(struct hid_device *hdev)
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	bool gp_registered;
 	bool rgb_registered;
+	bool commit_registered;
 
 	if (!drvdata)
 		return;
@@ -2085,8 +2127,15 @@ static void claw_remove(struct hid_device *hdev)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->rgb_registered, false);
+		/* Pairs with smp_store_release from cfg_setup_fn */
+		commit_registered = smp_load_acquire(&drvdata->commit_registered);
+		/* Pairs with the load in cfg_setup_fn above */
+		smp_store_release(&drvdata->commit_registered, false);
 	}
 
+	if (commit_registered)
+		device_remove_group(&hdev->dev, &claw_commit_attr_group);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-- 
2.56.1

