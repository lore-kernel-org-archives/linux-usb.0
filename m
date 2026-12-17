Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494235;
	b=gAiIGfp240uzt+69l3PwBzlU0Wvo7+sktt4JkJ+70zV2fhYw1FnF4rlK8IWectBtALi1
	 Qy6SY0Zl1plNeauEBMMjKnNBr72jxjazItKdE302VSork3eAxO5ZMs2zCt+t3HhJyVR+R
	 LDWCFWB8yX5gWwN4NPnYomsT6uL+yNyK4XrIchfVbiv9b+oviL+RFOiC+SwNpbf9oPZup
	 b9Jzc2YS0Sb4mpI/bjcoyLlPQMbq/zMkIxlM3UFRtxBUARRbY4A6OTAmSeoGEOCbPw3Pu
	 ITGx/WuQYVpruJROx4IHGlrlDIAZKhtkNJFC/V5WvPERCi+dMxb5jLA2TxKE/EvSS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494235;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=ZleLRTw+9CILZXc3g6XqZGAs7FoqnLTEmItGm7FkHrA=;
	b=pn/yTdeEN2QHPWuiDQNMTTuyasz31s838M+UNePgZGl/fjL9UGVKmi/4TQr5UR9eOgGX
	 cOeba2KZ9+FrdJqN6O1B3IXb881KkZsW7jfBIlzpWUxdB7Y2nHwaQqvo1X6ogwJMD8xiF
	 ZqN2paDqaMTuBLuAad0Cf4okzEo6JuYVdNow1mEn7RzhwQ/67+ruVKN0N+pDuRSomQLtk
	 jj7A8zbnzEdk5+cYYSDtFc9rbGy6hENrvbodP0m8vLZp3y4Kk4H+LTP2rbv6FKYWvo9aL
	 EeZmYI7kkn8Zbj1QJIpiyS6QSElLcJ4bfIrONXnpuXQvBi4mfnMM+bALPK5JFSKig2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KVB4lAgg;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E57606A32D;
	Thu, 17 Dec 2026 07:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KVB4lAgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZleLRTw+9CILZXc3g6XqZGAs7FoqnLTEmItGm7FkHrA=; b=KVB4lAggnojNWXt2Unh7ilz/ZT
	iowLrCOG4EbPtzVTox7PX+x5sfWZsWEV3LBFqdJqxaNey4+zDu//WUxel95ugx8PH8xz6DeLsHB9R
	UZ8Q/jHaUWlvnyo0b1OvKWVNtFI9SFMgE3eVe8tWtihgIwnHVYS8eUekgmO3CnlpBE0P0cFac846c
	fN8a1GfrFAzO6uYxbLyMKCEOq3vXq9UM6zrJ2w3GSDFsVSNhN9hEnMRzUN0Q7Elvi08WiYYJ6ETWs
	r12/4PqLuJBS9TJMoy8/qR3xeBVOBj9eukXtxaUCtVMON9CA6Sn87P9LLnD1jdUuNhIXdMm679lnN
	5XY+1wUQ==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000FFW-2O;
	Thu, 17 Dec 2026 08:57:11 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000H1a-1z;
	Thu, 17 Dec 2026 08:57:11 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH v3 2/3] usb: misc: onboard_usb_dev: Add support for Microchip USB5734
Date: Thu, 17 Dec 2026 08:57:03 +0100
Message-ID: <20261217075706.3505976-3-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28214/Thu Dec 17 07:29:34 2026)

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

USB5735 and USB5745 are almost identical, add it as a compatible. The IDs
need to be checked as well when initializing using the SMBus.
Support for dynamically reversing direction of upstream and first downstream
port can be added when needed. Both models share the same annotation
note AN1903 for configuration.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
Changes in v2:
* Add device IDs to usb_device_id table as well
* Add device IDs to initialization check

 drivers/usb/misc/onboard_usb_dev.c | 6 +++++-
 drivers/usb/misc/onboard_usb_dev.h | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index 20ae3fbbf6f9b..3979b28b179b5 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -496,7 +496,9 @@ static int onboard_dev_probe(struct platform_device *pdev)
 			goto err_power_off;
 		}
 
-		if (of_device_is_compatible(pdev->dev.of_node, "usb424,2744") ||
+		if (of_device_is_compatible(pdev->dev.of_node, "usb424,2734") ||
+		    of_device_is_compatible(pdev->dev.of_node, "usb424,2744") ||
+		    of_device_is_compatible(pdev->dev.of_node, "usb424,5734") ||
 		    of_device_is_compatible(pdev->dev.of_node, "usb424,5744")) {
 			err = onboard_dev_5744_i2c_init(client);
 			onboard_dev->always_powered_in_suspend = true;
@@ -694,8 +696,10 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2422) }, /* USB2422 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2514) }, /* USB2514B USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2517) }, /* USB2517 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2734) }, /* USB5734 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x4604) }, /* USB4604 HSIC HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5734) }, /* USB5734 USB 3.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5744) }, /* USB5744 USB 3.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x5511) }, /* PS5511 USB 3.2 */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x55a1) }, /* PS5511 USB 2.0 */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d08f1778647fd..5061a0e97bf20 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -183,8 +183,10 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
 	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
+	{ .compatible = "usb424,2734", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,4604", .data = &microchip_usb4604_data, },
+	{ .compatible = "usb424,5734", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
 	{ .compatible = "usb451,8027", .data = &ti_tusb8020b_data, },
-- 
2.55.0

