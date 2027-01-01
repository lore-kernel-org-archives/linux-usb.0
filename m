Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792841;
	b=1lhAYG0oO47UokXf6fBblPe5oDxkkK2kAVkKycRWodiZBOhs/f3vuTEmbKLDW9i+DxRq
	 gOU2XeMtlJMkxaFyTsI9velYk+XlNK5bWom9NjPNXx7KW1HyIOQcMxh60kXh0ho8Gpsgw
	 0dh07QC/9dSq9mByQ373PoFszJsyJNuh2kyzLunev+ymzKifpyogfy6sued5lNushKTKN
	 ABasCcXzjJcnh+3G0MAGDMyqqD8PdS75v2LYeCQ9W3fmWbhxSnvYi0bxcCQ/6CFe2R6gq
	 LP9dZdQV3xG+AHxisWsu+xJfVTaRgePfyG8Ytg0diAoOcJ9MKc++r5S9fFnZrUuiY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
	b=fo9nHy6VeofUhi/0fmAGZ9uKrmbe++0EBHl8QCgS9tH1fDIqgwtnDEl5v0QJTvC++Yfm
	 VxZei31yM/44tzvpC8rLIZ1VEC+r4ro0d8qTYG4VSIpMIwcljFNLx0k8fxJS5hNQoDh/3
	 kgPMfeYHUyRpq2+w0XzTK3YjRhWprvSD24SOuP8Egh5MkmM8JEEVHoDURllE6R/Q7ylnO
	 RXKq4KEhaqfkFSI5mVulP82EWcFWZFWxcmkUiesG4ea+Uq4qzoTGuKDj+kMYsi/+QBOLK
	 5t3/kh1Ucmc2ddogNFsT6B+EVvNcp+byh/SbgP1ps4KgTaEbVXIoXz27OB1ZLGcc3Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzp+n067;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94314606A690
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94314606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzp+n067
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9476961eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792841; x=1799397641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
        b=hzp+n067nNYc8MxW2G2OxJGHiMg+T8vAakvCeNtGHOq7xc33U3lDdVCHguHiT4rKuM
         c6MQjo327+pDGy90pt2nO5Qp9ezoh2twH5Qdof2mzu+ufMcPPHraHHWVDy4D7Bk6axem
         GWTQ+90jlE/vF1XzeRJar2GZDOO56hfNOy6cmEMeILjj7q2g/R/9DwKM9dxXPP4DHNuS
         Q965Jda9rXjQddWuV+7mNlvt/DBafq/u2H5ksN+BtyGOLjkFrv0ZkFiyOZueDPfEsLqX
         yVaJmTnxkbdBhyqkEdePTM81UJLOkaTYY866IXV86YJ2mL+uoRVQwGGUTvh/ELqZKSyh
         bmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792841; x=1799397641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
        b=IOxlKyUYPb36xWG3C5YT6Xg0rd1T4F4OV+OP5N+WphP9F0vfQWM1aOTzkHe1f2hVmj
         B4zvl52S+Q+bK2VYpYvS9dDKmFnJ6yBj2vlEyv3UylKuf8GqNuhGFP+e46hl+ymbiPs1
         8C90n2SxKhYaRfArfk9+w/ESs9eWCn65dnhpHDe4BTjUBVcjwmXn4acdMVhEHkmGYJrb
         Z5CVfUl605kfK6R3uoIvPDW7qXShg99lH15CO2LObcJKd3YhUuTrqqUlnEgIxfIGVbVQ
         auiLNZnh7Eiu/x9wcbMO++a0HN2WxUT8anFt1lPXyqK3JfZXvk9mcvz02Pzz2mFTFPtU
         yHeA==
X-Forwarded-Encrypted: i=1; AL+hErFxQycOtRP95dnNGDgbVUTcNcVkjdtxngA2GI8/Hf301BZC+4nowupW/SeBAI4IGtGru2inUdVRpNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3lr7hoGivYSl2J4XBNfReB04d5k2ZT3HA646xcKrBGFZix3eH
	LZFuZ4Vfu1JaHD7UsjTSuV4/aOhDvpIvtZYaY/3wQpDyTm3B1ZyMlyVW
X-Gm-Gg: AZFdTZc+90W+Pj0pTpPxYJ1Epn+DGJm9AdAOLhRxLq0MWkUFh0ajiKPr8DfsiwJp/VU
	cjr3RXgMjUZR34Dkqg33BTcwSR2FW3xhDnEaHOpSzPpfOISRu/zcZnU2Gh4pPsCMuKtgjhzx2Bf
	nMk4Z1ZRL0O4YEN7li2N6VZfVOgMl8Uod5c1p6zYdqabcmUKGiDwRyNqBgdZTwU0hYBk0XwSxfi
	nSZ4NX9Q7OmWcwvSLPxVFADOxNK9/2d6YFKGxStP99vTtcNWhwlopZXdLZ0tozXwQcH0xKQkBJg
	j2/X/1ef1hnAWgpzwOVlP1cRLAfYIMsoabQmWTtRN8hiLx0XwFeX19vY6oySvM7nW1/E0a5SC3n
	9A1iKKsK19qg2v1DTa4D4UJ2TpR3Cl6BtRkjiTjjBdq9wFiZEh4vsyDdhTuYP59nQHlyucUMug7
	+Mx7xeNeSPVcoQKiToG3lVWWlrk2dPhb9XXd2pYWEBlldT6Y7fDuNyc7iSm5fpYgFLI5kZZvLIZ
	UjtLeYqMAoejQ1H1IvxlhSFh4ChuNgDHZFm9aVRK+quMTIC8if6OTZ1griDAW4leJXmoELzzU8F
	VwcklsFTrfRJWD9kFBd9uE6lf/C+8yVVWt07Z//H9KaN9bzedL6oDMRSILL/EIZqWGU+7sJRPlK
	PiUSBW/FhaKKcyDz+79IkCaY4gt1mHrAXNua/yaW2RoL26XwxKmdB+A==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr44132612eec.22.1798792840646;
        Fri, 01 Jan 2027 00:40:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:40 -0800 (PST)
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
Subject: [PATCH v4 6/8] HID: hid-lenovo-go-s: Let config traffic wake the interface
Date: Fri,  1 Jan 2027 00:40:30 -0800
Message-ID: <20270101084032.2345285-7-derekjohn.clark@gmail.com>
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

usbhid runtime suspends the config interface while the gamepad sits
idle and nothing wakes it for config traffic, so sends fail until
other traffic resumes the port.

Wake the interface in mcu_property_out() before taking cfg_mutex,
because the power hint runs this driver's resume callback and that
path takes the lock. Treat only a system suspend as suspended, so
writes during an idle window are not blocked. Queue setup from any
resume while registration is incomplete, so a later resume retries a
device whose suspend and resume callbacks the PM core skipped for
being runtime suspended already. A reset resume queues the setup work
directly.

Suspend holds a second flag while it drains the setup worker, so a
resume dispatched by the worker's own wake cannot clear the
suspended flag before the drain finishes.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 65 ++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index f8a3da883b2a3..9798960487c70 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -41,6 +41,7 @@ struct gos_cfg_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	bool suspending; /* suspend drain in flight */
 	int cmd_status;
 	bool suspended; /* protected by cfg_mutex */
 
@@ -474,10 +475,17 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	if (header_size + len > GO_S_PACKET_SIZE)
 		return -EINVAL;
 
+	/* Wake before locking cfg_mutex to avoid deadlock */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
-	if (drvdata->suspended)
-		return -EBUSY;
+	if (drvdata->suspended) {
+		ret = -EBUSY;
+		goto put_power;
+	}
 
 	/*
 	 * A reply to the previous command may still be in flight. Give it a
@@ -493,8 +501,10 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* We can't use a devm_alloc reusable buffer without side effects during suspend */
 	dmabuf = kzalloc(GO_S_PACKET_SIZE, GFP_KERNEL);
-	if (!dmabuf)
-		return -ENOMEM;
+	if (!dmabuf) {
+		ret = -ENOMEM;
+		goto put_power;
+	}
 
 	memcpy(dmabuf, header, header_size);
 	memcpy(dmabuf + header_size, data, len);
@@ -504,22 +514,29 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	ret = hid_hw_output_report(hdev, dmabuf, GO_S_PACKET_SIZE);
 	if (ret < 0)
-		return ret;
+		goto put_power;
 
 	ret = ret == GO_S_PACKET_SIZE ? 0 : -EINVAL;
 	if (ret)
-		return ret;
+		goto put_power;
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
 	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
 								msecs_to_jiffies(timeout));
-	if (t_remaining > 0)
-		return drvdata->cmd_status;
+	if (t_remaining > 0) {
+		ret = drvdata->cmd_status;
+		goto put_power;
+	}
 
 	drvdata->orphan_ack_pending = true;
 
-	return t_remaining ?: -ETIMEDOUT;
+	ret = t_remaining ?: -ETIMEDOUT;
+
+put_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	return ret;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
@@ -1721,13 +1738,17 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	guard(mutex)(&drvdata->cfg_mutex);
-	drvdata->suspended = false;
+	scoped_guard(mutex, &drvdata->cfg_mutex) {
+		/* A wake dispatched during the drain must not reopen the gate */
+		if (drvdata->suspending)
+			return 0;
+		drvdata->suspended = false;
+	}
 
 	if (cfg_registered(drvdata))
 		return 0;
 
-	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2));
 	return 0;
 }
 
@@ -1740,12 +1761,14 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	if (!cfg_registered(drvdata))
-		return hid_gos_cfg_resume(hdev);
-
 	scoped_guard(mutex, &drvdata->cfg_mutex)
 		drvdata->suspended = false;
 
+	if (!cfg_registered(drvdata)) {
+		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+		return 0;
+	}
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1862,10 +1885,17 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	scoped_guard(mutex, &drvdata->cfg_mutex)
+	/* Keep the gate closed while the drain waits for an in-flight pass */
+	scoped_guard(mutex, &drvdata->cfg_mutex) {
+		drvdata->suspending = true;
 		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspending = false;
+
 	return 0;
 }
 
@@ -1874,6 +1904,9 @@ static int hid_gos_suspend(struct hid_device *hdev, pm_message_t msg)
 	int ret;
 	u8 ep;
 
+	if (PMSG_IS_AUTO(msg))
+		return 0;
+
 	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is bound */
 	ret = get_endpoint_address(hdev);
 	if (ret <= 0)
-- 
2.56.1

