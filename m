Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849915;
	b=QSMpcEIrwesTPPlvu6yWM939KzAZcvP3omvxfTAmf/F+j7DJAHVAKVMYXTJR72299KNM
	 1+EHR2yDVgEySkUgGlfK0z4I1ZrufA3Le1eTt9GODLbxgV3rAZnlOauIOYN5g5Gf8++6D
	 ZkvG3wfJJB8XF2mSOdi9jpxOT2Sx9JyeglLxyjck5vn4Y3kwhsMSD57Vb3sIUkLIbmo/U
	 NbmZN59WAEvw2JjEewbn+xUo1yvgedRd26rZAOkPrkeOQm5C5++SyjHPJ70jGyXUC3obu
	 GPZE/ccPz4FahAoGLAsJ4xegHFHYDt4Ayba/mSc2DvOxaoz6SehVMZL3xG1hCXEjVZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
	b=xBUtnqj9cvam8n9e9HJ5vC7EBVs5LJtlGXfSeSi3vCgGgWsxwDQ639WhJ5BwSokxxFKf
	 qj21vXvawKufhCij0B+OdHRw9RO8UZ3YgrtAQv4/JBsdYauvDILd4x+i128Rvoswugyz8
	 RRb4Uq2xZ8cTcX5cqP03fTKqrS5QRDtbN9bvFtbgIGisKVz7r7EevvZw79T3azymF8lo3
	 S8I2heg600RNz2SNrdW557In6pe+sC6uy8dK1OUNSpInzZsAlGBHQwSHUyKedbmHCccWO
	 0YEkr41YjDHQoweMx3Z3+Uqn2oYsPoyN9+Kjc1HrTd3aN0cfS0dGnQFiWwzyrgx11Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaGfe8DD;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB5A606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 10:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaGfe8DD
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1ded16011so2406140a12.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 02:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849915; x=1798454715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
        b=aaGfe8DDC/Adc3vguYoG+d3sJ+7t9SYRYKQyrOiW8HIwoTVpntBshfnl9bfevFc+9m
         ptb0WLrCWI0It9k+FwYT7H+xIOSg0b2y/AR1U3TCZd7LKUKrRjDltAReqa1/FYh4Xcbo
         Cu39bojJjNColWgHH6aIY/GkcsSY5w7klkG4Zp419oXE7L0DISCPANbeqLu3Q42q9EZb
         YK1MMBVhC6lD55CuXIwfpj1vjp9o0g02a9n9DH56+ivDZz1YjF77FUYQn0/Nrmg7iOrc
         tllYg53kcPHGpFFOBkbHveIeBH/6FIdiT+74ydZt6OtcipCv1q5zzBd2DH3hLb9B9hdM
         AgXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849915; x=1798454715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
        b=OBanDZxtxbM/J33JXPel1Fwpdv6vP09C3Jp3bt04k8SF6G4xNRGOxZfKhliXdoMhVa
         yUfNzwQlwSi07uGhTxILiGlJ5e5pe+Cress9QeQeMUphkjspG/m2GDsXqd8ZEN7UbkpD
         ZnXnPyvsD6+uY25CGpipqfqzGiGKHi0Wdra/W2sgu11xzLV/k5wpg4JedlDe+usw+0+Z
         CrMi2bR7BlDpi8eBBxXQR/FVs+e01CEhswVOks35DPNFeKZ/aoXMwb9ijnRJXqwCek65
         rsF1R1KQM+6e6wHrYagdPLtakqZGqGRZ4RfYaLH2PbGESXHwko9mX6opUIcDC/S7D95i
         F6LA==
X-Gm-Message-State: AB4q+uFg1e3RGoeIkv0sAL7h2+6riin3aTpIck6I7ui6XTo4QS20FvL2
	WMMVpmRYdJhb6ZcwKdQ1kV+Wsd1vrU/rJIAXjX0wAhhlK4xUBmi73NcM
X-Gm-Gg: AZFdTZeXq/ciRv9y/ApMcQzhc60EcTLLeNidzvk+8Sd0NBxFaKAG+Oyf7+l1xJGEhDp
	jjOdCGWoP37AnMeIgysAVlcnC55YGRqy4nscLrFXTr1+BNz9Vz5PFkthUwGu/n3Kj8qDXIku+qy
	18QoWcKinwBBrU0CnRsWyO8lqxfyaNIU72IxlCK1qhNVXnaFg8hv5qT6mCU4p3HkygQpeGCvMxb
	+JhE2O+99Un2y+eZEeU45CfHBz7uuwNt+y/0Jwc+YdkiotTKFrd7ZF4Qmyn2L7zAMZNvMVpSJ4C
	u4pH+Zb9eLYClqy2Fh7pRT3lNCX4ShjR0LcW6q1qIFz02dtsyclkQ8E7WVU0N2yWkjdtiVsEj3y
	wQwtH++4D+t8i4ykTPLq4dVxLk75+JnhFitGIIIV3tNuTcTsYCLAgpZupJiK4Lgp6VctwoGqTK2
	YmiVhJoet1ADDbETqhzRJmw7ADhBKIoOWGSY69C9eIy5WG4xH5iH1J6LRBLzOq1jAh2c5DSUEUT
	UgW2+crOqzivzpt5kHHn0Ct45Z3w/f6QdO8U5bZcT8Z19SBQJUDi4ITLSB5skRuCF1ZfThGZ052
	u1+RvxklDmKQdVpQ42t2mMvIYPj7Lmu4xvEMia8Otwc=
X-Received: by 2002:a05:6a20:4322:b0:425:a4d2:7bcf with SMTP id adf61e73a8af0-42ccfd8937emr6135357637.24.1797849914511;
        Mon, 21 Dec 2026 02:45:14 -0800 (PST)
Received: from toolbx ([2404:c0:ba03:be99:cea4:273f:4568:bd79])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm5488152a12.1.2026.12.21.02.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:14 -0800 (PST)
From: Hafidh Musyafa <j5musyaf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Hafidh Musyafa <j5musyaf@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: storage: Ignore UAS for Initio INIC-3639 (13fd:3961)
Date: Mon, 21 Dec 2026 17:43:16 +0700
Message-ID: <20261221104316.7654-1-j5musyaf@gmail.com>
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

The Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961, bcdDevice 2.00)
does not work reliably with the uas driver when used with an ADATA
SU900 SSD (SM2258 controller). Plain READ(10) commands time out and the
host is reset; during early boot the partitions cannot be read and the
root filesystem is not found:

  sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  sd 0:0:0:0: [sda] tag#13 CDB: Read(10) 28 00 00 00 00 00 00 00 01 00
  scsi host0: uas_eh_host_reset_handler start
  usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
  scsi host0: uas_eh_host_reset_handler success
  sd 0:0:0:0: [sda] tag#5 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  sd 0:0:0:0: [sda] tag#5 CDB: Read(10) 28 00 00 00 00 01 00 00 07 00

Booting with usb-storage.quirks=13fd:3961:t (US_FL_NO_ATA_1X) alone is
not enough, the same aborts and resets still occur. Since even a single
sector READ(10) of LBA 0 times out, the UAS quirks that only filter
specific commands do not help here. With usb-storage.quirks=13fd:3961:u
the device binds to usb-storage and works without errors. A different
SSD (PNY) worked in the same enclosure, so the failure may depend on the
attached drive.

Add an unusual_uas entry with US_FL_IGNORE_UAS, limited to the tested
bcdDevice 2.00.

Cc: stable@vger.kernel.org
Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>
---
v2:
- Limit the entry to bcdDevice 0x0200, the only revision tested
- Add the timed out READ(10) CDBs and explain why no narrower quirk helps
---
 drivers/usb/storage/unusual_uas.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
index d6f86d5db..b0cfc5ae7 100644
--- a/drivers/usb/storage/unusual_uas.h
+++ b/drivers/usb/storage/unusual_uas.h
@@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
 
+/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
+UNUSUAL_DEV(0x13fd, 0x3961, 0x0200, 0x0200,
+		"Initio Corporation",
+		"INIC-3639",
+		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+		US_FL_IGNORE_UAS),
+
 /* Reported-by: Tom Arild Naess <tanaess@gmail.com> */
 UNUSUAL_DEV(0x152d, 0x0539, 0x0000, 0x9999,
 		"JMicron",
-- 
2.56.1

