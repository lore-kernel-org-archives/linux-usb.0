Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336871;
	b=zXftI0Ss8WNL1A0AaYS5D1hNUe5idWaZrp76KFEyZxQ/ub4hsdW+jnTtegj8xhBY97rS
	 ExUuvMwQOARtfEkgFrtFXgH8h/+yK46l1zGEmWLSGXo9Kf+R3MiCufzb+jtiE3/FouY5Z
	 xpmQnILS1wgbTaqkS/pTvv0n2mlktZRYlU9APKCiggXVB0reAxF3cH9GI/G3UXiD54Eyr
	 QNzjxp/OD+I1cv/3gt/9jcRlUqqcy7qZaP+R2MoHRWRX0giR6waO0uJeW2Uc928VKyoWA
	 S1NcZWAsWDRpPephqBZBXOTcKlIeHymGuw88HOd5FlQnSJsoRnCHXVLKYHN6/uolw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=h6NAhKkWY5r5UhnHi1lei5bOzu99+808Utgtx/ENn+A=;
	b=Kijx47/pe+hUlahtY2A0I4lqDVo+BF7kO07967lJrzM0bNU5U9qjvo97Ax9BUbgXi6Ec
	 nSL2S1ljzr/Sze12NH11WI3MoOhYgz59sajnowKzZms3fkRT0wlypfaOn0arA5qbnOUe4
	 D4NlymIM1ROkbiMGdrBW1+WmO1GZe66zs3VqAmGGL3c8OgsfN38veHWY7JF4nD78ScLmx
	 cJfOmWCIDlC9yXhj5GTVpOqKJJnj9wczSnUwxfdJKeWM4c/KcsacHc533hvlHnV5LrHx0
	 mEb/RN32W7fBwpcm91CZOdalH2Oxw8qaXMExmcLAdHTcgJpNEQd+3zFfGFnoAZ39dYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="rXBH3/cs";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13C54606A31A;
	Sun, 27 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rXBH3/cs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=h6NAhKkWY5r5UhnHi1lei5bOzu99+808Ut
	gtx/ENn+A=; b=rXBH3/csqYTSYWHP42F7SS+32fXJpw6W6tpL1fJ0eoz7bSKsd/
	XVRSeHRF3ELt6NBI02lAEktmp/eTGekA6yUfF22RtHhjMRds8BvTrbBC5CLbmWit
	HwvXsduwPKumbkv7PUp15bZqDVw6m4azGuozja9C6GTnssD7Y/JCLc8Fo=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXCC1ScTBreXWgAQ--.966S5;
	Sun, 27 Dec 2026 10:00:54 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	balbi@kernel.org,
	heikki.krogerus@linux.intel.com
Subject: [PATCH v18 3/3] usb: roles: add USB High Speed connector multiplexer driver
Date: Sun, 27 Dec 2026 10:00:50 +0800
Message-ID: <20261227020050.679134-4-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXCC1ScTBreXWgAQ--.966S5
X-Coremail-Antispam: 1UD129KBjvJXoW3CrWkWr13uFWrCF4Uuw1kGrg_yoWkArWDpF
	W5Way7WrWkXF43W3yxAF48Zw1a9an7GFW7GrWxW3WUGF9xu3ykXw18Ar98uFy5CrZ3GryY
	9a13G3yUCFW7J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU8xWrJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2su-KcOKQBYs7

Add a driver for a multiplexer that shares one High Speed D+/D- pair
between two USB connectors. It owns the mux, registers one role switch per
connector, and forwards the selected role to the USB controller's existing
role switch.

The controller is left on its normal single-role-switch path: switching
connectors with the same role only moves the mux and does not reinitialise
the controller.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 MAINTAINERS                    |   1 +
 drivers/usb/roles/Kconfig      |   9 +
 drivers/usb/roles/Makefile     |   1 +
 drivers/usb/roles/usb-hs-mux.c | 327 +++++++++++++++++++++++++++++++++
 4 files changed, 338 insertions(+)
 create mode 100644 drivers/usb/roles/usb-hs-mux.c

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and takes full responsibility for the content.

diff --git a/MAINTAINERS b/MAINTAINERS
index 5f6195165..20375df24 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29157,6 +29157,7 @@ M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
 L:	linux-usb@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
+F:	drivers/usb/roles/usb-hs-mux.c
 
 USB SUBSYSTEM
 M:	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
diff --git a/drivers/usb/roles/Kconfig b/drivers/usb/roles/Kconfig
index f8b31aa67..bf60bec4d 100644
--- a/drivers/usb/roles/Kconfig
+++ b/drivers/usb/roles/Kconfig
@@ -26,4 +26,13 @@ config USB_ROLES_INTEL_XHCI
 	  To compile the driver as a module, choose M here: the module will
 	  be called intel-xhci-usb-role-switch.
 
+config USB_HS_MUX
+	tristate "USB High Speed connector multiplexer"
+	depends on USB_ROLE_SWITCH && MULTIPLEXER
+	help
+	  Driver for a USB High Speed data-line multiplexer that selects which
+	  of two USB connectors is connected to one controller.  It exposes one
+	  role switch per connector and forwards the selected role to the USB
+	  controller's role switch.
+
 endif # USB_ROLE_SWITCH
diff --git a/drivers/usb/roles/Makefile b/drivers/usb/roles/Makefile
index 757a7d279..b504c827a 100644
--- a/drivers/usb/roles/Makefile
+++ b/drivers/usb/roles/Makefile
@@ -3,3 +3,4 @@
 obj-$(CONFIG_USB_ROLE_SWITCH)		+= roles.o
 roles-y					:= class.o
 obj-$(CONFIG_USB_ROLES_INTEL_XHCI)	+= intel-xhci-usb-role-switch.o
+obj-$(CONFIG_USB_HS_MUX)		+= usb-hs-mux.o
diff --git a/drivers/usb/roles/usb-hs-mux.c b/drivers/usb/roles/usb-hs-mux.c
new file mode 100644
index 000000000..32e90bb2a
--- /dev/null
+++ b/drivers/usb/roles/usb-hs-mux.c
@@ -0,0 +1,327 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * USB High Speed connector multiplexer
+ *
+ * Two USB connectors can share one High Speed D+/D- pair when a multiplexer
+ * selects which connector is connected to the controller.  This driver owns
+ * the multiplexer and exposes one USB role switch per connector to the
+ * connector drivers, forwarding the selected role to the USB controller's
+ * existing role switch.
+ *
+ * The controller does not need to know about the multiplexer or the second
+ * connector: it only receives role changes.
+ */
+
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/usb/role.h>
+#include <linux/mux/consumer.h>
+
+#define USB_HS_MUX_PORTS	2
+
+struct usb_hs_mux;
+
+struct usb_hs_mux_port {
+	struct usb_hs_mux	*parent;
+	struct usb_role_switch	*sw;
+	struct fwnode_handle	*fwnode;
+	unsigned int		state;
+	enum usb_role		role;
+	u64			seq;
+	unsigned int		errors;
+};
+
+struct usb_hs_mux {
+	struct device		*dev;
+	struct mux_control	*mux;
+	struct usb_role_switch	*ctrl_sw;
+
+	/* Serialises role requests and mux operations. */
+	struct mutex		lock;
+	/* Protects the per-port role/sequence bookkeeping. */
+	spinlock_t		state_lock;
+	bool			ready;
+
+	struct usb_hs_mux_port	ports[USB_HS_MUX_PORTS];
+	int			desired_port;
+	int			active_port;
+	u64			seq;
+};
+
+static int usb_hs_mux_pick(struct usb_hs_mux *mux)
+{
+	int sel = -1;
+	int i;
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (mux->ports[i].role == USB_ROLE_NONE)
+			continue;
+		if (sel < 0 || mux->ports[i].seq < mux->ports[sel].seq)
+			sel = i;
+	}
+
+	return sel < 0 ? mux->desired_port : sel;
+}
+
+static int usb_hs_mux_set_role(struct usb_role_switch *sw, enum usb_role role)
+{
+	struct usb_hs_mux_port *port = usb_role_switch_get_drvdata(sw);
+	struct usb_hs_mux *mux = port->parent;
+	unsigned long flags;
+	enum usb_role selected_role;
+	int selected;
+	int ret;
+
+	if (role > USB_ROLE_DEVICE)
+		return -EINVAL;
+
+	mutex_lock(&mux->lock);
+
+	if (!mux->ready) {
+		mutex_unlock(&mux->lock);
+		return -ENODEV;
+	}
+
+	spin_lock_irqsave(&mux->state_lock, flags);
+	if (port->role == USB_ROLE_NONE && role != USB_ROLE_NONE)
+		port->seq = ++mux->seq;
+	port->role = role;
+	selected = usb_hs_mux_pick(mux);
+	selected_role = selected < 0 ? USB_ROLE_NONE :
+			mux->ports[selected].role;
+	if (selected >= 0)
+		mux->desired_port = selected;
+	spin_unlock_irqrestore(&mux->state_lock, flags);
+
+	/*
+	 * Move the shared data path before handing the new role to the
+	 * controller, so the instance created for the new role sees the right
+	 * connector.  Deselect the old state first: the mux framework takes a
+	 * lock per selection and the previously selected state is still held
+	 * between switches.
+	 */
+	if (selected >= 0 && selected != mux->active_port) {
+		if (mux->active_port >= 0)
+			mux_control_deselect(mux->mux);
+
+		ret = mux_control_select(mux->mux, mux->ports[selected].state);
+		if (ret) {
+			dev_err_ratelimited(mux->dev,
+					    "failed to select connector %d: %d\n",
+					    selected, ret);
+			mux->ports[selected].errors++;
+			mux->active_port = -1;
+		} else {
+			mux->active_port = selected;
+		}
+	}
+
+	/*
+	 * The controller's role switch is asynchronous but idempotent for an
+	 * unchanged role: a same-role move of the data path only flips the mux
+	 * and does not reinitialise the controller.
+	 */
+	ret = usb_role_switch_set_role(mux->ctrl_sw, selected_role);
+	if (ret)
+		dev_err_ratelimited(mux->dev, "controller role switch failed: %d\n",
+				    ret);
+
+	mutex_unlock(&mux->lock);
+
+	return 0;
+}
+
+static enum usb_role usb_hs_mux_get_role(struct usb_role_switch *sw)
+{
+	struct usb_hs_mux_port *port = usb_role_switch_get_drvdata(sw);
+	struct usb_hs_mux *mux = port->parent;
+	unsigned long flags;
+	enum usb_role role;
+
+	spin_lock_irqsave(&mux->state_lock, flags);
+	role = port->role;
+	spin_unlock_irqrestore(&mux->state_lock, flags);
+
+	return role;
+}
+
+static void usb_hs_mux_cleanup(void *data)
+{
+	struct usb_hs_mux *mux = data;
+	int i;
+
+	mutex_lock(&mux->lock);
+	mux->ready = false;
+	mutex_unlock(&mux->lock);
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (mux->ports[i].sw)
+			usb_role_switch_unregister(mux->ports[i].sw);
+		mux->ports[i].sw = NULL;
+		if (mux->ports[i].fwnode)
+			fwnode_handle_put(mux->ports[i].fwnode);
+		mux->ports[i].fwnode = NULL;
+	}
+
+	if (mux->ctrl_sw) {
+		usb_role_switch_put(mux->ctrl_sw);
+		mux->ctrl_sw = NULL;
+	}
+
+	if (mux->active_port >= 0) {
+		mux_control_deselect(mux->mux);
+		mux->active_port = -1;
+	}
+}
+
+static int usb_hs_mux_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct usb_hs_mux *mux;
+	struct fwnode_handle *ctrl, *ep;
+	struct usb_role_switch_desc desc = {};
+	char name[64];
+	u32 state;
+	int ret, i;
+
+	mux = devm_kzalloc(dev, sizeof(*mux), GFP_KERNEL);
+	if (!mux)
+		return -ENOMEM;
+
+	mux->dev = dev;
+	mux->desired_port = 0;
+	mux->active_port = -1;
+	mutex_init(&mux->lock);
+	spin_lock_init(&mux->state_lock);
+
+	mux->mux = devm_mux_control_get(dev, NULL);
+	if (IS_ERR(mux->mux))
+		return dev_err_probe(dev, PTR_ERR(mux->mux),
+				     "failed to get mux controller\n");
+
+	if (mux_control_states(mux->mux) < USB_HS_MUX_PORTS)
+		return dev_err_probe(dev, -EINVAL,
+				     "mux controller has %d states, need %d\n",
+				     mux_control_states(mux->mux),
+				     USB_HS_MUX_PORTS);
+
+	ctrl = fwnode_find_reference(dev_fwnode(dev), "usb-controller", 0);
+	if (IS_ERR(ctrl))
+		return dev_err_probe(dev, PTR_ERR(ctrl),
+				     "failed to find USB controller\n");
+
+	mux->ctrl_sw = usb_role_switch_find_by_fwnode(ctrl);
+	fwnode_handle_put(ctrl);
+	if (!mux->ctrl_sw)
+		return -EPROBE_DEFER;
+
+	ret = devm_add_action_or_reset(dev, usb_hs_mux_cleanup, mux);
+	if (ret)
+		return ret;
+
+	fwnode_graph_for_each_endpoint(dev_fwnode(dev), ep) {
+		if (!fwnode_property_present(ep, "usb-role-switch"))
+			continue;
+
+		ret = fwnode_property_read_u32(ep, "mux-state", &state);
+		if (ret || state >= USB_HS_MUX_PORTS) {
+			ret = -EINVAL;
+			goto err;
+		}
+		if (mux->ports[state].fwnode) {
+			ret = -EINVAL;
+			goto err;
+		}
+
+		mux->ports[state].fwnode = fwnode_handle_get(ep);
+		mux->ports[state].state = state;
+		mux->ports[state].parent = mux;
+		mux->ports[state].role = USB_ROLE_NONE;
+	}
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (!mux->ports[i].fwnode) {
+			ret = -EINVAL;
+			goto err;
+		}
+	}
+
+	/*
+	 * Register both switches under the same lock that serialises role
+	 * requests, so a connector driver that finds one immediately cannot
+	 * call into us before both ports and the initial mux state are ready.
+	 */
+	mutex_lock(&mux->lock);
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		snprintf(name, sizeof(name), "%s-port%u", dev_name(dev), i);
+		desc.name = name;
+		desc.fwnode = mux->ports[i].fwnode;
+		desc.set = usb_hs_mux_set_role;
+		desc.get = usb_hs_mux_get_role;
+		desc.driver_data = &mux->ports[i];
+		mux->ports[i].sw = usb_role_switch_register(dev, &desc);
+		if (IS_ERR(mux->ports[i].sw)) {
+			ret = PTR_ERR(mux->ports[i].sw);
+			mux->ports[i].sw = NULL;
+			mutex_unlock(&mux->lock);
+			goto err;
+		}
+	}
+
+	/*
+	 * Start with connector 0 selected.  The mux state cannot be read back,
+	 * so the boot-time connector cannot be detected; the first role request
+	 * moves the mux if it comes from the other connector.
+	 */
+	ret = mux_control_select(mux->mux, 0);
+	if (ret) {
+		dev_err(dev, "failed to select initial connector: %d\n", ret);
+		mux->active_port = -1;
+	} else {
+		mux->active_port = 0;
+	}
+
+	mux->ready = true;
+	mutex_unlock(&mux->lock);
+
+	platform_set_drvdata(pdev, mux);
+
+	return 0;
+
+err:
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (mux->ports[i].fwnode)
+			fwnode_handle_put(mux->ports[i].fwnode);
+		mux->ports[i].fwnode = NULL;
+	}
+	return ret;
+}
+
+static void usb_hs_mux_remove(struct platform_device *pdev)
+{
+	/* cleanup runs through the devm action registered in probe */
+}
+
+static const struct of_device_id usb_hs_mux_of_match[] = {
+	{ .compatible = "usb-hs-mux" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, usb_hs_mux_of_match);
+
+static struct platform_driver usb_hs_mux_driver = {
+	.probe = usb_hs_mux_probe,
+	.remove = usb_hs_mux_remove,
+	.driver = {
+		.name = "usb-hs-mux",
+		.of_match_table = usb_hs_mux_of_match,
+	},
+};
+module_platform_driver(usb_hs_mux_driver);
+
+MODULE_DESCRIPTION("USB High Speed connector multiplexer driver");
+MODULE_LICENSE("GPL");

