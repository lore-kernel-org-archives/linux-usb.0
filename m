Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003065;
	b=NDnikmMUceaYJPm4lFNHgA9WIbyWSR7bT0zd2szBRxOQHLeQ/DWhDHhxFSv1t3Ren2Ig
	 NnRaLuwN7BX+ybAAgRoDrvztOZNUUf+icft/YS5RDsV0Q1zdwQBFGMZbuhY11hkhPoyUY
	 thVHNr2kDQqhms+F1R7H2G3seV6irD/UNiyW/o5rxy11VpUmAMWxJvXSuiM7UDv3NMtMK
	 cRwijkiRwhM+t13crsCcONpJef3GZJ4t8X0pM4wTigS2U6T5Su9PAylTxzAD9w9lI4Tri
	 CSPFBEln6NR1SGRzJE4o/taN9AXLZoRcKKETjrpsyVLuLRI8OnrVrVd8asSaIJ3eNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003065;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DSksFRCancEBgFZqhRXiZ1xtDNkJrwTgtpWAk/oQYzE=;
	b=LIuwlsCrgCEInm6LPax1+E7o91A0hxGGq0Fz6YkscEWHq9T4xT67r6rosmwuXGjjvCYP
	 sToZaDPtl6dcqhQcjaapVpq6ucYDfXDs4QVFUGwkbFMZ9kK7YGV5WxQCOPc/U+X4+dSAm
	 i1vsCmiseF70YTbhVWNIczjcmI0JDGHaMEYMUi2japwucVqT9pSCRdd8LGtfqWS+kfew7
	 KhaUS3+Bv6UJckCYxv4DFqttv2b40IAT/DkY1qRx8Zlh+5l2qeYoObn3heYIqx1TgkFGu
	 EVGKkXwwYaghxTkD90+GzZwmXBHWSPiufA513JRuTkU5tXF2O8NuC6fM4DvskRPwhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Mw/fu6gb";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79E3606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Mw/fu6gb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=DS
	ksFRCancEBgFZqhRXiZ1xtDNkJrwTgtpWAk/oQYzE=; b=Mw/fu6gbVPJlLyGKUR
	xN+UWV0+FXPIL9RkgL7/bLIAqUM5NA1y/vn4E0naCvSglv0IrD0r46d/RRT7qHNX
	pRw7lUewv+6omWQvx6HUxe8K8vfwoUW4cdN4elGl13o8njdhH5qmBbZW9AiryZ99
	egMu0C/QdmOtu5YZM8EglkJhM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3v4JlWStrigjEQg--.6352S2;
	Wed, 23 Dec 2026 13:17:26 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: johan@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] USB: serial: garmin_gps: bound the receive packet queue
Date: Wed, 23 Dec 2026 05:17:25 +0000
Message-Id: <20261223051725.632391-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3v4JlWStrigjEQg--.6352S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFW8Jr1UWw4fCFW8Aw17GFg_yoW5ZFW3pa
	y5tFW7ury8Jan3XFsrKrsrZF13XrnrZ34aq34xW3Zavrs8Gas5GF10yrWj93W8Kr1kGr42
	vryqgrn09F4qg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UpuWJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gYVI2srWWZbLgAA3I

The receive packet queue has no upper bound. When queued packets cannot be
consumed, subsequent input can keep adding separately allocated buffers and
grow kernel memory use without limit.

Track the queued packet count under the existing lock. Discard new packets
once the queue reaches 64 entries. Decrement the count on removal, and
reset it when clearing the queue.

Fixes: eb6d8c2d145a ("USB: garmin_gps support for new generation of gps receivers")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Build: x86-64 bzImage with CONFIG_USB_SERIAL_GARMIN=y
KUnit: baseline retained 128 packets; fixed queue retained 64; dequeue and
       clear returned the count to zero
Checks: checkpatch.pl --strict, git diff --check, git apply --check
Patch archive and verification summary: https://gist.github.com/shaos26/abba75fb0891d98c2f84355a563eb421

drivers/usb/serial/garmin_gps.c | 14 ++++++++++++++
1 file changed, 14 insertions(+)

diff --git a/drivers/usb/serial/garmin_gps.c b/drivers/usb/serial/garmin_gps.c
index a7c18a8fdf59c..1383def2541b9 100644
--- a/drivers/usb/serial/garmin_gps.c
+++ b/drivers/usb/serial/garmin_gps.c
@@ -52,6 +52,9 @@ static int initial_mode = 1;
 /*  max. possible size of a packet with worst case stuffing */
 #define MAX_SERIAL_PKT_SIZ_STUFFED (MAX_SERIAL_PKT_SIZ + 256)
 
+/* Bound packets queued when the tty side cannot drain incoming data. */
+#define GARMIN_MAX_QUEUED_PACKETS 64
+
 /* size of a buffer able to hold a complete (no stuffing) packet
  * (the document protocol does not contain packets with a larger
  *  size, but in theory a packet may be 64k+12 bytes - if in
@@ -115,6 +118,7 @@ struct garmin_data {
 	struct timer_list timer;
 	struct usb_serial_port *port;
 	int    seq_counter;
+	unsigned int pkt_count;
 	int    insize;
 	int    outsize;
 	__u8   inbuffer [GPS_IN_BUFSIZ];  /* tty -> usb */
@@ -272,10 +276,18 @@ static int pkt_add(struct garmin_data *garmin_data_p,
 		memcpy(pkt->data, data, data_length);
 
 		spin_lock_irqsave(&garmin_data_p->lock, flags);
+		if (garmin_data_p->pkt_count >= GARMIN_MAX_QUEUED_PACKETS) {
+			spin_unlock_irqrestore(&garmin_data_p->lock, flags);
+			kfree(pkt);
+			dev_dbg(&garmin_data_p->port->dev,
+				"packet queue full, dropping packet\n");
+			return 0;
+		}
 		garmin_data_p->flags |= FLAGS_QUEUING;
 		result = list_empty(&garmin_data_p->pktlist);
 		pkt->seq = garmin_data_p->seq_counter++;
 		list_add_tail(&pkt->list, &garmin_data_p->pktlist);
+		garmin_data_p->pkt_count++;
 		state = garmin_data_p->state;
 		spin_unlock_irqrestore(&garmin_data_p->lock, flags);
 
@@ -302,6 +314,7 @@ static struct garmin_packet *pkt_pop(struct garmin_data *garmin_data_p)
 	if (!list_empty(&garmin_data_p->pktlist)) {
 		result = (struct garmin_packet *)garmin_data_p->pktlist.next;
 		list_del(&result->list);
+		garmin_data_p->pkt_count--;
 	}
 	spin_unlock_irqrestore(&garmin_data_p->lock, flags);
 	return result;
@@ -320,6 +333,7 @@ static void pkt_clear(struct garmin_data *garmin_data_p)
 		list_del(&result->list);
 		kfree(result);
 	}
+	garmin_data_p->pkt_count = 0;
 	spin_unlock_irqrestore(&garmin_data_p->lock, flags);
 }
 
-- 
2.43.0

