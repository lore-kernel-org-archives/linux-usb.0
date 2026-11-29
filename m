Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946667;
	b=fdIE4VHvGz5gb8C2Z+92E5K9jC04Y4cnDtjq8o/RYX2gcOjSMmOYwm8yNdPV/8FqL4r4
	 AdbVA/uAyrUg4JPTplDfLMJZIBX3LGftPIDGXbPSAyiBnlm37fdpYw3hlazqS2qaZ4gTT
	 +zzlAfrydYAaOxG+WdPVlXzM0OU6KdKqXAnuMjfkoW4iNGaDtEHTu+8Cswl3SjYO89SXp
	 AV4wQIkz4cDugsEmaEK/EUT+QjH8aqJrkAvi+RrQvjIJnom8aMM8Qlm8kS3Yp3btJjhHT
	 3Ux8VtJ2kmG3XETkA7LS/KF1WmlPec6O/rKK8QaROpQSDrRJKw5ptjldXcEpOFDaVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
	b=5Qna3VMesrZ+1pXi5fSQGTS5DxEEiG3bZFA5IXiGQ8SqN80tGnKL+MJfP3G43rC/WFSi
	 rNmbZ3KQfAyLvsyap1y9jKVpvxGQ9ZkIp4XqmG8rerxjiMRHZF/iz6DXyFCWydlctoYtW
	 QZ7aU81H5BozxYxRwWDrStq2ccvJbGEB94wiQqD7CraaUIbwtGrMMQ3YhnYzXcVIlqUdv
	 22ZsESe9Q1YHb08gG/lLAEyC8VZOJGvbm2r9BzxlvyHl+ZzQkS/q34MKDy/1hRXF+W6ph
	 PioJwC7fDp9zcFDS/rV3O6u4glooIZ6V0xgAz3e6W09SfJSwJTP5zJruGQQwh+j30Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B320606A327
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B320606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGyzbc1x
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso88809591fa.0
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946665; x=1796551465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=EGyzbc1xEkYPEukzttpi8/rmDYTjwXO3ZnmpmHs6fuNeCe1vAdZ4OP/XIfLixEyZI6
         /87H1ocsjsMrByN132sta2GuvNYjuShFd4JbvBM8/YitmoJoH3xAN0rhc+ptJ6YCm+CU
         XunwDYHvYaSqXOs51wtd8Sfiqe5D2yvWXe784Mqr9xjZSNqLLzbOCSC6DtDXUkEJNQBw
         dmFxZfFv1OvVyit4ECS7OxzxtARHdnCJvCjAceyYd1RlEZmMetXbrmoA5bFfeKl6eE/N
         2uaVfp8s05uYwpYzZSXsMWbH59ZMHfSGtIErZey29tGJSpM01TmCHkuXvI3OSbo4d1C5
         xsMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946665; x=1796551465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=Qavy696fZkH4mdB6oFMUc0hNml/AGVfx33qWjZY0QRKetVh57EF2DYYxR1LNyT96kN
         TUsFRz967oAvVDckohzDC2WbAIOkvwB5jJ8JHtvaedIXAX03bu1u7yEIGOxgi4Hs08me
         Q+gFwnpwWlt4k3hV3jgBO6qwz+7mOMBtIqZLKXMLq9abbhtY+oYA/VSPq+W51aGs/H1Y
         qq0oAfiAjiIMaLGK3wYJ7XW8BHFeTQpdTItliSBSmeaEKuBz2NDG7emsg9+RuER1pE1b
         KV82YiBPGjhsYxCBg8HP/WcGgvGNYsMY+gUQU8LCXeik+2U50C9kEsFEF8ahhcEg+SgY
         zDig==
X-Gm-Message-State: APuU4Z9SLQkIOp5islWmpEOkmedT+rpTkqUgVdRFfzDoEZ6LQE/SD2SM
	SE3v0pgHnkTCfP8iTqzjQ8JPnp7NiUQPOuEbfCD9mmU+bmLEVg8kbKwq
X-Gm-Gg: AZFdTZdqi34NcOKb+3dZBS5jqw2Iv4nnwHsiiIasjFpdqidop6Ygye163g+ZLSogKWY
	zGWGDi6jv8r57G+EHcHixQHBZ8hRsJERenqWV7Eyz8In+pcCApb7Kxh0mc6cOWiV4zCNbNkmA5S
	hCuEqIx875PCAOVNwZbn4qUKlLU+U5Dnr9qD4fg2O7D4dH9VdrXqUQwXTLH14Y6pQkkcl/upju6
	SctoDIFhUXWmiVsXilpK+E1M0UsCxUsYcMQIgc2YwRZZgaGBpQkMPkEvL7cQc+m6oKLdp6+Lgl9
	C6QNRaZZ9ih5/JOgHEb/LcIzLfc1FMFWB/nilbDWTP9G5+SSbke42nV5fz9UV9S8yf7cw+jWxvW
	5KFjCmn6S9Dd7gidvIyuZDHhY+uNkMX6JERp5K3xjidE5N9EyfnO8o+kHyU4JnTnHu6tT2+ZBQO
	gHXEjQ+55muQ2kt95idRBIRiAy8SBnf/9AKf47iS3nKFxQe+MzPScZxfco4YeKs0L01cZ0oiO91
	Ebx3PJdiZrYD3l5N+fs2yM7xwWOvpRHkSj3Hofo2hxLClUOhD2rMfsGnPAvBVP7UFSGNVN2L3yP
	ZUW0ycDOciUTXPVeFQrzVt63uAQXovqZyA5+nn8CnJYsy0Cta+jpwHJ1iISp/+GQIC7fALQBrhw
	5Kvlq1dp/SMg/VGRUaoKsZR5p48pRmPL0yVboDJjRkrE7qWI=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id 2adb3069b0e04-5c1bc838c7emr7434371e87.7.1795946665469;
        Sun, 29 Nov 2026 02:04:25 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:23 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 2/2] HID: quirks: remove AIRcable ignore entry
Date: Sun, 29 Nov 2026 11:03:53 +0100
Message-ID: <20261129100353.3055950-3-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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

With the aircable USB serial driver removed, the corresponding AIRcable
USB Bluetooth dongle entry in hid_ignore_list and its USB IDs in hid-ids.h
are no longer needed. Remove them.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 drivers/hid/hid-ids.h    | 3 ---
 drivers/hid/hid-quirks.c | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa65..3892dbd3b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -63,9 +63,6 @@
 #define USB_DEVICE_ID_AIPTEK_23		0x0023
 #define USB_DEVICE_ID_AIPTEK_24		0x0024
 
-#define USB_VENDOR_ID_AIRCABLE		0x16CA
-#define USB_DEVICE_ID_AIRCABLE1		0x1502
-
 #define USB_VENDOR_ID_AIREN		0x1a2c
 #define USB_DEVICE_ID_AIREN_SLIMPLUS	0x0002
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a..723bbdb37 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -832,7 +832,6 @@ static const struct hid_device_id hid_ignore_list[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_22) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_23) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_24) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_AIRCABLE, USB_DEVICE_ID_AIRCABLE1) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALCOR, USB_DEVICE_ID_ALCOR_USBRS232) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM2)},
-- 
2.53.0

