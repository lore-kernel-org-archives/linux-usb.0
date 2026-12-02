Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179485;
	b=kcd7xkMocl85MS79UOMGPRIv24C/QEQsZwEgRD/jO7bU4HrPPJbwe9h/oC1MTnMFVmgU
	 mJbSUgi9rF2xtFmaK46vaL7HaaYj98hRSsn97AgOf66Xof+adg4CNUl9G/Sy7m7VHq3yf
	 nYZnJoN4d6qLqD9oT6D0m1xHe6ZgY0/rBuclQFcPduEyLOLQLGl+rPkd9aT42xT+Ig/rc
	 ImdCI/Asv2kbDUmVV3PT5ai/TA0XAYUvSDxg2biOwtlc/T1REkeFSpAOleYyu+pwO7mSU
	 WgwnF6rquWW4lIXQwVIRUubytC3Kzut1tUXTi9FxaaMSPcnpS6YNpPq8myb04ckCapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7qcBBOK1pGjuJ1SrSryCb8o9PezJBhSMPJm3svZB0lE=;
	b=Rv+fzesGqn75cFBi5FwKyfoMGBnUUyP5v/tHghX/fJsEt+JpIfqjw6o5DQJ7mvozAbsh
	 q1jVxuORP+arE6OtAqwVOcsbqnj7vFheOmqlLDGnvZRl8QFQazkHlKUeUQY00SHnc2Yzq
	 NYHNhFVQKxVcoL4D28Bw4l5T0xjO9e4OCVMZ6TmXKIdv71UlOQTtKjIa65yLortQ1bBWG
	 xlCXjtrAvWHjRphwvINrzgLMUMMEDfYbxzpBcpyXyzduL/IKvcquS1zYmjaOseRIwu6Iw
	 XaBpS7q24ANPvtKAuXQMAMS1p6BlDBQ+YQJ7by40xs1jUYh6qUUGV57U88a/7RLV8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=cJVeUr93;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A89606A323
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 02:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A89606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=cJVeUr93
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso17479802eec.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 18:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796179485; x=1796784285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qcBBOK1pGjuJ1SrSryCb8o9PezJBhSMPJm3svZB0lE=;
        b=cJVeUr93zw4d8+3yZMaEoeYPjp0wmWWzKkw6menlUNu59nN0+3uNZGCMbOXISoA5Z3
         9xPU9sO2E9BqYwF0CH5+uL3rCMNs/hd6T+xQytuv/Unx+l5l1SWK+lSlIry0ceI1vgOz
         oDMOC8LygEVKVwZIDhBDbzVC4ngoszzb+bSucq1PFtJ0GW9qrxRZLbemrVbvXX9n76y0
         wscwahEnAb4OoeN4wDt88HAmPdekiZynF9Epmggbz8I/FtoU79J6iLdddnnbspiJcSo2
         nPBphSpM8IzPNLc/hwTxG/ZXJZJwVmNeT3WqA8+dkvJKyrsbtWjb7K8h4m5+pnNJV3Qe
         z+yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179485; x=1796784285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qcBBOK1pGjuJ1SrSryCb8o9PezJBhSMPJm3svZB0lE=;
        b=q6SPBL/elHitKCZz7rIE93W80F3QgwX5RWd4GR5eRd2bkzAv5IC1sWTFcP04AHT5+l
         XK7+/3WQhBKMHpobyPQAi9EaXsdQyYoc+7Kg9KskrjfpMAKd6XW03ZVp2T+76E8khDEK
         /h1bzAm5T7AZMDgcXsnScs8vEhhjKh/vsggKG5wZh985MK0rUqiXdnKve6tQLFbePk+r
         ejVg0MGwsdLzPAJBvZQvV8GhchOh0gRVlHVPymAydcWEhhsncedhAU8vzfwTP2/blCM7
         +D7y80s3Cngac3cPVXLyh6bDmM1Y1pcT5ZsEiCae8br2hydVssPlBeHg39RDzuq4rGAL
         wILQ==
X-Forwarded-Encrypted: i=1; AL+hErFMuU7H8Jp+P5d+RRcj0iqd1m+hrnK8FQ5YnpMV9yVWIA6OPIVqLskHESXCqeQWcjipPXNHpcoVhhY=@vger.kernel.org
X-Gm-Message-State: APuU4Z91Xn1vH8S3OY7G9l8bzh/dNwnlQOZX2IZhSVIhugONcvsamYUI
	J9fg0KdygbyaE6A1/QZOhUXYad7zawCK+B1F95E2wIIRGYJq/yHaYVScdHGnq+J/gX8nwP7F8kr
	/f4Su
X-Gm-Gg: AZFdTZd4sZ38tBrZ1XveAOiW/093R3n+9+4ZfAU2gYKcnfCIdFk8TZqsTfxuBtpnzvl
	KKkwuMFmnEvggbI4BygnS2BojRPpM9/srnIzvAobglLQ8mJEjYsJpldSxeF0DJuE8bClNKAo/ww
	qMM291bw2A2yuCivsTiVRL+HiQGBF+ydCrKTOyMAU4ojLAxOct7k+6UYqJVOxSTrLwDhbXHtmo7
	qK73EvihPsWS1BPrshLsVx84/GGguVC15Wj6QitZooyn+eMG5gRr19cqsNqN+ySxSUY3uLHm+/s
	lO/ioxJkZ8JUVqs1gDeOCHMik5ESFDEikXXmH2yQ7+V/jK3AYAUoiPiWggsjb3TjFX4qmv3ghaE
	NKT8HRip8F4I9k7IZ63tbHIt1ymiGWWaadDyV3HWbvYXbfOY/tlcvPhfGqB/jxLj1J1g70vEGDI
	IAHIVtyFQoQFI6I5oe9WvvDSWaAOZyq50sn+1NvUEB2mw4QQ36LWd/Ygq4DuyQwGIjFHOe03YOD
	1ZNBnsFo6CQ21bpinZ0J/h7LehEJSGQXUocBiRD+U1pam9oDnFtYiWUNiGgF2axAqR/65cjMZgw
	izVr7BGcirUVHUVZQJdYWafeX0HIPgnIBXWjNfpSdfyLOg0vQXbV0UQHug5IBzZCmX/9xN38hhg
	s56Gf5vrgNypg3mBigHG/t8p9nQ==
X-Received: by 2002:a05:7301:1694:b0:386:9cae:abef with SMTP id 5a478bee46e88-38733c0c8e6mr387797eec.36.1796179484491;
        Tue, 01 Dec 2026 18:44:44 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm96287890eec.1.2026.12.01.18.44.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:44:44 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stern@rowland.harvard.edu,
	gregkh@linuxfoundation.org
Cc: lihaofeng@kylinos.cn,
	13266079573@163.com,
	linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: storage: shuttle_usbat: reject oversized device-reported read length
Date: Tue,  1 Dec 2026 21:44:41 -0500
Message-ID: <20261202024441.52639-1-artem@trailofbits.com>
X-Mailer: git-send-email 2.55.0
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

For device-to-host commands other than READ_10 and READ_CD,
usbat_hp8200e_transport() reads the response length from the device's
ATA LBA_ME and LBA_HI registers and passes it to usbat_read_block()
without comparing it to scsi_bufflen(srb). A device that reports more
data than the command buffer holds makes the transfer run past the end
of the buffer.

Fail the command with a transport error in that case instead of reading
the response.

Haofeng Li found this first and posted a patch that clamps the length
instead (see Closes).

Found and fixed with AI assistance.

Reported-by: Haofeng Li <lihaofeng@kylinos.cn>
Closes: https://lore.kernel.org/r/20260822194728.4151923-1-lihaofeng@kylinos.cn
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Sent as a new patch with Alan Stern's go-ahead; Haofeng's has had no
replies since August:
https://lore.kernel.org/r/5e690176-2e2c-4166-af06-9a35ff190173@rowland.harvard.edu

Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN) with an emulated
HP 8200e: an oversized reported length now fails the command with a
transport error and no oversized bulk-IN is issued; a well-behaved
device still answers INQUIRY, TEST UNIT READY and READ CAPACITY. Built
with W=1 on mainline and usb-next.

 drivers/usb/storage/shuttle_usbat.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/storage/shuttle_usbat.c b/drivers/usb/storage/shuttle_usbat.c
index 563a2beeeb44..35129e82612c 100644
--- a/drivers/usb/storage/shuttle_usbat.c
+++ b/drivers/usb/storage/shuttle_usbat.c
@@ -1673,6 +1673,9 @@ static int usbat_hp8200e_transport(struct scsi_cmnd *srb, struct us_data *us)
 		else
 			len = *status;
 
+		/* The device reports the length; don't overrun the buffer */
+		if (len > scsi_bufflen(srb))
+			return USB_STOR_TRANSPORT_ERROR;
 
 		result = usbat_read_block(us, scsi_sglist(srb), len,
 			                                   scsi_sg_count(srb));
-- 
2.55.0

