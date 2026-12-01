Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.65.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120076;
	b=FxNwAK/M1TD9lVrleTvKXKh9GYIWqB4A3+w+pd+Cd8TxTlBrDdN09tLqou1N9AvYa/f5
	 0bX4c5NJIC+KYD7V1vHU+tQT9kKwmMED99t2i8pmkRVhAt4RQm2Plo5laEUyBq90CmtLb
	 s6B86dJnNA0dO/BR1IrYjauoT8XMW//8b+0uiR1TvIzEDlhyk0s3DaFUapFLYy56fmFFy
	 AYDQGrbLskw8IhRRPJkaxJ5+vHSxAS5deAdVPJFV0R6tdJPMIt8B/OtMlr5Qt+lw5fLql
	 OSIuRLNb0RU6sLbSrDNxcIzbl7jyGyyQgtPiHj6Cs3k0PpvOnaJywg90lAMNgKOGdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120076;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-JNJ;
	bh=EMoYitAXNjXuyH3RU0RN4qKiMRGiasCLYRdROVCCEDk=;
	b=M53zeP+iBhufvEpXlF5Bhxfb7R/FcMRoAPZx6pLqdYmVsBaEKfxACl2hKO1zssBmSFVZ
	 Lj8kGVnIlr2r+L30FwMFnFFCXRze393sd0NwJ/o4pavc3Ou04NKv2W+kDKn/1XGRnbdYY
	 5HGgcGksPnYNfH9VZHyiXEaKbL5oOQmmNfTBrc5XjbTv94/tkYClY/6CwPcfAOnM+Y4My
	 /tK2BjHDu6Oh2gYnnsipGchsgp5ocQTCfxf6yVpWLjrusTnhYWOVz44vrcQ8aJn6UU82R
	 WfMzZzPT5p+3GXhD8XqAMDkb8j3mM3xWsLsT6vY8PtgttRPnFFIUKwW2CE3gakkCd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ynnk.dev;
	spf=pass smtp.mailfrom=ynnk.dev;
	dkim=pass header.d=ynnk.dev header.i=@ynnk.dev header.a=rsa-sha256 header.s=sig1 header.b=ix8vEVHF;
	arc=none smtp.remote-ip=57.103.65.209
Received: from outbound.pv.icloud.com (pv-2004d-snip4-8.eps.apple.com [57.103.65.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D843606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 10:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D843606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ynnk.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ynnk.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ynnk.dev header.i=@ynnk.dev header.a=rsa-sha256 header.s=sig1 header.b=ix8vEVHF
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-0 (Postfix) with ESMTPS id 62F901801495;
	Tue, 01 Dec 2026 10:14:33 +0000 (UTC)
X-ICL-RepId: 01a23119-543b-7f96-b37c-0c210c62fd16
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ynnk.dev; s=sig1; t=1796120074; x=1827656074; bh=EMoYitAXNjXuyH3RU0RN4qKiMRGiasCLYRdROVCCEDk=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=ix8vEVHFxnAGbazo0OTc5aCilfgE3RvrmhAhhBZHZjCk0cmb8fJqyTIRX/VzgjYWgQe+2bExU4PVKh0s6DQKcYnOEWLyic5BUOEDWS4BNlx7tFGDFNAtrED/GvxrcUgGMV2/fOFJ8UINOZoSt5A8uckEnHusnc9vMhQywGjENNgdt3ZewMRGIO81yNu5hEO4xdJogUUw+TSEDWNcU94CvMA8ReWUoZSdrPmwRNG+Z+l0oOhk42ep+sDPHnHW7cTK7EYxNQaAnLb7m5NcuKEpwLZsYxIHss+MqBIoNEAd8pE0pHjQEjoQDNoKa0/GO/k73UY7XJa6DCZY7uTKR6L4Mw==
mail-alias-created-date: 1686161252489
Received: from notyourlaptop.clients.bit.guest.onway.cloud (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-0 (Postfix) with ESMTPSA id 96F6B18014A4;
	Tue, 01 Dec 2026 10:14:30 +0000 (UTC)
From: =?UTF-8?q?Yannick=20M=C3=BCller?= <mail@ynnk.dev>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	=?UTF-8?q?Yannick=20M=C3=BCller?= <mail@ynnk.dev>
Subject: [PATCH net] net: hso: fix use-after-free after failed tty open
Date: Tue,  1 Dec 2026 11:13:36 +0100
Message-ID: <20261201101336.164922-1-mail@ynnk.dev>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: XZwM0zdP5Nu6lwcFE0lCUXsozrX5WVJO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7UvKLhRsZyGH
 MclH6Rl+dUPQR4sRmvkmXRh/SBxk/HwuviUCOMpO7ENtAuh7XGLu2HTa6PrXOnHJpBpEWEFIlac
 UUu1YtMTYMitE0x4XzwhNwSVshmcmag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7mORV4jZJR4R
 CqNPOhfKQ0SY8DpAC/CCgPQ5DoceYY3byfc3RayxOzQ1DtcpjHpUTTRmGfQSPT8mn/e56qkygD9
 lK0A0qoIntxzKnMXN9sBncgZbMfTIkFSogtgfzCMnUVyPYj8EmHNmyNSKVP5KmTeJ/CMQinHcPd
 3+XvqkDkwOVyCS0OB8XjYwqKNRYM3GYA3iPPvVUcO8l3ajiyZ/sac4ovqw6yGr3ogpALNttd06j
 8iv5itXQ8RKjWjF8abRCFwX9quqOrbgSEltnzTb+DSIhrduAGa4Ab+Q77i2MzP+XpYHcbkz2UKw
 9EOiOSeV2iwYbzvFvdnbzauDk2AzWFT5cwPo2QE5uoEh8xGfw+95gyXWNDlFw0=
X-Proofpoint-GUID: XZwM0zdP5Nu6lwcFE0lCUXsozrX5WVJO
X-Authority-Info-Out: v=2.4 cv=J/s/fwnS c=1 sm=1 tr=0 ts=6b0e9e0a
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=hnSFvG8eRDSKuwTuik2m:22 a=VwQbUJbxAAAA:8 a=CV_PG_Tdo3cl8AbMPRsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABqIpz+EE7JZ7WahRrNo0HmacqdKqMAPypVLOU6FI41GWiPHijCUofW9WxpPWzl9
 c9q5BT2ZHG9VDDXDpnwchPsgyK8zK1w2R/5cEZ+l+Nh3V0/QRqNcy2kSol+8yFekk/IQh9
 s3ybjL3FjpgsfX+Hz8NR7B4MoanS+avB2vQDDcux5yV7ULYscRy19gZ4MzDcgnzRZMVlt/
 tUA/6dNvEaZ3d8lMIGEiFBJ8E+syELH9u1GV1X7tAsAqaQKm1OcOk30nAmHzBWU7sP3pVw
 5H5eOlXjpCCh6BQfct41ci7wif7eF+vLUkwqLj9DAs08PinNGfx5DYLtx4gk7ioIezxvw6
 GQ8Z0G/WnLsG8BhKIBFewqBbLsgctPW5FcojUwUazgFrAY7CD6H6SPxNza8gHA+p1UFkTN
 y883lWA4OMo+PaENs2uB2WfI39JgZRd0Mq8VCJyRjYvzKNkoSQDJeONtoVsS3bHb2shX4d
 fhe9iCBHtIBeAtqy5kxvQiYok5rly0GopqDpxAYgo/NMwVuk/RkNDU9K2zDDBErRAoTZZ4
 Hp3vpxHP14qZZiAQ7Hv8epoXjM5VjEFmFHZdCDMnQU93cynZgdmsJk5B125y8QjdNv7sIn
 jnG4g0mkoHIJuJ2CxI/TI1j2cf0bONt5ciLkpQO3YMd/T9FFgaNwbwa3qXc+l+V1dGhCMG
 nPHOcHstuOb5Y11d0JrQTsfiyxu3wL6QM4dnJvlMpKS9kT2cOd2wilWahB7IcuCGp2ho9l
 ZO2Fl1JvtSfNYrx2rjQRLw2IKIZWUhz15ZpoOcEwzumLjIcOdKas7VMC7jmDvB+qmcXcNP
 IsS/Md3+GycBzHIggKfLC3c+0pEgWBGBfeM1lgFJFA43y6Ccgm5kVzMJvzd9Yeq2rrGGhf
 1NcLjmvq5wNnN6rLY+F9YoNHvVSqXLn2RNVmPfFKomMy3n33ekTuf9nVA7UZCTMOMqjrXi
 wh/YwB+JM/wulsbDHe3M2pCgsRyJLJVFGpDuVcYiwX+xM9MYpCoOjHHNkQLXAUCIVGyNzW
 5SnJnORtdSDErUgCmMSV+4UPpyAOxXWCqHIdjFCskDWSbb9qBQoCkNyGg7NV4s2jpJ7hDg
 38wzfBiyr97fvEL+4ZJNTfEJejeM6aSwDpEW289CWDC7gloUO+HIJkOyU09v/VGjFN20uT
 WqI7PC4ZWt+qRdQigOU0SDGlHUjpus3x1EDHP7bTGV5kxeZwvjxDk86K/s2/L+z1nJErNo
 UeWr3Azfc+39bbcoQt+0R/yhTgxeAh4SHOQmeieAQVfgDpchiCjwJtN18jVpo6c9RYG9+l
 6nq+nVCWILS57rADKrZa+qgoxtX8OxKyIfM0e7uwgk

hso_serial_open() takes a reference to the serial device only if the
first open succeeds. The tty core, however, calls the cleanup()
operation after a failed open as well, and hso_serial_cleanup() drops a
reference whenever the driver data of the tty is set, which
hso_serial_open() does before it tries to start the device.

A first open that fails to start the device therefore drops the
reference taken at probe. The serial device is freed while its tty
device and its serial_table[] entry are still registered, and the next
open or the disconnect uses the freed memory.

Take the reference when the tty is bound to the serial device instead,
so that cleanup() always drops a reference that the tty holds.

The failed open has dropped one reference too many since the driver was
added. Commit 29bd3bc1194c ("hso: fix crash when device disappears
while serial port is open") only moved the final drop from close() to
cleanup().

Fixes: 72dc1c096c70 ("HSO: add option hso driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yannick Müller <mail@ynnk.dev>
---
 drivers/net/usb/hso.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/hso.c b/drivers/net/usb/hso.c
index 71caa3764b23..9d43e573d347 100644
--- a/drivers/net/usb/hso.c
+++ b/drivers/net/usb/hso.c
@@ -1250,7 +1250,11 @@ static int hso_serial_open(struct tty_struct *tty, struct file *filp)
 	hso_dbg(0x1, "Opening %d\n", serial->minor);
 
 	/* setup */
-	tty->driver_data = serial;
+	if (tty->driver_data != serial) {
+		/* The tty holds a reference until hso_serial_cleanup(). */
+		kref_get(&serial->parent->ref);
+		tty->driver_data = serial;
+	}
 	tty_port_tty_set(&serial->port, tty);
 
 	/* check for port already opened, if not set the termios */
@@ -1265,8 +1269,6 @@ static int hso_serial_open(struct tty_struct *tty, struct file *filp)
 		if (result) {
 			hso_stop_serial_device(serial->parent);
 			serial->port.count--;
-		} else {
-			kref_get(&serial->parent->ref);
 		}
 	} else {
 		hso_dbg(0x1, "Port was already open\n");

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.47.3

