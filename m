Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894865;
	b=LGv9ivarhqhvjYIPdqYZOeSYfikXVJEg59iAd7hhsUB7o0mcRDEKuona0aC++fkpR88m
	 ozRGiz2ztAcCxlYvTgFwoKX+6DVN+ndw7nQyHtGuBQla28t3ebqAiPO1JXBxPCfejHVzL
	 9bFRA+1IMYz8z9Arkl01j7FxmvKvY37giOnh2qhlidySkN8jc3QQj37mpqR5dEDHrYRz3
	 p1jtTKRUX4FZOIIkZBgL9FmzyM8Yl2E7cI5ZEPNn09+2IRDIN+2VuYxGvmL0apeFVaXxb
	 +glSecLo+3uRJazZuWQAvIatDjGwRzjRjnY0Y+RGqcslasKrjFJXOFbYXLVl/eCPccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Fbtf/JnmZpS6C/bCa7KqpVRvEFd/eFqYsO89Q1gwVQ=;
	b=FR9eT+lI8s7Fhp/82gM+r5yaRXfZLy4DRcWb/0lxJfSoHvaWBg5es3AxYB59RWwCX4ex
	 26XM9C8b4SAkcMm3NMLxKZ7fAD+M14Ag2FyjLw4rD5FP5x+7b+HPIzwp+y6DUUWWNRYoD
	 4kaRrNviioLH/zvvf5uqmE81uVRoO3UnAorN4/K43dXA9RFUXJyn9+wbc/kSCd6nSrqrp
	 h+Dcm6Ya2sOyIstH8upN5mj2pQ2yGbkcrk9oYV/aQ8OweTRup8QiAltv3Bbjs5jOLJJSj
	 WhhFC13yaH/IonYP9QmEy3yLNqjaECayT6dF9cIsGpFonGUhEUoh5yDbEiQLJNp3m3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cj6vs4ex;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49BA606A684
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 13:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cj6vs4ex
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1dc305320baso3146492c88.1
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894864; x=1799499664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Fbtf/JnmZpS6C/bCa7KqpVRvEFd/eFqYsO89Q1gwVQ=;
        b=cj6vs4exrlvblHYvBVObNaOM8T6KnKeElZtjgQkqBh+GDOZb2UzZmQQUI4v8tM2AIJ
         0ww5PvAXSfmybpkzSM0shnebYHpbL2ENakYs+4vr1xaIEx5x6T6iPdaa669sTkMv7a/C
         Cd6TVsV0llXhyy8nvGsw10XHP4cilHIkEAMRgtwHYcFp83ARJjnJiR6nlbU/HEm0WUgq
         2UzQqmBiP8r5xwHAruB+GfdVsHMX73pPsp3TGgv/siWha4UBCnxv6d5BT+T3QpIu0aBU
         TUqEq6gZyYQiJYGXQc2mPqauCHvGy5DBE5/AR8AZCrtBdWzoHzcBbGH+0DNU0porOkM/
         GRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894864; x=1799499664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Fbtf/JnmZpS6C/bCa7KqpVRvEFd/eFqYsO89Q1gwVQ=;
        b=NAiqs2KwKWVfyKsEbv9wgx7EsXATzBuCH44aAriFgaiR0n98jktPpI0Gq/1NOML1Yf
         bhCIRrzgwCPOnQs9W0eM62XgYA1hbcEEGAIPrtGJ8ZHCGRmcMJUZoYR41YWBvuneM+Dd
         6voprgX+a+vgzCHUcxP7yNLsD9zMksfHHuVW7M+yKKSe0UbY50PW1OcjJdnbdZacvqMY
         7cfqmmryvYJS+i3rm38y9/bu0RzIPdZqflmVxj5upVNoW9ntIhPBKHP8fm8JlSBls6rp
         fsT4Q7zdOl8vOZSxb8UfPlkJjsnic6FcmdeUxS0x/xFYd8AkfgcG/C1J5peDKw/PMLgQ
         F/tw==
X-Forwarded-Encrypted: i=1; AL+hErG3NGxBGB3oTx0MLwHprNH+MfVFLhTWTaJlf+FE6U1sEMk/3K4vXrWRmi9PEPxAcnCu9jr2lBF4v7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEREYEHx6NTocQERYd0D1d5kZBlMpxiHfKvMwIX/mAhG0o18/wX
	8t48TObNrCdzGhhFGWW/H//4gWh3LqvYmQbLBRkVAj31gXSdfpdETofq
X-Gm-Gg: AZFdTZceYFGU9kV7UhKAOG9pTWBAE37xs8FFjdSM0Clo8Su8vRYRTTF4nHcsNtTVmyt
	sotWc46hcuZrUWqHlwAZYhIu71vx66MRxVzxk+hvJdCDo+vVOV83e3Q/J20yFI3PfgiwsHtbzbq
	hp/HWmHMaeXZXPWS4HtiJS7i9+4StcTIzFQQX4iZ+o1DvdlEB7aqzpocPWY0oQHGNPbBEToE1IZ
	tFuMDhSayLMbTHYzQ8fBqEUMaTozOSDzbEW7qOwgf0fnq0iZnokvgPe+0WmQIbyuvBuzvR+1VLl
	bdxWS2BmMfvNbFipFVexDx33CKxawz2zu61k3i+tknTK1MXhGvCXQSnrDfdCi9ABNzdjc3u9vxK
	IQAmsU9dG0o2noQdwOn7p6LSmJNWRH9l0QvOnTipX8REPXtSwYBN65CADzxjxpSOSEx1KUJO3wa
	Wie4yScuVyIyysOZ7JqzFkg/7vNehjasKgZ8iX29XY1TNeWHTtGFmMrfWOyeRIlZmfS5DFYKGjY
	C4U01sRUytSFr8OZuXk4U24oPCB5uOUrvVE6P/0o2yNshHI/gEg4FKKh2mxJyNsKJzhZUZdZgOw
	oyAvg1KuVbrj/MpxPizKIW2MLlVLLIkWv7WCs+8w6Sw+sN3/d8n8Ds1TEnxLrkryOP/tGjkOJSV
	eSRU8LBJnbxMS07i4
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr52102551eec.14.1798894863755;
        Sat, 02 Jan 2027 05:01:03 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm92602035eec.8.2027.01.02.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:01:03 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>
Cc: Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	James Clark <jjc@jclark.com>,
	Takashi Iwai <tiwai@suse.com>,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: misc: onboard_usb_dev: Do not use the driver data of the USB device
Date: Sat,  2 Jan 2027 18:30:57 +0530
Message-ID: <20270102130049.1fdac24fed350561@lapis-mainline>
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

onboard_usb_dev binds to the XMOS XVF3500 voice processor as a USB device
and stores its struct onboard_dev as the driver data of the usb_device.
snd-usb-audio binds to the audio interfaces of the same chip, and
usb_audio_probe() stores its struct snd_usb_audio in the driver data of
the usb_device as well. Whoever probes last overwrites the pointer of the
other driver, which then uses it as its own type.

At boot, snd-usb-audio is usually loaded after the chip was found, so it
probes last. When the chip disconnects, snd-usb-audio frees its structure,
then onboard_dev_usbdev_disconnect() reads the freed memory and crashes:

  BUG: KASAN: slab-use-after-free in onboard_dev_usbdev_disconnect+0x2ec/0x3a0 [onboard_usb_dev]
  Unable to handle kernel paging request at virtual address dfff800000000006
  pc : sysfs_remove_link+0x30/0xb8
  lr : onboard_dev_usbdev_disconnect+0x104/0x3a0 [onboard_usb_dev]

If snd-usb-audio is already loaded when the chip connects, its interfaces
are probed first, because usb_probe_device() calls the generic driver
before onboard_dev_usbdev_probe(). Then snd_usb_ctl_msg_quirk() takes the
mutex in struct onboard_dev for the quirk_flags of the sound device. With
lock debugging, the offset is behind the end of struct onboard_dev, and
KASAN reports that too.

snd-usb-audio uses this pointer for every USB audio device, so change
onboard_usb_dev. Keep the struct onboard_dev in the usbdev_node that the
driver allocates for each USB device, and remove that node with a devm
action instead of the disconnect callback. The action runs before
device_release_driver() returns, which onboard_dev_remove() depends on.

Fixes: ef83531c8e4a ("usb: misc: onboard_dev: add support for XMOS XVF3500")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on a PamirAI Lapis One (RK3576) with next-20261229 and KASAN. The
board has an XMOS XU316, which is another audio device from XMOS. I added
its ID to the table of this driver for the test. No board in the tree uses
the XVF3500.

The report above is from there, the first disconnect crashed the kernel
in two of two tries. With this patch the device came back 20 of 20 times
with working sound, ten times in each order, and unbinding and binding the
driver ten times gave no report.

The report for the second order comes from QEMU with lock debugging, a
gadget that has the ID of the XVF3500 and the same kernel version. There,
too, ten disconnects in each order are clean with this patch.

This conflicts with James Clark's "don't defer probing after the device
is configured" (v5) in onboard_dev_usbdev_probe(). I can rebase if that
goes in first.

 drivers/usb/misc/onboard_usb_dev.c | 67 ++++++++++++------------------
 1 file changed, 26 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index e264dd2c184b..9cb44ae66596 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -51,6 +51,7 @@ static DECLARE_WORK(attach_usb_driver_work, onboard_dev_attach_usb_driver);
 
 struct usbdev_node {
 	struct usb_device *udev;
+	struct onboard_dev *onboard_dev;
 	struct list_head list;
 };
 
@@ -188,6 +189,22 @@ static inline void get_udev_link_name(const struct usb_device *udev, char *buf,
 	snprintf(buf, size, "usb_dev.%s", dev_name(&udev->dev));
 }
 
+static void onboard_dev_remove_usbdev(void *data)
+{
+	struct usbdev_node *node = data;
+	struct onboard_dev *onboard_dev = node->onboard_dev;
+	char link_name[64];
+
+	get_udev_link_name(node->udev, link_name, sizeof(link_name));
+	sysfs_remove_link(&onboard_dev->dev->kobj, link_name);
+
+	mutex_lock(&onboard_dev->lock);
+	list_del(&node->list);
+	mutex_unlock(&onboard_dev->lock);
+
+	kfree(node);
+}
+
 static int onboard_dev_add_usbdev(struct onboard_dev *onboard_dev,
 				  struct usb_device *udev)
 {
@@ -209,6 +226,7 @@ static int onboard_dev_add_usbdev(struct onboard_dev *onboard_dev,
 	}
 
 	node->udev = udev;
+	node->onboard_dev = onboard_dev;
 
 	list_add(&node->list, &onboard_dev->udev_list);
 
@@ -218,7 +236,12 @@ static int onboard_dev_add_usbdev(struct onboard_dev *onboard_dev,
 	WARN_ON(sysfs_create_link(&onboard_dev->dev->kobj, &udev->dev.kobj,
 				  link_name));
 
-	return 0;
+	/*
+	 * Do not keep the pointer in the driver data of the USB device:
+	 * snd-usb-audio, which binds to the interfaces, stores its own there.
+	 */
+	return devm_add_action_or_reset(&udev->dev, onboard_dev_remove_usbdev,
+					node);
 
 error:
 	mutex_unlock(&onboard_dev->lock);
@@ -226,28 +249,6 @@ static int onboard_dev_add_usbdev(struct onboard_dev *onboard_dev,
 	return err;
 }
 
-static void onboard_dev_remove_usbdev(struct onboard_dev *onboard_dev,
-				      const struct usb_device *udev)
-{
-	struct usbdev_node *node;
-	char link_name[64];
-
-	get_udev_link_name(udev, link_name, sizeof(link_name));
-	sysfs_remove_link(&onboard_dev->dev->kobj, link_name);
-
-	mutex_lock(&onboard_dev->lock);
-
-	list_for_each_entry(node, &onboard_dev->udev_list, list) {
-		if (node->udev == udev) {
-			list_del(&node->list);
-			kfree(node);
-			break;
-		}
-	}
-
-	mutex_unlock(&onboard_dev->lock);
-}
-
 static ssize_t always_powered_in_suspend_show(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
@@ -644,28 +645,13 @@ static bool onboard_dev_usbdev_match(struct usb_device *udev)
 
 static int onboard_dev_usbdev_probe(struct usb_device *udev)
 {
-	struct device *dev = &udev->dev;
 	struct onboard_dev *onboard_dev;
-	int err;
 
-	onboard_dev = _find_onboard_dev(dev);
+	onboard_dev = _find_onboard_dev(&udev->dev);
 	if (IS_ERR(onboard_dev))
 		return PTR_ERR(onboard_dev);
 
-	dev_set_drvdata(dev, onboard_dev);
-
-	err = onboard_dev_add_usbdev(onboard_dev, udev);
-	if (err)
-		return err;
-
-	return 0;
-}
-
-static void onboard_dev_usbdev_disconnect(struct usb_device *udev)
-{
-	struct onboard_dev *onboard_dev = dev_get_drvdata(&udev->dev);
-
-	onboard_dev_remove_usbdev(onboard_dev, udev);
+	return onboard_dev_add_usbdev(onboard_dev, udev);
 }
 
 static const struct usb_device_id onboard_dev_id_table[] = {
@@ -730,7 +716,6 @@ static struct usb_device_driver onboard_dev_usbdev_driver = {
 	.name = "onboard-usb-dev",
 	.match = onboard_dev_usbdev_match,
 	.probe = onboard_dev_usbdev_probe,
-	.disconnect = onboard_dev_usbdev_disconnect,
 	.generic_subclass = 1,
 	.supports_autosuspend =	1,
 	.id_table = onboard_dev_id_table,
-- 
2.98.0

