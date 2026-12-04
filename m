Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352813;
	b=xJJDHc8LUKFhXZ8Vr0lG90wDeLG98nduE0xDyEoS36RZ/zZxDbnrlsFcJm7GPrmbfJoa
	 jqGEeIYaNe+uT5bkX9Z473eNAU1oNcDv0YgbOjWrQkTunOBXNDA047MUhOLdgzbDb2ri2
	 EYBBSqryXLPCm3a0IvbCzHtaoGRdgdIvzfW4vjqg/1z9Odk+IRRrfQajvmeb1Js+uaS/q
	 qqHy9SrdEPMiqs3m7BmAPTBRx6r5jttP//q8qBnHKk9LqkjWZWvJpEieUqby37c0dfSYK
	 wBXD+gB2BACsDbtfxfuFlDVdanYAG6uyvOue1XxrwCSXReK+fE3+n30jPXU9M2erm4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
	b=fOiDi26f4lhc/+Q05oE66aZHldTFCTKcUHxkDOiZOsdPjZBtRaF9/Zqgmu1R2nYlx6pS
	 mPz5gLgLrcQEBq49jGpbENKZUaRYzYeDxy/+GAzZSdWFnp0nKgwfsbeovdC7nnlAioxNP
	 DGa/YYSJzOemKyPk3CmOK41KkpDeKqm5VKWMt8XXyM9hK5b5GOQG7iRxwEFLEDluj2oyu
	 JRAFZaCbBYRQUPoslTPkcXMXU6TOe97uPlkCkb9lstbXeJ9WAwSbwMTG42g/yL8MlZLNt
	 9ST3AFLV5vHJ+UbdMjLfmUMfRjPZR1fmzTCQULx/aHiCh2hqrx6bqak9VhTtJrAW6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UaBycRn2;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2352C606A330
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2352C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UaBycRn2
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso334117a91.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 18:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352812; x=1796957612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
        b=UaBycRn2pq3wvGCXoCulHFzNS6JAFPTUeeqZ4iS842QxNV1jT1o5CIzGINHELK7hTZ
         yCdb3YjAa/NID2CZfCCqOl0Cliy0kuW7mhx39kgbfG4UIEUqu6haFn/OLxDjdWLBF+MB
         vcPnDccMvRnEIH55RFgrIP46O3VNgJSKBM2nY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352812; x=1796957612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+gASP8T47BuCl/b95EldwkjjZoBClaIs5avCLWlnhE=;
        b=AhVH9C3XsKm8NlaIHsn0N+NNuNOS3PV/m40NgJuD3gPYto/y9t3oMXcdd6a7o/8reb
         7HOKKbarxichh0jkG5Qhnf0B8nydaQfXGnp0EflDmJN/OajImHQ06eqa0zz6JfwZSBjh
         KAp1XUBCgu/Tan7WSgtgQgKF6fSi62w9NrIFVCLtyx2d4olTfsWfVbQd6OTXSpdx2A+L
         R4NsKAlaeYmEcGHmp6j0rvAxsp7x5QytC1Qpda6S+tkDY07qmmmGodjKZbEzI2IDp5Jq
         TR5YdtJQQcVdBOfquUdW6gBmn0D5PQqD/Kk0uHnfyQ1hDuFVMPv65OQ460HKMQySUuld
         kKZw==
X-Forwarded-Encrypted: i=1; AL+hErGlVxiwAeoVDBE612y0eE5Yd8Y3GxM6NENBFQX3XgwlZ4hLPN7KMFb+VBusoePSCoxW19FKGBHCnUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sAymJaqDBc0VDqW7NbaIY4b9cpuxSZzvDpEx06iM3vu+Wmgs1
	AqoLe7UVgyXLoiUI+1lD05b8FNy/F9xyS3fIHTp0+5eJS8rR5+LsAx+4J1QAqBjW1g==
X-Gm-Gg: AZFdTZfKi3TvKXbCwdfOSK2M2Ql0mibot8gLzadJvGUc+aZ/z3wpHeuQKW6fhA5jWyJ
	k+Kfb54YR+ZD9zvdNd4uCR0Si6QIyRfBxui469r5MMddOWmRJ8/iKUubJseHEJJNTU6zlHMyjCq
	C4udeMvZY7nNfYD+mnKICUd5Qc+9rcSYieW9qUbvyk4oKgf0cAhA6WPK8/37g/5S4eN9rajxkGz
	b2oTYA8KOUME9hvlKC41Ps+P43gIGXW85Coz9klusi5pks/QCcknI+7EqRj/hhTJve1pXuBW95E
	/pProXVUjY1zY2ursiiXPbTjNbLNlkSFeHAxxyPqnPlWWQdU9a2/jk5K+HYBbojt+o02OloYU8h
	K9YpXVTIdhaWyr0vyEM09BIUYrOr4VdkiRXXFoLeMKxWS/OhCdL2+eId6+bAIboXiFHL1oJYxeW
	IqaKgkZcbeYDf678LoXOIAg9E54+8tS4dC27eIkJ9TW6BXv7WNtNaHBv7uJEDG3O5aJ4Q2CcJRm
	IVjy70c51Xi8I8PH+X6ddTo533SKOk+eU6KbGOsrkd8D7OEscjakY1Gn9rfm7/Z5/r1CqTdvpGY
	XGZWv/Zv2mQLgkaemaNWynbK+07paORXeEmaCXu4vLFEWr5F8oNXNLa8Fs0=
X-Received: by 2002:a17:90b:5242:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b5e0697a0fmr515079a91.45.1796352812278;
        Thu, 03 Dec 2026 18:53:32 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de13391da3sm529578b3a.43.2026.12.03.18.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:31 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Johan Hovold <johan@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH 4/4] usb: of: Check compatible string of device node
Date: Fri,  4 Dec 2026 10:52:42 +0800
Message-ID: <20261204025243.807657-5-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204025243.807657-1-wenst@chromium.org>
References: <20261204025243.807657-1-wenst@chromium.org>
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

Currently the USB core finds and associates a device node for a USB
device solely based on the USB hub's downstream port number. There is
no check if the compatible string is a USB one, or if it matches the
vendor and product ID from the USB descriptor.

Check the compatible string of each new USB device and warn if there
is a mismatch. This is done immediately after the USB device IDs are
announced. This should help folks working with onboard USB devices trying
to figure out power sequencing races due to incorrect port assignments.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/core/hub.c |  3 +++
 drivers/usb/core/of.c  | 46 ++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/core/usb.h |  8 ++++++++
 3 files changed, 57 insertions(+)

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index ceb57009af07..bb89fb86daf5 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -2666,6 +2666,9 @@ int usb_new_device(struct usb_device *udev)
 	/* Announce the device identity */
 	announce_device_ids(udev);
 
+	/* Check if associated device node is compatible */
+	usb_of_check_device_compatible(udev);
+
 	/* Tell the runtime-PM framework the device is active */
 	pm_runtime_set_active(&udev->dev);
 	pm_runtime_get_noresume(&udev->dev);
diff --git a/drivers/usb/core/of.c b/drivers/usb/core/of.c
index 47e5428fc8d4..5e10841eb093 100644
--- a/drivers/usb/core/of.c
+++ b/drivers/usb/core/of.c
@@ -7,12 +7,19 @@
  * Copyright (C) 2017 Johan Hovold <johan@kernel.org>
  */
 
+#include <linux/dev_printk.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
+#include <linux/sprintf.h>
+#include <linux/types.h>
 #include <linux/usb.h>
 #include <linux/usb/hcd.h>
 #include <linux/usb/of.h>
 
+#include <asm/byteorder.h>
+
+#include "usb.h"
+
 static int usb_of_find_raw_port(struct usb_device *hub, int port1)
 {
 	if (!hub->parent)
@@ -211,3 +218,42 @@ usb_of_get_interface_node(struct usb_device *udev, u8 config, u8 ifnum)
 	return NULL;
 }
 EXPORT_SYMBOL_GPL(usb_of_get_interface_node);
+
+/**
+ * usb_of_check_device_compatible() - check USB device node compatible string
+ * @udev: USB device
+ *
+ * Check if the device node associated with @udev has the correct compatible.
+ */
+void usb_of_check_device_compatible(struct usb_device *udev)
+{
+	struct device_node *np = udev->dev.of_node;
+	u16 vid, pid;
+	char buf[20];
+
+	/* root hubs use the host controller's node and don't have USB compatibles */
+	if (!udev->parent)
+		return;
+
+	if (!np)
+		return;
+
+	/* compatible string is not required */
+	if (!of_property_present(np, "compatible"))
+		return;
+
+	vid = le16_to_cpu(udev->descriptor.idVendor);
+	pid = le16_to_cpu(udev->descriptor.idProduct);
+
+	snprintf(buf, sizeof(buf), "usb%x,%x", vid, pid);
+	if (of_device_is_compatible(np, buf))
+		return;
+
+	/* binding says leading zeros must be suppressed, but some made it in. */
+	snprintf(buf, sizeof(buf), "usb%04x,%04x", vid, pid);
+	if (of_device_is_compatible(np, buf))
+		return;
+
+	dev_warn(&udev->dev, "%pOF: compatible string does not match expected usb%x,%x\n",
+		 np, vid, pid);
+}
diff --git a/drivers/usb/core/usb.h b/drivers/usb/core/usb.h
index 0601460c0e72..68554432c516 100644
--- a/drivers/usb/core/usb.h
+++ b/drivers/usb/core/usb.h
@@ -218,3 +218,11 @@ static inline void usb_acpi_unregister(void) { };
 static inline int usb_acpi_port_prr_reset(struct usb_device *hdev,
 					  int port1) { return -ENODEV; }
 #endif
+
+#ifdef CONFIG_OF
+void usb_of_check_device_compatible(struct usb_device *udev);
+#else
+static inline void usb_of_check_device_compatible(struct usb_device *udev)
+{
+}
+#endif
-- 
2.56.1.915.g69d5ec7298-goog

