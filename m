Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343535;
	b=rovDMZ6gNwdlo2czyEuDDZa9s+pGHRyipbRU6bNe4q9lSVc9gZGMOfYkMAvHyRSGNXQt
	 zq3XysDHCMz2ixys3CLDvBnSe8r1bCaXS+eYoPmO32lF/AiNttibO1i1JufNYKM6HmhNM
	 UBxhqK1KSqmE3Od5BFIbK2Y3RnwinEMNbQYIejn/3rfNLmOfsYrDsbHdikNHhKNybaC5y
	 nQqZ5+NUEnNNbg2SPXyRXz2C2pswuc/X0fugAFJrOxgEUC2AHuB+/heJqh9Xzks0KkwpH
	 VJ8/7TyOwMY02LuAUoszD3JWt2q/YoTZya2lohB3A0YSOCnvtUEIUvnKdYiyPCi7LEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
	b=zMqK5EYvpVj3WGZ+8c/W2XbdbAiLB2dHM4W25sxGFjXf3j08cJf0awAtfXgwvyZj94HE
	 Qb5iD0DDH388Jfl9x9ZPoMqOA+qTgIaTsbceppzmLqinoG9BPUaSDJzEXpbqS2ySw8JB1
	 aIJ9mfdx0HERbuWA88GFGkxrY6YChcUytJfv85R77mlPJSyWBefUl15GQphqEVpq/Jrjk
	 l2nF9I+dMQcSf4c55xfHGbDc7vOsIUryxiMpw+SPIMHl4e/Ty89MxwED4Ndr57AeTWKHC
	 0wVA2miIIzWghA46lYvpvLWJ/ay85cLSXg9tgYhWKHwSvUutu2W5PXuuXkYhf9+VZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxelNwYo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D7F606A691
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D7F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxelNwYo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so476752eec.1
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 16:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343534; x=1796948334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
        b=KxelNwYojEqMlr26HAUZ+DTcN3T6LVbFcG17QKmqdIU9uOG+PDN9anyBa96JAeFZaB
         K4p4VC3+VtGC6awyOz9DENHQZZvIpjA+EkgqeFRJglVs/wxRmPV6OViW68mZl7vc10v+
         +V8M+51REujjVrqHoRvK4HKgY4Ke8BUSLpJI8Ykfb413/8DdwvZlU3T75O/SPTkGiFoH
         6vt8S9Vxv3BAl2ZXFDfKSommMLSB0c5ma1t1vzt9sK101XuFMUvfWx2mY7px5Vby5agV
         W1ypwQ6/8HYNee4lB6jznFtfipRq/0hA5GXQHKgmQUx6FbSW52eJs3dfy0EQRuussVFY
         kJ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343534; x=1796948334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
        b=qGkhGpaHHawOUoj7ozmP/RJFqGm4cJPIHu3l57REvejMwHo8d5z1SV9h1wIprGdM+A
         oXzplx/w8Iz94YnIw02v5NhazxVOsLUS2m6IHvaVAsH/KznYc8Nc6OxeEdPor0lX79Y3
         ve7NwCV96e9BMKwzhMvce4A5kB9EjoIu9O6C1WoHqmbXsogejuFKVrVo0QlYSWl8N04S
         XH4nafa4I2o0V07fJ5Qumgad7tNcoeiCgptZItIcEs6Mp2yuZQ0wD/4dDKh/A+YoNh1T
         DTHg8pHJyKqQ7z2I+Cwt+SqVf+W/oSaeQbLJmzSs+RfzEV5h+fGEM60cn3Zqs+z4VBNm
         L9Zw==
X-Forwarded-Encrypted: i=1; AL+hErEV5jpTw8/P5VVVVuhUA9lT2FW5o+a0W2rBB8qscSs7nDHqVtp60ISq015YgtPmT1/fyiyRsgj6CiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ollg/EoawP6nWimnd6TztBn2BHQfQuI+m8iSaRMXBsRPfBFW2
	MvPiQ5uNFOotS9rUlJr3v925SWXxKll9Ko/uS7o6rwZeyjei7uEMk5Hf
X-Gm-Gg: AZFdTZf6UWzP4SxILuCcHlXMcjOShA75Hk4+Q1xmDQSaBbE5agxUWKQVthV5It5Z6EL
	TtEyN1D69f3Cn88Qs5V4qmX3eZ7HsMkTdh2j+35wMp2lYXZdfFwh0wedDaOyOp2z1h5WL6n6JYH
	rmXvBWIPp92yYdNJ62pBrhVFpPbWssqEeTiFUAGirkGAGe1UmXf5oC8ONuN5zNo7HMuR5KqCHDj
	P879g9oK3PtavMjQ+d2mYJGJc2IidWFr7DgVAKYwylg4rZ6Pmmo2HlbZpBacbPDneL7HuVa6ETt
	5o2ktw3z5cefLHsg7RBRmNO9fHkXUAu75qpSmXNUikZM+aaCVFhubhzfELUm5BuHSm0WrLL18Kj
	4JfB7v3yhPKw+bwDhTsrNchvKrhpsB7UBYUEztnRG0EWcvnXg0a4p5M9KZsJ408iDv+zaiK/BTv
	acQgthEbTMjyJSdaismDaas5IuWRsfmRSGouFMb3ueYpz/gaDGt99Ij5WSOyOL0QCw6Dmx5mgCn
	wH8Pza7kbQZAqhYeMM9+W/IBirVbkT2l8eoz4eqKkryCgN4VaQbFdWibDK7G/Ulv5l1FnZjeKc3
	YIm3RCKX/6YxEcNxS4qsecx1p1ShpS6N0l9JKorUMZDMmw8cYKKAoynceWRxFjIX2E81lcDhY2K
	eMB59pTTY9woGAIuxISi0smPHhLQlsw==
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr388446eec.26.1796343534160;
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH 7/8] HID: hid-msi: Switch the RGB LED to brightness_set_blocking
Date: Thu,  3 Dec 2026 16:18:45 -0800
Message-ID: <20261204001846.3801336-8-derekjohn.clark@gmail.com>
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

brightness_set must not sleep, so led-core may call it from the blink
timer or a trigger's hardirq. The work this handler queues is an HID
transaction, so register brightness_set_blocking instead, like
hid-playstation does for the DualSense lightbar.

No path that led-core uses to reach this handler sleeps, so this is an
interface correction rather than a bug fix.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d2cd0d7397aa..f4b592c7d297 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -1716,8 +1716,8 @@ static ssize_t speed_range_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(speed_range);
 
-static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+static int claw_led_brightness_set_blocking(struct led_classdev *led_cdev,
+					    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
@@ -1725,10 +1725,16 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
-			return;
+			return 0;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		led_cdev->brightness = min_t(unsigned int, brightness,
+					     led_cdev->max_brightness);
+
 	claw_rgb_schedule(drvdata);
+
+	return 0;
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1946,7 +1952,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = claw_led_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, claw_rgb_subled_info,
 						   sizeof(claw_rgb_subled_info), GFP_KERNEL);
-- 
2.56.0

