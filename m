Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285729;
	b=0OjzIn0+TtrueLmshENofNoIVh7GE3aWUjPiomzjqN6Dym5+s7c+lRrKeeSZFJQJQHE6
	 JRne9CIgqRf22XybHw2oHz0ukV7OztKETgOndyOksyOuiOTLWHlqYoDdKhI8ZKk5ljzxi
	 TChDYOvlMWJB/aPvqKVw/ij+yB7nO7n3f2RxOktjgjymwiorxxmaF7k3l9HDt8Sko9OYI
	 +JwbvR7qTQaanAh3aiuxHTq4saQb+CwQ4m/nJbQWkLPUNVNQ6+rkQsw8BNUnaJALHEZ5n
	 hZ07F21PVGj1Ze98C3rlOZU1iZ5CuzaDS1ofHz8iMbz4MHh6oLnZgS1n9gKCmdZ76hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285729;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=UrDgClPFNzOTp+ySfOOQjo3L03aa38JLOu9q0IDR94Q=;
	b=QXsCbFysoOTR6n63zExkMYSYK7P/mWSTHaclYyZmX18uSlZNIc1ypixggweG4wqlpnHn
	 6b4HX6UPqKFi9Ya9fHVJwIK33tKk3Gbh7u/Mmzgs/gNn0SdiIW5jxeLZggYAtLJ7j2+0+
	 x3KyKdUcgGkqPCBqzFUw2KpFymG21RExjiAI2TW4dD/G9peOlDOp9XlEenJ63C+f6nYnn
	 76nWPGZMS/7kiJJZEpRJtSu7oeeVOo/4HFruuZDt84suZHO1fJRxlEWtieIeq2zwrbidj
	 TihtVmbBdxi/HWVo7LD/4Jwrm0neO/6V8hSfW8ZUcUqjcQbTeZZRT4RGUWDNlJ9d4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=LC+frJlV;
	arc=none smtp.remote-ip=217.74.67.75
Received: from smtpo75.interia.pl (smtpo75.interia.pl [217.74.67.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA9B606A335
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 08:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=LC+frJlV
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu,  3 Dec 2026 09:15:21 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: gregkh@linuxfoundation.org,
	bigeasy@linutronix.de,
	nab@linux-iscsi.org
Cc: Slawomir Stepien <sst@poczta.fm>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] usb: gadget: legacy: remove the tcm_usb_gadget (g_target) driver
Date: Thu,  3 Dec 2026 09:15:03 +0100
Message-ID: <20261203081505.1336691-2-sst@poczta.fm>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203081505.1336691-1-sst@poczta.fm>
References: <20261203081505.1336691-1-sst@poczta.fm>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1796285721; bh=UrDgClPFNzOTp+ySfOOQjo3L03aa38JLOu9q0IDR94Q=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=LC+frJlVe0ieqcUJzGTBAvWBbuLTmzKbz5uPR1XRG99s5XBRAOqS0f2UIyUoJx3/w
	 FU4y+eG3O1EocsehtA1JJ7Y2MtFb9j1iid3lnS8JjBG4VT0I94p4CzdPijIbeGQqAM
	 4X4qeTnybn9LtskApAaiBNGPVWpuWlYS+1h4J+70=

The legacy g_target driver (tcm_usb_gadget.ko) builds a fixed USB
gadget with a single TCM function. It obtains the function instance
programmatically and registers a composite driver whenever its TPG is
enabled.

The same gadget can be set up with the configfs TCM function
(CONFIG_USB_CONFIGFS_F_TCM), which has been available since v4.5. The
legacy driver has had no functional changes since then, and no
defconfig enables it.

Keeping it requires f_tcm to support a second, non-configfs way of
attaching a function instance: a dependent module pinned with
try_module_get()/module_put() while a TPG exists, and attach/detach
callbacks set by the legacy driver. Remove the driver so that f_tcm
can drop that code in the following patches.

The equivalent configfs setup is:

  cd /sys/kernel/config/usb_gadget
  mkdir g1 && cd g1
  echo 0x0525 > idVendor; echo 0xa4a5 > idProduct
  mkdir strings/0x409 configs/c.1 functions/tcm.0
  echo "Target Manufacturer" > strings/0x409/manufacturer
  echo "Target Product" > strings/0x409/product
  printf '%012d' 1 > strings/0x409/serialnumber
  echo 0xc0 > configs/c.1/bmAttributes
  ln -s functions/tcm.0 configs/c.1/

followed by creating and enabling the TPG under
/sys/kernel/config/target/usb_gadget/ as with g_target, and writing
the UDC name to UDC. Unlike g_target, re-enabling a disabled TPG does
not re-attach the gadget; UDC has to be written again.

Signed-off-by: Slawomir Stepien <sst@poczta.fm>
---
 drivers/usb/gadget/legacy/Kconfig          |  12 --
 drivers/usb/gadget/legacy/Makefile         |   2 -
 drivers/usb/gadget/legacy/tcm_usb_gadget.c | 173 ---------------------
 3 files changed, 187 deletions(-)
 delete mode 100644 drivers/usb/gadget/legacy/tcm_usb_gadget.c

diff --git a/drivers/usb/gadget/legacy/Kconfig b/drivers/usb/gadget/legacy/Kconfig
index 0a7b382fbe27..629d923bc01d 100644
--- a/drivers/usb/gadget/legacy/Kconfig
+++ b/drivers/usb/gadget/legacy/Kconfig
@@ -276,18 +276,6 @@ config USB_MASS_STORAGE
 	  Say "y" to link the driver statically, or "m" to build
 	  a dynamically linked module called "g_mass_storage".
 
-config USB_GADGET_TARGET
-	tristate "USB Gadget Target Fabric Module"
-	depends on TARGET_CORE
-	select USB_LIBCOMPOSITE
-	select USB_F_TCM
-	help
-	  This fabric is an USB gadget. Two USB protocols are supported that is
-	  BBB or BOT (Bulk Only Transport) and UAS (USB Attached SCSI). BOT is
-	  advertised on alternative interface 0 (primary) and UAS is on
-	  alternative interface 1. Both protocols can work on USB2.0 and USB3.0.
-	  UAS utilizes the USB 3.0 feature called streams support.
-
 config USB_G_SERIAL
 	tristate "Serial Gadget (with CDC ACM and CDC OBEX support)"
 	depends on TTY
diff --git a/drivers/usb/gadget/legacy/Makefile b/drivers/usb/gadget/legacy/Makefile
index 4d864bf82799..aa69a58fcd00 100644
--- a/drivers/usb/gadget/legacy/Makefile
+++ b/drivers/usb/gadget/legacy/Makefile
@@ -23,7 +23,6 @@ g_nokia-y			:= nokia.o
 g_webcam-y			:= webcam.o
 g_ncm-y				:= ncm.o
 g_acm_ms-y			:= acm_ms.o
-g_tcm_usb_gadget-y		:= tcm_usb_gadget.o
 
 obj-$(CONFIG_USB_ZERO)		+= g_zero.o
 obj-$(CONFIG_USB_AUDIO)		+= g_audio.o
@@ -42,5 +41,4 @@ obj-$(CONFIG_USB_G_NOKIA)	+= g_nokia.o
 obj-$(CONFIG_USB_G_WEBCAM)	+= g_webcam.o
 obj-$(CONFIG_USB_G_NCM)		+= g_ncm.o
 obj-$(CONFIG_USB_G_ACM_MS)	+= g_acm_ms.o
-obj-$(CONFIG_USB_GADGET_TARGET)	+= tcm_usb_gadget.o
 obj-$(CONFIG_USB_RAW_GADGET)	+= raw_gadget.o
diff --git a/drivers/usb/gadget/legacy/tcm_usb_gadget.c b/drivers/usb/gadget/legacy/tcm_usb_gadget.c
deleted file mode 100644
index fc1e06246d9d..000000000000
--- a/drivers/usb/gadget/legacy/tcm_usb_gadget.c
+++ /dev/null
@@ -1,173 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* Target based USB-Gadget
- *
- * UAS protocol handling, target callbacks, configfs handling,
- * BBB (USB Mass Storage Class Bulk-Only (BBB) and Transport protocol handling.
- *
- * Author: Sebastian Andrzej Siewior <bigeasy at linutronix dot de>
- */
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/types.h>
-#include <linux/string.h>
-#include <linux/configfs.h>
-#include <linux/ctype.h>
-#include <linux/usb/ch9.h>
-#include <linux/usb/composite.h>
-#include <linux/usb/gadget.h>
-#include <linux/usb/storage.h>
-#include <scsi/scsi_tcq.h>
-#include <target/target_core_base.h>
-#include <target/target_core_fabric.h>
-#include <linux/unaligned.h>
-
-#include "u_tcm.h"
-
-USB_GADGET_COMPOSITE_OPTIONS();
-
-#define UAS_VENDOR_ID	0x0525	/* NetChip */
-#define UAS_PRODUCT_ID	0xa4a5	/* Linux-USB File-backed Storage Gadget */
-
-static struct usb_device_descriptor usbg_device_desc = {
-	.bLength =		sizeof(usbg_device_desc),
-	.bDescriptorType =	USB_DT_DEVICE,
-	/* .bcdUSB = DYNAMIC */
-	.bDeviceClass =		USB_CLASS_PER_INTERFACE,
-	.idVendor =		cpu_to_le16(UAS_VENDOR_ID),
-	.idProduct =		cpu_to_le16(UAS_PRODUCT_ID),
-	.bNumConfigurations =   1,
-};
-
-#define USB_G_STR_CONFIG USB_GADGET_FIRST_AVAIL_IDX
-
-static struct usb_string	usbg_us_strings[] = {
-	[USB_GADGET_MANUFACTURER_IDX].s	= "Target Manufacturer",
-	[USB_GADGET_PRODUCT_IDX].s	= "Target Product",
-	[USB_GADGET_SERIAL_IDX].s	= "000000000001",
-	[USB_G_STR_CONFIG].s		= "default config",
-	{ },
-};
-
-static struct usb_gadget_strings usbg_stringtab = {
-	.language = 0x0409,
-	.strings = usbg_us_strings,
-};
-
-static struct usb_gadget_strings *usbg_strings[] = {
-	&usbg_stringtab,
-	NULL,
-};
-
-static struct usb_function_instance *fi_tcm;
-static struct usb_function *f_tcm;
-
-static int guas_unbind(struct usb_composite_dev *cdev)
-{
-	if (!IS_ERR_OR_NULL(f_tcm))
-		usb_put_function(f_tcm);
-
-	return 0;
-}
-
-static int tcm_do_config(struct usb_configuration *c)
-{
-	int status;
-
-	f_tcm = usb_get_function(fi_tcm);
-	if (IS_ERR(f_tcm))
-		return PTR_ERR(f_tcm);
-
-	status = usb_add_function(c, f_tcm);
-	if (status < 0) {
-		usb_put_function(f_tcm);
-		return status;
-	}
-
-	return 0;
-}
-
-static struct usb_configuration usbg_config_driver = {
-	.label                  = "Linux Target",
-	.bConfigurationValue    = 1,
-	.bmAttributes           = USB_CONFIG_ATT_SELFPOWER,
-};
-
-static int usbg_attach(struct usb_function_instance *f);
-static void usbg_detach(struct usb_function_instance *f);
-
-static int usb_target_bind(struct usb_composite_dev *cdev)
-{
-	int ret;
-
-	ret = usb_string_ids_tab(cdev, usbg_us_strings);
-	if (ret)
-		return ret;
-
-	usbg_device_desc.iManufacturer =
-		usbg_us_strings[USB_GADGET_MANUFACTURER_IDX].id;
-	usbg_device_desc.iProduct = usbg_us_strings[USB_GADGET_PRODUCT_IDX].id;
-	usbg_device_desc.iSerialNumber =
-		usbg_us_strings[USB_GADGET_SERIAL_IDX].id;
-	usbg_config_driver.iConfiguration =
-		usbg_us_strings[USB_G_STR_CONFIG].id;
-
-	ret = usb_add_config(cdev, &usbg_config_driver, tcm_do_config);
-	if (ret)
-		return ret;
-	usb_composite_overwrite_options(cdev, &coverwrite);
-	return 0;
-}
-
-static struct usb_composite_driver usbg_driver = {
-	.name           = "g_target",
-	.dev            = &usbg_device_desc,
-	.strings        = usbg_strings,
-	.max_speed      = USB_SPEED_SUPER,
-	.bind		= usb_target_bind,
-	.unbind         = guas_unbind,
-};
-
-static int usbg_attach(struct usb_function_instance *f)
-{
-	return usb_composite_probe(&usbg_driver);
-}
-
-static void usbg_detach(struct usb_function_instance *f)
-{
-	usb_composite_unregister(&usbg_driver);
-}
-
-static int __init usb_target_gadget_init(void)
-{
-	struct f_tcm_opts *tcm_opts;
-
-	fi_tcm = usb_get_function_instance("tcm");
-	if (IS_ERR(fi_tcm))
-		return PTR_ERR(fi_tcm);
-
-	tcm_opts = container_of(fi_tcm, struct f_tcm_opts, func_inst);
-	mutex_lock(&tcm_opts->dep_lock);
-	tcm_opts->tcm_register_callback = usbg_attach;
-	tcm_opts->tcm_unregister_callback = usbg_detach;
-	tcm_opts->dependent = THIS_MODULE;
-	tcm_opts->can_attach = true;
-	tcm_opts->has_dep = true;
-	mutex_unlock(&tcm_opts->dep_lock);
-
-	fi_tcm->set_inst_name(fi_tcm, "tcm-legacy");
-
-	return 0;
-}
-module_init(usb_target_gadget_init);
-
-static void __exit usb_target_gadget_exit(void)
-{
-	if (!IS_ERR_OR_NULL(fi_tcm))
-		usb_put_function_instance(fi_tcm);
-
-}
-module_exit(usb_target_gadget_exit);
-
-MODULE_AUTHOR("Sebastian Andrzej Siewior <bigeasy@linutronix.de>");
-MODULE_DESCRIPTION("usb-gadget fabric");
-MODULE_LICENSE("GPL v2");
-- 
2.56.1

