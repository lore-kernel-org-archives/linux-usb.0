Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296770;
	b=DuHyrSdzkK8ga8Ug/Nwlrx2U88N0HQl2+N6GjbZOfQqOD8nJBACiXimUxv9K3qA5KCH/
	 8uStPVqbM3jggGaVHLiW5q8w55BqnsvGaW3MN8uDo6H5IgctMUEXKfLpzwDmYutysqs77
	 jOlvnwNc32l0/DGJSJ/n6B4DuSiI3LRAShELzxAt7PW6cWboU6wv53MWZBpAhn2OiETY8
	 HZrPFbOHrQ2is9M+iNQZUSi6ROakJdmzfEdQUmghwXQeQfa/J2cz98AIoltSsQsuAjJJA
	 7uEkujJzS8DxAEeW4wIFi8IFJQhR1vesm737gpaAxlPQiOTfuZA+jgl/LFXQQNHwj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
	b=iy9sIBNS6N+R5RxWjg4AH9cgtgljt7OmwH/Ih7Zu5mxaPG1NyYqw5ryRL6o5nXBv/3gL
	 vbYyrhyiCj+P65dzXcFuq1/KdY7A7l6l555E1ja/RmmPpweXxJcqUou3XVEj4fbQylIAD
	 lTiQ8LNRAxvx8BbRQ9qdmQMv9+/TwXam2v2us1848DztQTftXXBd0Tge1od7XP5Mw6ol5
	 99KAGGvo3nYz/S86TXfdBdYRvd5W3VIyDjkF8NPaLlJiT54wNooZRplWmFqN4kx37SizP
	 jVAO19OkQhAipJMH6l21sfEj6/prr+pd0ysxvOAFdcHyotQT+xgbSYG+4dvI1Yz1bIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ6bh2aF;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF7D606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZ6bh2aF
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd69954c755so91303a12.3
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 17:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296769; x=1797901569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
        b=IZ6bh2aFAKGcjA8ohnO+J43nrz0++Ejx3hjT1kJAaaBd6MH3/+DxmQqMvtOLcbik9/
         wFh5BfgTuM/QGu9pAPU4FC67YF4vyZg9sB2SoOVb9G3K9d9tOVQupKHIlPRVTSIQ5vUD
         ZDYpxvmMgJHmSdWuNB6xEIn9Fvc4WinErJ7GO95qcvdzQ6P6hSKP+g5UHhl7kk1PqL/t
         dnkEiZCiEufukiodMY0ktcvPNsynzVNEyKvVDAPDcDamo8T3l6+ogyFgXxshD71xUMv0
         aYHMCJgRuYXOVuo2MofOLu/m6trfIWIJs0Rkmo5U00gfhVz8oV2ioXS1VNaWoto9hFR+
         ic+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296769; x=1797901569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y61li3y5Tj3GTvIMpVIhHI0s6ldLfMbARA54qElwSX4=;
        b=n8i1TzMeKMk4DnSEcG5IFddMUBZ8P0xsYHOgYo80b+XbDa530gtWgTJoLnKfAtEUBK
         heLQFgSYXilxTNJflEJ2iG8YkFIniCV0hghMZ3xsM/U9qkbOMszh/a3ebn71+6I4Hi3r
         t8ryiwxljx4HpOr1APhzx8QN2/pWQgZsMWvQne3QYbjNor8INVkW1v0RDi44ksbzXGLW
         GWeqDTi8ImAiktKB/OUcBVqlOSzpZoea5/culOUcz0pJSV49y3DSCJFEk90id9w31f6i
         TrvhbDrtE9YSRgmD9d18VPLmHu8yBVyJuO3dCcG+mPyukLzghtQVGRYK7xG6Q+Pv78c1
         mcYw==
X-Forwarded-Encrypted: i=1; AL+hErE0Ha8HkyibBguNDrRw4QBARHLY9J5u4E6qYan2Igl+X1UUoop8h8dbAqXD8cjy4WvZEh0DMhHubBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jpp5qG/xTqicO1pjaLlw9lYUWF6K7wPw4h5fTk4GmN2MmgSPV
	ibLbnF38KWvjg9S51/yXCspoMeYTONuNprSinX+pOEWm4BlmlqBqQiQ2
X-Gm-Gg: AZFdTZetMkuk9hfQWg+H5i1n6+utbLsgN5Hie6n/7HwjMrHzyyPlC87RV7Dfn8JRIga
	O0v80mzogeeQU0SA+hEMu/UI1ikaDMQlOZz5HHFrxEmQMg2k3KjufJPmVwbmx8ieK4F2tTwotbj
	bomwunSInRlkKxmmluvtbNsa2CCRRMnJdMO1d5EBd4qMWI2e89KM2j+dK0IBUHkdn1/L/opYsJ9
	OZPUWLx3SMoex4qais5qY4DS57yen11XRvOioaoDTKkO6YxyGrcAqAUCWqU0C6KJ9C3XzUWkfrh
	Xh5Di3o2ieCQaCqHS2TckwC4CCINaZ2wobBl2V8WyvLScFAzyv2zlbczu4R3oJwXA2UTN373+jo
	R0bH8UCCi066+vFNdpW3TmKZZ1vKelWDmJa561QuobOE6qFjV7j0hSggx1itnFejMEP6O5Cjeb9
	1OrN/R5oup+AW1WSAi4pnatbuOW0Uejdk/gzeSZcnmznQTcHMXPjjn5OkQV8/MBnDWnrq2zms+1
	tNiH+3U/kvP77qLL5sxfTDw9c9H/DMKmOgqj8/MadXXC1TJlx1ixJYjLr+73z8I7wm20Pl2qzVg
	HWsd40JkUq0=
X-Received: by 2002:a05:6a20:a11b:b0:3e2:8ca9:5c6c with SMTP id adf61e73a8af0-42340a2e823mr7832267637.20.1797296769545;
        Mon, 14 Dec 2026 17:06:09 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c5fb19e8sm238558a12.29.2026.12.14.17.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:06:08 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Tue, 15 Dec 2026 09:05:59 +0800
Message-ID: <20261215010559.1800104-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
before tearing down the partner, so ucsi_con_mutex_lock() sees the
connector as disconnected, the altmode work bails out and
cancel_work_sync() can complete.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v3: Removed the comment from the code, since the commit message is detailed enough.
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index e117bd7a1e61..ba5aff80276c 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
-- 
2.53.0

