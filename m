Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792840;
	b=4CMTn15blW1UkwAtCk/xFnd3fqWULNKiOYV93IDUDTEgjat/ql9FbkyfyapT02kyPmbq
	 EN1EejAgcF8oh6pfhQCoXd90f4myRcqWpTA5XErU18fgyOq9bBaDdkAbGjkNo9CsN0UIf
	 GQqMZLtVL3bsH79k9Yj3LTgz9KlUdtiNlTD8ItcsRWVEnIilswYjq8wM2CptiYG8Chqad
	 joXxwokhTffr55598JnszblW29efcBdI6rLNThjpf3x1PADZb8AJqdx0tysAkT2dDDIcY
	 eVT8Bs7GAlMcW9mCznyeKHHndFypGbY/vm5FBtvQGFVZLAK1oS0FIGjhskAsW2fE/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
	b=4gGqG/rU+73EKhRQQFK3uAY7ZcxGC0h66IBllhLUNnvOFS6r5I/YlcSu5aZU8Y3uk9IT
	 byTNUHUfOsS3QbDljPjk4xioYwXD2Qsrwd2TsCJ3spp8mcmtpCxquW3Ade2H6WON9otXJ
	 QW/CbqqLY/6bRRy1cb8rEYtriOvGBC5VL//Y9M7nJ3qZuzpId8pTnSsDiXiTczkz8u7mh
	 Qi5LV0FTBErzFu3BoptCjH/AQWN0BmfcUJFcMNH7zOsIhqmkxLyJPbbMOhDkH0RHu62Gu
	 yrviQ9RuZOoEmC52gXG8OevB3yROzx5gDWK6ApnOgUP4oc8glq8tbahStODvHVflejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED41B606A684
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED41B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so5103797eec.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792839; x=1799397639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=CGV141K3mnAY1leNzONX5xh8SBxp8S2SVFwEOTb1lwmZ3C9qasVjQ4QstF/63ENufb
         YqMUIcEl4HI2uJLGV6K4KCIhx4Iqg/7MCPMCZU1DNPwYOzhX0QOUkwUdEWCueY2c/XiV
         02vsFP3jBV8vABQt1FwDOZEIUaYYxR0MAzUfgHJ4ut4+a++jv7WSiaJTOapTrKsCj1lo
         4GX9f+Qo8V0ZUnkn/SE1gkHWmGQbymUUfCbIXWvn3XLUXR0EHERTZtEHL9BVrkJS2pLE
         L3qhJ4uorbWxSdzFZmd/RbNmRze8waO60SkaW8Kvz5OaSe5nHC3blT3zQDZDQ4u0qlgR
         2Vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792839; x=1799397639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=JrullC/MtnCACkSNTHNuEdGlRudgT1f4JW2PwXZ3T1IjFwMC1qjxNT6E0xnFcaEITF
         WnRehC6PH32pTuT+QhENseWtSOq4l5CPTnkUg5cKBabm+wTCLztHGX7NtCtixQFouKdA
         XIjd4tfnNXRaFPEVrSG3ET0yV85A0z5oRTaEEZGlcPRsLQuwVFBVvX8AZZtBtcRGwDz/
         byZ6Ef+6fW7CbscRYJis4UwcX9z4AQ3+oyagF6ews+Ifi/y4aadE5r53T77IZFqO6IX0
         nBEIshvXcT8CK1RAhDhVYIys7XcLxrgrCG/midqm3q6xDUw+iw2rQQghG1kiMJKZPP5Y
         m4iw==
X-Forwarded-Encrypted: i=1; AL+hErG64MvGzQk48aJi/3/uR0vz2Jt+OvDybvc8b1gd2BIdy4qLLIXvxRULwn725RPqXBv9AgJPxQ6f4gY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsNhBU/1/3OSgqylvs+tcnOE8GBmXht2GtgmjQEr11icPiUxFW
	HvX3FsloXHKEE0oK+8im+SHQPrDQMk6TrcIZm9SEfaZjimn8/SeYx2SU
X-Gm-Gg: AZFdTZct7PFqawDr3OdGnpsipXIAOxUJm++ARofWVgzW1dOpO0dRM0FuyRnalCHFK5c
	bwmyCkjrxEy2RHkXnY4r+BxkXhB0VQZkl3ayHhP1Wrn9h2+/sbn+jUlvkQ6r/JOt16G32s27taj
	jCbgtRoMV/uwBC+LL78/JKkAk8BMcP2+EOgZ6aWB1QZ8TieHdbLHS4QdMRDLoJuUmn/B5gTWFuW
	jgxaFfZQTPokuMBvO8v+Tvwod2pA2Hevhp7sycQsKB7JizSVTyinljpBR8s702jT7QmCVGIwsb5
	KjY2RMiWeaHQ6O8oDCEX79oVbNX2LD+dA77FfT5jRPmRYVpWtGYbIa+jZTWegYYsUl8OpXijKiu
	ay/qqGqSTbl5hzDjlPpz5H78PB7lmh8wiAu3DwIutYas5XbcFf1XVFSx9SZoer58FB7j+qGQxqv
	PU+fYiQVZc1L1HlS8pnzdON1fypG9HfI5Vf3OcjoJ8cSrOBzTWI+PbwW+ie8DeJEy/XRB4WOhjg
	wuAgW8P4bvOZRKLbIQH8tY2b3nIov0Tv/YsVDojhwyIeMswJGhLJnG+4K5QxALyrXshwxEDfmUH
	tjY0816PD/C/XR7XSS7U8EPp3L8ZHl3OmRJR4J9mHnyv++/j0ttKBntwnAgMS7LStyqxuPIwb5t
	vX+1k4SeSQz1rCdvaM7Mfw4+A1AguAKSkm2X2moSzQwXB5stNzjcCaw==
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr51559643eec.11.1798792838965;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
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
Subject: [PATCH v4 4/8] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Fri,  1 Jan 2027 00:40:28 -0800
Message-ID: <20270101084032.2345285-5-derekjohn.clark@gmail.com>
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

The driver cancels gos_cfg_setup in .suspend but has no .resume
callback. gos_cfg_setup is only re-queued from
hid_gos_cfg_reset_resume(), and USB calls .reset_resume only when the
interface was reset while resuming. On a suspend that keeps the bus
powered, which includes s2idle and runtime autosuspend, the work item
stays cancelled.

A device that suspends before cfg_setup() finished then never completes
registration. The gamepad configuration attributes and the RGB LED stay
absent until the next reset or reconnect.

Add a resume callback that re-queues gos_cfg_setup when either
registration flag is still clear. When registration completed, the
callback sends nothing to the MCU. A resume without a reset leaves the
MCU configured, so restoring the OS mode remains a job for
.reset_resume.

hid_gos_cfg_reset_resume() opens with the same decision as
hid_gos_cfg_resume(). A second check after queueing could see a setup
that finished in between and restore the OS mode from a stale value,
so the flag is checked once. The registration check moves to
cfg_registered() because both paths need it.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896c..da9d89f863dfc 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,42 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
+static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
+{
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	if (!smp_load_acquire(&drvdata->gp_registered))
+		return false;
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	return smp_load_acquire(&drvdata->rgb_registered);
+}
+
+static int hid_gos_cfg_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return -ENODEV;
+
+	if (cfg_registered(drvdata))
+		return 0;
+
+	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	return 0;
+}
+
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
 	u8 os_mode;
 	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
 
-	os_mode = drvdata->os_mode;
-/* Pairs with smp_store_release from gos_cfg_setup */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-/* Pairs with smp_store_release from gos_cfg_setup */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	if (!gp_registered || !rgb_registered) {
-		ret = schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		if (!ret) {
-			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
-			return -ENODEV;
-		}
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1808,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static int hid_gos_resume(struct hid_device *hdev)
+{
+	int ep = get_endpoint_address(hdev);
+
+	switch (ep) {
+	case GO_S_CFG_INTF_IN:
+		return hid_gos_cfg_resume(hdev);
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int hid_gos_cfg_suspend(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1840,6 +1866,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

