Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861854;
	b=V2AgEMajlS+wTENffFJPacs8EWWqz8KzZPzU0YSsaHsHfIxnTqBPALjWUn8T/cz1qH0e
	 9aT5eVLkzmYQL4sTF9UuV9oO8uapYuy1HCj/wMQq48CYYvUlirKuCegB68AJAKbNx8eOK
	 McptdEmMKby+0b417KNaBsbrRPUzJLR5Lq0CvTgREyo2Zd060m1mTuDcIaYSTw5mbeNt/
	 /RZnr1lRP0+7szRbYeTnCk6+ICdm3skPY3gtCOXTJL+2VmUbAezEZpDJhAMQbQ7lIxNOo
	 ayAwHWRo+Fbrtrp1S5dL0JgF9ZL0W1TxuvYYaf79o15SyGyIYnc746bIoVQrG+5ABDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
	b=2G98yvpnneNbJePNV4lz0HWwztFdTN9ldBqK60kDh011x5Ih1jSSdt3c5htDeVjpYC47
	 UkHeBScEh9DLGkWElssjXAC4j2IPWerAtF1H85XzIXX9e5vtXgkCpXS9Vt3izCbDyFdcM
	 B/8bZFzz7LE5ehlyDS0byUSLQlwPisNJrq/lX68tJeyqfkVS6zssgK+dauzzt4K+KPDqH
	 b6muh8IpkcoOKb0RkJLSUGdKI/rMWVXRvoJGbVyu9C8hdcWtaR9BladFQ3NLAh2HNbJZi
	 Xiohx3N5xLmnfW3JSnbkVwJkocmISpPkWOjXvK1uvvpNufkB1XFy1VwYk+BHZ+eUj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eOcqp/X6";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0D2606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOcqp/X6
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d60183f9so2192406c88.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 16:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861853; x=1797466653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=eOcqp/X6tMnkfG01LJBm7DczU/a966gZlDZTRC8ECacNmi3DTVMYSF4H+ZkZV2GEgv
         1cW60a4wVq13YA4GQk73u6y9S32FHt+wCFJHqrCpebkFTPQz+z/vppHaKQc9kOGdCig2
         1uwW8J24Y1VyjR9U4Gi1pXhhnGrVRnJZ2R4oY7ORnkRmEL0fwk5J4dq0eH1elO4OLHpz
         IM3uULsJWArahL982dg26bamioMWDh3nmUi1FNgDComGzB05good7Xtwul/NLKnZTVW0
         V8MIZ6Xs45zOa+GwmQtZOCUSflXBpnRf+bSL0QnZ3VaVT+5ruJlkkOAbM28ZCvx5OZJ2
         yvYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861853; x=1797466653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=KYXdXzSTj5II8B3M9/gyco47YVOwdplHhkS8uc6AldHKCyjkcVx4AfSXgG/En9L+G4
         GOvmYbpE5fEqcVwFLUSP5JcSzNKZIqDWVc4Qu9hTdCxMSgZDagA2MyEVQXxyi1cfNypc
         fcGAYpBrozjFXqe3X0XmVQ5WaNUvbRuuO1ltoy6BP0trmO5XjqCXTPcwnq0bl/QMbl3P
         aS6SVnCjVbyDj4Uv3wwrRmavYs28u2ynMpAd4k4BcVmGuP2Xlv8OwGIBc6JwpKDLUrmF
         Q9SyCPERzwCZ0YfMMzZ1fOmYv9N6fjbNNMmSuD4/ws7hUeQcx68/5OB1lYWKaoRprZOA
         26ig==
X-Forwarded-Encrypted: i=1; AL+hErHG22T7rxiU/nzwfkVBxjTAqz1mLLya3hf5EkVXznWSML/+lBUzWdmBfxibj0W8RCQ9nDzgl9UAnEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDI6kvl62nNO2eHlV2gw5VniDySzq/Vx6/e9gLBT4TUaYJvHse
	gQN+7udCHyAOl1LIZSiBnjAOZ0e0/LFVz9B2Jc/b7hQGZXKNNLVEFAWA
X-Gm-Gg: AZFdTZdpsuam7rp8duG3gNsS1yH5FrVCbOe6wogBPNUnj8Uo/gDhSLDtqUs4N3sAdsz
	QUL8APU4t2z+WuYS1Zp4VoE5VZqBu9EvKJPtDJQnAxS2VSaCQITaAinjp9AXfrLHtt8H07qA2up
	nycT/E9FiOqKsbos+lSE8IdHeBpigv9fjZBWiB+4+mUhc8pWVFHaIZPDYfo91KHcZ616F1Vpe6f
	b9JYtd6riaSI5gMpIYeVvUujtu6xMJxbwMGIu75hEYkJNjoat7VZADQv2uepvOl8Yo1VSAVvHb1
	oKcqxL/IrSUWyacJ1V2hzF5E7tX81y9oBz9LpgY+28fTITd5wnjCqHrHY1zt+vnPN++myDYU1rT
	TJUg01ELpQTtDiDcCAe7tjj4hH3ZIgPmfUKv8Li0puU3MTSc5RZhHIKaOJObI6KBs3OwFto0G1R
	uzMoXt7NwT/k41lgktZMrdDPv90DrBgcSTqsvsJPpi8QBayMfXb3vritqBi0PfG3tAtH34XLr4g
	yDrYDa/VNxBmiBrei9cJgr2ZXfc+aHP6rmCTZOzDekd/0AKrHAauc36fCnqmeDKIcss/pNKwI1s
	rCPtzRgcwZIE+mh2pqBzwG25QSkU6w7DIIns50OEW/c0oR1FO+raUaoAOY3nvBtoHwF0KMT+Ev9
	7kFoqnukW6hcLcaXBj6IIQAqU3He1tw==
X-Received: by 2002:a05:693c:8942:10b0:386:b827:de97 with SMTP id 5a478bee46e88-389bc3a2495mr4305376eec.34.1796861852966;
        Wed, 09 Dec 2026 16:17:32 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:32 -0800 (PST)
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
Subject: [PATCH v2 2/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Wed,  9 Dec 2026 16:17:21 -0800
Message-ID: <a4748131653bce9a31bc999a117510d35904b8ac.1796595081.git.derekjohn.clark@gmail.com>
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
 drivers/hid/hid-msi.c | 72 +++++++++++++++++++++++--------------------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d4128955e463..48ce986a056e 100644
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
@@ -852,6 +852,39 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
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
+		if (!smp_load_acquire(&drvdata->gp_registered))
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
@@ -918,12 +951,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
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
@@ -1054,15 +1081,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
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
 
@@ -1128,15 +1146,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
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
 
@@ -1196,7 +1205,8 @@ static umode_t claw_gamepad_attr_is_visible(struct kobject *kobj, struct attribu
 	    attr == &dev_attr_gamepad_mode_index.attr ||
 	    attr == &dev_attr_mkeys_function.attr ||
 	    attr == &dev_attr_mkeys_function_index.attr ||
-	    attr == &dev_attr_reset.attr)
+	    attr == &dev_attr_reset.attr ||
+	    attr == &dev_attr_commit.attr)
 		return attr->mode;
 
 	/* Hide rumble attrs if not supported */
@@ -1218,6 +1228,7 @@ static struct attribute *claw_gamepad_attrs[] = {
 	&dev_attr_mkeys_function.attr,
 	&dev_attr_mkeys_function_index.attr,
 	&dev_attr_reset.attr,
+	&dev_attr_commit.attr,
 	&dev_attr_rumble_intensity_left.attr,
 	&dev_attr_rumble_intensity_right.attr,
 	&dev_attr_rumble_intensity_range.attr,
@@ -1292,14 +1303,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		write_addr += CLAW_RGB_FRAME_OFFSET;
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
-- 
2.56.1

