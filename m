Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711456;
	b=RQ/HkZvDLIQx3PupywX8i9yV3AZWMg3Zyx1qHkAJVNnV1d0sfPbv0PyadgxwNa5Rif18
	 Uvd8MjkJB5l8UQ809mKyAB2LR/zksApDDHuDKPy00umtqsIzn2XOjEQ90DGilpreVoMAD
	 uZ5Bdc8sxPjmyJjuWgT3yL72PVp2Ntu0V8A1NY1iJkcCvfHuLSSezSfyldRxxFpDmGat0
	 6R0XxkUUy6lnonh3WBmaFWfeiDA18yuJkIaAkHklOkNh2IzniexmCl9GaQrzBsYFDz2hi
	 s7Ste7L3ENbEKzhEDz2jDCj/xwipqVWGkCjDbVKbZKBZ3TZTiQWXMb/7Coay80KTIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711456;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=A64c1VscK0/DcxGs0OoNFAQgOtvqacHTiMyS9EmxWeg=;
	b=J193CCc4HvlLGCNYRhfbZN3IdvQgU9UYfQWzXYUpUAgERn+AkUYZnmv+2ahoDYmboC0n
	 8FfXMlPHft1zGVF8ixuZSub65GiXvyyI4kHeN7cnv61cB0gx0PzexULG+6VqdDLmeJ92c
	 zKHr1w4be6iZQBvI18kUUV9/3DPeNMVkXAPgMIB2ED06/hH2o3aNbQQx/bvDiRXaCVFik
	 zMQ414P/ymbAyQdgdMf4b/bJlecVF8z/3rH/r3Sgq+ikoG0FFcPRqNmiN0b06WreiZivt
	 djjNqJEtcZJSiIXFflO+k4pH1OfcPn1luSgsX2UU27H4NVWaOx67Gxn/mM9brVwpFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=jzeP094p;
	arc=none smtp.remote-ip=57.103.77.212
Received: from outbound.st.icloud.com (st-2003a-snip4-1.eps.apple.com [57.103.77.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCBA606A68F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 10:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCBA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=jzeP094p
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 9353018002EF;
	Thu, 31 Dec 2026 10:04:14 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-ab6f-784c-b89c-97ade0f6582d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711455; x=1830247455; bh=A64c1VscK0/DcxGs0OoNFAQgOtvqacHTiMyS9EmxWeg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jzeP094pJumhrVl3J6hbY1RLiZtv/Mdbv1Q2hrebWSi/kiSodls9HICguqfqXoanYT6gIDZCSFVgxiWWqXT9t4Tv8P93U5jOkHahQrPE6MdMI0tV+SFqkMoXJy1MnGZXDa9r2QtmX+cnI1WvcOXK+GAOAfXwzhqtWBUuqO7XxbPxJsrf94MT/dyzDnExwGex0VTlFgagHsfFqLm328DyyNFejzsKlsGDEW5m9QQRm3+ecQ93ygQYqS0SUsMxCvfa3pxj7Q4CqekZzyA5NCncYdukUd0ZMzBMzj1w4joRxiGip6rjpmUIyJTHjHZ3z1YOKjaVj1zdPmWx09C/S2neuA==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id E429A1800221;
	Thu, 31 Dec 2026 10:04:12 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 5/7] usb: roles: add GPIO-controlled 2:1 USB HS switch driver
Date: Thu, 31 Dec 2026 02:03:11 -0800
Message-ID: <20261231100313.16933-6-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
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
X-Authority-Info-Out: v=2.4 cv=ZoB4uN7G c=1 sm=1 tr=0 ts=6b36289e
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=n4j2meYs4cM6Nswp5Wgl:22 a=v3ZZPjhaAAAA:8 a=OO13uy1CjyWykyq65cQA:9
X-Proofpoint-GUID: xv05tzX6DDNRxkCxw_B4xdDS54Oi7QzR
X-Proofpoint-ORIG-GUID: xv05tzX6DDNRxkCxw_B4xdDS54Oi7QzR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXyAXpQMTdHY30
 okHXTF2HlzthK6677oAvYkaUX+lseuY8BKQCqMPdDipGYXNP/wyllsAe7ASby22yldd9ZkKRW69
 qgDeHuT/BC0kx4pYl7AWwEySBZ5oDu8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX/Ubh5mffterv
 yek5M8Pdx/a/Szellx6/dHSts7vBNxIwlJPBRxgGPwu+TXP7WBaKxwygxwVImHo2oSU4hBM+GTc
 XmSXCGobRd0/27zMMR2xVUDzXhr91aGoDZmR5672e72CQ6icIzUxcigYOzgJDCbColp6u44wzRJ
 sZMXVNE7K6qjWwvU+hnFuIEGY2zJPEdDoFHdlzfrX5hHWn7Zh9YJIoIu6Uu+7zW7XxZv90DKSrT
 SCvmiYA5Lbh0zNv7Qqs3t9gtBtNjjn1Tgph+y4l1SBLa962Jb48oO68LVi7X3kRwpkyjCJnRi+B
 hNjTRpnVOZLVutlxJu4kGJO0Idx/Xr8CuCr6ZGz17Cw2hM+VV0jZoRBbMaEahE=
X-JNJ: AAAAAAAB10ztIjDYMj9m8ADswTa6GFXHskN6UvY5Y1sj6Kysgr49dh3FrAcMRBqcYfiG/P
 bni3k/KSvNeg1bhbo/SsqV8IofzOfnLXWqc0g4d+bPtAHvMVal7uVb5zfoRjLaBfvyIYNy
 L8/yW76I9WeMeGJNiZH+9S+w74DfRHLyDw0EqbIYT1NWPEn/LvYOrDYwJHdQK5I0H+OH61
 AH1vzaVSJLSHmKuTl3BAKuLbhcb7WCIjgvuP0KXSImdgUmkJ6faqxIl/w/0pZByiGqttAu
 2SW+OmtJbXp8KrBfJl6LirnX9Z7tCPpSuBG46DVQEAvLF7k/tzCgN68UNJGXFyzeZ2JmUz
 2KZshefZ58E4KmOtBxkcJKeUAmzWXMglceMj3T/SUtFsU/i29IpQSytpImF72PlsuC6b7b
 Ym3301p0pASsObbNM3KPDN1S99dBehZC0dCNHD/qDSPuLvBop2G9005tqfgRwhNzTZXY/b
 L2jhWjOgFerxEUqn2sh0kKIRCwIfF0CQw4wYBk829VHaQRPfet+9oTohFdnPRt7aKRDU6y
 5ZbdfwlM8FCKqYjxtFCsAqwlz/J+gkCyLlNG5zT8QkYAoL6gHrHvqt+yZ3A5eTLr6q6CRr
 8gVjFYq4mkUUBlczSBG60SaReVxrcMXPLKPXHva1vfIDMD5SxUt8JshuZm3SQCcsZiqRWY
 SQbZrnAw6fmKuucTwl5TXrdej/Rf+UdeaJZNno+TQtLfpBTDRlYYTOYYaF282KT+tvejVr
 s/uhOhVhlF42rDIQK0NHV+DeOecEPF3cqiQ7cZuNo++dEN0XRkbi63Ci5iOtjl1JZaXPaX
 D+dk8IhZItwEAm6ZvveVpE2WoCXG+yToW2ekNWZBok0OvsEsNMayf0k8PbSlt1kKews1Cs
 VPUqZzEfoqJmrABZE2L8oRh1UQyZzeW+QMb3lVxOAescu5xIBlf1bbFDa+VgeK7WqW/C5R
 DPk=

Add a generic driver for GPIO-controlled 2:1 USB 2.0 High-Speed analog
switches (such as the onsemi FSUSB30) sitting between a dual-role USB
controller and an external USB connector / alternate USB port.

The driver inspects port@1 (HSD1) and port@2 (HSD2) to determine which
channel connects to the external USB connector, defaults select-gpios to
the alternate channel when no role is active (USB_ROLE_NONE), switches to
the connector channel for USB_ROLE_HOST and USB_ROLE_DEVICE, and
synchronously relays role changes to the controller on port@0.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 drivers/usb/roles/Kconfig              |  12 ++
 drivers/usb/roles/Makefile             |   1 +
 drivers/usb/roles/gpio-usb-hs-switch.c | 204 +++++++++++++++++++++++++
 3 files changed, 217 insertions(+)
 create mode 100644 drivers/usb/roles/gpio-usb-hs-switch.c

diff --git a/drivers/usb/roles/Kconfig b/drivers/usb/roles/Kconfig
index f8b31aa67..a21376ec9 100644
--- a/drivers/usb/roles/Kconfig
+++ b/drivers/usb/roles/Kconfig
@@ -15,6 +15,18 @@ config USB_ROLE_SWITCH
 
 if USB_ROLE_SWITCH
 
+config USB_ROLES_GPIO_HS_SWITCH
+	tristate "GPIO-controlled 2:1 USB High-Speed switch"
+	depends on GPIOLIB || COMPILE_TEST
+	help
+	  Driver for GPIO-controlled 2:1 USB 2.0 High-Speed analog switches
+	  such as the onsemi FSUSB30, which multiplex a dual-role USB
+	  controller's HS D+/D- lines between a USB connector and an alternate
+	  USB port (such as an onboard USB hub) while relaying USB role changes.
+
+	  To compile the driver as a module, choose M here: the module will
+	  be called gpio-usb-hs-switch.
+
 config USB_ROLES_INTEL_XHCI
 	tristate "Intel XHCI USB Role Switch"
 	depends on ACPI && X86
diff --git a/drivers/usb/roles/Makefile b/drivers/usb/roles/Makefile
index 757a7d279..0a21e05c3 100644
--- a/drivers/usb/roles/Makefile
+++ b/drivers/usb/roles/Makefile
@@ -2,4 +2,5 @@
 
 obj-$(CONFIG_USB_ROLE_SWITCH)		+= roles.o
 roles-y					:= class.o
+obj-$(CONFIG_USB_ROLES_GPIO_HS_SWITCH)	+= gpio-usb-hs-switch.o
 obj-$(CONFIG_USB_ROLES_INTEL_XHCI)	+= intel-xhci-usb-role-switch.o
diff --git a/drivers/usb/roles/gpio-usb-hs-switch.c b/drivers/usb/roles/gpio-usb-hs-switch.c
new file mode 100644
index 000000000..b2e21273f
--- /dev/null
+++ b/drivers/usb/roles/gpio-usb-hs-switch.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * GPIO-controlled 2:1 USB High-Speed (USB 2.0) role-switch relay driver
+ *
+ * Supports 2:1 USB 2.0 analog switches such as the onsemi FSUSB30 that
+ * multiplex a dual-role USB controller's HS D+/D- lines between a USB
+ * connector and an alternate path (e.g. an onboard USB hub).
+ */
+
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regulator/consumer.h>
+#include <linux/usb/role.h>
+
+struct gpio_usb_hs_switch {
+	struct device *dev;
+	struct gpio_desc *enable_gpio;
+	struct gpio_desc *select_gpio;
+	struct usb_role_switch *role_sw;
+	struct usb_role_switch *parent_role_sw;
+	enum usb_role role;
+	bool connector_on_ch2;
+};
+
+static struct fwnode_handle *
+gpio_usb_hs_switch_get_remote(const struct fwnode_handle *fwnode, u32 port)
+{
+	struct fwnode_handle *ep __free(fwnode_handle) =
+		fwnode_graph_get_endpoint_by_id(fwnode, port, 0,
+						FWNODE_GRAPH_ENDPOINT_NEXT);
+	if (!ep)
+		return NULL;
+
+	return fwnode_graph_get_remote_port_parent(ep);
+}
+
+static bool gpio_usb_hs_switch_is_connector(const struct fwnode_handle *fwnode)
+{
+	return fwnode &&
+	       (fwnode_device_is_compatible(fwnode, "usb-c-connector") ||
+		fwnode_device_is_compatible(fwnode, "usb-b-connector"));
+}
+
+static int gpio_usb_hs_switch_parse_ports(struct gpio_usb_hs_switch *sw)
+{
+	struct fwnode_handle *fwnode = dev_fwnode(sw->dev);
+	struct fwnode_handle *ch1 __free(fwnode_handle) =
+		gpio_usb_hs_switch_get_remote(fwnode, 1);
+	struct fwnode_handle *ch2 __free(fwnode_handle) =
+		gpio_usb_hs_switch_get_remote(fwnode, 2);
+	bool ch1_con, ch2_con;
+
+	if (!ch1 && !ch2)
+		return dev_err_probe(sw->dev, -EINVAL,
+				     "neither port@1 nor port@2 is connected\n");
+
+	ch1_con = gpio_usb_hs_switch_is_connector(ch1);
+	ch2_con = gpio_usb_hs_switch_is_connector(ch2);
+	if (ch1_con && ch2_con)
+		return dev_err_probe(sw->dev, -EINVAL,
+				     "both switched ports cannot be connectors\n");
+
+	sw->connector_on_ch2 = ch2_con || (!ch1 && ch2);
+
+	return 0;
+}
+
+static void gpio_usb_hs_switch_select(struct gpio_usb_hs_switch *sw,
+				      enum usb_role role)
+{
+	bool select_ch2 = (role == USB_ROLE_NONE) ? !sw->connector_on_ch2
+						  : sw->connector_on_ch2;
+
+	gpiod_set_value_cansleep(sw->select_gpio, select_ch2);
+}
+
+static int gpio_usb_hs_switch_set(struct usb_role_switch *role_sw,
+				  enum usb_role role)
+{
+	struct gpio_usb_hs_switch *sw = usb_role_switch_get_drvdata(role_sw);
+	int ret;
+
+	gpio_usb_hs_switch_select(sw, role);
+
+	ret = usb_role_switch_set_role(sw->parent_role_sw, role);
+	if (ret) {
+		gpio_usb_hs_switch_select(sw, sw->role);
+		return ret;
+	}
+
+	sw->role = role;
+
+	return 0;
+}
+
+static void gpio_usb_hs_switch_disable(void *data)
+{
+	struct gpio_desc *enable_gpio = data;
+
+	gpiod_set_value_cansleep(enable_gpio, 0);
+}
+
+static void gpio_usb_hs_switch_put_parent(void *data)
+{
+	usb_role_switch_put(data);
+}
+
+static void gpio_usb_hs_switch_unregister(void *data)
+{
+	usb_role_switch_unregister(data);
+}
+
+static int gpio_usb_hs_switch_probe(struct platform_device *pdev)
+{
+	struct usb_role_switch_desc desc = { };
+	struct device *dev = &pdev->dev;
+	struct gpio_usb_hs_switch *sw;
+	enum gpiod_flags init_flags;
+	int ret;
+
+	sw = devm_kzalloc_obj(dev, *sw);
+	if (!sw)
+		return -ENOMEM;
+
+	sw->dev = dev;
+	sw->role = USB_ROLE_NONE;
+
+	ret = gpio_usb_hs_switch_parse_ports(sw);
+	if (ret)
+		return ret;
+
+	sw->parent_role_sw = usb_role_switch_get(dev);
+	if (IS_ERR(sw->parent_role_sw))
+		return dev_err_probe(dev, PTR_ERR(sw->parent_role_sw),
+				     "failed to get parent USB role switch\n");
+	if (!sw->parent_role_sw)
+		return dev_err_probe(dev, -ENODEV,
+				     "no parent USB role switch found\n");
+
+	ret = devm_add_action_or_reset(dev, gpio_usb_hs_switch_put_parent,
+				       sw->parent_role_sw);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable_optional(dev, "vcc");
+	if (ret < 0 && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to enable vcc supply\n");
+
+	init_flags = sw->connector_on_ch2 ? GPIOD_OUT_LOW : GPIOD_OUT_HIGH;
+	sw->select_gpio = devm_gpiod_get(dev, "select", init_flags);
+	if (IS_ERR(sw->select_gpio))
+		return dev_err_probe(dev, PTR_ERR(sw->select_gpio),
+				     "failed to get select GPIO\n");
+
+	sw->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_HIGH);
+	if (IS_ERR(sw->enable_gpio))
+		return dev_err_probe(dev, PTR_ERR(sw->enable_gpio),
+				     "failed to get enable GPIO\n");
+
+	if (sw->enable_gpio) {
+		ret = devm_add_action_or_reset(dev, gpio_usb_hs_switch_disable,
+					       sw->enable_gpio);
+		if (ret)
+			return ret;
+	}
+
+	desc.fwnode = dev_fwnode(dev);
+	desc.set = gpio_usb_hs_switch_set;
+	desc.driver_data = sw;
+	desc.allow_userspace_control = true;
+
+	sw->role_sw = usb_role_switch_register(dev, &desc);
+	if (IS_ERR(sw->role_sw))
+		return dev_err_probe(dev, PTR_ERR(sw->role_sw),
+				     "failed to register USB role switch\n");
+
+	return devm_add_action_or_reset(dev, gpio_usb_hs_switch_unregister,
+					sw->role_sw);
+}
+
+static const struct of_device_id gpio_usb_hs_switch_of_match[] = {
+	{ .compatible = "gpio-usb-hs-switch" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, gpio_usb_hs_switch_of_match);
+
+static struct platform_driver gpio_usb_hs_switch_driver = {
+	.probe = gpio_usb_hs_switch_probe,
+	.driver = {
+		.name = "gpio-usb-hs-switch",
+		.of_match_table = gpio_usb_hs_switch_of_match,
+	},
+};
+module_platform_driver(gpio_usb_hs_switch_driver);
+
+MODULE_AUTHOR("Yating Zhou <tingsyscl@icloud.com>");
+MODULE_DESCRIPTION("GPIO-controlled 2:1 USB High-Speed switch driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3

