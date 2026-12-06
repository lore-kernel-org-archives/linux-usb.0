Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525109;
	b=lx443qjghVIV0GOOmw10diYX6VC7h/Onz4XJCoXP2LtvufXMHhw/nlYbMeCisFto4tP6
	 J1Fs0F4NQjnlmmH96epbN5CPd821xr0HA6l7N4R0ebjqBwvN65KRSkFsisAHYz/TvWlsJ
	 5UFF+XyhwMstjj9GgTivLbMhNDYQv4SaVez4PecIrk2CkflPIQpFlju4oppEzs1ur2ICV
	 IM+szTmpVxdHOdqB7NZiLFinjTex558uG5UudzC6XIdYYdUhIZ6P7Yg3huQbWvMxv7vXp
	 H+W7rp26Q+yslhI8sYayYD+rw/b0wBCfFh9kQP42ZfVEvuvQNK0/7gt7pXmNqxUQVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
	b=CttqjYNwJKFupHycavZgYo80z8x42F7CQ3e3KFWWpdeSa4PrrsNuwNbSEgZ9eWrVoWMX
	 hnkBAi6YGl12aoXrcCsoA7sZHWr5se2yYKkwc6Bokl96Z59Xyn626xbwTMhgDXTywSLz3
	 jFuWGWF/fyeFd+utgbDa9nyUfUZOtTZ7S/AdntLHPqv+GzDCNlWKUaLD2T0O9CwqPz9Nv
	 zjJEaZuQGwoH9JAikDig+DtiaY0Aq6aOtkA+I2dhOw4Q4kyYQrWN1KJ9ranBZR/JLazl+
	 9YZsPD0SAYqYP2hApJrVNh5Jv1Z9FAfwb1dwP69DaM6lF0ZnPKrU+kymXeu/Oab+TlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoLjb18M;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6CE606A322
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoLjb18M
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1215680eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525108; x=1797129908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
        b=YoLjb18M1x7x+IOlD2hUBNmi+/816bpLHi+KXc9emruaAVCXUZLM0t6SMeFvsbuchR
         iywYDCWsDYpH+O1UgL7mbkJPkvL8ScSusGY3mOK4U75+O748taZ31UCklGUcy8rFTi9m
         a5STjsHKPWjByrkbk8u/IyRXlr7cwq2PyKQubgDwjAC1/z6VLurh6GvMhFVyYW4snSrY
         M+QT+XMsTyyL0F71CtMYLrttc6Fdw05yghGWP4TNf6V1x4hdZhxK885rl4YORPcYrf/8
         VAmypllBly233e7OJvpZQM5iTWJpH8xdk1b7oeiRqRt3KNl5QDOn0pGqqhP6d+C4wzah
         +SLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525108; x=1797129908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
        b=yCpvr8XiGJb6zDHXmaZwugoAryrK0sgn4JlLqhu1F7Xs6lOz/9zCJK2KgcnLPRKhtX
         wNx5pvFdGg8nwu68TbZOahwVSKTG8CxxfhaAH6JBpG8E9djtjTyCsc8JYu/HiUBCAW8L
         hKgfixeLr6BjX05is/+l13kp4w+uAsdIRE0HQeKPZsCacoRC18auQOZtzhteqFs+W8F7
         jbJAi9lOr+fyEsMk9rSH6Cah7OJXz38SkBv1zpntME925MqAWNsShR8Rp4GhCZrb0C9h
         BxyK3BLxQvvtzepD1ENDLaa2e5w66vf9df4PTm2QKhU5hHwBzTDb3vdOoyE3kVrZqago
         AVEA==
X-Gm-Message-State: AB4q+uFoTnBAm12w+zJPDw/vxaT6dxGWCrSgjlUBeh7LwNSlXkfvN4iY
	VedKWexzqqJaJEd0/VJ5uOigjtT4VTDb4OzoM1Tj/gHekUY+bpOQfb8xqR8G8Q==
X-Gm-Gg: AZFdTZe2vGclaDQlGSWBXJWwLmILnMMffmxWTs84Rcm/5++Pr+Hb0fsd1xX3SFYLVyC
	OttHuEl4ANvInx1LHfeYdsb81wrgq0KSWYhjxcmuoQd1L+cZKfoLpsODGr++O0bbixEhhAewv8o
	6HB1FazfzO6meTpQ9XLf7nHyxicwsBZHWNCRseJLS3ukPEGT/tfxpa3bI6XNqw+NgyacdAUDgb1
	ZHWtizZ+ALTgdJ/JnITh1aJ4ukshmjvg8SdWgn39xAJmLYruhuhzyQfeIrG+nPi1X8PfHJNZAQJ
	vYrRxI5c6zL8AD5opv+SXd7tmd3B0p2BpOzRiJ2Qicznow1WQI2WEh5DWkPB5r451i3a3/cBf7f
	YzSjp+s9leamc8XdDyTjt8EaGN2EUxRODgddoK8TYdVfs+01sFv7F5wLHoYB+WuAH1L8mhzy0lV
	NMZIpaYq06lTwzkQctB+s1l8/3m8cCMKFhib4ECdV/PMwE5O4EY5u+CmhB6mzIC7SupemDN0z6z
	2KCkCP5yI/3KbApOHXkZJx2JXHtVzboHmXoGOl+FwAtokX6/gBHG6yTXkvJO0BKnNfEniAEhxoO
	EgLtWnPx5QBZqQdb2n+boT4ADUscUnd0J6OSNLcwmnBt9Urii63rN+5v1UW+h4H4rwxa2gjaZTw
	Nrd1rBO6abl4ASakkVvSihk+ErA+FpX4bplw7uA93FS5W81qGwtDdWOVNJQWESVfoQEzBY76fQ0
	HZvFXWFYj3BfGffgKuK5K7Bkaw
X-Received: by 2002:a05:693c:6009:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-38752190b2fmr7424553eec.34.1796525107881;
        Sat, 05 Dec 2026 18:45:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:07 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/12] usb: apple-mfi-fastcharge: Convert to devm resources
Date: Sat,  5 Dec 2026 18:44:45 -0800
Message-ID: <cfe9bf3def4e942b0bb9d1211ce65e8f9a837cb6.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Use devm_kzalloc_obj(), devm_kasprintf(), and
devm_power_supply_register() to let the driver core handle resource
cleanup. This allows removing the mfi_fc_disconnect() function and
the error labels in probe.

Remove the redundant mfi_fc_match() check from probe since the
.match callback already handles filtering.

Also fix the module init/exit: module_usb_driver() is for struct
usb_driver *, not struct usb_device_driver *. Use the correct
usb_register_device_driver() / usb_deregister_device_driver() calls
instead.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 76 +++++++------------------
 1 file changed, 20 insertions(+), 56 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 02adec28d9e6..133dde848dd1 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -43,9 +43,8 @@ MODULE_DEVICE_TABLE(usb, mfi_fc_id_table);
 /* Driver-local specific stuff */
 struct mfi_device {
 	struct usb_device *udev;
-	struct power_supply *battery;
-	struct power_supply_desc battery_desc;
 	int charge_type;
+	struct power_supply_desc battery_desc;
 };
 
 static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
@@ -155,16 +154,6 @@ static enum power_supply_property apple_mfi_fc_properties[] = {
 	POWER_SUPPLY_PROP_SCOPE
 };
 
-static const struct power_supply_desc apple_mfi_fc_desc = {
-	.name                   = "apple_mfi_fastcharge",
-	.type                   = POWER_SUPPLY_TYPE_BATTERY,
-	.properties             = apple_mfi_fc_properties,
-	.num_properties         = ARRAY_SIZE(apple_mfi_fc_properties),
-	.get_property           = apple_mfi_fc_get_property,
-	.set_property           = apple_mfi_fc_set_property,
-	.property_is_writeable  = apple_mfi_fc_property_is_writeable
-};
-
 static bool mfi_fc_match(struct usb_device *udev)
 {
 	int idProduct;
@@ -177,67 +166,42 @@ static bool mfi_fc_match(struct usb_device *udev)
 static int mfi_fc_probe(struct usb_device *udev)
 {
 	struct power_supply_config battery_cfg = {};
-	struct mfi_device *mfi = NULL;
-	char *battery_name;
-	int err;
-
-	if (!mfi_fc_match(udev))
-		return -ENODEV;
+	struct power_supply_desc *battery_desc;
+	struct power_supply *battery;
+	struct mfi_device *mfi;
 
-	mfi = kzalloc_obj(struct mfi_device);
+	mfi = devm_kzalloc_obj(&udev->dev, *mfi);
 	if (!mfi)
 		return -ENOMEM;
 
-	battery_name = kasprintf(GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
-				 udev->bus->busnum, udev->devnum);
-	if (!battery_name) {
-		err = -ENOMEM;
-		goto err_free_mfi;
-	}
+	battery_desc = &mfi->battery_desc;
+	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
+					    udev->bus->busnum, udev->devnum);
+	if (!battery_desc->name)
+		return -ENOMEM;
 
-	mfi->battery_desc = apple_mfi_fc_desc;
-	mfi->battery_desc.name = battery_name;
+	battery_desc->type = POWER_SUPPLY_TYPE_BATTERY;
+	battery_desc->properties = apple_mfi_fc_properties;
+	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
+	battery_desc->get_property = apple_mfi_fc_get_property;
+	battery_desc->set_property = apple_mfi_fc_set_property;
+	battery_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
 
 	battery_cfg.drv_data = mfi;
 
 	mfi->charge_type = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
-	mfi->battery = power_supply_register(&udev->dev,
-						&mfi->battery_desc,
-						&battery_cfg);
-	if (IS_ERR(mfi->battery)) {
-		dev_err(&udev->dev, "Can't register battery\n");
-		err = PTR_ERR(mfi->battery);
-		goto err_free_name;
-	}
-
 	mfi->udev = udev;
-	dev_set_drvdata(&udev->dev, mfi);
 
-	return 0;
-
-err_free_name:
-	kfree(battery_name);
-err_free_mfi:
-	kfree(mfi);
-	return err;
-}
+	battery = devm_power_supply_register(&udev->dev, battery_desc, &battery_cfg);
+	if (IS_ERR(battery))
+		return PTR_ERR(battery);
 
-static void mfi_fc_disconnect(struct usb_device *udev)
-{
-	struct mfi_device *mfi;
-
-	mfi = dev_get_drvdata(&udev->dev);
-	if (mfi->battery)
-		power_supply_unregister(mfi->battery);
-	kfree(mfi->battery_desc.name);
-	dev_set_drvdata(&udev->dev, NULL);
-	kfree(mfi);
+	return 0;
 }
 
 static struct usb_device_driver mfi_fc_driver = {
 	.name =		"apple-mfi-fastcharge",
 	.probe =	mfi_fc_probe,
-	.disconnect =	mfi_fc_disconnect,
 	.id_table =	mfi_fc_id_table,
 	.match =	mfi_fc_match,
 	.generic_subclass = 1,
-- 
2.56.1

