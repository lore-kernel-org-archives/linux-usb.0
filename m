Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352808;
	b=awB8Wrm2ne8m/dLbsLflhucqnOtujoe3u9DFysogrlhvdAemO77GvfOX7l5LNmXIHCNH
	 f+/1icMslA1G3JKV2eaK5IiRAR3YkUO/JxSquOvtj1ZXcYsOmiR4BZZFA34kK4JIDk1/C
	 QpTsXTD8NQzujuYXYP2SpYqLOwelz1h02Vhlu/AlwUKiMqRL0RRxLWE4NL8eynIyHAXBI
	 u+fg4IWL3ORO90gy6QgkqUK71Cj8syq7gegTVen3CgENQQHfo/HXqlNUHryYTVUIHqU3Z
	 5Ie/dWCADABrDXjMHbRjtZqRJzX2YS6wQBOWuF723d9HGoGe/I7t2HxwlrmLIkz+zuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
	b=Veh+mCgHl5ioihzGAOG9rCGUylXfShGqP/Kssu8CSTzco8kZYm4qW7bAGfLeIQGheaBa
	 qY81g4p4IKwumogcaxnqj8nZOhZz714jHz6jkr6VReMNE1dhocuIaJVVQ4bNkWN2Ax+6S
	 GLiYXbKSEgygdZIrkrV1Vw9sDG/TESUC6UBUYtKfjHd/zlmfDFJkgmZiKz1j0fPHr1G4V
	 Y6XXi0iva0JhddAzMzsU0IyN+xRMUqcBUm10bbq4QkjHYUOEu9i5g6GemYBhc3Onw4IML
	 t/rtRw4WVKoLOKRDvfCMUQbZUrMWJN2crNXCAWCH1CN2GuoWigrQbCYHfu4aUo8XRTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hmjCMFfO;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BEC606A33A
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BEC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hmjCMFfO
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso360578b3a.1
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 18:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352807; x=1796957607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
        b=hmjCMFfOzzOoq6zeL/nQykIv9ddg9GylZVzBmfZKfPx88LdjzPVl0xyBQj7Zj4ZxaA
         NVxndCRZpIKbcoln+fuz4pw4h1iwO2ESKcGkQtIewntOac7Qcuv8AX81Z4S05+8bc9i4
         PAgCEavMi8uFJCJ88/O1WZhOez0cuxSr7YheM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352807; x=1796957607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
        b=eRnfJ5gYGitKPv3MaSiaZpJaS5sYHVncnobRokYBEEQ+Xg3/ryjU6CTaP5LkQEcX2x
         OWuvvfnJuFg8L4LCNpKvM4sBo2i5aFXCn3y8IhyonMs+0RL+ZhfVXY9vPcYzHJC+8saO
         KE7BIlur2MTgYGqzGpquzwvT/XiWE3RsHTA8QGYFfYMYrpl7u/VGyPx11HBjd+bZ7r/9
         Ryhb7H+vKftRAgD8TN4vKMVktxTgcesNE9uhEdnMF8xuQ/kGQius9ez+31Q2La3qzIPU
         ADsG6D2iC4t3EKp6CsbXIC+q77IrcoIVM+34jR3pzEd0xvI+C6yWFK07oBb0RTOCh1/d
         gnPw==
X-Forwarded-Encrypted: i=1; AL+hErFUDgAdtG9OzdcMK4F8+bHyhdTqtztXd9h2cFjrIdqRsE8Jp/LtOkJBcplz2skUt5Lmdt7E9KPd5FE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gTxq1dhX9wP3p3gjO9LICns7bgH8WHFMLt/SyL0bZGR+sAi30
	0wGuuC0fENKviSbBbRM3PWuHVor6K9W+5steVxI2dhwHI+NWFdxXQ0RsTkNhgzmwPg==
X-Gm-Gg: AZFdTZf+q+EWAFroHalyD1uksNR7OWA1AgpeC5FnyXIKrkHLTbxcvBgVel0rUybvrLd
	YHm1R+BKWAJ4eoDsTbfZOOL0M3tq946K1DErNY2ubxVZlhKg2RkKNElS3BPlWiBZD24uM8gax8x
	KxO5ykpt41A3cDxgOmeobNGVM7faFaUjJKGjZ8JXGD1Fwx8YLRZp7PwVXvDTEJIDEsy20Qarkjf
	YVOMDtbXQ4Er48H4ZpbVhsBpCk891by7utzDW61qaWbobfyfMhoOg8VCKzlevayagi2vo7UrqjG
	bIqyVMA98Z8KuwmyYuL8WrW0peoOgY+zqdqB2K//9xFjH4+RHQR6Br4hWlyWWR8zQV20rbfx6Hs
	sN67U/Yh3fPOPbdlPECUYTXjCJN52/IPY6NfUP8OsKuTQ9UNTyi8aQpLIEBw4ymc1CuTu/lWPXB
	ZD5HrXbB4jy8oyolmkTa1j1qj0q2507wAIAYLXRayhiKutFc/RZdD8V8RqOWG0VRJ6vzbYbsEgC
	QUkkZJufBeHVd+rK+Hg86QbJ+0BDNZ4GY1oxShO+Ej/7M4KpYI7k7k9CJdfkHJN+e2/CNOKob4P
	He/D9sYs4/i7XZfvwWH0XbIZwPM5h7WOAzf0/nz9JyHPHml6U9sI+GbeQTQn23OepQd3uPzjY9j
	pJkbZ
X-Received: by 2002:a05:6a00:181b:b0:89f:d449:753c with SMTP id d2e1a72fcca58-8de2c4680c5mr796725b3a.10.1796352807023;
        Thu, 03 Dec 2026 18:53:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de121f3f95sm539936b3a.11.2026.12.03.18.53.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:26 -0800 (PST)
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
Subject: [PATCH 3/4] usb: misc: onboard_usb_dev: Create pdevs for secondary root hubs
Date: Fri,  4 Dec 2026 10:52:41 +0800
Message-ID: <20261204025243.807657-4-wenst@chromium.org>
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

onboard_dev_create_pdevs() previously skipped root hubs of secondary
(USB 3.x) HCDs because both the primary and secondary root hubs share
the same HCD device tree node, and usb_of_get_device_node() did not map
root hub port numbers to raw port numbers. Scanning both root hubs
would have queried the same 1..maxchild reg values twice; on the second
pass, of_platform_device_create() would reject the already-populated
(OF_POPULATED) device node and log a "failed to create platform device"
error.

Now that usb_of_get_device_node() resolves root hub port numbers via
usb_hcd_find_raw_port_number(), primary and secondary root hubs on xHCI
controllers map to disjoint raw port ranges. Returning early for
secondary root hubs means onboard_dev_create_pdevs() now only visits
the primary (USB 2.0) root hub's ports and never creates platform
devices for standalone USB 3.x onboard devices without a peer-hub
(such as USB 3.0 Ethernet or SATA bridges) attached directly to a
secondary root hub. On SuperSpeed-first xHCI controllers where raw
port 1 belongs to the secondary root hub, this would also regress any
such device at reg = <1> that previously matched the unmapped primary
root hub index.

No in-tree boards are broken by this change: all properly described
in-tree USB 3.x onboard devices attached directly to xHCI root hubs are
dual-speed hubs with a "peer-hub" property (whose platform device is
created via the USB 2.0 peer on the primary root hub), and the
USB 3.0-only non-hub devices supported by this driver have no in-tree
device tree users yet. The one outlier, meson-libretech-cottonwood.dtsi,
describes a GL3510 hub with only its USB 3.0 compatible ("usb5e3,626")
and no "peer-hub" property at reg = <1> (a USB 2.0 port on the Amlogic
G12B/SM1 DWC3 controller), so its platform device is still created via
the primary root hub.

Stop skipping secondary root hubs in onboard_dev_create_pdevs() and
update its kernel-doc comment to match. Dual-speed onboard hubs with a
"peer-hub" property are already deduplicated by the
!usb_hcd_is_primary_hcd(hcd) check inside the loop, and each root hub
tracks and destroys its own platform devices in its hub->onboard_devs
list.

This issue was flagged during a review by an AI coding agent
(Antigravity). The code change and commit message were drafted by the
agent and reviewed by me. Runtime-tested on MT8195 Cherry Dojo with a
dual-speed onboard hub (verifying no duplicate platform device is
created on the secondary root hub); the standalone USB 3.x device
(without peer-hub) path is compile-tested only.

Fixes: 8bc063641ceb ("usb: misc: Add onboard_usb_hub driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/misc/onboard_usb_dev_pdevs.c | 26 ++++++++----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev_pdevs.c b/drivers/usb/misc/onboard_usb_dev_pdevs.c
index cdb6949e18ec..5cbc8b632097 100644
--- a/drivers/usb/misc/onboard_usb_dev_pdevs.c
+++ b/drivers/usb/misc/onboard_usb_dev_pdevs.c
@@ -48,21 +48,16 @@ static bool of_is_onboard_usb_dev(struct device_node *np)
  *
  * Root hubs don't have dedicated device tree nodes, but use the node of their
  * HCD. The primary and secondary HCD are usually represented by a single DT
- * node. That means the root hubs of the primary and secondary HCD share the
- * same device tree node (the HCD node). As a result this function can be called
- * twice with the same DT node for root hubs. We only want to create a single
- * platform device for each physical onboard device, hence for root hubs the
- * loop is only executed for the root hub of the primary HCD. Since the function
- * scans through all child nodes it still creates pdevs for onboard devices
- * connected to the root hub of the secondary HCD if needed.
+ * node, so their root hubs share the same device tree node (the HCD node).
+ * Because usb_of_get_device_node() maps root hub port numbers to raw port
+ * numbers, each root hub only visits the child nodes connected to its own
+ * ports and creates platform devices for onboard devices attached to them.
  *
- * Further there must be only one platform device for onboard hubs with a peer
- * hub (the hub is a single physical device). To achieve this two measures are
- * taken: pdevs for onboard hubs with a peer are only created when the function
- * is called on behalf of the parent hub that is connected to the primary HCD
- * (directly or through other hubs). For onboard hubs connected to root hubs
- * the function processes the nodes of both peers. A platform device is only
- * created if the peer hub doesn't have one already.
+ * Further, there must be only one platform device for onboard hubs with a peer
+ * hub (the hub is a single physical device). To achieve this, pdevs for onboard
+ * hubs with a peer are only created when the function is called on behalf of a
+ * parent hub that is connected to the primary HCD (directly or through other
+ * hubs), and only if the peer hub doesn't have one already.
  */
 void onboard_dev_create_pdevs(struct usb_device *parent_hub, struct list_head *pdev_list)
 {
@@ -75,9 +70,6 @@ void onboard_dev_create_pdevs(struct usb_device *parent_hub, struct list_head *p
 	if (!parent_hub->dev.of_node)
 		return;
 
-	if (!parent_hub->parent && !usb_hcd_is_primary_hcd(hcd))
-		return;
-
 	for (i = 1; i <= parent_hub->maxchild; i++) {
 		np = usb_of_get_device_node(parent_hub, i);
 		if (!np)
-- 
2.56.1.915.g69d5ec7298-goog

