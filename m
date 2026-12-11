Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=Y2IrFy4kBOtKFX3XmQxkVQVNt3L1sATj+kfFVKMqqvvwefjchtkK+OQODbm9Jvd1hEIB
	 g+Qh5NF5gbKAaanbma7CwC1tqCmYNYk81hzBI1kgsfvy3UfaxFUhsyW5SXoVaaS3SuXKd
	 NraM2qZ8wpFIGM+FxLroGOuBqPXNrGsY1nuzZP26tHtg2xvV3MuSzGhBiwXcy/p1KYkhh
	 ShdKUYe6q0wNfxWH2Fo9OOhGTsUKUIVsRShDibrYdmYyQ10r4QV+KLyP38yK4cuBHCNHe
	 z3HeBNfQmPsl05u3I6dmITmU1yzZ31kbvAsfltXMrzn0F0YXx4P2g9H9gIrPlRjm0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
	b=Qj5PrYkyXQmaw+ZDBctwKiCNg4lDWKt6/kXzDAKmeW56ZuY4djRFG0PpjfqHt+jBlslK
	 nOsRzEHM+Z5KOA/siRJxs3Cnw316HWo2Vy+1HZw7/1V3RrLWsnEK8y+DHTprrFj0JpLUi
	 KrU49rmcGieGFPkw3qfjXU4HZtubbVjArEMg0PC9lzTXSAvfGKXREJpOMZz1ECsbSj1Vx
	 lnV/VNYWuWVi/jiYoOG+ScIjond0rtAY7/samU81RlEz3uPvVTfpt7/9SU+Z7uqLWjRzn
	 eXcSsZz/PJBsgUFklzsHVfz16OCVLa267VAqHZHdD1dGhdAhEWUBQl79vAcbCxErlMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ekXdod/M";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00F0606A33C
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00F0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekXdod/M
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so607707eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=ekXdod/MQ20Exd24GO0HY0BCOfgZUyMD4t+XzeeUxLDn3bP8YB8EmLNTLn1KKomRY3
         KXl+eJuHsAM2N5arbaC7LRQTMFM4/T1L2QMXVIbNnGqMh5+BEXFkPPHjwFy9IGrVQO4L
         fvybzyMB/xicqZUtXu/YUe64WibxGFjqrEbj+FY32zC/m3B5xU7ksAWooz/LnkyoMod+
         lXPln4mIc3dNTiz6nbdcDvdapt8veUrhjd/J4R+XcayEMLVbk+/RvtQlcK0aNwx0IEhU
         t75eGpF9RdMIR0pcBEXPRoZjdXPB38bdjZqTTw//vu0LLz3Wurjgh2SZO3idoSyhGogQ
         Yzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=VGydk8Nlc2aDPp8MQgnu3xf8JoybvBOnhrpupFS77q2GoTgRxKMI7iB1xIfvwN8yrW
         TY/vuilX2BEQUaJT+WFy2o3HfdudArh1IOD6iyo41RJyS5iTazj+QaMp00iuIX19tNj+
         VSQY8hnJMiXpA32MCIU54Q8MKqIs35Eqwf1uB9+0jSHT5MMHT2H0+jVu3FhT/7SJy3mf
         MdhKQRRl0S2Z7Hd6+GzI1dyUyV9PqT7za/5D3yAdApzFjvOArmKf4T1WtT0Ri6lh4Gik
         UzkDiXvgmKNxsUSvKfm0noSYvjN7hfEL+zpNBPJf4G7cLJoj0G4K7xOOneBZ/xcxlWQJ
         2sRg==
X-Forwarded-Encrypted: i=1; AL+hErFj/qCxCWRnwvzqAZJQ0BcVt3NJ/g+G9GxLtZuzoO3pXUrXLPW2VQvun7GpMXS2yqD7eHqKdMLqfps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq5MkCwwzajBSpLnioc6NFAtIMFz3E5oIHvpiJT6UA64bZhjhy
	0P22Ba79Mr9JkB8K+cgMpLk7UZYTUopcaIhY2qrAdcGV9gRDiN4CgqS1
X-Gm-Gg: AZFdTZewvdVZkfP/YQvqmF0IJo0XkSTS5Pn+xvsGY9jDIR9qt4VmX85I1FEtFLXZAx7
	fWfTnvG/l+LObz5UzZBllLTiHeuBJIrbMIUklnfUCfpm90PHrzldzYvUClL1nrkTQVQEIo0H6Ax
	oFLBrsWeIb+PmlG9nmgDZK9Qg0ElooyfpKZHUbzFkS0fEmqSOwIIvZ7Zn/vIWti3coibUNhH9pn
	Dz8ktE/ex1TXlqp4gMi5r1yN8BoWl2OUoUOaGgnD/x4X/0gW+bdeI0RB86NQgPMN/LaY6p7rQd3
	p+KpZH2rVL3lh4LnyEw3V4uzJ8fZodkQLRLF3d1fM7kpOd2Zx5qjzvaMQI0AL7eo0wisVWdtUYH
	MsQExkeLX0CBCRytcBA+TvuCyzHmidmCoimHeJqq/shrsE/Xn3H1s82ojgBnAziVMOFx2MPWOpG
	00DywfFixY5fQl/rOwbOFYJANZ+gNfuUB0IlMjKPzlQ+9pcFu0TSylLHMMLI8/gP50fmFxoRZxS
	1RJrB2pFxv9yoQRTGBpNBRxwWyTl5QVEe4MS+s7PYgzmyR4C/ryAHSeSemiQy9IM3DWbbq4gA64
	uGwdBLlrzr9k+a3q2VYUwPwniM842TZGBoJgj2aG0a1K5q6pxIkZ6gkqCt7HxvkkZMBxDse6W1q
	xhQgO6lOmpJis5cF03OhwCdHAUMGUVA==
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr1185382eec.15.1796958527498;
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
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
Subject: [PATCH v3 2/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Thu, 10 Dec 2026 19:08:37 -0800
Message-ID: <20261211030844.1379480-3-derekjohn.clark@gmail.com>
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

