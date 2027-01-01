Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792843;
	b=DgG8IVLjALqOaegl3b1MnkF3y1MVB20IvTbTogo2AqT+KJBtAp2o2LgBdGdqJkfytjV/
	 E2KFtsGZkVV2txwloZ/dTuP4SRHgKnOMxG0JIxEZpYFH49qSqge699QzZKB3FlK5SctrH
	 A+ibv2s2w1QhiPpziprVYhaKSy7zE41NLPz6LXs2mcSXu+nMSGN2klNaxE2F51eD2P4y5
	 cE2bLWDHB1vvKP0wuYoKz6H+vnM5V/g1km7du4d07fDXTIoi2fvzdNJsaeyXv5aWNjE1X
	 Ozug0Xpx17b+f8R/VcARwrpnLZdme8hTGkZ9b+tguEpI9oxJuJeqPINMjgG8Az0iwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
	b=Tv5i6GZMLlWF8WsPbGOoj7x1cKdlPoaoRw4P1Q6micwQJL9K8EgeOGHGsS44BbjrRwjl
	 1toe6K8mEPvJJ16NfF5ZNWqefaopoUcoc2m8IjScUEqJT3Z47jARoYnYC2nfAByDKFE17
	 GvmxgK/vwHxmxGoDtK4bZ7VvC/45a0ddLxtzPa0F8p2OgOsgPvKsljowsWF8+EjKULM6i
	 IH+4MWCKGYfPHCe6m1rKVvdYSiwBSVV2p4SbNd6FPtQaCRyiqxRKGcd0ygq9kuqLRrlXY
	 cbtJSbJV4aeY6PH8Ii9/WqHr+fc8viphM3r8KBF6gNTvNA52DvD9+R/IWEUJYq25oVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMPL3H+k;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D405606A693
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D405606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMPL3H+k
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9476968eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792842; x=1799397642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
        b=dMPL3H+ksASLpGAYLcozL37p+yIvQDYD/+tlSMOxPZuJ2nNA9Se0wV1WAvje/qMY1i
         4TDE1Kdsw5FO/abID6/4Ay81FZbQlhtXhr9kZBOxTTVJzejiPQkZhaOZdHmCxTrlRAoI
         QujuQA75oX4WIFl0ckbvJhcjKDjk8AZO9E0MUKFwXdNtjx2zt9czIDSWk4B9h2EdX8l3
         Krai0aTuLphC0cVod7f2FzWgMwq+n6JdoJWxh7KQwsFkBZwlb7rnM6yW3f2hjkbyMX40
         w9aI3bDbR3fvkU3vy+dHq/XYUBQydUWUQ7r/qmZt8SuhT6doLBoGEE3HEqypzq0dRzWk
         cFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792842; x=1799397642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
        b=rFpgccParAjTXniq81HklBK34+mN8t+0tKT+dQbyo5XshzFaPUNpuFl3BiKg9IGSiP
         t2rdKSqYeFlrEbzNQriOtyOpEgEHTxffu/UQC1vNM9/9lHE6R+RATtc94AUebycGqU/t
         Nzt8FLDeEeNL6QDUCTK6anRNQ8wUxeq/1uiqYph7q2ZD2/gBBLBKtNM9dkxqP9xRuHQZ
         No4efKJP3JulIBGKAEZ98f3D0AWyW41imDieVoP7FWgQwniGg/6pEjpw1kXut/xI29hy
         iRvnBTZU2GukNTRAx6rmVUGJ52FAnr1UdjkYDfXpiYbaGq0P6Mbi3haPu986B/kVy8/Y
         /nyw==
X-Forwarded-Encrypted: i=1; AL+hErEbJkQwQ+/eUdAGjVTJjzM/6IB4mXesfkM5Oa3rxLg6X/ArhVZJGiboAcW/APO4M3zCT6Dutcw2ZdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTLX/yTRsCo9mHHolja/c3DtenZxhlCVkUtJ67u+cN18QqE/UD
	XFCRtsrAZhQa537oeq8QFAHlNysXHPjrLNBvyu9V8ddAURe60wwIVW+v
X-Gm-Gg: AZFdTZdLi/7JkjezOMW3HGSJdQDjZ6Ow9doolNHXg+iGk0eUIoy0sPBgoP949PQGvCv
	Z4siPju9WnDoR/aAfu5y/LD2fwvzDl2HWvaQEfD9xf0/fTJv664IjPTBvNS6N0YrZ2+yjcq9leg
	jG+4IxoMHF0QYjFvGugvvGPcIvA/eDUDL5SaA4DbOjTVboAYKdcLmqQqyOf8NYapyg+PFh5wE1/
	+FBiMqOtz/h24mJ3HmZQYHUnXxnBaUmoOJrCleJqykPv3LBeNdU/hKz97WYJoYs5h5UcKFHr/Ss
	rikoElBsmCPIwzFjbmXhgpb75DRc65L5U2vsheopxc/qse3xmTd0QMnxLrWYeEdVKVZhfp0Gmvi
	5kJX/Pv+GxX7dVMSV1erEHJwgAmicFyzS+eRn77iBIUvqlNi38xMZ+2VN/rSaGAc5dTl3SXn1eL
	5pASfsrcR9Z1nRFL3MCFUsfBPEbiV+4R4pqrm3A8r5ByeoKSI+4WILTAIW4lsP8PULNF3NAP+WF
	ylQ+x9O55aK5ly6V1W9FU9+KqLg/K3Ep5eHLOe9Z25ukZmCvHJIdTlsGpH7Si+2DxVUzCYndk8F
	QPWQcLh9dz8vQH4VG0Q//hCrDxLjRpecsket8zMAETUPB4dHrw9QN+p16NxHwBUuhF8Bjc69Jj7
	AwMVDdvjg+95ir4hQKSE9Lwxmsi1oJM+MpqLc3c/onGzTClNCLCG2tA==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr42031103eec.29.1798792842265;
        Fri, 01 Jan 2027 00:40:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:42 -0800 (PST)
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
Subject: [PATCH v4 8/8] HID: hid-lenovo-go-s: Fix the OS mode restore after a device reset
Date: Fri,  1 Jan 2027 00:40:32 -0800
Message-ID: <20270101084032.2345285-9-derekjohn.clark@gmail.com>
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

A device reset while suspended leaves the xinput mode cached while the
MCU defaults back to dinput, so the pad arrives out of sync with its
attributes. Reset-resume arms a mode restore and the worker writes the
cached mode back before the MCU queries run, serialised against a
concurrent store. The OS mode query at the end of setup refreshes the
cache from the device, so a mode the MCU does not accept shows up on
the attributes on the next pass instead of staying hidden.

Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 90 ++++++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 32 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index ecfec0aff40cc..0a37a349da3b2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -39,10 +39,13 @@ struct gos_cfg_drvdata {
 	/* MCU General Variables */
 	struct completion send_cmd_complete;
 	struct delayed_work gos_cfg_setup;
+	struct mutex os_mode_mutex; /* guards OS mode writes and restore */
 	struct mutex rgb_cfg_lock; /* serializes RGB tuple compose and write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	bool os_mode_valid; /* os_mode holds a value from a store or a GET reply */
+	bool mode_restore; /* reset drops the OS mode, the setup worker restores it */
 	int setup_retries; /* consecutive failed setup attempts */
 	bool suspending; /* suspend drain in flight */
 	int cmd_status;
@@ -292,7 +295,7 @@ static int hid_gos_gamepad_cfg_event(struct gos_cfg_drvdata *drvdata,
 		drvdata->tp_en = cmd_rep->data[0];
 		break;
 	case FEATURE_OS_MODE:
-		drvdata->os_mode = cmd_rep->data[0];
+		WRITE_ONCE(drvdata->os_mode, cmd_rep->data[0]);
 		break;
 	case FEATURE_POLL_RATE:
 		drvdata->gp_poll_rate = cmd_rep->data[0];
@@ -528,14 +531,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
 	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
 								msecs_to_jiffies(timeout));
-	if (t_remaining > 0) {
-		ret = drvdata->cmd_status;
-		goto put_power;
-	}
 
-	drvdata->orphan_ack_pending = true;
+	if (t_remaining > 0)
+		ret = drvdata->cmd_status;
+	else
+		ret = t_remaining ?: -ETIMEDOUT;
 
-	ret = t_remaining ?: -ETIMEDOUT;
+	if (t_remaining <= 0)
+		drvdata->orphan_ack_pending = true;
 
 put_power:
 	hid_hw_power(hdev, PM_HINT_NORMAL);
@@ -644,6 +647,22 @@ static ssize_t gamepad_property_store(struct device *dev,
 	if (!val)
 		size = 0;
 
+	/* Serialise against the setup worker's mode restore */
+	if (index == FEATURE_OS_MODE) {
+		guard(mutex)(&drvdata->os_mode_mutex);
+
+		ret = mcu_property_out(hdev, SET_GAMEPAD_CFG, index, &val,
+				       size);
+		if (ret < 0)
+			return ret;
+
+		/* The reply is status only, so cache the value here */
+		WRITE_ONCE(drvdata->os_mode, val);
+		WRITE_ONCE(drvdata->os_mode_valid, true);
+
+		return count;
+	}
+
 	ret = mcu_property_out(hdev, SET_GAMEPAD_CFG, index, &val,
 			       size);
 	if (ret < 0)
@@ -723,7 +742,7 @@ static ssize_t gamepad_property_show(struct device *dev,
 		count = sysfs_emit(buf, "%s\n", feature_enabled_text[i]);
 		break;
 	case FEATURE_OS_MODE:
-		i = drvdata->os_mode;
+		i = READ_ONCE(drvdata->os_mode);
 		if (i >= ARRAY_SIZE(os_type_text))
 			return -EINVAL;
 		count = sysfs_emit(buf, "%s\n", os_type_text[i]);
@@ -1557,8 +1576,30 @@ static struct mc_subled gos_rgb_subled_info[] = {
 
 static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
+	bool restore;
+	u8 os_mode;
 	int ret;
 
+	/* Write the cached os_mode. Query during setup call will return
+	 * actual state after.
+	 */
+	scoped_guard(mutex, &drvdata->os_mode_mutex) {
+		scoped_guard(mutex, &drvdata->cfg_mutex) {
+			restore = drvdata->mode_restore;
+			os_mode = READ_ONCE(drvdata->os_mode);
+		}
+
+		if (restore) {
+			ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
+					       FEATURE_OS_MODE, &os_mode, 1);
+			if (ret)
+				dev_warn(&drvdata->hdev->dev,
+					 "Failed to restore OS mode %d\n", os_mode);
+			else
+				drvdata->mode_restore = false;
+		}
+	}
+
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
@@ -1602,6 +1643,9 @@ static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 		return ret;
 	}
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		WRITE_ONCE(drvdata->os_mode_valid, true);
+
 	return 0;
 }
 
@@ -1715,6 +1759,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	mutex_init(&drvdata->cfg_mutex);
 	mutex_init(&drvdata->rgb_cfg_lock);
+	mutex_init(&drvdata->os_mode_mutex);
 	init_completion(&drvdata->send_cmd_complete);
 
 	/* Device is hardwired and name is guaranteed to be unique */
@@ -1786,7 +1831,7 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 			return 0;
 		drvdata->suspended = false;
 		rearm = drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
-			!cfg_registered(drvdata);
+			(drvdata->mode_restore || !cfg_registered(drvdata));
 		if (rearm)
 			drvdata->setup_retries = 0;
 	}
@@ -1801,8 +1846,6 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	u8 os_mode;
-	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
@@ -1811,29 +1854,12 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 		drvdata->suspended = false;
 		drvdata->setup_retries = 0;
 		drvdata->setup_gen++;
+		/* Only a value from a store or a GET reply is worth restoring */
+		if (READ_ONCE(drvdata->os_mode_valid))
+			drvdata->mode_restore = true;
 	}
 
-	if (!cfg_registered(drvdata)) {
-		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		return 0;
-	}
-
-	os_mode = drvdata->os_mode;
-
-	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
-			       FEATURE_OS_MODE, &os_mode, 1);
-	if (ret < 0)
-		return ret;
-
-	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG,
-			       FEATURE_OS_MODE, NULL, 0);
-	if (ret < 0)
-		return ret;
-
-	if (drvdata->os_mode != os_mode)
-		return -ENODEV;
-
-	kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
+	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2));
 	return 0;
 }
 
-- 
2.56.1

