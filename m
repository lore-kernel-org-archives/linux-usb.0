Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001980;
	b=GBXkV3Pt62ivJscL7W/7Pw2ZvpWH4k5uu58uKJKyARag8dsF3RGwIrKCk7U2qB63V7Cf
	 ohmQtNuoq3O34LvQw6Aey+GMeRKTqL6dMxXr18P62rAx/FukovP2kmvkhZPW/dvRDtNJS
	 +jnN4+kyNrm0P4G+oOTIGHsDzrH/KIeEkSxAjk2keT0CsqLhN3+KZx8Ro+NGy3YqsaHLl
	 vZgFVyPOsH5ECNYkPpQt//sqYoiwsx88RxeWU3zMDes1z2pZmlVi85UBaqk3q9Q329iOa
	 lmBABKPyM8GbfYKMTVQ5n3Fp6qDLPisrT/5Qgk0WHTlHRJoOhnTarxBmGbPVBTa4PKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001980;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2WgQ3d8yFVP9KwbsKOTHrK8LP4+Cln181PqrMr3b1Fo=;
	b=UVvp2LCs0gBbFTlLO2Uym09dzA7e/riO5ulwPrTfT8ShvdrbRrAKJ3T6F6WqQsSy8vJE
	 j5XNTynySIoJmx6F+XT8aoPQdDSB3evx3BtRs66/4IAC9hz0hmJjghYFXrOy8wK5SeRwo
	 qXYCePNbq5kfcIV/v1tzlcyvPu2UKMP3cUHQnaPofNffRSkg/PKWxhebRkdXyU1Sc8jFC
	 BmGbQJdi9EdJYFEqS8kdQ9FVll/UbD3LIYucndlhGecRB0CefMQK+Ku6gF1VkF0h9pXbC
	 iYG4ia8rI6GlSeRyiXrWvW303tEvgYzUZSJhUcWqG7LkqBOhN5sOjNR7/uhWJxHmR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=uaVBZnun;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6945606A327;
	Mon, 30 Nov 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6945606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=uaVBZnun
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=2WgQ3d8yFVP9KwbsKOTHrK8LP4+Cln181P
	qrMr3b1Fo=; b=uaVBZnuntrQU747of3ovc0P/sSOG7uGvEfosMKdKL92fqFvDYQ
	+QA0OyUWc2M6WqTkaRpbsIu5F6NkDvWxOxX2oPLUKHtJX8ckNhaXWxF9I2BYTKCN
	diDC3KOrpawG5TZqiPvz5PXvhKG9G/eKGMII12xAFPIwukz/+GfuU2wyw=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnqDyr0Axrb4MOAQ--.1468S5;
	Mon, 30 Nov 2026 09:26:06 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v17 3/3] usb: dwc3: select the shared HS data bus with a mux controller
Date: Mon, 30 Nov 2026 09:26:03 +0800
Message-ID: <20261130012603.189458-4-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAnqDyr0Axrb4MOAQ--.1468S5
X-Coremail-Antispam: 1UD129KBjvAXoWfCw1xZrWDCr1xAFyfWFWkXrb_yoW5JF45Wo
	WfX3ykZw48KryrWr95CFn7Jry09a92kry7Ar1rZrsrZF1UXrWrK3srGF40qFW3JF4a9r15
	XayxJrsYgFWIyr95n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYt7k0a2IF6w4kM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_JrWl82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07b5bytUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAAVsN

Two connectors can share one High Speed D+/D- pair only if a multiplexer
selects which receptacle drives the controller, and that selection has to
follow the USB mode: leaving it to a board level GPIO means the controller
can end up driving the data lines of the connector that is not in use, and
a host or gadget instance cannot be torn down while its own lines are still
selected.

A mux controller cannot be read back, so the connector in use at boot
cannot be detected: the first mode request claims the mux for state 0
instead.  A move of the data path to the other connector is a mode
switch even when the role does not change, which is why it goes through
the same worker.

mux_control_select() sleeps while waiting for the controller and
mux_control_deselect() may sleep as well, so both are only called from
__dwc3_set_mode() on system_freezable_wq and from dwc3_drd_exit() after the
mode work has been drained; the role-switch set() callback keeps recording
the request and never touches the mux.  The mux stays selected between
switches, since the controller always drives exactly one of the two
connectors, and it is deselected on unbind.  The arbitration,
publication ordering and teardown rules of the per-connector role switches
are unchanged.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/usb/dwc3/core.c    | 116 ++++++++++++-
 drivers/usb/dwc3/core.h    |  43 +++++
 drivers/usb/dwc3/debugfs.c |   4 +
 drivers/usb/dwc3/drd.c     | 329 ++++++++++++++++++++++++++++++++++++-
 4 files changed, 489 insertions(+), 3 deletions(-)

Changes since v16

Rebase only, onto v7.4-rc5 (fe6ff8d5d675).  The window reworked the dwc3
gadget side (Thinh Nguyen's End Transfer series: DWC3_EP_PENDING_NOOP_START,
dwc3_remove_requests() grown a "bool interrupt" argument) and moved extcon
out of the dwc3-qcom glue.  Within the files this patch touches, v7.4-rc5
differs from the v7.4-rc3 base of v16 by three isolated lines, none of
them inside or interacting with a hunk of this patch: mutex_init(&dwc->
connect_mutex) in core.c, and the DWC3_EP_PENDING_NOOP_START definition
plus the dwc3_remove_requests() declaration in core.h.  drd.c and
debugfs.c are byte-identical to the v7.4-rc3 base.  The "diff --git"
section is unchanged from v16 and applies with no fuzz; the four core.h
hunks land one line lower than in v16 because the End Transfer series
added a line above them.  This series does not call dwc3_remove_requests()
and does not touch connect_mutex.  The series is regenerated as a whole,
so the AI-assistance disclosure paragraph that the v16 cover letter
promised back into every patch is below.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index f4aa6a01e500..dc88c3e97e4d 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -21,6 +21,7 @@
 #include <linux/io.h>
 #include <linux/list.h>
 #include <linux/delay.h>
+#include <linux/mux/consumer.h>
 #include <linux/dma-mapping.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
@@ -165,7 +166,11 @@ EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
 static void __dwc3_set_mode(struct work_struct *work)
 {
 	struct dwc3 *dwc = work_to_dwc(work);
+	struct dwc3_role_mux *mux = dwc->role_mux;
 	unsigned long flags;
+	bool pending, port_switch;
+	int mux_port = 0;
+	int active_port = -1;
 	int ret;
 	u32 reg;
 	u32 desired_dr_role;
@@ -174,6 +179,10 @@ static void __dwc3_set_mode(struct work_struct *work)
 	mutex_lock(&dwc->mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
 	desired_dr_role = dwc->desired_dr_role;
+	if (mux) {
+		mux_port = mux->desired_port;
+		active_port = mux->active_port;
+	}
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
 	pm_runtime_get_sync(dwc->dev);
@@ -184,7 +193,14 @@ static void __dwc3_set_mode(struct work_struct *work)
 	if (!desired_dr_role)
 		goto out;
 
-	if (desired_dr_role == dwc->current_dr_role)
+	/*
+	 * Moving the shared data path to the other connector is a mode switch even
+	 * when the role does not change: the running host or gadget instance has to
+	 * be torn down while its own data lines are still selected.
+	 */
+	port_switch = mux && mux_port != active_port;
+
+	if (desired_dr_role == dwc->current_dr_role && !port_switch)
 		goto out;
 
 	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
@@ -233,8 +249,60 @@ static void __dwc3_set_mode(struct work_struct *work)
 		dwc3_writel(dwc, DWC3_GCTL, reg);
 	}
 
+	/*
+	 * The previous host or gadget instance has been torn down above, so the
+	 * shared High Speed data path can now be moved to the requesting
+	 * connector.  A failure here must not abort the mode change half-way:
+	 * the controller would be left with a torn-down role and a stale
+	 * current_dr_role, which the next request would tear down a second time.
+	 */
+	if (port_switch) {
+		/*
+		 * mux_control_select() sleeps while waiting for the controller, so
+		 * the switch is only done here, in the mode worker.  The mux is kept
+		 * selected between switches: dwc3 is its only consumer and always
+		 * drives one of the two connectors.
+		 *
+		 * Only deselect a mux that is actually selected: active_port is -1
+		 * before the first selection and after a failed one, and deselecting
+		 * an unselected mux would release a semaphore that was never taken.
+		 */
+		if (active_port >= 0)
+			mux_control_deselect(mux->ctrl);
+		ret = mux_control_select(mux->ctrl, mux_port);
+		if (ret)
+			dev_err_ratelimited(dwc->dev,
+					    "failed to select USB port %d: %d\n",
+					    mux_port, ret);
+
+		spin_lock_irqsave(&dwc->lock, flags);
+		if (ret) {
+			mux->ports[mux_port].errors++;
+			/*
+			 * No port owns the mux any more: the previous one has been
+			 * deselected above and the new one could not be selected.
+			 * Keeping the old index would make the next request skip
+			 * the select and drive a connector that is not connected.
+			 */
+			mux->active_port = -1;
+		} else {
+			mux->active_port = mux_port;
+		}
+		spin_unlock_irqrestore(&dwc->lock, flags);
+	}
+
 	spin_lock_irqsave(&dwc->lock, flags);
 
+	/*
+	 * dwc3_set_prtcap() only clears GUSB3PIPECTL.SUSPENDENABLE and
+	 * GUSB2PHYCFG.SUSPHY when PRTCAP actually changes, but a same-role port
+	 * switch reinitialises the controller too and must start from the same
+	 * state: the instance created below would otherwise inherit the SUSPHY
+	 * setting of the one torn down above.
+	 */
+	if (port_switch)
+		dwc3_enable_susphy(dwc, false);
+
 	dwc3_set_prtcap(dwc, desired_dr_role, false);
 
 	spin_unlock_irqrestore(&dwc->lock, flags);
@@ -283,24 +351,68 @@ static void __dwc3_set_mode(struct work_struct *work)
 	}
 
 out:
+	/*
+	 * A request that arrived while this work was running did not re-queue it:
+	 * queue_work() returns false for a work item that is already running.  Pick
+	 * such a request up here instead of waiting for the next connector event.
+	 * The pair is compared with the snapshot taken above, so a data-path switch
+	 * that failed is not retried in a loop.
+	 */
+	if (mux) {
+		spin_lock_irqsave(&dwc->lock, flags);
+		pending = dwc->desired_dr_role != desired_dr_role ||
+			  mux->desired_port != mux_port;
+		spin_unlock_irqrestore(&dwc->lock, flags);
+		if (pending)
+			queue_work(system_freezable_wq, &dwc->drd_work);
+	}
+
 	pm_runtime_put_autosuspend(dwc->dev);
 	mutex_unlock(&dwc->mutex);
 }
 
-void dwc3_set_mode(struct dwc3 *dwc, u32 mode)
+static void dwc3_queue_mode(struct dwc3 *dwc, u32 mode, int port)
 {
 	unsigned long flags;
 
 	if (dwc->dr_mode != USB_DR_MODE_OTG)
 		return;
 
+	/*
+	 * The connector that owns the shared data path is published together with
+	 * the mode request: __dwc3_set_mode() snapshots both under dwc->lock, and
+	 * a torn pair would move the data path for the connector that asked last
+	 * while bringing up the role requested by the one before it.
+	 */
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->desired_dr_role = mode;
+	if (dwc->role_mux && port >= 0)
+		dwc->role_mux->desired_port = port;
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
 	queue_work(system_freezable_wq, &dwc->drd_work);
 }
 
+void dwc3_set_mode(struct dwc3 *dwc, u32 mode)
+{
+	dwc3_queue_mode(dwc, mode, -1);
+}
+
+/**
+ * dwc3_set_mode_port - request a mode and the connector that owns the data path
+ * @dwc: pointer to our controller context structure
+ * @mode: mode to be requested
+ * @port: index of the connector that should drive the shared data path
+ *
+ * Same as dwc3_set_mode(), except that the data-path selection is published
+ * atomically with the mode request, so the mode worker never pairs the new
+ * connector with the previous role.
+ */
+void dwc3_set_mode_port(struct dwc3 *dwc, u32 mode, int port)
+{
+	dwc3_queue_mode(dwc, mode, port);
+}
+
 u32 dwc3_core_fifo_space(struct dwc3_ep *dep, u8 type)
 {
 	struct dwc3		*dwc = dep->dwc;
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 267c922ca11b..06af1affc7c6 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1009,6 +1009,46 @@ struct dwc3_glue_ops {
 	void	(*pre_run_stop)(struct dwc3 *dwc, bool is_on);
 };
 
+/* Per-connector state of the optional shared-HS-data-bus mux. */
+struct dwc3_role_port {
+	struct dwc3		*dwc;
+	struct usb_role_switch	*sw;
+	struct fwnode_handle	*fwnode;
+	enum usb_role		role;
+	unsigned int		state;
+	/* request order, see dwc3_role_mux.seq */
+	u64			seq;
+	/* data-path switch failures, for diagnostics only */
+	unsigned int		errors;
+};
+
+/**
+ * struct dwc3_role_mux - optional data-path mux between two connectors
+ * @ctrl: mux controller selecting which connector drives the shared HS data lines
+ * @lock: serialises role requests coming from both connectors
+ * @ready: both switches registered and the initial mode request issued
+ * @ports: per-connector state, indexed by the endpoint's "mux-state"
+ * @desired_port: index of the connector that currently wins
+ * @active_port: index of the connector currently driving the data lines
+ * @seq: monotonic request counter used to order pending requests
+ *
+ * Two connectors can share the High Speed data lines of one controller while
+ * keeping their Super Speed lanes separate.  Each connector then needs its own
+ * role-switch input, and the shared data path has to be moved before the
+ * controller is reinitialised for the requested role.
+ */
+struct dwc3_role_mux {
+	struct mux_control	*ctrl;
+	/* serialises role requests coming from both connectors */
+	struct mutex		lock;
+	/* false until both switches are registered and the mode was requested */
+	bool			ready;
+	struct dwc3_role_port	ports[2];
+	int			desired_port;
+	int			active_port;
+	u64			seq;
+};
+
 /**
  * struct dwc3 - representation of our controller
  * @drd_work: workqueue used for role swapping
@@ -1065,6 +1105,7 @@ struct dwc3_glue_ops {
  *		- USBPHY_INTERFACE_MODE_UTMI
  *		- USBPHY_INTERFACE_MODE_UTMIW
  * @role_sw: usb_role_switch handle
+ * @role_mux: optional shared data-path mux plus per-connector role switches
  * @role_switch_default_mode: default operation mode of controller while
  *			usb role is USB_ROLE_NONE.
  * @usb_psy: pointer to power supply interface.
@@ -1266,6 +1307,7 @@ struct dwc3 {
 	struct notifier_block	edev_nb;
 	enum usb_phy_interface	hsphy_mode;
 	struct usb_role_switch	*role_sw;
+	struct dwc3_role_mux	*role_mux;
 	enum usb_dr_mode	role_switch_default_mode;
 
 	struct power_supply	*usb_psy;
@@ -1615,6 +1657,7 @@ struct dwc3_gadget_ep_cmd_params {
 /* prototypes */
 void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy);
 void dwc3_set_mode(struct dwc3 *dwc, u32 mode);
+void dwc3_set_mode_port(struct dwc3 *dwc, u32 mode, int port);
 u32 dwc3_core_fifo_space(struct dwc3_ep *dep, u8 type);
 
 #define DWC3_IP_IS(_ip)							\
diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
index 01ebd73198e0..82e7a334b135 100644
--- a/drivers/usb/dwc3/debugfs.c
+++ b/drivers/usb/dwc3/debugfs.c
@@ -434,6 +434,10 @@ static ssize_t dwc3_mode_write(struct file *file,
 	u32			mode = 0;
 	char			buf[32];
 
+	/* The connector providers own both the role and the data-path selection. */
+	if (dwc->role_mux)
+		return -EBUSY;
+
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
 		return -EFAULT;
 
diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index f3e37d383627..906cac4f3e6e 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/extcon.h>
+#include <linux/mux/consumer.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -501,10 +502,319 @@ static enum usb_role dwc3_usb_role_switch_get(struct usb_role_switch *sw)
 	return role;
 }
 
+/*
+ * Index of the connector that should own the shared data path: the oldest
+ * pending request wins, and the last selection is kept when neither connector
+ * requests a role.  Requests are ordered by a monotonic counter rather than by
+ * a timestamp, so a wrapped counter cannot be mistaken for an old request.
+ */
+static int dwc3_role_mux_pick(struct dwc3_role_mux *mux)
+{
+	int sel = mux->desired_port;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mux->ports); i++) {
+		if (mux->ports[i].role == USB_ROLE_NONE)
+			continue;
+		if (mux->ports[sel].role == USB_ROLE_NONE ||
+		    mux->ports[i].seq < mux->ports[sel].seq)
+			sel = i;
+	}
+
+	return sel;
+}
+
+static u32 dwc3_role_mux_mode(struct dwc3 *dwc, enum usb_role role)
+{
+	if (role == USB_ROLE_HOST)
+		return DWC3_GCTL_PRTCAP_HOST;
+	if (role == USB_ROLE_DEVICE)
+		return DWC3_GCTL_PRTCAP_DEVICE;
+	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST)
+		return DWC3_GCTL_PRTCAP_HOST;
+
+	return DWC3_GCTL_PRTCAP_DEVICE;
+}
+
+static int dwc3_mux_role_set(struct usb_role_switch *sw, enum usb_role role)
+{
+	struct dwc3_role_port *port = usb_role_switch_get_drvdata(sw);
+	struct dwc3 *dwc = port->dwc;
+	struct dwc3_role_mux *mux = dwc->role_mux;
+	unsigned long flags;
+	enum usb_role selected_role;
+	int selected;
+
+	if (role > USB_ROLE_DEVICE)
+		return -EINVAL;
+
+	mutex_lock(&mux->lock);
+
+	/*
+	 * The switches are registered before the initial mode request is issued and
+	 * before mux->ready is set, so a connector can find its switch while the
+	 * mux is still being set up.  Refusing the request keeps it from racing
+	 * with the initial mode request and from queueing work that the error path
+	 * would then have to undo.
+	 */
+	if (!mux->ready) {
+		mutex_unlock(&mux->lock);
+		return -ENODEV;
+	}
+
+	spin_lock_irqsave(&dwc->lock, flags);
+	/*
+	 * A role change between two non-NONE roles of the same connector must not
+	 * give that connector a new request ticket: it would otherwise steal the
+	 * data path from the connector that asked first.
+	 */
+	if (port->role == USB_ROLE_NONE && role != USB_ROLE_NONE)
+		port->seq = ++mux->seq;
+	port->role = role;
+	selected = dwc3_role_mux_pick(mux);
+	selected_role = mux->ports[selected].role;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	/*
+	 * Notify the glue layer before touching the controller, in the same order
+	 * as the single-connector path.  It may sleep (the Qualcomm glue calls
+	 * pm_runtime_resume_and_get()), so it runs outside of dwc->lock -
+	 * dwc3_set_mode() takes that lock itself and a recursive take deadlocks
+	 * the controller on the very first role change.
+	 *
+	 * Pairing with the selection above is provided by mux->lock: a second
+	 * connector blocks in mutex_lock() until this request has been issued.
+	 *
+	 * Same asynchronous semantics as the single-connector role switch: the
+	 * data path and the controller are reprogrammed from __dwc3_set_mode().
+	 */
+	dwc3_pre_set_role(dwc, selected_role);
+	/*
+	 * The selected connector and the mode are published by one call, under
+	 * dwc->lock, so __dwc3_set_mode() cannot observe the new connector together
+	 * with the role of the previous request.  Publishing happens after
+	 * dwc3_pre_set_role() so the work cannot start before the glue layer has
+	 * been notified.
+	 */
+	dwc3_set_mode_port(dwc, dwc3_role_mux_mode(dwc, selected_role), selected);
+
+	mutex_unlock(&mux->lock);
+
+	/*
+	 * A data-path switch failure is reported through the console and counted
+	 * per connector; it is not returned here.  This call has already updated
+	 * the request state, so a stale error from another connector must not be
+	 * reported as the result of this (successful) request.
+	 */
+	return 0;
+}
+
+static enum usb_role dwc3_mux_role_get(struct usb_role_switch *sw)
+{
+	struct dwc3_role_port *port = usb_role_switch_get_drvdata(sw);
+	struct dwc3 *dwc = port->dwc;
+	unsigned long flags;
+	enum usb_role role;
+
+	/*
+	 * Report the role this connector itself requested, whether or not it owns
+	 * the shared data path right now.  Hiding a pending request behind
+	 * active_port makes connector drivers read back USB_ROLE_NONE, so they
+	 * never send the set_role(USB_ROLE_NONE) that would release it; the stale
+	 * request then keeps winning dwc3_role_mux_pick() after the connector has
+	 * been unplugged and starves the other one.
+	 */
+	spin_lock_irqsave(&dwc->lock, flags);
+	role = port->role;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	return role;
+}
+
+static void dwc3_role_mux_exit(struct dwc3 *dwc)
+{
+	struct dwc3_role_mux *mux = dwc->role_mux;
+	unsigned int i;
+
+	if (!mux)
+		return;
+
+	/*
+	 * Refuse new requests first.  dwc3_mux_role_set() takes this lock for its
+	 * whole duration, so once it is held no request is in flight, and every
+	 * later one returns before it can queue a mode request.  The work itself
+	 * is drained by the caller, which is the only way to keep a request from
+	 * being queued after the drain.
+	 */
+	mutex_lock(&mux->lock);
+	mux->ready = false;
+	mutex_unlock(&mux->lock);
+
+	for (i = 0; i < ARRAY_SIZE(mux->ports); i++) {
+		if (mux->ports[i].sw)
+			usb_role_switch_unregister(mux->ports[i].sw);
+		mux->ports[i].sw = NULL;
+		fwnode_handle_put(mux->ports[i].fwnode);
+		mux->ports[i].fwnode = NULL;
+	}
+}
+
+/*
+ * Release the mux when this controller still owns it.  devm_mux_control_get()
+ * only puts the controller on release and does not restore its idle state, so
+ * the mux has to be deselected explicitly; the caller must already have drained
+ * dwc->drd_work, otherwise a switch could select it again.
+ */
+static void dwc3_role_mux_deselect(struct dwc3 *dwc)
+{
+	struct dwc3_role_mux *mux = dwc->role_mux;
+	unsigned long flags;
+	int active_port;
+
+	if (!mux)
+		return;
+
+	spin_lock_irqsave(&dwc->lock, flags);
+	active_port = mux->active_port;
+	mux->active_port = -1;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	if (active_port >= 0)
+		mux_control_deselect(mux->ctrl);
+}
+
+/* Returns 1 when the optional two-connector mux has been set up. */
+static int dwc3_role_mux_init(struct dwc3 *dwc, u32 mode)
+{
+	struct usb_role_switch_desc desc = {};
+	struct dwc3_role_mux *mux;
+	struct fwnode_handle *ep;
+	char name[64];
+	u32 state;
+	int ret, i;
+
+	if (!fwnode_property_present(dev_fwnode(dwc->dev), "mux-controls"))
+		return 0;
+
+	mux = devm_kzalloc(dwc->dev, sizeof(*mux), GFP_KERNEL);
+	if (!mux)
+		return -ENOMEM;
+
+	mux->ctrl = devm_mux_control_get(dwc->dev, NULL);
+	if (IS_ERR(mux->ctrl))
+		return PTR_ERR(mux->ctrl);
+
+	/*
+	 * Both connectors must be addressable states of the mux controller.
+	 */
+	if (mux_control_states(mux->ctrl) < ARRAY_SIZE(mux->ports))
+		return -EINVAL;
+
+	/*
+	 * The current position of a mux controller cannot be read back, so the
+	 * boot-time connector cannot be detected here.  The first mode request
+	 * selects state 0 instead (the mode worker sees active_port == -1 and
+	 * claims the mux for endpoint 0).
+	 */
+	mux->desired_port = 0;
+	mux->active_port = -1;
+	mutex_init(&mux->lock);
+
+	/*
+	 * Publish the mux before the first endpoint reference is taken:
+	 * dwc3_role_mux_exit() is a no-op while dwc->role_mux is NULL, so every
+	 * error path below would otherwise leak the fwnode references already
+	 * acquired.
+	 */
+	dwc->role_mux = mux;
+
+	fwnode_graph_for_each_endpoint(dev_fwnode(dwc->dev), ep) {
+		if (!fwnode_property_present(ep, "usb-role-switch"))
+			continue;
+
+		ret = fwnode_property_read_u32(ep, "mux-state", &state);
+		if (ret || state >= ARRAY_SIZE(mux->ports)) {
+			ret = -EINVAL;
+			goto err_put_ep;
+		}
+		if (mux->ports[state].fwnode) {
+			ret = -EINVAL;
+			goto err_put_ep;
+		}
+
+		mux->ports[state].fwnode = fwnode_handle_get(ep);
+		mux->ports[state].state = state;
+		mux->ports[state].dwc = dwc;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(mux->ports); i++) {
+		if (!mux->ports[i].fwnode) {
+			ret = -EINVAL;
+			goto err;
+		}
+	}
+
+	/*
+	 * Registering the switches makes them reachable from the connector
+	 * drivers, so the initial mode request has to be issued inside the same
+	 * critical section: a set() arriving in between would be silently
+	 * overwritten by it while port->role keeps the requested value.
+	 * dwc3_mux_role_set() serialises on the same lock.
+	 */
+	mutex_lock(&mux->lock);
+
+	for (i = 0; i < ARRAY_SIZE(mux->ports); i++) {
+		snprintf(name, sizeof(name), "%s-port%u", dev_name(dwc->dev), i);
+		desc.name = name;
+		desc.fwnode = mux->ports[i].fwnode;
+		desc.set = dwc3_mux_role_set;
+		desc.get = dwc3_mux_role_get;
+		desc.driver_data = &mux->ports[i];
+		mux->ports[i].sw = usb_role_switch_register(dwc->dev, &desc);
+		if (IS_ERR(mux->ports[i].sw)) {
+			ret = PTR_ERR(mux->ports[i].sw);
+			mux->ports[i].sw = NULL;
+			mutex_unlock(&mux->lock);
+			goto err;
+		}
+	}
+
+	/*
+	 * The controller is only started in its default role once both switches
+	 * are registered: before that a connector driver cannot request a role,
+	 * so nothing can race with this initial mode request.
+	 */
+	dwc3_set_mode(dwc, mode);
+	mux->ready = true;
+
+	mutex_unlock(&mux->lock);
+
+	return 1;
+
+err:
+	/*
+	 * Unregister the switches before draining the work: dwc3_role_mux_exit()
+	 * refuses every further request, and a request that was already past that
+	 * check has queued its work by the time the lock is released, so the drain
+	 * below cannot miss it.  The reverse order would let a blocked request
+	 * queue the work after the drain and run it on a half-torn-down mux.
+	 * dwc->role_mux is left in place: it is devm-managed and freeing it here
+	 * would only turn a late request into a NULL dereference.
+	 */
+	dwc3_role_mux_exit(dwc);
+	cancel_work_sync(&dwc->drd_work);
+	dwc3_role_mux_deselect(dwc);
+	return ret;
+err_put_ep:
+	fwnode_handle_put(ep);
+	goto err;
+}
+
 static int dwc3_setup_role_switch(struct dwc3 *dwc)
 {
 	struct usb_role_switch_desc dwc3_role_switch = {NULL};
 	u32 mode;
+	int ret;
 
 	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
 	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
@@ -513,6 +823,11 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 		dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
 		mode = DWC3_GCTL_PRTCAP_DEVICE;
 	}
+
+	ret = dwc3_role_mux_init(dwc, mode);
+	if (ret)
+		return ret < 0 ? ret : 0;
+
 	dwc3_set_mode(dwc, mode);
 
 	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
@@ -526,7 +841,7 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 
 	if (dwc->dev->of_node) {
 		/* populate connector entry */
-		int ret = devm_of_platform_populate(dwc->dev);
+		ret = devm_of_platform_populate(dwc->dev);
 
 		if (ret) {
 			usb_role_switch_unregister(dwc->role_sw);
@@ -541,6 +856,8 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 #else
 #define ROLE_SWITCH 0
 #define dwc3_setup_role_switch(x) 0
+static inline void dwc3_role_mux_exit(struct dwc3 *dwc) {}
+static inline void dwc3_role_mux_deselect(struct dwc3 *dwc) {}
 #endif
 
 int dwc3_drd_init(struct dwc3 *dwc)
@@ -597,6 +914,7 @@ void dwc3_drd_exit(struct dwc3 *dwc)
 {
 	unsigned long flags;
 
+	dwc3_role_mux_exit(dwc);
 	if (dwc->role_sw)
 		usb_role_switch_unregister(dwc->role_sw);
 
@@ -626,6 +944,15 @@ void dwc3_drd_exit(struct dwc3 *dwc)
 		break;
 	}
 
+	/*
+	 * Deselect only after the active role has been torn down, in the same
+	 * order as __dwc3_set_mode(): mux_control_deselect() switches the shared
+	 * High Speed lines back to the mux' idle state, which would cut the data
+	 * path off underneath a host or gadget instance that is still running.
+	 * The mode worker is drained, so nothing can select the mux again.
+	 */
+	dwc3_role_mux_deselect(dwc);
+
 	if (dwc->otg_irq)
 		free_irq(dwc->otg_irq, dwc);
 }
-- 
2.53.0

