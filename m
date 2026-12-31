Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687021;
	b=0en98fUtTnOm3M/69zj1jjiKcnrLk9u8d4geh2NzLt2nOJjCEPwRN6terotw/UKbwxAz
	 jHY4iCZrQR8MMRBA8MwhuWeFOh4UcLzgmvvL2sSEl8i9dD5POuMHzugA62dI8n06rbU7V
	 YSev8Wq0+GyBWn7u7fpC0BLCBgVux5IIp6GTSs8oToZmt9gz0OonG6vqnJ4WYGxeFHWNN
	 eoh+6doI7xieXOKN9SJ+p9SxjRuI+9M9hl8qgkgBMhhxjyFDwcwXwfXfIBzcZYGTZiNxA
	 7V7hO4EAoiqiKJtwETxq/iiehNtJTv30MEdWOfP8HMD+mhmY5V13E+AISHSysa3Ky8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bCESBrhJDzB+9Opy4WY656e51Uh25J40WKMC48FwVwc=;
	b=y8wEHicMCuoGaHkxQDr9MAvt5mEKuYgNMwsnSH0dsPj7gWzv+cpMl2zQmcT7Z0B78il7
	 fLgIcC8w/HdMLm/ww4EI7qEUClT/o5RDiy+wdsTcK1+U9UzXXrRjSQIAw8U8Z3DqgNlrO
	 dmpn2898to0VJwU7R4ty/DpPPKie/FfuR4EFsObZQuXuARfoTvhZ8nf6X5E5aVvkfgLYb
	 kl0s6Yrj9q7f1fO0d++qK81kb7Uvdwym/6Htuk4WILaiGh0YOP5fW4zQC8wTMHmNcnnTp
	 PfjmBv54jRkxtlZc2DiumnJKkYqU90+A3N7PBtXHT9OydgHP0WCe9159YYWFxDFVvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeTvGLjH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF3D606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeTvGLjH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13115356eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 19:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687020; x=1799291820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bCESBrhJDzB+9Opy4WY656e51Uh25J40WKMC48FwVwc=;
        b=AeTvGLjH9jsq9V+yIAx3B9DwdvffxoWAG4xiOGWjzrY1iSSe6QE1h+YTvJW0WwsrHb
         fYDDx7MGdX1VZp/X/3Pb2wvPeNP96yT2A+suJsRzpy98+HUG0+3v0RS/qcHwZY21zW/z
         3JitD6Kq6otFXisBOyq8NnieQYuSTDFMMFh0jzAaxJcKpFUV3WNxjOdu31b75xRAWx0b
         y3ndelhCf18HUkBhoa0x3776n6s49VCveJqjFDExSle4wuo02Y45MpmoiTCrgHbUvd1c
         4b5+w12ElylRX9Kj7gjW9KFYNG8x5Jj+Nx/wwBfeSiQv2YfIDsbA8yNqPgWROJa00b6d
         366w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687020; x=1799291820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCESBrhJDzB+9Opy4WY656e51Uh25J40WKMC48FwVwc=;
        b=XNl7uiyOj9GQePPkSDjbVr/aLoFCOVvfxWUX1GrdzWH9DZDgk05Cd0UX5ki7kQO1VJ
         fpW4L4l5gl59DQ4gUIZcW5kkArkPpilEG6M5X+S9rcKnEchuOH5WUKQQFcPJ7w33xvNg
         LzSeN8TqCeRU1mZP6m8i3cSOMsqP5UBErPbu2Hm9tyMD6wsu2EDtjJU2VezhWEdO7gFm
         xRU8dqrjixEERrb+k6KUUj76vD2N1r/40+j9s4MMBcwe/BmiUkTlAA4JIfgIyOobHakj
         /PtlnB71L2DCcaYEkYCXOX9iwc6h861wcLKH2zq+QT0eHrMVkrl8cUBAYriQffg/btSM
         R6lQ==
X-Forwarded-Encrypted: i=1; AL+hErHiOn+zy366KJIDIhI2zvE7D5+Ay7dklkM+CIC8ywaT5ueXF0wRszK5Fn3hMVIrvycuw481O8CTJy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFty9ZveImeySc6H44HLOzUjNQKa+R5MvrRud8CAecF9dr4DUZc
	+0qu7Gi8h9PxRaBeqt7/s3+vj/DVcg//Xcjj0Wdo7lzFPrktlcHnrISG
X-Gm-Gg: AZFdTZdabdYUrgmbz4cfeeWXCj9vW7jhCamgAMcCLFGd3GEWiovwV77jxL+rtXldAUl
	jq4z1FkDPRuUq9e1IXKi9gkhhKNCMlSwI90em/d12qK+mv8WOBFnn2bmMCTs6/SAOETQBPXAOEz
	UUtucEYnzLUHRm7cyJyD0IBW3ifo2hd/93f1Sv1UnYAWVVHaU6DcAWGPI3LkpVs/2Rq/iJhdvhH
	XDCf0t9VmZkBzz28DOozQTCHQtdE2xax2mzbHsprU5KONaXPx0BlxodIh2J556G3ffr8yOrsSzF
	0z9LszO8ErWU8kmfXdyMsD4BQcf5BX0S690HUa/D395i1CHotcXPUJ3cCFBv1cjHXodisaJkIRl
	WjQ52wdGAoQ2n020PS196M04E3jyHqyxZJfjOmH++yY5qA2/0xzm73dy0lWIhgh1q4nwB/CbUxt
	EkijPaIvkWjPvlIRIrvlWpVlkFzTupECVmQX4SH9C+7HSyv642DDyMMF0d6an1Qn0tmcdA9ivjK
	jwTc4xlNkgR0mZlg4AzrgLmd7to6NUAW3x9ensuPg5eCs9lYVMha3SmG/rZN1fp/wQ53ujlSY9a
	PTDH4Y89TiuKQGsI4Xyimq1uKs0qoWzyuOBOQYLE6tDxViLr31cXxbt5NHhhvtunWW7les/G1/s
	QnPYEpgQd2/gGOzZB
X-Received: by 2002:a05:7023:e50:10b0:1c6:fb26:839e with SMTP id a92af1059eb24-1c9b62b83demr24973095c88.9.1798687020345;
        Wed, 30 Dec 2026 19:17:00 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm100456877c88.12.2026.12.30.19.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:17:00 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH] USB: serial: fix tty->port use-after-free on disconnect/replug race
Date: Thu, 31 Dec 2026 11:16:55 +0800
Message-ID: <20261231031655.448757-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Set tty->port from the port whose serial reference serial_install()
already holds, so the write always targets a live port instead of the
stale driver->ports[] slot.

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..d4ee4d5c15f7 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -237,6 +237,7 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 		serial->type->init_termios(tty);
 
 	tty->driver_data = port;
+	tty->port = &port->port;
 
 	return retval;
 
-- 
2.98.0

