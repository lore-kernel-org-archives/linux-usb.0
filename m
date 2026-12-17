Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517169;
	b=uJnBfL+DvvUR8st3bVUWGvPpxflL6OcDUNUHz2tOTRMjnJJLeeNk9prDxu5QFTvYiTcg
	 pk6RKESsLfUOwUas3rjrgUYyHDskGVuHK7FS1L4S4+YC0uy00DmI/kdtkAqYH/cYUV5Yo
	 V0VQqql6iLPL32I42kR9zKDsOVI89NJSHiZQPynZn+FYB9NUcTk8HfXAwh4u4AKisVUit
	 rcY6eQ+szv92k369r/W73G/6X9PAYCxjTiAiRX0DpeuIQuOiQSfSAQMDmp3uGNzzwMTeX
	 rwmF+b7GiYCdht95wr7cHWRwopAaTEafRFCUz8IOV0Q1MldkvtUynLluyyEI6VN/mZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
	b=iByhULNRZ0WB7zJWiAkWb2GkbUfCLbQ+x3odQPhIwJpIiMzcuP4ympG5zlsS9goio8W+
	 /PCPJx9yEE6k5uKYM7yxToWi9Gny22Wec3UA5MYVr3yI7OyUAeX9i9hsXSCGCWY7rrBYk
	 IdqBmsIhvuCTYXsTgTQVcucI9QbHmhjTwRxgrKclEa/UYXr8PosZw3b3VqFQSk8Fo0ikb
	 EFAMIswcUj0dMWltxw9n1Un0p1mm+Rj7pkA4u71zvclsWBTgmNK9c5HtQ5i8BcX9bq2oK
	 T5ZYvPJ/cXMHXFxKCi90nx05UbIg8/uMfNuQ9D+Ob17S2wjXxSzKloFR41TGNf0QFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260DD606A32E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1010909c88.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517168; x=1798121968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=PKmHrmoePiuJZSdjn6qpY8AnP6Pc5Tl8eWysC1N3GOWMQKQ+J2FbEGoeyC0G5xIMuF
         hUEGjF52gpMGKSSR9BxAUzw9HLG5cC2MJQUbBwYSXkzRZ+xaBS3Mhl1engjcBWagJfKg
         Rr5oV4KyEB94RFaJNDPPUTaaGFiIq9wpTQqmEWgnQ9/8sP8hSyb78waFTKW3oyGw9Z2L
         KdSMYywv2Aj6nF2KCmqokkSMz3+rq2F/Zz7ahZbjyjlxXByUgxJio5n58JUwrsr9nu0F
         qpoIC6Ec0ZR7wK6LpmjOpug5I7h+rHNOZkedh239n7toPTSN4+MSPAPsrklwOIjav5qW
         iw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517168; x=1798121968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=BBI1vz+TbJgqzpfkOFgdNmnIScc+htO/m8z8a+jtwpNQ8BijXSm2JYRc27J9WK7C+d
         DzajTXFd3ZRLTCNHqJd8oDLAbxKfIckCAM3UB2th6yP6WbsRd8k6EPolf99QlK3g7AO5
         O/s+U7RbRdHIaOvegASGMIMQcCDsMdeQBVj51dnY9iI8wsJMHkk8JSXXDRM/ciP9u/kI
         fIoiMOwu89B5uIplDwLt76J/oD7xdvGJ65hRRBC++UpkNlPtWqR79talIkN5Rmulafdo
         je4Q+LcCs+Go0JWSXj073FxV7eia0j3H8HkwNI6VmLDB/He8ZtFEJ93Qd/NDqaXPvZ+V
         kEJA==
X-Forwarded-Encrypted: i=1; AL+hErEuWlPCpnzOgwuudk6UciZGF53TUSlbWqMG1jiDAljLX5NgC9fb2elt+MBqJiMM9trOthpgEl9diVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5YKCknx1++zPC1Y3DOAxNrUvZ2wRBJ81DRPqqj9Fiwj5ZpG3P
	1+zHF85sMDShrjA9EaQbECVO3h5mR49VNxJQOU7oq18gakqcT5FrLehz
X-Gm-Gg: AZFdTZd7OVb89AROSHTps+JB8KVMs1jHCOG/Q0mJBWNywzU3oKBDHbNx3wGNCfHBJ2l
	RFI1rlnesrjKBJbUOaymHIppC8dZxMq1PjYnp7xrEYKq/jWesxCoSbvVC7Gaa+UCapwNg0o9Xwr
	VHQ6L2NDwyFZh8ztunSWI4a71FERCNUVDQRxo8Vl3R7+KCO5heofIEi1f86EkUEur/kxmagtR+h
	Ie04GhDhacA6Fl7NnEYWPreTCeMA8EA2gVYrzdVfhw60GxRe6dIgGEKTRRTeXASwUyfpBAOx5Bv
	gv+ciSAzmrKZMy9FdR1AjEUrylGg+hpsHVX4GbcrG2m9vbCt/Ut+1r5lXCpwzt8eg2JPksyAySR
	qDK5nYQ2F37Y245FdagHDyT9OrCF+GvrhI/8Oout6RnikKaR2zVpiJzDCvA9/WUuH7pF/2tYRi0
	a/fg/q4awVAKFHWyMqpIXiS0zur3Ir9l7XAfUj+NqS95u+OLruxvKTMjdLTkQTSGovAX/goU3Tu
	ct9/pTF9wUOOEINT7F0ymQ5Vqg3nbmIqALwa1JIPiEKOFJqndZ/uPVQi05KyVugf1oH/kWitRgF
	YYXPdcXY4wRErFziKBEgVCrlJr08Qc0nJhLKXRyVDv8Asa/g17qzBCD6yJ8=
X-Received: by 2002:a05:7023:c9d2:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1bc0c4e658emr1776055c88.31.1797517167674;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm18051671c88.5.2026.12.17.06.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>,
	Oleg Makarenko <oleg@makarenk.ooo>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] HID: universal-pidff: reject non-USB HID devices
Date: Thu, 17 Dec 2026 22:19:19 +0800
Message-Id: <20261217141919.3926208-1-xyangxi5@gmail.com>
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

A /dev/uhid device advertising BUS_USB can match universal_pidff_devices[]
and bind hid-pidff without being backed by usbhid.

hid-pidff relies on usbhid's non-sleeping ll_driver->request callback when
pidff_playback() is called under spin_lock_irq(&dev->event_lock). With
uhid, ll_driver->request is NULL and hid_hw_request() falls back to
__hid_request() -> uhid_hid_raw_request(), which sleeps in atomic context:

  BUG: scheduling while atomic: repro_uhid_pidf/93/0x00000002
  Call Trace:
   __schedule_bug+0x58/0x70
   schedule_timeout+0x7a/0x110
   __uhid_report_queue_and_wait+0x152/0x1c0
   uhid_hid_raw_request+0xcd/0x280
   __hid_request+0xbd/0x140
   pidff_playback+0x71/0xb0 [usbhid]
   erase_effect+0x77/0xf0
   input_ff_erase+0x41/0x60

Reject non-USB devices with -EINVAL in universal_pidff_probe() and
hid_pidff_init_with_quirks().

Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported device ids")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 3 +++
 drivers/hid/usbhid/hid-pidff.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0d9..c471a693b0dc66 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -60,6 +60,9 @@ static int universal_pidff_probe(struct hid_device *hdev,
 {
 	int i, error;
 
+	if (!hid_is_usb(hdev))
+		return -EINVAL;
+
 	error = hid_parse(hdev);
 	if (error) {
 		hid_err(hdev, "HID parse failed\n");
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd174b..dab02a7c6a790d 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1545,6 +1545,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	int max_effects;
 	int error;
 
+	if (!hid_is_usb(hid))
+		return -EINVAL;
+
 	if (list_empty(&hid->inputs)) {
 		hid_err(hid, "no inputs found\n");
 		return -ENODEV;
-- 
2.34.1


