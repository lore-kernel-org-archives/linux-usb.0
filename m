Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352804;
	b=aBGhcThd4p/Is+MbSIT2Wz4Jw6KLtw37FfSakWu10bUhyCDvApfuEr13JZsaqRrclPdU
	 GOHUiDd/oCDaQvKtPIC/g28haubbjrrTfAHw6OxUKrQIPMUUAkzbVFpNyqc/Oqf41x2vl
	 XLP0A78aUK+4AH+jNMHqiSZi4vWVosg59QFmdKXRRxOnWBLVXpG541UpHvhoY6UJwM6ZG
	 PFtLewwJ+j2xvnqPQ6ewoCDt39n3fGoUBWg8kDEWlaevec8t/S7cyxlZoY8UWNAGIelmH
	 ZNaBgfbZ2/8voAdbGG8xJM9IJ2JYL9nt10oBZD98+JUhJJDNOOqCuEHLg4imBQD2zfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=upsAGdeRIdlytDiqjhutVt085a0g05r19ra2Vsq7hcg=;
	b=Kg4Xb0y6rIT6pWfggwXejtXwA20B4BsVHS/nBUEk8Ck7VOSQyde86XO4yH0Df99FDk83
	 g/rP1Dq5ieoHbSX0ETIHAUyvihpfQa43YkSNUEQkgYHST0q9Cu+Jcsw7dIkdanPo62SCV
	 /OLhHkz8hxxi1uLq+ObxkcQIwKBsk3kf9qOYKADKrRVI7mrDWHBVsucnywQrf8ULu0ivo
	 1ZUVGcziv0adXOl18mKSOLQADlWMVhk5z3Rr5mcl0rcUW6mA6maIF9a+UvhuzxmoqiqWU
	 FoI8cFse2lIKq/tK04F+0WzzpRhoYfzHaGw9Fomfn5/UgIpoX4r/qrPugRGTBQon3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="INIu3/mm";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85E0606A330
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85E0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=INIu3/mm
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04bea9a93so5214735ad.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 18:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352802; x=1796957602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upsAGdeRIdlytDiqjhutVt085a0g05r19ra2Vsq7hcg=;
        b=INIu3/mmNQA3kG20eKJMY+HwZjxKARhpZhn23CJRvz0eiV9I92m/v5SWCILurMD33M
         tlgpkMvG4/NZ98JfwBDYaGf+Se3ldrTK+e/XWFnVdBAZhKjOfKe1vBK0/LK5ZAA0MojS
         m2b72JLf8V+n/bIh4nozKwko7ezhrbcuwafJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352802; x=1796957602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=upsAGdeRIdlytDiqjhutVt085a0g05r19ra2Vsq7hcg=;
        b=2c1P1DS0esHJUm3BxUYgTDC0GEE86EMzAVLnTVzgo54LOvAclckBZHEVFzkSiPBmnQ
         J4RzIE+RT8brLMufDakbS0RV28F9sagE0EJrK/vkhquSdt/7HMaeb2RjNNcXWyUxEN9V
         G9WjfSM5s82qnksaFGscsCpwcEQMrxN/txafxGRdJz98cvn0tn2dI+sJIlKEaExGZo8Y
         pAAqkLCxnq6yXBGVVcSnYvUHPGQDca4wh9SzZiXQiUp97Q5EhmkB5ZH+lSmpGsvG3Hs+
         v5BxFKkdAlz/sjUYaXnHdMHam3sSYrTpQYkb950lxpuZYr/SDPQMFP66egAzPXDb47Fp
         nwuQ==
X-Forwarded-Encrypted: i=1; AL+hErF7kX+Z1eDAZMNCHeJrXYQgb5Oh0my1wrbeDWiOM6vBJYDVFM6WPkoU+gf3pqlelowmS8XwxtXCwKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hCyqNefZeaMCZ8a0jXNhjWhNcxZkxFuHgo47M0diZnmNGo/He
	uE01oJB4OH02E0cyHcbOg6Jj2bryrNGXKsq4KJ6kyc7iq/+8b9ZC6/kTMIuGOoI+mQ==
X-Gm-Gg: AZFdTZfkkECTyD9CMrrKZcIaOJj6MBTodd8bD6F0/GyV6gr+OdfNS/S8Df2gCl+A+sC
	bV8mqic6P0GMR3QoO5GYDJJZDu7lzrT2UVuVT2IKz/X391WtUzK3M0Fr4ulitUtJ3qZpLOjS1k8
	px31aCw3920z8UByixWp+RLlJOz23g43gHwTOTcbIzuAenh3Fb6IH/iwLWZzEiGahiK47/sWWjn
	SSKR7P68LT2ZD3+HPgAHKJ9dDyveq4jilj4jpZ2YlzvR93h1Vw488uAt+1Qd4zW9To3p7xyt7Nq
	zg38kg3QlXUn2DVJEF6NvdZieqcSOhJT7bi9RuQraCqKoLnIhLkdHagkb/CQaUjW1SmFIrZZ9bZ
	6hSqI+llFGyXE6fbLRHVbAdDLSw+VKCCj9e3lmLjk/yKI56KmaEW3xvGNwDSI3mQ2rxbZb+hI4g
	rJfllrLWxV/h+GoBf/3ntw4cj4gowWuwZo9iFXnGhwMbDwR9LH5UNIFGr3dOIsVgob3cyqhrR5N
	4UsSG4wg88gKUCLWbVmM6KTgcu8X29zriOubvJ9bNUFboetplhblzB8gFb/3oiPaLaQgZTyN1zZ
	hf5nBCGYbRq2gCyNBGLwGsE8UKHsH3bA1Mz5Lhhs7oCN5fvAf+yptPj776Y=
X-Received: by 2002:a17:902:e5c2:b0:2f0:3e44:4761 with SMTP id d9443c01a7336-2f1ba225c80mr5092525ad.54.1796352801982;
        Thu, 03 Dec 2026 18:53:21 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b78fab9fsm3187635ad.15.2026.12.03.18.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:21 -0800 (PST)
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
	Bjorn Andersson <andersson@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] usb: of: Use raw port numbers for root hub OF lookups
Date: Fri,  4 Dec 2026 10:52:40 +0800
Message-ID: <20261204025243.807657-3-wenst@chromium.org>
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

Commit 7739376eb1ed ("USB: of: clean up device-node helper") reworked
usb_of_get_device_node() such that it takes the USB hub object and a
one-based port number. One could look at it and think that the port
number should be the logical port number found on the hub.

This is not the case on root hubs of xHCI host controllers. An xHCI
controller has two root hubs, a primary (HS) root hub and a secondary
(SS) root hub, sharing a single HCD device tree node, with the HS and
SS downstream ports split among them and either protocol block able to
come first in the controller's raw port numbering. Both downstream DT
child nodes (reg = <N>) and 1-based OF graph ports (port@N) are indexed
by the controller's raw port number rather than the logical port number
on a root hub.

Previously only usb_alloc_dev() resolved the raw port number with
usb_hcd_find_raw_port_number() before calling usb_of_get_device_node().
Neither usb_of_get_device_node() nor the OF graph lookup in
usb_of_get_connect_type() remapped root hub port numbers. For example,
on controllers where SS raw ports precede HS raw ports, an OF graph
lookup for HS port 1 would look for raw port 1 (an SS port); if only
the HS data lines are wired up, usb_of_get_connect_type() would
incorrectly return USB_PORT_NOT_USED instead of
USB_PORT_CONNECT_TYPE_HOT_PLUG.

Add a usb_of_find_raw_port() helper that remaps root hub port numbers
via usb_hcd_find_raw_port_number(), and use it in both
usb_of_get_device_node() (after an early NULL check on hub->dev.of_node
to skip the lookup on non-DT root hubs) and the OF graph lookup in
usb_of_get_connect_type(), so that all callers align with the stated
API contract:

- usb_alloc_dev() continues to match downstream USB devices as before.
- usb_of_get_connect_type() now uses raw port numbers for both OF graph
  connections and hard-wired child nodes on root hubs.
- onboard_dev_create_pdevs() now looks up hard-wired child nodes on
  root hubs using raw port numbers instead of the unmapped hub port
  index, fixing lookups when the two differ (such as USB 2.0 ports
  whose raw port number exceeds the root hub's maxchild).
- usbport_trig_port_observed() in ledtrig-usbport now matches each root
  hub port against its corresponding raw port node rather than matching
  port 1 of both HS and SS root hubs to reg = <1>.

Also tweak usb_of_get_device_node()'s and usb_of_get_connect_type()'s
kernel-doc comments to make it clear that hub port numbers are mapped
to raw port numbers.

The missing raw-port remapping for OF graph lookups in
usb_of_get_connect_type() was flagged during a review of the M.2 E-key
USB support series by an AI coding agent (Antigravity).

Fixes: 4f04c210d031 ("usb: core: read USB ports from DT in the usbport LED trigger driver")
Fixes: 82e82130a78b ("usb: core: Set connect_type of ports based on DT node")
Fixes: 8bc063641ceb ("usb: misc: Add onboard_usb_hub driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/core/of.c  | 42 ++++++++++++++++++++++++++++++------------
 drivers/usb/core/usb.c |  8 +-------
 2 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/core/of.c b/drivers/usb/core/of.c
index a040fae5710b..47e5428fc8d4 100644
--- a/drivers/usb/core/of.c
+++ b/drivers/usb/core/of.c
@@ -9,15 +9,25 @@
 
 #include <linux/of.h>
 #include <linux/of_graph.h>
+#include <linux/usb.h>
+#include <linux/usb/hcd.h>
 #include <linux/usb/of.h>
 
+static int usb_of_find_raw_port(struct usb_device *hub, int port1)
+{
+	if (!hub->parent)
+		return usb_hcd_find_raw_port_number(bus_to_hcd(hub->bus), port1);
+
+	return port1;
+}
+
 /**
  * usb_of_get_device_node() - get a USB device node
  * @hub: hub to which device is connected
- * @port1: one-based index of port
+ * @port1: one-based index of hub port
  *
  * Look up the node of a USB device given its parent hub device and one-based
- * port number.
+ * hub port number.
  *
  * Return: A pointer to the node with incremented refcount if found, or
  * %NULL otherwise.
@@ -25,13 +35,19 @@
 struct device_node *usb_of_get_device_node(struct usb_device *hub, int port1)
 {
 	struct device_node *node;
+	int raw_port;
 	u32 reg;
 
+	if (!hub->dev.of_node)
+		return NULL;
+
+	raw_port = usb_of_find_raw_port(hub, port1);
+
 	for_each_child_of_node(hub->dev.of_node, node) {
 		if (of_property_read_u32(node, "reg", &reg))
 			continue;
 
-		if (reg == port1)
+		if (reg == raw_port)
 			return node;
 	}
 
@@ -109,16 +125,16 @@ static bool usb_of_has_graph(struct device_node *np)
 /**
  * usb_of_get_connect_type() - get a USB hub's port connect_type
  * @hub: hub to which port is for @port1
- * @port1: one-based index of port
+ * @port1: one-based index of hub port
  *
  * Get the connect_type of @port1 based on the device node for @hub. If the
- * port is described in a valid 1-based OF graph, the connect_type is
- * "hotplug". OF graphs containing port@0 or an unnumbered "port" node are
- * ignored. If the @hub has a child device with a 'reg' property equal to
- * @port1 the connect_type is "hard-wired". If there isn't a valid 1-based OF
- * graph or any child node with a 'reg' property then the connect_type is
- * "unknown". Otherwise, the port is considered "unused" because it isn't
- * described at all.
+ * port's raw port number is described in a valid 1-based OF graph, the
+ * connect_type is "hotplug". OF graphs containing port@0 or an unnumbered
+ * "port" node are ignored. If the @hub has a child device with a 'reg'
+ * property matching the port's raw port number, the connect_type is
+ * "hard-wired". If there isn't a valid 1-based OF graph or any child node
+ * with a 'reg' property then the connect_type is "unknown". Otherwise, the
+ * port is considered "unused" because it isn't described at all.
  *
  * Return: A connect_type for @port1 based on the device node for @hub.
  */
@@ -141,7 +157,9 @@ enum usb_port_connect_type usb_of_get_connect_type(struct usb_device *hub, int p
 	 * usb-a-connector compatible node, in the OF graph.
 	 */
 	if (has_graph) {
-		ep = of_graph_get_endpoint_by_regs(np, port1, -1);
+		int raw_port = usb_of_find_raw_port(hub, port1);
+
+		ep = of_graph_get_endpoint_by_regs(np, raw_port, -1);
 		if (ep) {
 			remote_np = of_graph_get_remote_port_parent(ep);
 			of_node_put(ep);
diff --git a/drivers/usb/core/usb.c b/drivers/usb/core/usb.c
index 2559a180fdee..5f775130ebf6 100644
--- a/drivers/usb/core/usb.c
+++ b/drivers/usb/core/usb.c
@@ -646,7 +646,6 @@ struct usb_device *usb_alloc_dev(struct usb_device *parent,
 {
 	struct usb_device *dev;
 	struct usb_hcd *usb_hcd = bus_to_hcd(bus);
-	unsigned raw_port = port1;
 
 	dev = kzalloc_obj(*dev);
 	if (!dev)
@@ -725,12 +724,7 @@ struct usb_device *usb_alloc_dev(struct usb_device *parent,
 		dev->dev.parent = &parent->dev;
 		dev_set_name(&dev->dev, "%d-%s", bus->busnum, dev->devpath);
 
-		if (!parent->parent) {
-			/* device under root hub's port */
-			raw_port = usb_hcd_find_raw_port_number(usb_hcd,
-				port1);
-		}
-		dev->dev.of_node = usb_of_get_device_node(parent, raw_port);
+		dev->dev.of_node = usb_of_get_device_node(parent, port1);
 
 		/* hub driver sets up TT records */
 	}
-- 
2.56.1.915.g69d5ec7298-goog

