Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417520;
	b=EptMOgW0ab3tpP9AiUoHCqKK9mULcmqET4z8UCuDqXuy0hTcLeEWn6ZWHG8O8W8kR8ko
	 2+w/ckB/Ei1nxtZvGi8PqHTCvSQ/eN8dqRetZI9JH7q6IzmVc7hadG/f0azN9sBD6g2v5
	 V+Nn+uEplRBV6STy5WuFUHQvMYJcjtXx+iPlXIBISFzGb9bzycqFSqMqoGzK7wo2K7I8C
	 Ixad8tBYHthcry0o2sVd+IJ+HTTka3w5JKeg81JN3CJ6v08dtkykNVjzDL/HxSodwH6xQ
	 RHluCuC67ltYtrkzz7u5dcdA7M1TaYZW3FCQXq7+918UDwbJcjjG7SyBFY9KtXzP/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
	b=5XH+5zwVpMHHiNDhd90mNrvpvjO9hoyCyfApJ/npQWWrDh32Uxj0l+vFZ+AsLf/fuLqx
	 EYa0gZu+MeZOMUJPTg/ZiVipE6hpwNAOIQ0Frsj+SqTCzYGHGC0QezR7Rch4pLToWk8mG
	 EmheH3HF/W6xwKI+HFzlNOhgVOKpDgBinF8HOeaq1xrdlD5wtCExw/A6IVYy4max3meIP
	 nMAqaTGNUpUzgWRTf2RM04SHW0EGRsD0mHIHxC806hoFKZ0PqEpL2nSxNrdFsq+R7EA9i
	 LbgYIHCXrIuN12xcAvHwSvCReNNzW3zvRHBElpTZ84airwX++drb40tOOWinP/0MDCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECD5606A33C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECD5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e46459so2465436c88.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417519; x=1797022319; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=qIyfdq7KtPcn6tcpup1LPcDc9uYl5dppSKDM9CPopW353Ax/sLbxSDknAWcJeZ+Mja
         w361IznW9ZpKvJrsv9aEgQ9NwQoWD+VaulEZf/35RUPI0xBPpSFF/Sl0jyZzUrwdyzO4
         3W0c0PYNL62BDIQFK33Ja7tFCXz8yamy1KhSsGLpr0yBkJ7tt3yi9KhrI0QWvYfRFjDV
         02cP+QlYyMPamL1+PTdg2gAkC/6kUHNGOznb10TN2A4BNzj0qaiDDjPLYdvylG9wDAEO
         Mn029J1BQ6e+WCh78/uaWH9/ekE8A+Iuvh25ib4fJcTiK4ivrFc/Ieu2wgZqs2XxLV0z
         c0KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417519; x=1797022319;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=qsk4X+4+ZxnapCy12N6Vgw2dwQnEZ2Mj5ZHl20qMDd2hsa/HOVC+3Oql09mYkpw6Ru
         vg0C33QOxk+mczacvVrKN34f+iUQvA1xIYMnEuzPSV5zY2KdhuGv2Hy25PRBDS3mt8QX
         9BLEBMlA+7QQN2PAD+LOqgk9x8/pOAJwzJdBau13ed+PJ2sd6lUkwcQvdETVGZJXQVlk
         BpXRUuSaBAtrpxqiX4MphSbsuYdL1PTvfv/SHTwVX+yY79XgferFeIjkWWiZC7sa7xuU
         JYkhcd1XAHYCz0a0/dpKtDWv+VumTm+J54ZjzlsJFgOiQKIDUqiXyY3Fr7LRoZRIlHwE
         tdyA==
X-Forwarded-Encrypted: i=1; AL+hErFyuDhIZi2PoMqOgqOzFZesI5dbnOnMwy+njQOjP4jS45kv0U7ux2ipNMa6g+886Jac6IwW0kWJrsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CM/9PFG+aPtkyg/VBvgNjyULm21bDyV8W0VdVdKw2LrG+kbHy
	aVv9g3y+Mm4RUcUnR59zPgfBqZPLnmBWGZmBNf+6YrZluW4WOMpRC9E00lkpV58+CUGxiBpyNxG
	elA==
X-Received: from dlboy11.prod.google.com ([2002:a05:7022:128b:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b
 with SMTP id a92af1059eb24-1b5d71035b9mr2631603c88.10.1796417518769; Fri, 04
 Dec 2026 12:51:58 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:37 +0000
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205138.874599-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204205138.874599-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: misc: usbio: stop resubmitting bulk IN URB on
 fatal status
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_bulk_recv() unconditionally resubmits usbio->urb in softirq
completion context regardless of urb->status. When the bulk IN endpoint
encounters a terminal status such as -EPIPE, -ESHUTDOWN, -ENODEV,
-ECONNRESET, or -ENOENT (for example on endpoint stall, disconnect, or
usb_kill_urb()), resubmitting the URB causes either a tight softirq
resubmission loop on persistent errors or a wasted submission against a
terminating URB, and zero-length completions also inspect stale
bpkt->header.flags bytes.

Return without resubmitting on -ENOENT, -ECONNRESET, -ENODEV, -ESHUTDOWN,
and -EPIPE (matching usb-ljca), verify urb->actual_length covers the
packet header before checking USBIO_PKTFLAG_RSP, and log unexpected
usb_submit_urb() errors.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..6142a32c18a9 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -239,17 +239,31 @@ static void usbio_bulk_recv(struct urb *urb)
 {
 	struct usbio_bulk_packet *bpkt = urb->transfer_buffer;
 	struct usbio_device *usbio = urb->context;
+	int ret;
 
-	if (!urb->status) {
-		if (bpkt->header.flags & USBIO_PKTFLAG_RSP) {
+	switch (urb->status) {
+	case 0:
+		if (urb->actual_length >= sizeof(bpkt->header) &&
+		    (bpkt->header.flags & USBIO_PKTFLAG_RSP)) {
 			usbio->rxdat_len = urb->actual_length;
 			complete(&usbio->done);
 		}
-	} else if (urb->status != -ENOENT) {
+		break;
+	case -ENOENT:
+	case -ECONNRESET:
+	case -ENODEV:
+	case -ESHUTDOWN:
+	case -EPIPE:
+		dev_dbg(usbio->dev, "Bulk in urb terminated: %d\n", urb->status);
+		return;
+	default:
 		dev_err(usbio->dev, "Bulk in error %d\n", urb->status);
+		break;
 	}
 
-	usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	ret = usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	if (ret && ret != -EPERM)
+		dev_err(usbio->dev, "Submit bulk in urb error %d\n", ret);
 }
 
 int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
-- 
2.56.1.987.g2ec0ab4260-goog

