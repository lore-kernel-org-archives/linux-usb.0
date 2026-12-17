Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544060;
	b=dMKUwt8jLYjLeNI3U8bWlDfwxM0WM0rcPLfX/C7XLYix7+KHB3fNbGhGAGuNYWYI5jv8
	 dd4zRHUIcT05wUCFruUWkR9gmAd1NS5nd9jNgSu5sWGtuUBdcNdDW8YJ/KXhglzThEHHt
	 6++6MJarqrngtI9ZEB9jkA4W+YGzJXwSkQCm5K3WIUlyCUpYYX4WmQ+e2Bo/cAdzMdkrh
	 PYKwqPQcZJsVwyl0jiNgjpbFmSVQsWZJiGtpZNeWzJPpPl0mvlkv6h8Ry3acg/61nRwxg
	 rn5iBCj/PiTYDIkvwbcZYwsUnZopCn888LmbyY/Nsyn2TyLbFl8MAajhaYB3oZ7GtaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=INK4hnQbNI8zphcbWTeHDUbAyks4vvt+iXN1G3lEInY=;
	b=hpjx66zjUU/pHxuu6ImeYviyhWGG8VBm4Em1ErgENuZQdIcpX/IWaDDETievAoQ3fSiS
	 IYNaRo7ZijJrLa/ft7qVOYyPhOpktIjXSeg/MXrCWjvu3OV2teCfEdOlmKYnTHM3tzZVw
	 I8UZ9mQiej862KCwqtNqXyKXOio0olcY+16DoNmbnCt6QJzt5cMZpZ07HEaUGhL80t4Mn
	 WToqAs3IejMQStP7ROGNibvT2ZQVRfGrp5mYAXLq/qvCk+pIeRtUXekBH+lP8d65Cl0ms
	 ogxN0cNHie4eO1vQH+9n1aKGPxLG0TBsUSzMRppOH2OdlesX8AwPTddsssf3QJmYWYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Twp5gQrt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D1D606A31D;
	Thu, 17 Dec 2026 21:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Twp5gQrt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797544060;
	b=yEVbTGojJ9lLH37ZKOGSKT9v8M4gTLkxb7mcW96GRS41XSM3YJkSNLvL8PbTzLJ374kc
	 Np1nANfNp1UuAiCD27UApEe/7CJo8tPb5gFWyUUboGfvcMXKFK38rvab2HKUg4nc8JMKB
	 Nfbc3fSJFJ6cVlnMv8YZF7oP/WUSrnQ3cme09fnFYgWe0ksphec2U7Ko1p1vsA4kj7bQA
	 GVrJ2WTgNed/uYdQLs53Uil/6ozZxWtnE2vZDTevVHhN+YEoDnT4aTwdjqV+0qof7QMJJ
	 EeY0oMJ47eUFf61SNjBtL3uH4aJaN6nEJSnBcMHXgG1c4uQJ6KhK2kNyJbq6otc0xxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797544060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=INK4hnQbNI8zphcbWTeHDUbAyks4vvt+iXN1G3lEInY=;
	b=U90UYi1skfptJPEGyJSpEoOR8FCewImZx2lUlPB0L8GCcNL8cSwb+csLSwD5enp+hoaK
	 8ykMxZW54xGO8TF/ohzGT3PJHnSG1FTnuX/yGtMyOhxapnReofedYLarAjixpjsE9wwJO
	 z8ETofU1AUuKWJULGWbDbUo102kpgaxJmOja7oLPIXhNFit8Px9IrofHtlLfpXTY71Qs5
	 ZL45hUNwmqI6d3jxOLj47er3Bxq5kIEo1Hq6tTeUSvIXCQCGa0DSGgrPJkuV1v/QC4tgB
	 gAUVKuCGRnZVm42wwnTS4+jrBjjQjgHallt7o/+pmOdh79iPVS3h5a+J09Fg+O3mUNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FC541F000D9;
	Thu, 17 Dec 2026 21:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544060;
	bh=INK4hnQbNI8zphcbWTeHDUbAyks4vvt+iXN1G3lEInY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Twp5gQrtN8dv2QM7Yzv+Eyf8Zouskq/o0OFa854hYg2J5o5z2r18hJ0Sbfk8VEWRl
	 rEL+1f+95g53p9HI7N4TBI8+9/yhJgO9Yp86JuNnbloF+b8ULGeGyDAHrCfIPx7HdL
	 o0dRoeEypWKsO+QaVmwMl0CJExZjtbk2DbrDO+qrRPrzQeF5zr07I5B/WcEoWas6uL
	 zUlE3FMQxc04kg0HV//N3GHi8uZydTje0JMj4AZo0/q735CZQX4UIkFeznG2ohM/Ya
	 aIG84SFn2qhBQCkXOrkjfAQtwgtslYtiMpFwGpC3Yi2x7kfvX6eGatzB7fqXv7kvT9
	 6dNHhkz3ULDxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83BB2412BD;
	Thu, 17 Dec 2026 21:47:39 +0000 (UTC)
From: Thomas Breitner via B4 Relay <devnull+mail.thms.de@kernel.org>
Date: Thu, 17 Dec 2026 22:47:21 +0100
Subject: [PATCH net-next] r8152: Add MAC passthrough support for RTL8156
 behind Lenovo hubs
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-r8152-rtl8156-macpassthru-v1-1-91a888678c7e@thms.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7YBJSCpeRVzEdGIjGsvMtBRK7
 27U1efxeW8DIS4kcO42YFqKlHdtYA4dpDHWO2EZGoM92mCs8cgn4y2yPtsGfMU0RREdecbeDS7
 H3PvgMjR/Yspl/bUvUEmx0qpw/T8y3x6U9JuGff8Aw3jMZ4cAAAA=
X-Change-ID: 20261215-r8152-rtl8156-macpassthru-73d3faf7563f
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hayes Wang <hayeswang@realtek.com>, 
 Chih Kai Hsu <hsu.chih.kai@realtek.com>, 
 Birger Koblitz <mail@birger-koblitz.de>, linux-usb@vger.kernel.org, 
 netdev@vger.kernel.org, Thomas Breitner <mail@thms.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797544058; l=2233;
 i=mail@thms.de; s=20261217; h=from:subject:message-id;
 bh=SUJl94bcfduqYQarC6PkvP+jsC3398vynaDVwlDn2r8=;
 b=bxbpohyzM6BM3U9yw0zlnmQyKbMDROfrR3ZSG3CMBkJz1cvsfKniOXBGgMRLCCXYzGrVpPoRE
 CBPJRPrYOB8CYEjcflWMudScsw5gQLILKLE1CJbGKC4At7zahCLRM8x
X-Developer-Key: i=mail@thms.de; a=ed25519;
 pk=hGg8H6ZWXKKuBX+x0iKsdlGJrd59qzgOMbuffAnV800=
X-Endpoint-Received: by B4 Relay for mail@thms.de/20261217 with
 auth_id=1916
X-Original-From: Thomas Breitner <mail@thms.de>
Reply-To: mail@thms.de
Content-Transfer-Encoding: 7bit

From: Thomas Breitner <mail@thms.de>

The Lenovo ThinkVision P32UD-40 monitor has a built-in dock with a
Realtek RTL8156B Ethernet controller (0bda:8156) behind a Lenovo USB
hub (17ef:10ec). MAC address passthrough does not work with it: the
port keeps its own MAC address instead of using the laptop's address
from ACPI (\MACA), even with MAC address passthrough enabled in
BIOS/UEFI.

For Realtek devices behind a Lenovo hub,
rtl8152_supports_lenovo_macpassthru() currently only matches product ID
0x8153. This check was added in commit f01cdcf891a5 ("net: usb: r8152:
Add in new Devices that are supported for Mac-Passthru").

Add product ID 0x8156 to rtl8152_supports_lenovo_macpassthru() to
extend the existing Lenovo MAC passthrough check to RTL8156 devices.
As with 0x8153, this also affects standalone RTL8156 USB adapters
plugged into a Lenovo hub: they then use the laptop's MAC address
instead of their own.

Observed in daily use after replacing a ThinkVision P32P-30 with the
P32UD-40. Tested on a ThinkPad X1 Carbon Gen 14 with the P32UD-40 using
the net-next r8152 driver (2026-12-17) built against a 7.4-rc6 kernel:
passthrough works on driver load, after replugging the dock, and across
suspend and resume. With the 7.4-rc6 driver and the same change, it
also works across a reboot.

AI (Claude, Gemini) assisted in locating the missing ID, drafting the
change and this commit message, and preparing the test build. I
reviewed the code and commit message and performed all hardware tests.

Signed-off-by: Thomas Breitner <mail@thms.de>
---
 drivers/net/usb/r8152.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index b9817055f450..2e1f86f87b3f 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -10105,6 +10105,7 @@ static bool rtl8152_supports_lenovo_macpassthru(struct usb_device *udev)
 	} else if (vendor_id == VENDOR_ID_REALTEK && parent_vendor_id == VENDOR_ID_LENOVO) {
 		switch (product_id) {
 		case 0x8153:
+		case 0x8156:
 			return 1;
 		}
 	}

---
base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
change-id: 20261215-r8152-rtl8156-macpassthru-73d3faf7563f

Best regards,
--  
Thomas Breitner <mail@thms.de>


