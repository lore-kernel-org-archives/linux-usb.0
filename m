Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514964;
	b=JVBCmXzVfKgyGp7l3DszL/juskpjIuTIoUITBDwhXBWg9n6TYRMJ2WcAM5HRk0rqs5cB
	 AEiNypeK8NAZvkQpZW6TUfL1ACjNwfvwwIXvYowjeJu0ifyXXnVFQTx4GiBIpRNtERTkS
	 r5ogbqSEncErUmToD/HyO53DYD+gxjY6pWo22wP6dtET9/6FxyBYmUe4BhGelwn+AA2xx
	 AMkGs3HVBiCOxowH9/6/v0FBMyHRnOVmr7EAxBKjhx0S6BTkp9jMCQLctrYUELzL+V/pn
	 y8O5RB0crSrwH4r9kZhb5OKda6k/IUaXQoR8J9uZ2sk6M4Sdr8y6fskHnGkAIqeyi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=S5Ij9r2KfRmxh3Nl4H+/y9gYS8wKKb/wut60RAA9SD4=;
	b=iFw78/D0awKr4rMqzQS8EX4DYSw75fBEan0cShUqJurvTA5LjXx/evVveUCG4LcmRG76
	 vvJ4EVdGjHauRllYHqadICkL/o08wiy6uqRCY55ndiC1VbX6Y4U4gkINxQxSVFHGfL/TG
	 0Kvu+f43nDQERGT3dcFas0iW1p+alWHgY4gAnje+PxPBwfxtN6Vpy51J42vqRPYWqWHpI
	 Iwe77qkVv/s8jClwCuxjfHZzon2IzN8NEc9RWXjLa6gsM0CLcnChadpU64jT2WtKEll2u
	 lh1uWQ7Fh5OEg8jloGhVTGLLAxhLY9N9VHGoCM5N7ozd1CZPMgzBB7vMxW01qmTI/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=W9IoG9p+;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66E35606A683;
	Tue, 29 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E35606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=W9IoG9p+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=S5Ij9r2KfRmxh3Nl4H+/y9gYS8wKKb/wut
	60RAA9SD4=; b=W9IoG9p+BF1OA7GVtYxOH6N0afXgKq2DdKCvgPCcrPl+/6bxjH
	yN5AQ/6m2RsAn1fd2dIw5eG6WJTl9jVUbj0DCT7fir6mymcVFKTGCWSQl0EZuIL8
	vaeE7XPI1ZFvoRGyt1gZmQdSOcZbAjYoRyhTBNiRxGBnt6zDXgP/xKnAc=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_TEFKTNr7c2oAQ--.132S5;
	Tue, 29 Dec 2026 11:29:14 +0800 (CST)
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
Subject: [PATCH v19 3/3] usb: roles: add USB High Speed connector multiplexer driver
Date: Tue, 29 Dec 2026 11:29:08 +0800
Message-ID: <20261229032908.1239380-4-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_TEFKTNr7c2oAQ--.132S5
X-Coremail-Antispam: 1UD129KBjvJXoWfJFy5tF4UCF1fWF17ZFWxtFb_yoWktFWUpF
	W5Wa42grWUXF43W3yxAa1UZr4a9an3GFW7JrWxW3WxCF13uw4kXw18Cr98uFW5JryfXry5
	ZFsxW3y5CFW7X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUgUPiUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6iBKwAvsw

Two connectors share one D+/D- pair but report roles independently.
Register a role switch for each connector. The first active connector
keeps the mux until it disconnects.

Route the data lines before setting the controller's role. If the role
stays the same, switch only the mux.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 MAINTAINERS                    |   1 +
 drivers/usb/roles/Kconfig      |   9 +
 drivers/usb/roles/Makefile     |   1 +
 drivers/usb/roles/usb-hs-mux.c | 371 +++++++++++++++++++++++++++++++++
 4 files changed, 382 insertions(+)
 create mode 100644 drivers/usb/roles/usb-hs-mux.c

An AI coding assistant helped draft this patch and commit message.

diff --git a/MAINTAINERS b/MAINTAINERS
index d9d055441..476220ad3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29006,6 +29006,7 @@ M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
 L:	linux-usb@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
+F:	drivers/usb/roles/usb-hs-mux.c
 
 USB INTEL XHCI ROLE MUX DRIVER
 M:	Hans de Goede <hansg@kernel.org>
diff --git a/drivers/usb/roles/Kconfig b/drivers/usb/roles/Kconfig
index f8b31aa67..6db4369d9 100644
--- a/drivers/usb/roles/Kconfig
+++ b/drivers/usb/roles/Kconfig
@@ -26,4 +26,13 @@ config USB_ROLES_INTEL_XHCI
 	  To compile the driver as a module, choose M here: the module will
 	  be called intel-xhci-usb-role-switch.
 
+config USB_HS_MUX
+	tristate "USB High Speed connector multiplexer"
+	select MULTIPLEXER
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
index 000000000..0cfe6fe30
--- /dev/null
+++ b/drivers/usb/roles/usb-hs-mux.c
@@ -0,0 +1,371 @@
+// SPDX-License-Identifier: GPL-2.0
+/* USB High Speed connector multiplexer: one role switch per connector port. */
+
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/mutex.h>
+#include <linux/mux/consumer.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/usb/role.h>
+
+#define USB_HS_MUX_PORTS	2
+#define USB_HS_MUX_CTRL_PORT	2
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
+	enum usb_role		ctrl_role;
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
+	/* The port that went active first (smallest seq) keeps the mux. */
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
+static void usb_hs_mux_rollback(struct usb_hs_mux *mux,
+				struct usb_hs_mux_port *port,
+				enum usb_role old_role, u64 old_seq,
+				int old_desired, int old_active)
+{
+	unsigned long flags;
+
+	if (mux->active_port != old_active) {
+		if (mux->active_port >= 0)
+			mux_control_deselect(mux->mux);
+		mux->active_port = -1;
+		if (old_active >= 0 &&
+		    !mux_control_select(mux->mux,
+					mux->ports[old_active].state))
+			mux->active_port = old_active;
+	}
+
+	spin_lock_irqsave(&mux->state_lock, flags);
+	port->role = old_role;
+	port->seq = old_seq;
+	mux->desired_port = old_desired;
+	spin_unlock_irqrestore(&mux->state_lock, flags);
+}
+
+static int usb_hs_mux_set_role(struct usb_role_switch *sw, enum usb_role role)
+{
+	struct usb_hs_mux_port *port = usb_role_switch_get_drvdata(sw);
+	struct usb_hs_mux *mux = port->parent;
+	unsigned long flags;
+	enum usb_role old_role, selected_role;
+	u64 old_seq;
+	int old_desired, old_active;
+	int selected;
+	int ret;
+
+	if (role > USB_ROLE_DEVICE)
+		return -EINVAL;
+
+	/* Pairs the mux move with the controller role change below. */
+	mutex_lock(&mux->lock);
+
+	if (!mux->ready) {
+		mutex_unlock(&mux->lock);
+		return -ENODEV;
+	}
+
+	spin_lock_irqsave(&mux->state_lock, flags);
+	old_role = port->role;
+	old_seq = port->seq;
+	if (port->role == USB_ROLE_NONE && role != USB_ROLE_NONE)
+		port->seq = ++mux->seq;
+	port->role = role;
+	selected = usb_hs_mux_pick(mux);
+	selected_role = mux->ports[selected].role;
+	old_desired = mux->desired_port;
+	mux->desired_port = selected;
+	spin_unlock_irqrestore(&mux->state_lock, flags);
+
+	/* Move the data path before the role so a new role sees its connector. */
+	old_active = mux->active_port;
+	if (selected != mux->active_port) {
+		if (mux->active_port >= 0)
+			mux_control_deselect(mux->mux);
+		mux->active_port = -1;
+
+		ret = mux_control_select(mux->mux, mux->ports[selected].state);
+		if (ret) {
+			dev_err_ratelimited(mux->dev,
+					    "failed to select connector %d: %d\n",
+					    selected, ret);
+			usb_hs_mux_rollback(mux, port, old_role, old_seq,
+					    old_desired, old_active);
+			mutex_unlock(&mux->lock);
+			return ret;
+		}
+		mux->active_port = selected;
+	}
+
+	/* A same-role move only flips the mux, not the controller. */
+	if (selected_role != mux->ctrl_role) {
+		ret = usb_role_switch_set_role(mux->ctrl_sw, selected_role);
+		if (ret) {
+			dev_err_ratelimited(mux->dev,
+					    "controller role switch failed: %d\n",
+					    ret);
+			usb_hs_mux_rollback(mux, port, old_role, old_seq,
+					    old_desired, old_active);
+			mutex_unlock(&mux->lock);
+			return ret;
+		}
+		mux->ctrl_role = selected_role;
+	}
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
+	bool was_ready;
+	int i;
+
+	mutex_lock(&mux->lock);
+	was_ready = mux->ready;
+	mux->ready = false;
+	mutex_unlock(&mux->lock);
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (mux->ports[i].sw)
+			usb_role_switch_unregister(mux->ports[i].sw);
+		mux->ports[i].sw = NULL;
+	}
+
+	if (mux->ctrl_sw) {
+		mutex_lock(&mux->lock);
+		/* Only reset a controller role this driver took over. */
+		if (was_ready && mux->ctrl_role != USB_ROLE_NONE) {
+			usb_role_switch_set_role(mux->ctrl_sw, USB_ROLE_NONE);
+			mux->ctrl_role = USB_ROLE_NONE;
+		}
+		mutex_unlock(&mux->lock);
+		usb_role_switch_put(mux->ctrl_sw);
+		mux->ctrl_sw = NULL;
+	}
+
+	if (mux->active_port >= 0) {
+		mux_control_deselect(mux->mux);
+		mux->active_port = -1;
+	}
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		fwnode_handle_put(mux->ports[i].fwnode);
+		mux->ports[i].fwnode = NULL;
+	}
+}
+
+static int usb_hs_mux_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct usb_hs_mux *mux;
+	struct fwnode_handle *ctrl = NULL, *ep, *port;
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
+	mux->ctrl_role = USB_ROLE_NONE;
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
+				     "mux controller has %u states, need %d\n",
+				     mux_control_states(mux->mux),
+				     USB_HS_MUX_PORTS);
+
+	ret = devm_add_action_or_reset(dev, usb_hs_mux_cleanup, mux);
+	if (ret)
+		return ret;
+
+	ret = 0;
+	fwnode_graph_for_each_endpoint(dev_fwnode(dev), ep) {
+		port = fwnode_get_parent(ep);
+		if (!port || fwnode_property_read_u32(port, "reg", &state)) {
+			fwnode_handle_put(port);
+			ret = -EINVAL;
+			break;
+		}
+
+		if (state == USB_HS_MUX_CTRL_PORT) {
+			fwnode_handle_put(port);
+			if (ctrl) {
+				ret = -EINVAL;
+				break;
+			}
+			ctrl = fwnode_graph_get_remote_port_parent(ep);
+			if (!ctrl)
+				ret = -EINVAL;
+			if (ret)
+				break;
+		} else if (state < USB_HS_MUX_PORTS) {
+			if (mux->ports[state].fwnode) {
+				fwnode_handle_put(port);
+				ret = -EINVAL;
+				break;
+			}
+			mux->ports[state].fwnode = port;
+			mux->ports[state].state = state;
+			mux->ports[state].parent = mux;
+			mux->ports[state].role = USB_ROLE_NONE;
+		} else {
+			fwnode_handle_put(port);
+			ret = -EINVAL;
+			break;
+		}
+	}
+	if (ret) {
+		fwnode_handle_put(ep);
+		goto err;
+	}
+
+	if (!ctrl) {
+		ret = -EINVAL;
+		goto err;
+	}
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		if (!mux->ports[i].fwnode) {
+			ret = -EINVAL;
+			goto err;
+		}
+	}
+
+	if (!fwnode_device_is_available(ctrl)) {
+		fwnode_handle_put(ctrl);
+		return dev_err_probe(dev, -ENODEV, "USB controller is disabled\n");
+	}
+
+	mux->ctrl_sw = usb_role_switch_find_by_fwnode(ctrl);
+	fwnode_handle_put(ctrl);
+	ctrl = NULL;
+	if (!mux->ctrl_sw)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "USB controller role switch not registered yet\n");
+
+	/* Match the role the controller is already running. */
+	mux->ctrl_role = usb_role_switch_get_role(mux->ctrl_sw);
+
+	/* Hold the lock so a found switch cannot call in before both are ready. */
+	mutex_lock(&mux->lock);
+
+	for (i = 0; i < USB_HS_MUX_PORTS; i++) {
+		snprintf(name, sizeof(name), "%s-port%d", dev_name(dev), i);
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
+	/* Mux state cannot be read back, so start on connector 0. */
+	ret = mux_control_select(mux->mux, 0);
+	if (ret) {
+		mutex_unlock(&mux->lock);
+		return dev_err_probe(dev, ret,
+				     "failed to select initial connector\n");
+	}
+	mux->active_port = 0;
+
+	mux->ready = true;
+	mutex_unlock(&mux->lock);
+
+	return 0;
+
+err:
+	fwnode_handle_put(ctrl);
+	return ret;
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
+	.driver = {
+		.name = "usb-hs-mux",
+		.of_match_table = usb_hs_mux_of_match,
+	},
+};
+module_platform_driver(usb_hs_mux_driver);
+
+MODULE_DESCRIPTION("USB High Speed connector multiplexer driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

