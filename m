Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210829;
	b=3G9laoY7gpee65WMlVZFG3APjNSogTiJuittxfx2JXdmcVa2Hl9lf028Nkq/egNFMFnK
	 Uztu9wkzIkBs3giHvfHULX7a6JtCtZ4tsukGDo7IDTd2k2qyj0aAPtGjE9j3hdR4NKPYC
	 fXvBjvM8V7dwx8uxiiplZi/kqvnqqfcURTcswj4jJ8T/l4s0UEA0eBsaWDkp/4bKmERRY
	 Yif/39n3Bjy16iwayDTswPW0DM7SRsMI0aS/HaBAXebEeNKF8Yny4Uo8cqVpKR63JlxFB
	 CIzAuFERDoJv2kR9Y5uMUX8AchcAtGJutULFNqlrpReBb7LcOtyqANv4HB6UOsDQjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JjPpkQUt25BUFxTMmebpvXxSuU3ba+/WUwR5rLa/U2w=;
	b=AYEYC9eAXxr/aV613bnKClgAKjTvGfwwmfrcx4l9xFtMUpnxfOnQfk9TCUSMqU5FRIO1
	 c/cZHS2bH6f1g3BNYoTtumnoSsybKJqyf4xE7TeJwYg+JYiHH/3ISDBOK9lb/0RCOjfrc
	 wbp91wPAo0AUiEO/En3UTsdwqzPa4MgYfGjT18HAyygeftGnIbbYx9ZnuQMtCu43N7/IO
	 bUEiPtuSRvqL8j8VxKQ8/qz70z461CMwTVsKUAiM0n6dYrNi5eFAAcd0DXc66ilO4jCVB
	 vzodMYACrxQqHk2WbXff9deZzTKL0Ej+YUqoMJLb/3MvaSgfV/4uA0vRw2ZPME4U+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=jXllaxnw;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006DD606A329;
	Mon, 14 Dec 2026 01:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=jXllaxnw
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 0ceac3bcbc9cf1ec0afdf3e1;
	Mon, 14 Dec 2026 02:13:26 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797210806; bh=JjPpkQUt25BUFxTMmebpvXxSuU3ba+/WUwR5rLa/U2w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=jXllaxnwe/MTAcYoHgCYek9xuQfzfSRP4BABpKLRdhbkhtiEpymjjUL/XAvG8Mp/L
	 mwtfLoGbNtrEXbqUZfibXMq5NUVWS/QB6oPj8l12aShPVMtZcsqOHD9j+pe6+KJP1r
	 FR4K5SAmuxY0L2e7K5RWpXYTXeU8tslctqYSaH1MP7clKhW9GP/dxwU3Ob8iq0ntwp
	 TeDZNMsp8QtGizlprnhUJoNGaPf4SENxm5xWd/tszSCUTyi9/pIKBC86rULl67xqLL
	 836y67AMlBG31Ba817CDV5bBKXlG1xx0NIjt2+5msSp7+wc1k53XP2pR9ZTRrY9Vvw
	 g1CDumXD/hdxA==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-d844dc688-9jx8f (szn-email-smtpd/2.1.8) with ESMTPA
	id f7d575af-69da-4253-bc5e-984547af8a08;
	Mon, 14 Dec 2026 02:13:09 +0100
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
Subject: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Date: Mon, 14 Dec 2026 02:12:20 +0100
Message-ID: <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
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
based on how the host enumerates them, and end up in a mode with
different features in that case. For example, ShanWan gamepads
(2563:0575) end up in a HID-only mode without rumble support instead of
Xbox 360 mode.

Add a quirk that makes usb_enumerate_device() read the strings before
the configuration descriptors instead. The same requests are sent, only
in a different order, so nothing else changes for these devices: the
strings are still available during enumeration and when the "add" uevent
is sent.

Of the three standard strings, Windows 11 reads only the product string
before SET_CONFIGURATION, but follows it up by reading the device and
configuration descriptors again, meaning a string descriptor isn't the
last descriptor read before SET_CONFIGURATION there either.

Signed-off-by: Tomáš Procházka <tomas.prochazka1884@seznam.cz>
---
 .../admin-guide/kernel-parameters.txt         |  4 ++++
 drivers/usb/core/hub.c                        | 20 ++++++++++++++-----
 drivers/usb/core/quirks.c                     |  3 +++
 include/linux/usb/quirks.h                    |  7 +++++++
 4 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..e2a1048caf37 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8238,6 +8238,10 @@ Kernel parameters
 					9-bytes configuration descriptor request.
 					Ask for 255-bytes request instead to mirror
 					Windows' behavior);
+				s = USB_QUIRK_STRINGS_BEFORE_CONFIG (Read the
+					manufacturer/product/serial strings before
+					the configuration descriptors instead of
+					after them);
 			Example: quirks=0781:5580:bk,0a5c:5834:gij
 
 	usbhid.mousepoll=
diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index a435912c2c60..d048665dd786 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -2518,6 +2518,15 @@ static int usb_enumerate_device_otg(struct usb_device *udev)
 }
 
 
+/* Read the standard strings and cache them if present */
+static void usb_cache_device_strings(struct usb_device *udev)
+{
+	udev->product = usb_cache_string(udev, udev->descriptor.iProduct);
+	udev->manufacturer = usb_cache_string(udev,
+					      udev->descriptor.iManufacturer);
+	udev->serial = usb_cache_string(udev, udev->descriptor.iSerialNumber);
+}
+
 /**
  * usb_enumerate_device - Read device configs/intfs/otg (usbcore-internal)
  * @udev: newly addressed device (in ADDRESS state)
@@ -2533,9 +2542,13 @@ static int usb_enumerate_device_otg(struct usb_device *udev)
  */
 static int usb_enumerate_device(struct usb_device *udev)
 {
+	bool strings_first = udev->quirks & USB_QUIRK_STRINGS_BEFORE_CONFIG;
 	int err;
 	struct usb_hcd *hcd = bus_to_hcd(udev->bus);
 
+	if (strings_first)
+		usb_cache_device_strings(udev);
+
 	if (udev->config == NULL) {
 		err = usb_get_configuration(udev);
 		if (err < 0) {
@@ -2546,11 +2559,8 @@ static int usb_enumerate_device(struct usb_device *udev)
 		}
 	}
 
-	/* read the standard strings and cache them if present */
-	udev->product = usb_cache_string(udev, udev->descriptor.iProduct);
-	udev->manufacturer = usb_cache_string(udev,
-					      udev->descriptor.iManufacturer);
-	udev->serial = usb_cache_string(udev, udev->descriptor.iSerialNumber);
+	if (!strings_first)
+		usb_cache_device_strings(udev);
 
 	err = usb_enumerate_device_otg(udev);
 	if (err < 0)
diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index d5c39ea19bee..8f4aba9b191e 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -146,6 +146,9 @@ static int quirks_param_set(const char *value, const struct kernel_param *kp)
 			case 'r':
 				flags |= USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE;
 				break;
+			case 's':
+				flags |= USB_QUIRK_STRINGS_BEFORE_CONFIG;
+				break;
 			/* Ignore unrecognized flag characters */
 			}
 		}
diff --git a/include/linux/usb/quirks.h b/include/linux/usb/quirks.h
index a4043b33c2c2..30d9f34c5d71 100644
--- a/include/linux/usb/quirks.h
+++ b/include/linux/usb/quirks.h
@@ -84,4 +84,11 @@
 /* Use a 255 bytes config descriptor request mirroring windows behavior */
 #define USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE	BIT(19)
 
+/*
+ * Read the manufacturer/product/serial strings before the configuration
+ * descriptors, for devices that pick a mode depending on whether a string
+ * descriptor was the last descriptor read before SET_CONFIGURATION.
+ */
+#define USB_QUIRK_STRINGS_BEFORE_CONFIG		BIT(20)
+
 #endif /* __LINUX_USB_QUIRKS_H */
-- 
2.56.1

