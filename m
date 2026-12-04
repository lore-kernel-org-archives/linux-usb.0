Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343533;
	b=rRLQaFOY1nFJJ33jaRWWQwDrfRiCZNkvGg0xI1+Og4K2mcTbONJYUIEBLwpjzbsk3ZAA
	 4zHxGMCZWZvYWuFKYdYGhlUA6AeDT7WFHAeX60H6EO5vIOSQoIKFlCZCorum4k8NSNfeX
	 tv0Mde/W0WvAEStuhSDzU4knAel7GdlsILDzXOYIknZkIxV0gPuF21jQbjRqdHDodpJho
	 zhM5YAxWc2RID2xE+sswYdTZnV3CqhM6P4keSWRfCIH891GoPiSedxR/B25uxB8q6aFR0
	 tvMXz9PyE4dZ+nCRZ54WTA4Rqp/I9hgi3yZswsQ9D+f9wEXCZZASH795I4jnf/1r+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
	b=wTLIkuzlcyYzu5Ne7X3p+CbRf19aLDzrpuHKoXqlAb1G38CW/F4WrfbIk9AMli+lNQxn
	 RjGPmWrlyBVVCJvbb/VQRdQZrLTVWKGTUkSeFEQUpzZNkvmhz2vijz1TBMxNfLwQfYo1a
	 Pz71rTWXuT4LRh4DuSlVcOYvYUx9RM2KoUfIGUuk9sYch5B0Em96oiH+qgqYyXk4tDaKM
	 OfU0+oPJJYgilfTBfIsBqaHsgkWeaZcGp6vddxZaIZigpkttgy9T2iO6K18EMZ5USC7Uc
	 HZFOLW5t0dFCNBadnhbopFE3TXTT5/Nrn+qNm69nUnvcUVOY/bxPdXMTOX5Xb+QYhZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JGp35bE/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C26B606A33D
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C26B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGp35bE/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so739353eec.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 16:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343533; x=1796948333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=JGp35bE/eXy3CWYsk71JViMyzwByOOYAczZT6KHdlsUOuvEMY1nmq8zuSc07Z7Q9kl
         traxJoV29ruHCVRdqo/XZ+TUzvpt/7i7LBWBRQeAXmaK1ritBVgpqZCnSMJtGscT425Z
         YB2oUmIXieETieTdAoBNRvi//dKSkhQ8JSgik33EuYyf0jS9wa/c4RwgnqAkk7BVzzp/
         4DuSlZgss9LTjTj84KuXtZltv4FIstX1o3n26BEkSIxiGIzvwPio4sAn6l2erQfF7Lin
         f5PukR/exDLbXVVhVzRFXDCPbvekJ9CPCjB3IMJdEOVjS+D9hHWbZuIXahjZLeU5Hn3C
         Aqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343533; x=1796948333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=YJAz5CfwRgrujKetIYnSkKxscJe88wXu1oxrjhSmLKYy0/jDjuC1vvF5QaqF9zsQyq
         8kHiQ5/LRhDMmnDF1N0RFF9+Nt7c7G2SUJ5/A8/QLC7CHrqPUj8KyB51e4djtDr13ao9
         Gf2bwqdR4QaTNGjFjmmtTRE1L78aXzDM3RH7rMSLlksEFEBLwk8pbcPV+QPlwvIgbzmx
         jRD3kA7Qn9UuRW2Eti92OtrVO8nYKF3c3wmdrpD6PztFUzKrYGWCQTCD/1hF/ZJfPqXi
         nwMI3Au/siWEWWVoFF8b5USiaunb6/84Nlhqd14zbUk/JlzKMoWutVGEPmmpB+qY+Jjx
         fKUA==
X-Forwarded-Encrypted: i=1; AL+hErFu0uZE334fxSw7DOvTSo67PkeXH4cffxCP7C6BLbIV5XOjn1xJwuN2bfiIUSsfrLYAp5cYh+UkXFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2Zt75WXgpE6wIhZzc2cYdaNGjidj1D2VqqeE0Im1cTsmMUtba
	3GOtEZZzuljgzSxmBMD2j2CXPBJ1uQO0o9GJG35aS2zAfIPnjG/zx6LEkvKiwg==
X-Gm-Gg: AZFdTZfQwcyLBrPK0N6k3YjnT0t8JF0n4wVHK9uNJeUbgEq+FT0x88JgRIYzhGZMCKj
	0qPTVTh+bvMBoYgysjPWpsq2HVnv67DnEhmyJ0inyKfTNWmqTh44zQGbzZw/VMH0GayPTKC3B2T
	Omnh0/cjyp2oXDRm/6EfUsM1QkLdWh6JnaoiA9ddaGGt7sZJxaM42XRfO5oVr7ITWPbvYHIHwO6
	+5ErXSog3tRXA6QfwpjVhaVbsk9D/MbT2b4S6l8XQSO46hTPKACLAwIVTximBLhPIUxQ5C4M/o2
	ed1jvE0FlcNIJ2EnHzBe3gnaQLa8L8wZHBc3WJ1WISPDSGQGLIiuhyhri+T5VooCLE7NJQqRiin
	Bf914612CEfdd42MDPLybQezPi6NCI7SKuVNJnCGnzwxxe1lwfj2GQ3Hu7P54C05PvFFduzfgRM
	t7fJszocBM7adrFhZpa20ogv8mm48tNykXKJClBfmrrf4jmZLX0TBG5pAOfGWJizhc+AMTH7edg
	o2EPdbAaMcMxHhjd7ILr1VbcsdoAabuHvcIocmTqsuJFENbKmoC6JAHzIEnhB+bWLYqEdEzKzwz
	Nrc0zahlSphIIFy93sgnrJ56pGf5Tb/v+oNYY0WyckTAvPwTBJM6P5TkybExSW2FTjoA7N4hFwk
	anD98kiPyeB6uSvSihQIx8ITKDHPFkg==
X-Received: by 2002:a05:693c:26c9:b0:386:c990:c5a with SMTP id 5a478bee46e88-387521b159emr401391eec.40.1796343532440;
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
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
Subject: [PATCH 4/8] HID: hid-msi: Re-init on reset during resume
Date: Thu,  3 Dec 2026 16:18:42 -0800
Message-ID: <20261204001846.3801336-5-derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. The driver keeps its pre-suspend view of
the MCU, so gamepad_mode reports a mode the MCU is not in and the next
write pushes the stale mkeys_function back to it.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried.

The RGB re-read also makes claw_profile_event() a runtime writer of
rgb_speed and led_cdev.brightness. Before it, that handler reached those
fields only during probe.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 44 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index c7b7399ef930..606ff7d65276 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -345,6 +345,7 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -1753,6 +1754,10 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr))
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1811,12 +1816,19 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2003,19 +2015,24 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, true);
+	}
+
 	/* MCU can take up to 500ms to be ready after resume */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
 
-static int msi_resume(struct hid_device *hdev)
+static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
 	int ret;
 	u8 ep;
@@ -2027,11 +2044,21 @@ static int msi_resume(struct hid_device *hdev)
 
 	ep = ret;
 	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_resume(hdev);
+		return claw_resume(hdev, resync);
 
 	return 0;
 }
 
+static int msi_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, false);
+}
+
+static int msi_reset_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, true);
+}
+
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -2079,6 +2106,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.0

