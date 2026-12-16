Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447044;
	b=BeSSwHhTDR+oTyv36PqXJhija4Q9q9w9z/ULVMPOcHaTanba1sWlO7GJ85Z/yXEu/Iwq
	 fV71lAnSBLciVfVzWFNQlxSK17T3SrHD6vgjXch1ly0tc1/+80j83ChxdA4aK/Nvk9npz
	 q8w0tFr9VsBImnS2GTVqMmQcEeBqMbwTQ7zL/1bikgvlY7X2QSNay9QN0wv7uQVEZyTzU
	 lg0Gkp/2TH0q3fx7Qf4e/vjj5l8uq5tazeK/LJL6g2wgH/wEs12Cd6X8QFhRVPFZpbVXl
	 TcZew/PLV7EJXPH+QMjb+HhcqVyRUzR7Q2SRtklIs2q97npdc+AWFelpCOqdf0/1jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
	b=uCjYgEBz/f4zERDxqrzrG83AoCCTfuzdvPP6rvTo/T7qYusR1N4/sPpUPzn8VHMHqTMb
	 M0TAZabl76nNOCE8elx3/YkrJHv/PBYV2GZ3kFB84PE2WBnXl2dNv3rGgaSIQATV0JDGD
	 HfqG9rCeFjGPQuy75QVWz18gIXGUZEnuwJppr+HbSxfoifBLUAGhFODb33V6DL76lNrdm
	 ISb5pokrQO1c1KTrIYFUkmW7wtQIKvpcT+YNjgQcp1x5xaRy3KsLsgyyUPyBALiXJCKiM
	 OXOVJh7kGAMQiFRXDU6mizZmJboAVqr4kGZPdRsmTaWVC5mRGiOjBslv9Ul887Et3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43227606A333
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43227606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1913313c88.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=BT8w8Aorxug8yqtGFI2aawjhlisyzkoylnCU5mnc8AZALcxDHOWsoxboFcguV5cdxj
         Yzy9awAwFDvJy4X4LP3Ugf++QxqWqHAFa2v5Yub5Hz5vuB4837x2I4oeKogTFyJ29VPM
         +O8kv/UPUUAYLya/BKNqnchEDmZ3kQrijKoapJo6LMs8jFUwQMk50+TbC+VtFjZLqJBa
         ts5xQBDf2GdnlghV76r57GLp1PcRNLc9PXkbdY/8wSHCPNsKJ3WM8HgBquZ1oK0Hs1fg
         hN9+KbOLDzm+yTNCWsCCbr6a3mea5eqnHPj+EfS98TuXEtrDYbaGaZtBxxIkWIR0pXxd
         6NXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=aZTdBFFPc1YeohOzza/Bwn77LPTX7NWF64rNafDdETXKC50G4bbSJo60wKzWgQEA+Z
         P2uqa3odlLwOlSpWDAfziSlef+XWjaRqK86bmwo45T8cYsgh/iqUZei/JDZrDSo4/GH+
         62Ohq6tbJ6GvpnfRrdipaLFvx7Kxx8SlUCHNeDTRMPjB7SRhXZ4sJt5qaQmdEZxiL9c2
         pY28FjlrHQcoOrup2om07hWkNnGVEX1IzfhYnmfYlsZHABGg/7x2mTeCrr0/g7ICsG4d
         ZuIPYMN+5zx1RkiYQFs1eGTE1FctyajCxEYCCYwc+4FWjnhViuhLAXqojF6DDmnNntF4
         67lA==
X-Forwarded-Encrypted: i=1; AL+hErFs6sD9+YGmhRkh1MY4LQ26Y6iDRPDuoetJuDrGtUGL88XOXqbtuZyTHN3zcjRNQ3KiTpBdHyCjf6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uErxOGsTbis5zmeQbX0jj2B1CVr8g+Cr15qwbyz2zKZkfSQmVuH
	KzFOmwuZVwpuKWtdUri36deC4GaDimxNjFAmXG259150bj/Bc2qsFwyk
X-Gm-Gg: AZFdTZf/wz30/G5wYeW2QYZQ+YS8TuHl1pq2ApELJedi7wzukwognVDH7xLaluSE4Iv
	JsFHniWvnn4oLfMqD+GniPpBhDfMdwNBXqC7M93EmKQgr7jZLnqTNnQFJIQpCvkMudm/Tr+A9yQ
	svroWuH32d2RCMianPHXswxPGLM6Lm7fQ5fGoc7qqIzUV1qf8Au9o4qkGDhRmqa2mWl/2AOnhGX
	3BsGLwVIOzLs1vF1E8Pxq/GK3jZ7/ECXuo23p11+QpkgwHFjlIQL84jExQZoVa0yfI40Wf3c4Wr
	xFOPv4Uzec+jmCfF/aDeYZ0JNCloLtD23NoxiCiyoJSFiJ3GlN3JX0la5v/sSrflVW9dKAEdYqw
	l7ITopJqjUY9BqneP//NzKTWpZOEB/88/jdWSN8+Ch/rWGLD2y1P7V/ESpTGworDWCqwqEayVJ7
	gqjGmkAhm/kskUI5eGYi+fIn3GMTrIMLUJNa9XBLuCILeUmkw6EwINt7U3NGQ/94PPZM7ALL++c
	UfdbkjlnwCgXu4vueIgHqMUNAA6mbADkjpbQZjgX7pahCGnBCswjsvINN3WZaF+8uwNv/I6M+UA
	gPEGwduy6XdOrMDWa4P6YXYZOjBmRXuE76OKY9syih8xJizYfXNH0yIeTR3zPMD9xcTD1MPgzG9
	VKnuGaozXCMa3rElmgTFJJ2Cii51/6C/T3Sqggzrj7DBiN4sDtv8=
X-Received: by 2002:a05:7300:8189:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a53e6cb71mr5001937eec.1.1797447043236;
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Wed, 16 Dec 2026 10:50:34 -0800
Message-ID: <20261216185036.4054918-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896..da9d89f863df 100644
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

