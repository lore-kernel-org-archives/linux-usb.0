Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962260;
	b=Bev/q8hulPYB7MuTWAh4JyN+sgoPdyv8w3JrfgYqyq3rcNutUd7QfS88zNl60J1mEiYH
	 sEcqtJRXvwJ+wLejVv/FZAyxIkqKmRXjtKYLVYnaVCvELr7m4v4aa5zZTbmN1zn4PzpCI
	 jHnUE5xdY4AG1+eqmFO8NgtQ4qO3tVoAbNwRcpup3Ldafl9u1QKfBn4XRrLCO+19+V9z2
	 8feS4HzeMXO4fBUOopyxhLWb2eGPaTLGbjzokhcCoVgKuXrgbphQCUlEP0demLgKCQhu/
	 Ib0Y18NaJALiHFiDnAM3EP/q9iDDpq/aY9PuXgqdCYHt9f/JuPjvPJINl75khDJE0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
	b=CrUcEDt87rMsPji8VJVtMLtguLOfRyuuzol/+HPur0VUq8QEmhyVlvchODVduzlNA5gF
	 Wurc0T7yUzi1AwghsInMrOrYfTf/FjFf0GcFRiJTvuImOMBcBoiIF8vEWPfr+cFRzJsrD
	 xnEkZ+/vhnyJJ/cU+e7AwfP0+QqOrhErJ+/+UOurT0NF5jMmG1Vwx/3pSWZPJbDRjbCC4
	 /NBv7aIkTctAKzSW5qko3GSm7xCC8YLTrlT9YuKT0fzApC1obg4JoECll8hPWMvsn6aoX
	 Vl3zU3PBl8rBnPSMY5xlI05tMRIYrgyvvthUoe3wYrCOLlSyykXORseQ8ZA6EcpoVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWgDihMP;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C25606A69D
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C25606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWgDihMP
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so10265045e9.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962258; x=1798567058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
        b=dWgDihMPcnDchMGpJyojE5bYJdI7PoBbdJtYuwvm/TJER2dAWIp+wr8nMb/2peSaSF
         vH1CcMZYCD2QDKLMsfoTfTS7xWwPwF/UI+9FYM3h2vJ/h4s7gIBiIfrXRiZynpHuWBs3
         B/MhZSgLO1hMl2pEFFnwMyzVIimvdiFUpzopceOr212Ods+FPfStaNeLxMU2ht1uZ+oT
         doGITF9EtxLottB32oZSwoi/fsmThwSNgltCIbg38vWuNUHY06bRI6WPqhVURbdLHjRQ
         /DfPour5OlVgh+6HKlxn2v8ulbnfmrqBxQPMctqkcRdxCDnp/q8wwHUmGRko86/6U0Pd
         v3dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962258; x=1798567058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLhGXR7I4tO5ZlMcl7oojaEVgfj7Hly93YfM3PlUztc=;
        b=dn2WX2IBZ0R73hJqbnKu9DrDFWL5F84Wbxy7IBBTNHFxDEeHzrexoKF/COOFCVVzne
         om69N7/ZWmoqMTk+lfGI1S5DEjc75zu1esEDmvq1Tw7xXDDcIbtPkowb5BJ7h1Ol/F4o
         +X9D4Z6bo0Am4A5M3Q+rRGBLkuJoYkm6EZQDMpQtqj63F22MfV7DSNUm57VaiVMV1X6E
         sHHlMpm+b54x35iPZVPUIytrdAmdsu4AwDwChKcEpef/NFlKZqtm56KJv0NwUU4+yi5u
         9dq30kYo7IfCswa9Z7Wb4SgpHt+LJ2/RIvANisNBWPVctoSAuQP8yLFq1fs8Jr3hbB4L
         En/w==
X-Forwarded-Encrypted: i=1; AL+hErE+0ofrv8b0LN8rbOmWyxWRQRzHbfYh+fKFtywdzzQ6dGB3kOsTpYwPZruEASceuijEnWxn08BlYPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEvcdwb++sgphwW/l+MafWWMsbwImFZ7Vn7JqFWC86QLhg2Y+T
	NlJ2cgqhhnSkxIJaUUVjvDLfREFyDoksymnexjdO3kYJF32SM6eHV8iz
X-Gm-Gg: AZFdTZduuRiACDDH1Bd1HfGwOI2M0D0hvaCEVj0h1tHeLZ5IB8s/wCMR1hloTeHc1by
	sES2WLpU93eW9OdQY4oTePDV8882QX2E8KwFEjzs9Osg1JiFuId5JTDe1zqUoIAixSk3ohprkh1
	RMxRrnfJHXdyhDhzEgG2EG7Ga7qyEwASHlWS5G4AtO3mLUURyM0NMX8cs6GEsaRIimjZRuo31QW
	MwhsTmWKoXU9wuGqbk0lFY8gnnlzqL+gr99BMChGXA+BhXvOXresRBNbqusE/WFAbZLquNHHyWb
	kFJEJlolhJfZSbSsoeCQn3FnH2TG/Myha2WLMXxPK2tJXwIp3J1zPWZ5/vCFv0YYbP3/rSHjJvP
	dWes3McLcAxQKcnzpVy5nOVDl6YF1Z/oeMEmG9YC/7PjX5+JPJjgwYDyHpOmVcPHuz1U28K/fCR
	aXxqayvyfVztrBnsdQwFPWMqpterC1T9lTqENkBa9zWG5lM/WOFfk0gngSPaP+asNIaOPISDm/Z
	XvvZPGjwU+Q4+D4vbNdnganFzX7kPAVWe3G9RdFT4pzQstyLuAhPjGxKxA5zLeHyawO8uNhiP4B
	Yw/JqtYya1Qz1xH00R2yiMwT6F22Sg5zj9p+IP97q41s5IVAzhqSTyISN3g9ZGv2I4wOiLbChA3
	kJ2e2GIqVOqjf3jaZhdrvR62nC6zq9b1xPBno/CaUfu5PuHp92tDhzrvtp6lekhkDz7bSS6DfIL
	gLDZ65RKlG1pPHoVgkh5Z1I3wpqNB8fhA9ndzG/oq9fFMhKIh3nxbFdxlQmEvZ
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr38919665e9.18.1797962258329;
        Tue, 22 Dec 2026 09:57:38 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:38 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 4/7] USB: serial: kill and poison the read urbs together
Date: Tue, 22 Dec 2026 18:57:29 +0100
Message-ID: <20261222175732.58496-5-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed or
submitting them fails, and poisoned one at a time when the device is
suspended or disconnected. usb_kill_urb() and usb_poison_urb() wait for
the host controller driver to give back each urb before the next one is
cancelled. That hardly matters with two read urbs, but the following
patches let drivers use up to 32.

Use usb_kill_urbs() and usb_poison_urbs() so that all unlinks can be
handled together. usb_serial_generic_submit_read_urb() does not log the
-EPERM returned for a blocked urb.

Time in ms for a CH340 with the default two read urbs and with 32 (as
ch341 will use) stopped one at a time and together, median and maximum.
Close is the time spent in usb_serial_generic_close() over 60 closes on
xHCI and 30 or 60 on OHCI, idle or while receiving continuously at
921600 baud, and suspend that of usb_dev_suspend() for the device over
10 suspends (s2idle, pm_print_times) while receiving:

                         2 urbs        32, one by one  32, together
  close, xHCI (Intel)    0.36  0.50    2.8   3.9       0.26  0.38
  close, receiving       0.18  0.27    2.0   2.5       0.16  0.25
  close, OHCI (A20)      2.0   2.0     32    32        1.1   1.2
  close, receiving       1.9   1.9     32    34        1.1   1.1
  suspend, xHCI          0.19  0.49    3.5   4.3       0.25  0.51

On xHCI the close was traced with function_graph and only the measured
function in set_ftrace_filter, and for the idle closes the ESP32 behind
the CH340 was held in its ROM download mode, which sends nothing. On
OHCI it was timed with ktime in usbserial, and the ESP32 kept sending
at 921600 baud during the idle closes, to the port at 9600 baud; that
makes little difference there, as unlinked urbs are given back only at
the next 1 ms frame.

The "32, together" column was measured with an earlier version of
these helpers, which unlinked the urbs in array order with
usb_unlink_urb(). As usbcore is built in on these machines, the
helpers were copied into the usbserial module.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 9 +++------
 drivers/usb/serial/usb-serial.c | 3 +--
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..9237de398 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -127,10 +127,8 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		kfifo_reset_out(&port->write_fifo);
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
-	if (port->bulk_in_size) {
-		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-			usb_kill_urb(port->read_urbs[i]);
-	}
+	if (port->bulk_in_size)
+		usb_kill_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_close);
 
@@ -346,8 +344,7 @@ int usb_serial_generic_submit_read_urbs(struct usb_serial_port *port,
 
 	return 0;
 err:
-	for (; i >= 0; --i)
-		usb_kill_urb(port->read_urbs[i]);
+	usb_kill_urbs(port->read_urbs, i + 1);
 
 	return res;
 }
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..60da5fc83 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,8 +687,7 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-		usb_poison_urb(port->read_urbs[i]);
+	usb_poison_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
 		usb_poison_urb(port->write_urbs[i]);
 
-- 
2.54.0 (Apple Git-157)

