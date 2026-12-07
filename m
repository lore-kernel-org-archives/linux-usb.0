Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672458;
	b=FTVZnGNaMkoVbMsDsJx2ay7/9ZwMFzXMuXgWyVRgrsTckh4qiZAhx4bijzkBYC1REMFA
	 es09ZTC18Pija84TAjWRrOD8nwsNUGs1ftys5MmutSe/drySSnqcCjDZmG8JRWQ/b92U+
	 3f3cRzmL2vfI37A9NJ/4tr3wTEs50peB4JxSmFLOKWUTPNvofdGHeJBQt0tUge6juhOlW
	 TjRFBueIcBxt4UwSuy/q8nnfveqB+Yz9Nf7f6kzY4qgehwL/hjLLjX6nw7Erpdsi1Qmck
	 tMl5J5i+8Lz7b1d4qZVN8ZJ//9UcZQFaKVxYD674twiRDn1OWyJstkS8oLBOMUd4XoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRuPN721HS/hOJ0j/c8efHUkFWd8Cp8rtN3m8W1u3So=;
	b=o7KS1RUrEbDCxbPUjSZ9AlnznEAM7TP+/CM7P8WLQVMPTmF4Pv1S7v+gVlWNb0XXEK7G
	 ESFN+4TbW7yE8s++v/wg4h/MuqNVDrPCumZxfiZZoh5IqsoHy5Rf5aRZlaFgvnx3M7YeR
	 McxOYqaYAzLWCMZnVb5BGjsFSjSHBIRCa3t+HVCNaaA5c49MIcKPvwdvvkGV5yqL/258m
	 H4jIAFEsuJrOSMtBWrHcuamrATgQWNQNZUp7C0dVo36kPmEuPsVNb+m8Z5+Aghqgizmp3
	 5bJF0bFMThWEyXighXI12oRiY6hUkFy0AiyypTpsbdN+U3dV04xMhkKFvfsDEVKufHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGY5tOKZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75358606A32F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 19:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75358606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGY5tOKZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2601169f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 11:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672457; x=1797277257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRuPN721HS/hOJ0j/c8efHUkFWd8Cp8rtN3m8W1u3So=;
        b=EGY5tOKZDw0yvkR+B1l1o/c8Y6Zf1RoNxn1NVJI0b63AP0kWq3JTh8uDgvhDxg9uJN
         3E/OUR24kbUfKtLmJXN7JMzkrlWUOPVpYD++WMyvrc0hgLDg3XvO9LhNwqBFOhQYxRIx
         J2Dr1fpiVA6XeqljD9/Qp4z99TYMNKhYSDCE6yc3IkUYD76UWQPKSkBuEXD0aoNkHyOm
         5aZqo/9n19xkoTsC6AaqJIxjoevSgrdz3xZ6e5DbE/8BbCK+g7V5iu9SOOd/b9EcbZm/
         pmLtPc4hcxkZXZj4QVVCFihHjiPek9Gao2jIG7DzDC74lIDDu84uofp4WQlW1ljqIJGD
         bppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672457; x=1797277257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oRuPN721HS/hOJ0j/c8efHUkFWd8Cp8rtN3m8W1u3So=;
        b=ki8HW+8o4LWZ5PZC2n5ESXUu5aXrztQdKXYUR+VHKswM4nKw3CJsGO1tZjm7kKf3JE
         3nSwT+36E+DQEqhXX/LLScghQyvpKMJqw/wEkeD60W/s/N9xTLOqlaLsE9sgtMiBc6N0
         OTyo1SXKt1Qrefmh6MLJpC/CGrLZpNkWqB4ub8RxtMQYjyFfQNZwGKneeINpixrVZdXi
         5jo/851mzpQduEWscIwlpM5Fph92CDm5ooEJxKq5Jmr7L+oUk9mJDrNKrtVWRW6w0aX0
         7IcKIrE82zjt7X36fZ6uwJ91545yyfAxNlMN47W7vbnuKGno7b8m04eDOCgU+iiMvsGr
         O2bw==
X-Forwarded-Encrypted: i=1; AL+hErGII+ZLRjpoe91KlgK/xqRlWGKbyHzkGSyI6sMsVgk8/YdbRFUvqWvFOM6bs97V8IycenFH5ZyukfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh5VTCjqXXX+T63uuJ0fUw4GNkiSV+n2acrPE9+musW255yPwG
	jEHPm9ydbaurkNs+2RdWTH6u7/oocCq9bqINyVZvVhD7ocp0j44gzEEmJgJdIHuThgY=
X-Gm-Gg: AZFdTZckscf3Y+egdgVJCTnoI64Yoi9nIjBzjiwBVHXUqn08EXgxdjFNtkdlhrQQaT/
	SSgB2DeeOa/JwNQ2vqsCVVoiVH0mWfPoOJb4bAgZTsIQQuHIdhvjbNvHVu2fGTejisA+SWDc2lQ
	i46kuyFDm1Rsgff9NyquiJsu43ItYT69LwPeilmS1bmdmUU7S9XtVtBCuSvDLmAhlkDOB4zF4XR
	UimtsUWWxsGN2umq+qy6xgZFuVS0NG+7Xf9iCk14L9llvtfvgjvWj4+DKFLJ0aMe96RUn5pvlB9
	cZZrjkIFxRQwullXnq7U576Y03vlJNK2x2mrJhyhmFUrDaONRwO1eDm90PyWHY8jF0dGBaElofr
	RZ7P8aD7e/1pR36TMChzbFY2M7hoNSL0ZQZ1IBnA4eRBns3Ry5KiWI+ZZY//FqusKIyWGjTHGYl
	GilNVS+ADgVBiJzSnT/QOvYu7gjNVoHdnPlZKmWOpPndCbSBdd5xlZGlQ3EZ7inYOHwPWp7ow8N
	0FVL1tBX+YwypHh7vzD/2ceCuqMcondowXo+L1z0Jgsrut7QTMVYob2tgQfZLyAxP3Hb55Zs4Sr
	nMm8pKp0iiRJGVLJvYkxE9c4XYt63OVmcaHHgzxgMgJZuyi/lv13vWObJS4q7tNjNwfv6w/mPwt
	1pE8zg3MAeJ8ZkuisCnM9wxXfmGzbnbZxPJ0GryncOtaqXLFchhLGjJehSJjXOmiRvHEJw5mycy
	A27GzTH6PW1BMwtatTs6N6uF5YB8tsHzl9DokuvRpcJJcAKytPVQfjekg=
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr22336227f8f.13.1796672456882;
        Mon, 07 Dec 2026 11:40:56 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:56 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v2 2/3] USB: serial: unlink read urbs before killing them
Date: Mon,  7 Dec 2026 20:40:51 +0100
Message-ID: <20261207194052.24897-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207194052.24897-1-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed, and
poisoned one at a time when the device is suspended or disconnected.
usb_kill_urb() and usb_poison_urb() wait for the host controller to
give back each urb before the next one is cancelled, so the time adds
up with the number of urbs.

Unlink all read urbs first so that the host controller can give them
back together, and only then kill or poison them, which waits for the
urbs and keeps them from being resubmitted. The completion handlers
then see -ECONNRESET instead of -ENOENT, which the generic read
callback and all drivers with their own read callback treat in the
same way.

Time in ms for a CH340 with 32 read urbs (the following patch) and with
the default two, median and maximum. Close is the time spent in
usb_serial_generic_close() over 30 closes on xHCI and 60 on EHCI and
OHCI, suspend that of usb_dev_suspend() for the device over 13 system
suspends (s2idle) with the port open:

                       2 urbs        32 urbs       32 urbs, unlinked
  close, xHCI (Intel)  0.46  0.61    4.7   7.1     1.1   2.2
  close, EHCI (A20)    3.3   6.5     14    27      3.3   3.4
  close, OHCI (A20)    2.0   2.0     32    32      1.1   1.2
  suspend, xHCI        0.24  1.0     3.8   5.4     0.26  0.40

On OHCI each urb waits for a 1 ms frame. EHCI was measured with the
device behind a high-speed hub, OHCI with it on the root port and
behind a full-speed hub, which gave the same numbers. Data kept
arriving after every resume.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 3 +++
 drivers/usb/serial/usb-serial.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..eaae8779c 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -128,6 +128,9 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
 	if (port->bulk_in_size) {
+		/* Unlink first so that the urbs are given back in parallel. */
+		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
+			usb_unlink_urb(port->read_urbs[i]);
 		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
 			usb_kill_urb(port->read_urbs[i]);
 	}
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 6de1823e1..04591ba45 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,6 +687,9 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
+	/* Unlink first so that the urbs are given back in parallel. */
+	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
+		usb_unlink_urb(port->read_urbs[i]);
 	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
 		usb_poison_urb(port->read_urbs[i]);
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
-- 
2.54.0 (Apple Git-157)

