Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688921;
	b=plv0UxwxxaUkJHI9QxoESHQysK1uYOQSZ6kEH7IZnC8i0X4QBM+eL3UKkICAbGaz+TgS
	 sSDsTn1jIiU2nR7dWS5PZKjjrGdJoAGti76PNFX9loYTfpcCCvkLtMImcg0u4xoEnBrwC
	 21q6wSJ93eQxZZ8ZDsCCi9Voj4k6Lh+yvkSnHKH7ucgnlPcdp1yg37U4RrlAc7GfqxvZX
	 ZwCURkKZfBtJhE/sn5AnfLqp9CUVuxOLJcN0rOWT4ndyHyEWtvE/dJNx3oB6Vk5WU50/M
	 SJ+uYss1yETRDUIWa54kXOxN+a2ehYnzHCRfJyP5FmBZ16MSUqzJAr5g+Tcy8PZG9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KCqxKY/+EIdnxYE9nMrCYGiy5tkzgvGqyNdYMUejGbI=;
	b=JysQtAaApNv1lT51FyEn4qcqkZdMbBB89KUzsZt8MTtZlHh8fXrgIDSw7iHMgCPxLpmX
	 VFreC19JeI68LRww9KDv2/deVy/T+OoFOH6PYKIuQtPaR/Ma5YZzFXvf+cYDNMbZtr5Wm
	 MaNrMwbGYIWp6kwEYTNeVMdRBHTacSkHxsLS44CkD2qs4Qvj6hRBywhM3chIB2BEn5ni2
	 dU3wIt9wueJtn0FZ9iX64Qx1cwZmgibS4kZmZiMIO7lgeH2NctXrSgOMOvPECr7L+ZINW
	 bILAvKtIf3cBoaq6g/p6qEXhfwbOe0ch/lGH45jZjDkEckbgo57lQCUaSHNLG84zVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=babbQfgL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4009B606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4009B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=babbQfgL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so11744414eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 19:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688920; x=1799293720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCqxKY/+EIdnxYE9nMrCYGiy5tkzgvGqyNdYMUejGbI=;
        b=babbQfgLcI+QthYsXK8bdgwZuOTnOd1I7SHQMUkKrr2Od/RCPimWusOAh5j+bDp8hS
         eUWV9u1l4LdceoGwYeN6rpbIIMC2q5PFGGRqattZo8Eqxim+p1/9tRc7IWq5GZXLfO/u
         oDtS6JiN0n2giCoW8j1UThu7r8ImQno6HTkyiTjmz+2S3RltxzHrdCaS2ajnAsBE88FV
         AVMZc313+EYzdxGPGkOzmH1cIKUvte35v5k27cPG2xZCNqhE8CrnsQzYHj0fHRr+Q/dY
         dyNnpIo0S7YCs+ZRhciHN/ZXp5xWwqKZK0fOzr/3dwGbYeIzcOQlqo4nv2d3Jq7NKmvS
         O0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688920; x=1799293720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KCqxKY/+EIdnxYE9nMrCYGiy5tkzgvGqyNdYMUejGbI=;
        b=bIBezTlxlcmlEnf5w0u5zMzmsGyoeIs9I2jNYWp5P1GoXAfPyTahiuqWzefuIU0eK3
         +duPTeQKy06kgsmUkNqA3RWEgY0ru9Ez3WpKLZNOYKGBylBHtUFdOHmO8YkVPfsIaoWZ
         RN1fpkWGvBfxU9mkfBDe/166X94YoQjTOTTz/ND08orjRD8HG8mDTiQb3pdie5bHPA9B
         ThzlP6PTjTcnj+xCv1QgOYyqFGvwYsHjnnMkD/vrzqsnEjkJVamK9WIafTlHOkg3G0QQ
         WPW0bgRqRY6FD3CD+ealo6N7UvH7PkOyVm2ut8hF5KVZFesgnAsQPeGIktf4GtNFH6f1
         ZfcA==
X-Forwarded-Encrypted: i=1; AL+hErG4eCwJIHxKx2agbVh2qr/Rtmcr3Sb61ZOxvgW3itScq58psZwgQEbJONB64EKGQCxPWA18ufdII1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCedGeLT0TyfEe/FLttd5vVt7I9f/O9l0arzRBLxRSNY62eWT1
	1i1NwYxE8XmmSg2rDFQLI1K6ZPzxUIcQ/eZzlHYpWtpz/3tA5o8rEhXmoxOXA5VZukM=
X-Gm-Gg: AZFdTZdiiQBGzgrcHucQ1TD6/tNvkrAjdHBG+ipmI7+4rnTuo/UviMFbNAqrCr/KxwD
	VgszZEZdtY4LcarKuY+M8jxnJn3qgHhiolsGoafPF2FHRFk5n4SkwJE7qZNCSBuTM14v+MC0WSb
	/MqCDJgKcusQYzLvst/nNHle8QOUayflWPMA8QvEh+VI0i/HCgldxxOJcdLYeYJh1gEor2gSnzt
	xm7TS4cMdqYRvShFxz4QdIdNg789chxWR4yTKTz6+fzuyXpI+fWp9n9PsxoYAzUbunEg5KUAvr2
	P9OREwy9F6B3QvQ7hPitCVPJ/BU+o7wAWO4o1gJJ72jow51eG4/UnCePjcLhXw9MpieuT6+F8yZ
	kpgh2Lk0uoaeqqh808G5xIuMUZQhXva8m3EEEaBq5AZ9HFHDnWXyWeCX5Js7zvXHmgfyfqDCba7
	/Sds38gg2/bNGuFc9YJt55dh20t73iFS6l8/ZCOPElPP+CI6hHiURNggRj1Og8pdqbdMDGerexF
	xeENTxTBNlbQmhBx+Vj6HjKUWp5pzsVArideKOKy/68WMKK0opd/Krf1Yh858Z4CR+4mDAehxEE
	DrndvplJmj2JjCBA0JItjyM7Fz9eGst1qlpTFQMsJ9q4/T7rvoIoS6o1S61wnCIe8O9GJ8+iecJ
	iFgXf8OxS7sUzmBMP
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr40936480eec.4.1798688920144;
        Wed, 30 Dec 2026 19:48:40 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm52504320eec.6.2026.12.30.19.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:48:39 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH v2] USB: serial: fix port use-after-free and probe races on tty open
Date: Thu, 31 Dec 2026 11:48:32 +0800
Message-ID: <20261231034832.456459-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231031655.448757-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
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

serial_install() looks up the port by minor number while holding the
parent serial structure's disc_mutex, verifies the port is not
disconnected and takes a reference on it.  It does not, however, set
tty->port, so tty_init_dev() falls back to reading
tty->driver->ports[idx], a raw pointer usb-serial installs on
registration (via tty_port_link_device()) and never clears on
disconnect.

During an unplug/replug cycle the minor number is reused: after the old
port has been released, driver->ports[idx] keeps pointing at the freed
port until a newly probed port overwrites the slot.  An open racing
that window loads the stale pointer into tty->port, and the subsequent

	tty->port->itty = tty;

in tty_init_dev() writes into released memory, as reported by KASAN.

Two changes, addressing both this and related windows:

1. serial_install() now uses tty_port_install(&port->port, driver,
   tty), which sets tty->port from the port whose serial reference was
   just acquired and links the driver's flip workqueue, instead of
   relying on tty_standard_install() plus the stale
   driver->ports[idx] slot (the flip workqueue link was lost when the
   driver moved away from tty_port_install() in 79ef51894a8d).

2. usb_serial_port_get_by_minor() no longer returns ports that have
   not completed usb_serial_device_probe(): the port is published to
   the minor table by allocate_minors() before its port device is
   added, and stays published when the probe fails, so a racing or
   subsequent open could reach the subdriver's open with private data
   not yet allocated (or already freed).  The lookup now requires the
   port to be the one linked into the tty driver, which only happens
   after a successful probe.

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..924f0dd98801 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -65,6 +65,17 @@ struct usb_serial_port *usb_serial_port_get_by_minor(unsigned minor)
 	if (!port)
 		goto exit;
 
+	/*
+	 * The port is published to the minor table by allocate_minors()
+	 * before its port device is even added, and is only linked into
+	 * the tty driver at the end of a successful
+	 * usb_serial_device_probe().  Skip ports whose probe has not
+	 * succeeded (or has failed): their subdriver private data may
+	 * still be missing and their tty device node does not exist.
+	 */
+	if (usb_serial_tty_driver->ports[minor] != &port->port)
+		goto exit;
+
 	serial = port->serial;
 	mutex_lock(&serial->disc_mutex);
 	if (serial->disconnected) {
@@ -226,7 +237,12 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
 	init_termios = (driver->termios[idx] == NULL);
 
-	retval = tty_standard_install(driver, tty);
+	/*
+	 * tty_port_install() sets tty->port to the port whose serial
+	 * reference we hold above and links the driver's flip workqueue.
+	 * Neither rely on the stale driver->ports[] slot.
+	 */
+	retval = tty_port_install(&port->port, driver, tty);
 	if (retval)
 		goto err_put_module;
 
-- 
2.98.0

