Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336871;
	b=bCr7f+Q4mLZT/IPOkQlqEoY+S628a1Dy7Uh/pNWRY1PaiVt6C6gXziYUPFJCXAo0PLQ4
	 eo16iGwwnb7OTY6LzT9RQQuSMNk9V9VEHoKreUDOvxSM9FtxoDHrHaSsBncDfXDVqzPnd
	 tdiAFRIaCpy/VejvZnLLCDOj6Y6hFobamqj0q8m8lQh9Y881LZAak7EhnX40sFSsbkTgr
	 Kc+kJKZTKSI3OcqbasSTfMlwX1nn1onRN5bmwQkifDs+0v5L8HkTcPnn/L3VfK4lz7FcL
	 ZiTYj5i7jRsWYGExboJGjgQv0rUZENqD0njNVgufj8oPPEIIHLdkON8WmfDdwzLWy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6C2uqoRC7XiUUtZEpshlNIe7ve1tlMNpM7BvsuEAOKY=;
	b=lnQclVYpCEw1Z1z7gULCejhasHBZc1BOwr3bfUJovrpodMmd0FeyiS8vcukU5nO1L1hq
	 VULC+shCqNf4b2mXiVe3EM5O2E0fGMbrlLjnQDTc8pRHZPS+labQpNwR4I76LJ82V5kN4
	 Wr62LyNPeKdd0OeHiI36EQ3ce8WYRikK9O6VtetfhufgxaJ1VOL+4XB5yfyEuccvvlD9M
	 Xs5KYu517U4e8emILVbVcWkLDePmzNO4TRHY5dEr5p2wFIezgLyWllHqbkK7xvSfHZfA7
	 YA2Kv7ui7aTuf99w62z6UsV/GsdfUf4gfm3osEDKfiOnDRXv8sV9l/GAjeGQeAdh4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=j4051hIW;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13EDD606A321;
	Sun, 27 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EDD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=j4051hIW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=6C2uqoRC7XiUUtZEpshlNIe7ve1tlMNpM7
	BvsuEAOKY=; b=j4051hIWVu/8fbf7Hop7ROb/AVpB7p7YfXdu2p0m+Nd6WE7HaP
	UjiRabZfHwIHoi/sUBtyRl0Krq0DlEL6hqbNSO2EP/DmYjoO2rvw8lxqDub7kmiX
	0mE0O26ZIQhQUAHovCewK4owrNKHOM8b7+RteoWDH6barQihj8WAYUaHM=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXCC1ScTBreXWgAQ--.966S4;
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
Subject: [PATCH v18 2/3] usb: roles: look up role switches attached to a graph endpoint
Date: Sun, 27 Dec 2026 10:00:49 +0800
Message-ID: <20261227020050.679134-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXCC1ScTBreXWgAQ--.966S4
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4kWF13JrWxtrykGrWfKrg_yoW5Zw1rpr
	yYkr1Fgw4DJFya9w4fGa15ArWrWr4fGF1UJF4xtr1fC3ZaqrWrJr48ta43Ar15CanrWw1Y
	v348J348ua4DA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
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
	nUUI43ZEXa7IU8DUUUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2su-KcOKQBXs0

usb_role_switch_get() and fwnode_usb_role_switch_get() only look for a
switch on the caller's parent or through a device connection. A connector
whose role switch is registered against the remote graph endpoint has
neither, so also match switches registered on the remote endpoint.

A switch described by the graph but not registered yet still returns
-EPROBE_DEFER, and existing lookups are unchanged when no endpoint switch
is found.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/usb/roles/class.c | 45 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and takes full responsibility for the content.

diff --git a/drivers/usb/roles/class.c b/drivers/usb/roles/class.c
index 31b30539e..0d5536e34 100644
--- a/drivers/usb/roles/class.c
+++ b/drivers/usb/roles/class.c
@@ -164,6 +164,47 @@ usb_role_switch_is_parent(struct fwnode_handle *fwnode)
 	return dev ? to_role_switch(dev) : ERR_PTR(-EPROBE_DEFER);
 }
 
+/*
+ * Look up a role switch registered against the remote endpoint of one of the
+ * caller's OF graph endpoints.  This is how a connector endpoint that shares a
+ * USB data bus with another connector (for example two Type-C receptacles on a
+ * single DWC3 controller, selected by a GPIO mux) finds its own role switch.
+ */
+static struct usb_role_switch *
+usb_role_switch_at_endpoint(struct fwnode_handle *fwnode)
+{
+	struct fwnode_handle *ep, *remote, *parent;
+	struct usb_role_switch *sw;
+	bool available;
+
+	fwnode_graph_for_each_endpoint(fwnode, ep) {
+		parent = fwnode_graph_get_remote_port_parent(ep);
+		if (!parent)
+			continue;
+		available = fwnode_device_is_available(parent);
+		fwnode_handle_put(parent);
+		if (!available)
+			continue;
+
+		remote = fwnode_graph_get_remote_endpoint(ep);
+		if (!remote)
+			continue;
+		sw = usb_role_switch_match(remote, "usb-role-switch", NULL);
+		fwnode_handle_put(remote);
+		/*
+		 * ERR_PTR(-EPROBE_DEFER) means the switch is described by the graph
+		 * but not registered yet: pass it up so the caller defers instead of
+		 * concluding that this connector has no role switch at all.
+		 */
+		if (sw) {
+			fwnode_handle_put(ep);
+			return sw;
+		}
+	}
+
+	return NULL;
+}
+
 /**
  * usb_role_switch_get - Find USB role switch linked with the caller
  * @dev: The caller device
@@ -176,6 +217,8 @@ struct usb_role_switch *usb_role_switch_get(struct device *dev)
 	struct usb_role_switch *sw;
 
 	sw = usb_role_switch_is_parent(dev_fwnode(dev));
+	if (!sw)
+		sw = usb_role_switch_at_endpoint(dev_fwnode(dev));
 	if (!sw)
 		sw = device_connection_find_match(dev, "usb-role-switch", NULL,
 						  usb_role_switch_match);
@@ -199,6 +242,8 @@ struct usb_role_switch *fwnode_usb_role_switch_get(struct fwnode_handle *fwnode)
 	struct usb_role_switch *sw;
 
 	sw = usb_role_switch_is_parent(fwnode);
+	if (!sw)
+		sw = usb_role_switch_at_endpoint(fwnode);
 	if (!sw)
 		sw = fwnode_connection_find_match(fwnode, "usb-role-switch",
 						  NULL, usb_role_switch_match);

