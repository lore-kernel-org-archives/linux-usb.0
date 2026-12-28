Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432035;
	b=wFFsaT05QmDzeC4TTvqApHqJrv9uaXlbIqyI2Nr66JDAeU7KvmkxoWJMTL9JAv42GiGc
	 3lV1HgYavcEkoYjPbL1KBInzlV6+8y8xad+G77JVL10bXDOWtAjhoKUC8CYHpAP1DdL1i
	 T4n36KL3PvBBT/Ez1aSoozCqerrzsjxd1c70X571K8LvGmaMaBlrdCfatXNXghSu2qlmO
	 JTPEuBUawOb1GzVjHEZ9D7jYfj6uiaXS/JiV7y4HHo9T7V9tl/1VSyhyb12bLLVhKjdPt
	 QddgzC7S1VcIcEaIOUj+Fwlcz+WuJ4kWa571H7AL9oRr56TB0jwCl6Uh2F+FivBZyHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WlX1IXoJUYKfS/QJJa1jlNjJHE/0aCixBvTBESr4iik=;
	b=fZZRC0gjmuNKl9iW0w8GGTHhC65p5e97K2o0Hyd8CBVAZWgq9y0MY89HYvrBaFwZdSyV
	 IpfY0m9eBelr8wEzCc6Opm9MLxEu3vO4ZwcsUKjC2YMzl6iyOAJwduuZFTguYks2IJHDV
	 1IXkHrIRCuYEe6th9Y93sAZL6sTQyfFMvX3r5jBREMWI1o6htau8K/g01SE5RWy24y3gc
	 Yqz5Vnb9RudiRBO6078HJwlGbKjqV5q4htWhjf5uuXaMdOW5FPGgG6HDUyRTNRJg/0/ZY
	 nOiE6l7oUXon+A2wEC432oicv472sWZNzgYIDe72u0t5KpJvB4ZK/xJ5EfQaT2hVK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=qGBqqyJh;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4787606A31F;
	Mon, 28 Dec 2026 04:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4787606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=qGBqqyJh
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 3fe8f08e8f9ec2de39ffc0d3;
	Mon, 28 Dec 2026 05:26:48 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798432008; bh=WlX1IXoJUYKfS/QJJa1jlNjJHE/0aCixBvTBESr4iik=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=qGBqqyJhRg0JKDjnDjYaR/Jap90xMHjel9hFeIXEOcBpDOaQ0xr1wGk5tRqnjJ6T3
	 unvnKnPSDCC3JrDCWHncJXTn4zlSPlvdOVnF+mdnpwRu7YSoOWJ2tsrczSk3w7oMYI
	 +9PQaXj/w6fltkZkQ7RHdcxOQhn0y4GkeCDNrWeId/54aAtOPvHe5xsJSLQSyMmRim
	 rMiHVqmOk8ld46iGE399D+Xe+4PI3Pb9ZMn+4BdiPcUrGfZoriU25Zu8UIvHWC32Ug
	 UNUp6mxj5wtwBS0caeyFcnqJDDvo6V4Rs/4e83MQ4yXrls5dahWFnrbiFyYCkyQ/mF
	 bBxnho0wQLhUA==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-5dfd47847-ckfw6 (szn-email-smtpd/2.1.9) with ESMTPSA
	id 397a5f33-eb70-429b-a3e1-770fa743a0ab;
	Mon, 28 Dec 2026 05:26:21 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v2 1/2] USB: core: add USB_QUIRK_REREAD_DESCRIPTORS
Date: Mon, 28 Dec 2026 05:25:57 +0100
Message-ID: <20261228042558.2838408-2-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
References: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usb_enumerate_device() reads the configuration descriptors first and the
manufacturer, product and serial number strings after them, meaning that
a string descriptor is the last descriptor the device is asked for
before SET_CONFIGURATION. Some game pads choose their operating mode
based on how the host enumerates them, and end up in a mode with fewer
features in that case. For example, ShanWan gamepads (2563:0575) end up
in a HID-only mode without rumble support instead of Xbox 360 mode.

In my captures of Windows 11 with such a pad in its Xbox 360 mode,
Windows reads the device descriptor, the first 9 bytes of the
configuration descriptor and then the full configuration descriptor
again after the strings, still before SET_CONFIGURATION.

Add a quirk that does the same after the strings are read. The
descriptors have already been read and checked at that point, so the
results are discarded, and a failure is only logged at debug level.

descriptors_changed() also reads the serial number string after the
configuration descriptors when a device is reset, so re-read the
descriptors there too if it did.

Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Tomáš Procházka <tomas.prochazka1884@seznam.cz>
---
 .../admin-guide/kernel-parameters.txt         |  3 ++
 drivers/usb/core/hub.c                        | 38 +++++++++++++++++++
 drivers/usb/core/quirks.c                     |  3 ++
 include/linux/usb/quirks.h                    |  8 ++++
 4 files changed, 52 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..2e02cda119cf 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8238,6 +8238,9 @@ Kernel parameters
 					9-bytes configuration descriptor request.
 					Ask for 255-bytes request instead to mirror
 					Windows' behavior);
+				s = USB_QUIRK_REREAD_DESCRIPTORS (Read the
+					device and configuration descriptors
+					again after the strings, like Windows);
 			Example: quirks=0781:5580:bk,0a5c:5834:gij
 
 	usbhid.mousepoll=
diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index 64c5e671515c..42fe8f569ddc 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -2521,6 +2521,41 @@ static int usb_enumerate_device_otg(struct usb_device *udev)
 }
 
 
+/*
+ * At least one device (ShanWan gamepads) picks a mode depending on whether
+ * a string descriptor was the last descriptor read before SET_CONFIGURATION.
+ * Windows reads the device and configuration descriptors again after the
+ * strings, so do the same.
+ * The descriptors have already been read and checked, so the results are
+ * not used.
+ */
+static void usb_reread_descriptors(struct usb_device *udev)
+{
+	unsigned int len = le16_to_cpu(udev->config[0].desc.wTotalLength);
+	u8 *buf;
+	int ret;
+
+	if (!(udev->quirks & USB_QUIRK_REREAD_DESCRIPTORS))
+		return;
+
+	buf = kmalloc(max_t(unsigned int, len, USB_DT_DEVICE_SIZE), GFP_NOIO);
+	if (!buf)
+		return;
+
+	ret = usb_get_descriptor(udev, USB_DT_DEVICE, 0, buf,
+				 USB_DT_DEVICE_SIZE);
+	if (ret >= 0)
+		ret = usb_get_descriptor(udev, USB_DT_CONFIG, 0, buf,
+					 USB_DT_CONFIG_SIZE);
+	if (ret >= 0)
+		ret = usb_get_descriptor(udev, USB_DT_CONFIG, 0, buf, len);
+	if (ret < 0)
+		dev_dbg(&udev->dev, "re-reading descriptors failed: %d\n",
+			ret);
+
+	kfree(buf);
+}
+
 /**
  * usb_enumerate_device - Read device configs/intfs/otg (usbcore-internal)
  * @udev: newly addressed device (in ADDRESS state)
@@ -2554,6 +2589,7 @@ static int usb_enumerate_device(struct usb_device *udev)
 	udev->manufacturer = usb_cache_string(udev,
 					      udev->descriptor.iManufacturer);
 	udev->serial = usb_cache_string(udev, udev->descriptor.iSerialNumber);
+	usb_reread_descriptors(udev);
 
 	err = usb_enumerate_device_otg(udev);
 	if (err < 0)
@@ -5400,6 +5436,8 @@ static int descriptors_changed(struct usb_device *udev,
 			dev_dbg(&udev->dev, "serial string changed\n");
 			changed = 1;
 		}
+		if (!changed)
+			usb_reread_descriptors(udev);
 	}
 
 	kfree(buf);
diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1e8b..85db950eed1e 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -146,6 +146,9 @@ static int quirks_param_set(const char *value, const struct kernel_param *kp)
 			case 'r':
 				flags |= USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE;
 				break;
+			case 's':
+				flags |= USB_QUIRK_REREAD_DESCRIPTORS;
+				break;
 			/* Ignore unrecognized flag characters */
 			}
 		}
diff --git a/include/linux/usb/quirks.h b/include/linux/usb/quirks.h
index a4043b33c2c2..bdc7c6e89513 100644
--- a/include/linux/usb/quirks.h
+++ b/include/linux/usb/quirks.h
@@ -84,4 +84,12 @@
 /* Use a 255 bytes config descriptor request mirroring windows behavior */
 #define USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE	BIT(19)
 
+/*
+ * Read the device and configuration descriptors again after the strings,
+ * like Windows does, for devices (such as ShanWan gamepads) that pick a mode
+ * depending on whether a string descriptor was the last descriptor read
+ * before SET_CONFIGURATION.
+ */
+#define USB_QUIRK_REREAD_DESCRIPTORS		BIT(20)
+
 #endif /* __LINUX_USB_QUIRKS_H */
-- 
2.98.0

