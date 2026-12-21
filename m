Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877716;
	b=UuXYRQVL1hSGwrRUjj0RBrdfPvWSbuZaxQJnNws+CZ0w+K8mYNsb3MWHfnHw5l35TMle
	 veMjSIdyupRecXcRxAAdDgEOavRJqmpODkJRarrUueHkUta1zmUdDoy/TYzXwxouuUDhO
	 f7+KraNLia0E0Iwkmz88nsFwkgGV8pqTiKBLbDvTxo5cWNDHplqhpGtvPBTrGYt3r5u8T
	 PhIjMGfBuhD33u2BHowPvimEVU1i5p2oObC3QbRZNMhJRAnERuzINZM4Rl8aNWWI0AtMH
	 y3bEtKbiYhpiE7h81nj6dSAYnfmBljmgQraAMHPI7VZllSmJ5SocFcSESiOw/DgjMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877716;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:Received:
	 From:To:Cc:Subject:MIME-Version:X-Mailer:Date:Message-Id:
	 Content-Transfer-Encoding:Content-Type;
	bh=ghsrDKfLkfGs3UHLHuGtuSqm7KkA9EvHx0RqRr4RyqU=;
	b=Sf6y1GvysZLo7BhuC+mlg974t/xT5DkT31uuONIp/vT00bVEc+1un+qeqPLMPbsnY2kb
	 Jz9BTjePjqBSt3mMd+qfm/FY1ZnQgaHQLhPadtrXrbrkPeBGDXnDrbY0Ootfsbe5QCwhN
	 nvRe6CnRK59w8sCbrMsO/P2tBt2W2uH0/3I52XbdqU6InesHBeoG+izFmAhw15P8rbGRF
	 orQoOcUx65zs03IsUDdxeL5A50QRxHP5hPk5V4pA+4J18hDzkylztQxuYZrjop1bw34Qt
	 iJ+8N2t8KRF5zXyuVF7EkV6W6cnGRtvO4H7E2CnazN6yJMIJcjFHVtN9xWe1wLqfX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b="vYHad/rQ";
	arc=none smtp.remote-ip=51.250.60.160
Received: from forward100d.mail.yandex.net (forward100d.mail.yandex.net [51.250.60.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB978606A69A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB978606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=vYHad/rQ
Received: from mail-nwsmtp-mxback-production-main-63 (mail-nwsmtp-mxback-production-main-63.yp-c.yandex.net)
	by forward100d.mail.yandex.net (postfix) with ESMTPS id 95912C00F0;
	Mon, 21 Dec 2026 21:28:26 +0300 (MSK)
Received: from mail.yandex.ru
	by mail-nwsmtp-mxback-production-main-63 with HTTPS id FSjB1M3W20U0-vyA2Spes;
	Mon, 21 Dec 2026 21:28:26 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1797877706; bh=ghsrDKfLkfGs3UHLHuGtuSqm7KkA9EvHx0RqRr4RyqU=;
	h=Message-Id:Date:Subject:To:From:Cc;
	b=vYHad/rQlbW+VC2wmc/239zI5mj++OcixdUnzqBKJJGUPMyhIx58kCgLGn//4dPOY
	 ouo1RvnSkfVPD3YqAQTteJB0ASvLvDifTgTDwn4envji3QwXYAXW9L0zNZOL0skug5
	 0rXBwOb13hiqF1UvRNp8qM5so4wCsWYxjMcGjrCs=
Authentication-Results: mail-nwsmtp-mxback-production-main-63; dkim=pass header.i=@ya.ru
Received: by mail-sendbernar-production-main-39 with HTTPS id adc04a2329840dc6c84607adf5f4adf1;
	Mon, 21 Dec 2026 21:28:25 +0300
From: Alexey Rybenko <rawpublic@ya.ru>
To: valentina.manea.m@gmail.com,
	shuah@kernel.org
Cc: i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH RESEND] usbip: tools: Match the vhci_hcd platform driver exactly
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: Yamail
Date: Mon, 21 Dec 2026 22:28:25 +0400
Message-Id: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain

From: Alexey Rybenko <rawpublic@ya.ru>

Both "usbip list -l" and "usbip bind" look for "vhci_hcd" anywhere
in the device path to avoid exporting devices imported over USB/IP.
This also matches a local USB device on a different controller, e.g.

/devices/platform/usb_vhci_hcd.1/usb10/10-1

As a result, list hides the device and bind reports a bind loop even
though the device has never been imported.

Look up the platform parent with libudev and compare its driver name
with USBIP_VHCI_DRV_NAME. Use the same check in both commands and
release the device reference after checking its borrowed parent.

Tested both commands with two mock USB devices under usb_vhci_hcd
and vhci_hcd. Only the former appears in the list and reaches the
mock usbip-host bind attribute. The latter still triggers the loop
diagnostic.

An AI coding assistant helped identify the substring match, write
the fix and this description, and build and test both versions.

Fixes: ef54cf0c600f ("usbip: prevent bind loops on devices attached to vhci_hcd")
Fixes: ef824501f508 ("usbip: list: don't list devices attached to vhci_hcd")
Signed-off-by: Alexey Rybenko <rawpublic@ya.ru>
---
Sorry about the formatting of my previous email. Please disregard it
and use this plain-text version.

 tools/usb/usbip/src/usbip_bind.c | 13 +++++++------
 tools/usb/usbip/src/usbip_list.c | 11 ++++++-----
 tools/usb/usbip/src/utils.c      | 13 +++++++++++++
 tools/usb/usbip/src/utils.h      |  5 +++++
 4 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/tools/usb/usbip/src/usbip_bind.c b/tools/usb/usbip/src/usbip_bind.c
index f1cf922..5b07d78 100644
--- a/tools/usb/usbip/src/usbip_bind.c
+++ b/tools/usb/usbip/src/usbip_bind.c
@@ -132,24 +132,25 @@ static int bind_device(char *busid)
 	int rc;
 	struct udev *udev;
 	struct udev_device *dev;
-	const char *devpath;
 
 	/* Check whether the device with this bus ID exists. */
 	udev = udev_new();
 	dev = udev_device_new_from_subsystem_sysname(udev, "usb", busid);
 	if (!dev) {
 		err("device with the specified bus ID does not exist");
+		udev_unref(udev);
 		return -1;
 	}
-	devpath = udev_device_get_devpath(dev);
-	udev_unref(udev);
 
-	/* If the device is already attached to vhci_hcd - bail out */
-	if (strstr(devpath, USBIP_VHCI_DRV_NAME)) {
+	if (is_vhci_device(dev)) {
 		err("bind loop detected: device: %s is attached to %s\n",
-		    devpath, USBIP_VHCI_DRV_NAME);
+		    udev_device_get_devpath(dev), USBIP_VHCI_DRV_NAME);
+		udev_device_unref(dev);
+		udev_unref(udev);
 		return -1;
 	}
+	udev_device_unref(dev);
+	udev_unref(udev);
 
 	rc = unbind_other(busid);
 	if (rc == UNBIND_ST_FAILED) {
diff --git a/tools/usb/usbip/src/usbip_list.c b/tools/usb/usbip/src/usbip_list.c
index 3d810bc..37a668c 100644
--- a/tools/usb/usbip/src/usbip_list.c
+++ b/tools/usb/usbip/src/usbip_list.c
@@ -28,6 +28,7 @@
 #include "usbip_common.h"
 #include "usbip_network.h"
 #include "usbip.h"
+#include "utils.h"
 
 static const char usbip_list_usage_string[] =
 	"usbip list [-p|--parsable] <args>\n"
@@ -178,7 +179,6 @@ static int list_devices(bool parsable)
 	const char *busid;
 	char product_name[128];
 	int ret = -1;
-	const char *devpath;
 
 	/* Create libudev context. */
 	udev = udev_new();
@@ -200,12 +200,13 @@ static int list_devices(bool parsable)
 	udev_list_entry_foreach(dev_list_entry, devices) {
 		path = udev_list_entry_get_name(dev_list_entry);
 		dev = udev_device_new_from_syspath(udev, path);
+		if (!dev)
+			continue;
 
-		/* Ignore devices attached to vhci_hcd */
-		devpath = udev_device_get_devpath(dev);
-		if (strstr(devpath, USBIP_VHCI_DRV_NAME)) {
+		if (is_vhci_device(dev)) {
 			dbg("Skip the device %s already attached to %s\n",
-			    devpath, USBIP_VHCI_DRV_NAME);
+			    udev_device_get_devpath(dev), USBIP_VHCI_DRV_NAME);
+			udev_device_unref(dev);
 			continue;
 		}
 
diff --git a/tools/usb/usbip/src/utils.c b/tools/usb/usbip/src/utils.c
index 76a2e12..a7cb2e2 100644
--- a/tools/usb/usbip/src/utils.c
+++ b/tools/usb/usbip/src/utils.c
@@ -12,6 +12,19 @@
 #include "utils.h"
 #include "sysfs_utils.h"
 
+bool is_vhci_device(struct udev_device *dev)
+{
+	struct udev_device *parent;
+	const char *driver;
+
+	parent = udev_device_get_parent_with_subsystem_devtype(dev, "platform", NULL);
+	if (!parent)
+		return false;
+
+	driver = udev_device_get_driver(parent);
+	return driver && !strcmp(driver, USBIP_VHCI_DRV_NAME);
+}
+
 int modify_match_busid(char *busid, int add)
 {
 	char attr_name[] = "match_busid";
diff --git a/tools/usb/usbip/src/utils.h b/tools/usb/usbip/src/utils.h
index 4fc1385..5f4d8d6 100644
--- a/tools/usb/usbip/src/utils.h
+++ b/tools/usb/usbip/src/utils.h
@@ -7,6 +7,11 @@
 #ifndef __UTILS_H
 #define __UTILS_H
 
+#include <stdbool.h>
+
+struct udev_device;
+
+bool is_vhci_device(struct udev_device *dev);
 int modify_match_busid(char *busid, int add);
 
 #endif /* __UTILS_H */
