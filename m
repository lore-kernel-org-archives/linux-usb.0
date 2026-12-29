Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514964;
	b=wjhT/a46R5l8sVFRuLChTkV1AxETwUOtuwHRXoDHdmuQl6c6NqIm25RtvlZhRYdot/yx
	 phbVS4dhLTMgPLcytg9ldaiR4+jrzfsqMnZEK5cH6d/8Hg8h82GQw0Bd1/M5knUKNSQrI
	 KFn/XZlShae1pK0S7eKF0tgocjXHasShzZT5Z2+DOgwUUgdIidTO+iWuaFOir8bq4qM3V
	 HUwi7RlBKg4U3er9dbVSUeji6467dh5ToDxVFnHDpBNiqgdt+8Z7tyjRKuqLyttOD0cex
	 aKpSRcOw/DIk3fpgwC5Q/Ti8JautR6/3xRv4PFe+Ial+7G3BZbf/GcexvXxEtbTrGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Qoru4HodnFu2bGgUg9HRzu3RqXVCrpI2GS3Fy67V09s=;
	b=ZJDt113mOU224KvfVHwQNvcWnBPyA64A787GQEmvfuDTJHcXK5B601p+pPLkStHOxg4S
	 7EjoutD+cA30jWdh3Etu11W0sN+nRpoDmUh3FzpSnP1IQlechsqKez62m0DCt6HlwEPE2
	 wSL68EcS3seRWDFDZWZL9GQ70AM3yomVC6Ulrn/Lcnrov/LucP8Y17oiZ+Yd1BhnSPZi6
	 KSKH75XJLNNXYwAGaGs3eJnIUkfg7XrSi+/bfls4RnP038WB/wj8cfXTMQuXha1vFrfWi
	 SIA0bg6X4shFaSDNjT6gsKMXO58tYlwtDPT4JMbBU/4m5ntfco6EyjrgW84tlzh3BaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UH0zX55+;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66E1F606A682;
	Tue, 29 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E1F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UH0zX55+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Qoru4HodnFu2bGgUg9HRzu3RqXVCrpI2GS
	3Fy67V09s=; b=UH0zX55+DVavOjCraetcEX7irQjUbuhLYRgA5iYLqHqYbgfBiC
	MI1dgPqbOIPM1s2O6VrgQofWZEa7h+q46eT8sm2tyrsJ89yaba41FkROJeq9kvlt
	3Xt6yFmIvVKfpbYThBUKpbXAeJQBp3roCumMk6F7HsxvBvtNgqknLQTiw=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_TEFKTNr7c2oAQ--.132S4;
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
Subject: [PATCH v19 2/3] usb: roles: look up role switches attached to a graph port
Date: Tue, 29 Dec 2026 11:29:07 +0800
Message-ID: <20261229032908.1239380-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_TEFKTNr7c2oAQ--.132S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1fXrWDGF1xAry5uF4DArb_yoW5XF17pr
	y5KF4rWryUJFy7uw4fKa15AayrWF1fGayUJF4xt3WfWwnIq3yrJr18G3W3ZryrCF4xWry5
	Z34UC348uasrJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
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
	yTuYvjxUcUUUUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6iBKwAusx

A mux can register a separate role switch on each connector port.
Looking up the mux node cannot distinguish those switches.

If the remote device advertises usb-role-switch, look for a switch on
the remote graph port first. If none is registered, fall back to the
usual connection lookup. This preserves direct controller links and
returns -EPROBE_DEFER if the mux has not probed yet.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/usb/roles/class.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

An AI coding assistant helped draft this patch and commit message.

diff --git a/drivers/usb/roles/class.c b/drivers/usb/roles/class.c
index 31b30539e..00b8162c3 100644
--- a/drivers/usb/roles/class.c
+++ b/drivers/usb/roles/class.c
@@ -164,6 +164,39 @@ usb_role_switch_is_parent(struct fwnode_handle *fwnode)
 	return dev ? to_role_switch(dev) : ERR_PTR(-EPROBE_DEFER);
 }
 
+/* Adopt a switch already registered on the remote graph port. */
+static struct usb_role_switch *
+usb_role_switch_at_endpoint(struct fwnode_handle *fwnode)
+{
+	struct fwnode_handle *ep, *remote_port, *parent;
+	struct usb_role_switch *sw;
+	bool marked;
+
+	fwnode_graph_for_each_endpoint(fwnode, ep) {
+		parent = fwnode_graph_get_remote_port_parent(ep);
+		if (!parent)
+			continue;
+		marked = fwnode_device_is_available(parent) &&
+			 fwnode_property_present(parent, "usb-role-switch");
+		fwnode_handle_put(parent);
+		if (!marked)
+			continue;
+
+		remote_port = fwnode_graph_get_remote_port(ep);
+		if (!remote_port)
+			continue;
+		sw = usb_role_switch_match(remote_port, NULL, NULL);
+		fwnode_handle_put(remote_port);
+		/* No switch on the port yet: the callers below decide. */
+		if (!IS_ERR_OR_NULL(sw)) {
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
@@ -176,6 +209,8 @@ struct usb_role_switch *usb_role_switch_get(struct device *dev)
 	struct usb_role_switch *sw;
 
 	sw = usb_role_switch_is_parent(dev_fwnode(dev));
+	if (!sw)
+		sw = usb_role_switch_at_endpoint(dev_fwnode(dev));
 	if (!sw)
 		sw = device_connection_find_match(dev, "usb-role-switch", NULL,
 						  usb_role_switch_match);
@@ -199,6 +234,8 @@ struct usb_role_switch *fwnode_usb_role_switch_get(struct fwnode_handle *fwnode)
 	struct usb_role_switch *sw;
 
 	sw = usb_role_switch_is_parent(fwnode);
+	if (!sw)
+		sw = usb_role_switch_at_endpoint(fwnode);
 	if (!sw)
 		sw = fwnode_connection_find_match(fwnode, "usb-role-switch",
 						  NULL, usb_role_switch_match);
-- 
2.53.0

