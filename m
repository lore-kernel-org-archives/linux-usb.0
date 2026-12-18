Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.78.192.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585934;
	b=knCNASYc9KKp5xNakT1REOcUZs/FL4JW/Y7al6iRih+mXEJhoKgImT4t2Xkb0rarCLWF
	 JRVkf9OGLa50GOa/Fsgn6DZVzqBxHRVjlwvgNUHiQS08pH6JmmiOUTrIxq9LgZ1MlNmPi
	 q7fDiyzijBWOceSqfXIwq1RQu6YYEvGXm+vdBqb6QNxGrtTVZBsy+oJRpfuFy4iOjYpjj
	 RFIqm8LWZCqjRz0HGed7ac7dnuix/5JzBQu/NAVT2yAH1MtGfUNCYAVhw3k4Mb29tondd
	 uXYXws2rE1l004OYhbiXWJQU0K2g00uIjOVYAM/9gL5tJspmrTZ1pGGH2YMJX5hR23Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585934;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GARf70RhLIdydoQNuhunIreUbQWPIluvHCXPelVZpB0=;
	b=bVH8dVEhXabCrPuqZso9M5ouoaz7aeuLjMC4L8RxX38tfUddo0JMHGl8RV4bVLaYvRKZ
	 ALxmBrCIe2xK2IXanUJoWBiWQTvEns02BeRhkgzPoW9AENd3Qzq6EOenQNLMa9STdZnmr
	 W85X5cJS/XsL5l1gffb2ySzsTDTOnzasmN9vBWPc9tqDMHNMSr+PuKgqbOGY7mywZbgE8
	 q1PKqF/rckWVFKK7ltXT8wBYtfQkRnv/YSPBCRrlRMu/yt7HJ51O28Z3mfxAt/rw/ZfF0
	 67yoIWDJkRanmSGzJRN+/rVxIQDb+YGaUiombPuMH0gEK5WU5b6Kfh8Q/zJBVOCd7rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=queercoded.lgbt;
	spf=pass smtp.mailfrom=queercoded.lgbt;
	dkim=pass header.d=queercoded.lgbt header.i=@queercoded.lgbt header.a=rsa-sha256 header.s=dkim header.b=E7Ds6CDd;
	arc=none smtp.remote-ip=5.78.192.140
Received: from mail.queercoded.lgbt (mail.queercoded.lgbt [5.78.192.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D9C606A336
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=queercoded.lgbt
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queercoded.lgbt
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queercoded.lgbt header.i=@queercoded.lgbt header.a=rsa-sha256 header.s=dkim header.b=E7Ds6CDd
Received: from mail.queercoded.lgbt (unknown [100.65.40.31])
	by mail.queercoded.lgbt (Postfix) with ESMTP id 1DC5F1F537;
	Fri, 18 Dec 2026 09:25:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6CC701CB64;
	Fri, 18 Dec 2026 03:25:24 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queercoded.lgbt;
	s=dkim; t=1797585926; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=GARf70RhLIdydoQNuhunIreUbQWPIluvHCXPelVZpB0=;
	b=E7Ds6CDd8R47Si/K30zxQgMCJdi6ZpesJyCU0VOFNUuzf04LJduAvb2ugVfLaiyiai6IEL
	m/yVK+/EjU/NCyodP5uK1x5WsTV4k104RaZZA6BXgpPS1OlIuP7Dya4daBfk90y3QtFSRf
	e2bcNTh4uxDXTwlquCkvE9BqRv1Jch0b1hi3yAwSCBRJXBwOyRy2RxES0fyAZaUrDFX0H6
	qlphce39kE+OwIzQoKktYeRUhYY2U4tpjLmioi2diWkQScdxrgCERuFVnVa8CeXHJLlZU0
	LRLOOQ67T5PtW8nE9Mau4GtI9i2zmBYLr3lZFVhnAXflkzIl3RWRX9blmm6aHQ==
From: Kassie Frisk <kassie@queercoded.lgbt>
To: stern@rowland.harvard.edu
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Kassie Frisk <kassie@queercoded.lgbt>
Subject: [RFC PATCH] usb-storage: Fix MODE SENSE response truncation on TEAC UF000x
Date: Fri, 18 Dec 2026 03:25:12 -0600
Message-ID: <20261218092512.13167-1-kassie@queercoded.lgbt>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

While experimenting with a TEAC USB floppy disk drive to archive old
software and create a CP/M disk for my Bondwell Model 2, I discovered
that MODE SENSE requests were returning truncated responses.

I initially suspected an issue with sg_modes, but the problem persisted
when issuing commands directly using sg_raw. Further testing using
libusb bypassed the USB storage driver and successfully retrieved the
complete 40-byte response for mode page 0x05.

The cause was identified in drivers/usb/storage/protocol.c, where
usb_stor_ufi_command() unconditionally reduces the MODE_SENSE_10
allocation length to eight bytes, regardless of the requested length.

Removing this restriction revealed that the device appears to ignore
the upper byte of the allocation length, causing requests of 256 bytes
or more to exhibit wraparound behavior.

Preserve allocation lengths up to 255 bytes and clamp larger requests
to 255 bytes. Restrict this change to the tested device (0644:0000,
revision 0200) to preserve existing behavior for other UFI devices.

Verify the fix by rebuilding and loading the USB storage module
natively on Linux 7.3.8. Further verify the change by building upstream
Linux 7.4-rc7 and booting it in QEMU with physical USB passthrough.

USB captures confirm that an 8192-byte request previously resulted in
an eight-byte allocation and response. With the change applied, the
transmitted allocation is 255 bytes and the complete 40-byte response
is returned.

Full disk reads before and after the change produce identical SHA-256
checksums. The modified source also passes sparse, compilation with
KCFLAGS=-W, and checkpatch without warnings.

Signed-off-by: Kassie Frisk <kassie@queercoded.lgbt>
---

Reproducer:

  sg_modes --page=0x05 --hex -vv /dev/sg0

Expected response: 40 bytes
Original response: 8 bytes
Patched response: 40 bytes

I would appreciate feedback on whether device-specific matching
is the preferred approach for handling this issue.

Runtime testing was performed on x86-64 with physical hardware.
Other UFI devices and architectures have not been tested.

The all-pages response (0x3f) exhibited a separate apparent
firmware anomaly that is not addressed by this patch.

 drivers/usb/storage/protocol.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/storage/protocol.c b/drivers/usb/storage/protocol.c
index 0cff54ad9..b9182d50f 100644
--- a/drivers/usb/storage/protocol.c
+++ b/drivers/usb/storage/protocol.c
@@ -29,8 +29,10 @@
 
 #include <linux/highmem.h>
 #include <linux/export.h>
+#include <linux/usb.h>
 #include <scsi/scsi.h>
 #include <scsi/scsi_cmnd.h>
+#include <asm/byteorder.h>
 
 #include "usb.h"
 #include "protocol.h"
@@ -85,10 +87,24 @@ void usb_stor_ufi_command(struct scsi_cmnd *srb, struct us_data *us)
 		srb->cmnd[4] = 36;
 		break;
 
-		/* again, for MODE_SENSE_10, we get the minimum (8) */
+		/* Handle MODE SENSE allocation length compatibility. */
 	case MODE_SENSE_10:
-		srb->cmnd[7] = 0;
-		srb->cmnd[8] = 8;
+		if (le16_to_cpu(us->pusb_dev->descriptor.idVendor) == 0x0644 &&
+		    le16_to_cpu(us->pusb_dev->descriptor.idProduct) == 0x0000 &&
+		    le16_to_cpu(us->pusb_dev->descriptor.bcdDevice) == 0x0200) {
+			/*
+			 * TEAC UF000x ignores the upper byte of
+			 * the MODE SENSE allocation length.
+			 */
+			if (srb->cmnd[7]) {
+				srb->cmnd[7] = 0;
+				srb->cmnd[8] = 0xff;
+			}
+		} else {
+			/* Preserve legacy UFI behavior. */
+			srb->cmnd[7] = 0;
+			srb->cmnd[8] = 8;
+		}
 		break;
 
 		/* for REQUEST_SENSE, UFI devices only ever return 18 bytes */

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.56.1

