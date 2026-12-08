Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749969;
	b=EtKRJHXIjL4AE/Wc63NjwFw+3ZLZ5yhMRPXMPDlGgMAD2bd0ZIno+dKi3SfljQwFLVHd
	 R9uEpduTIzwstL/KbwSb7Wmn70w4fDD4OI3iG1GpfoQH5XS1bF60TUFdnd4sLxMRjcDwC
	 EJudeI43dUMWkRCAbPh9saYVqEes2qdG90yzTVxDG1kEEuvaHwaz49n+Enr5zUzDNxJzt
	 zeN30BJFsUI9Dw8jFMV2hpczuGMF+b9h0nROo8L1Dg5quQVtA8sMgXXYp72Fc+rc1wRQQ
	 jFA4uq7ubH386UU36niQOO2bap0MRTsAj968utj6DZN5f1sF+1yHNfUNk78kyLwyA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
	b=uSvQ46SeC3ZUgmymZ37cCLfAU/Ij5PDZnLHIrpaCUM+LqBW3BNKIubT02J0triqDIq/m
	 RXBZcbVweirVYi9ceIpKk4z/+Shv0fPb/H1diRafCdAPp/VwFulyxieKEUCCBW73/yD4J
	 zSjYUwUeQnGDY8jfX861p8mIJpiDSZRjBDz8xqZY2oQXBRsiqqDOOQ699ARZBRX0Vv4hN
	 UKha/aXShldieZOQLKdd/8SIuy6jG+OHvHXCeSxN9i2ZCnEvt8LeEVxedq9PBl0mzSREG
	 DjMO3qNrd9QPc5hssc6iAnbdtTG5O0DvoBrvADtTQPEYs2QqlcmClHlFaP+EA4bHY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="jIV/7R57";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239D4606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jIV/7R57
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so9760428eec.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 09:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796749968; x=1797354768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
        b=jIV/7R57XcIUEyjmyAhey6XT97kBCOOTjo0GYq49vDBMf7SPPMN3Z4mJkqHUfV0mjz
         pXr+jFrkaIbr77PUYr1vGlSScSHhvomi7FlfNlDL5of3MHWBL/b2kCJ+SxsVDv+frbY/
         wEZvdPp6lFaxrkn1OvoxSuCCvktvgoNH4VvgA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749968; x=1797354768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
        b=XsudJi/YYLxckPT2NfwKoTHNp301cddVSmxQXFsA8VY9Df6idVQCh5a+JKI+Oq/tFX
         IN4A8Or5mMkF28Qk6P19pV0xdATtgwMyQOfLi3UJ9o/Ak5yAvInmes8j2uex9fbKPiKc
         71sgpusoQW8JG2UQPWyhlT0bXpJ0SOFqh8kAU76cjP9kN/9d6AVCEKycUE5k+L5Kk6HU
         JSEl5qDTwJUvWdLnYuWV0ohC6smwPJgJoJ3pUQNuITqr2yEkhtLW7c8SasBSxzGg/vUd
         FGNXuHCFTWFIt6TanoOGy4uq8oMjZ/w5r474MnVTENjvU2tcZjozfi1c9CCmdGIEzcHE
         +ezg==
X-Forwarded-Encrypted: i=1; AL+hErGklt4+01LCfa+/7QNNqr7Fl2NPKhdjY/R5BMSwg7eedamhw9m/m/JaoO1soAUOHqRqBCPVe2cR4x0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Ns8DARroNIaKuHOm7d6Iq0m+YYeBaj8dnmv+dAcnykHB+A47
	iaAcpcyeGphNs9h9cTfejDXAfMJsLbIkiNWw0o22LbDYUdeUtRe/guacF/HN3iUHrbw=
X-Gm-Gg: AZFdTZf7hHjhdK1ZeQraje9j7Mpr8HbghOE1u35DSj69ZdskzsZKEGGV764AtTE/0Ez
	uLZsC/YaFInAX1ZAP2dreZ1/o/+rLyB8JhJwLkjw3XVboa4kEKd27wje64Jwhp6yk7bVXBalFV+
	Htblot13BpgLguuoiTN3ukrHxLLfzYrn1VHy2PHG5TKxv8qFgg66jn1comuJPVNoUo/PkW/10ax
	6Pt6DpejJ+pbpVygLT39NJUvqAKjAAb0bkAwj19iY46nQYYGQLZT60ZvtMGhpkWgRede07bn546
	tzDkMndOBdwIVTAk5jdqliWzTBhr9rkDBpM+UUUFYgLOLuNTU/sAw1VaXehTVrhauZjNiv032Gv
	r7pLAfD9MFHT+NEUrS2a7660WTlcCUi7IJLuuQEy6FM2akl2CmBFbWZrSEgiDOpUsSMd7x5f2zJ
	Uo/k7PWVNdeYXllYOoqOYRgpGmh8F0wvLU/SmfEmtUVwjJeq3+hZ3VcQWzJFwhfllOiFbYHVLUb
	DmL7U7vt3hupbLQ/ClNPhYfmWAzz28WYQyl2ibJ4JhwwduyC8og8LkEXiv0BGs1VNFTcTsZ5OWr
	qR7EuYzdVGVDxOxfaLreWDsJPXkzRtX7nK43L4jCqYXjFL09jLqbUCK7NUYuZ3z+5QdKMqN9xWV
	lYwWBvwzhVA6H0KNAvsrG+kbJ+VY/ZotMKlF6MO198NSdTp5imue5pP8nvUQKUtUr
X-Received: by 2002:a05:7300:fe49:b0:387:4975:eb1a with SMTP id 5a478bee46e88-389bc542b1fmr106863eec.29.1796749968091;
        Tue, 08 Dec 2026 09:12:48 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm50711694eec.29.2026.12.08.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:12:47 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
Date: Tue,  8 Dec 2026 22:42:42 +0530
Message-Id: <20261208171242.443879-1-piyus@iiitd.ac.in>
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

usbip_pack_ret_submit() copies actual_length from the server's
RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
than transfer_buffer_length, but a negative one takes the "no need to
recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
status 0 and that length.  With a server that answers cdc-wdm's
GET_ENCAPSULATED_RESPONSE with actual_length -16:

  BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
  Read of size 18446744073709551600 at addr ffff88802709e800
   wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
   __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
   usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
   vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
   vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)

usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
16384 bytes from the 64-byte one to user space.

Reject a negative actual_length like a too large one: the URB then
completes with -EPROTO and no data, and the connection is shut down.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (usbip_common.c and vhci_rx.c are the
same in origin/master and next-20261204), with a usbip server in user
space attached to vhci_hcd over a socketpair.  Before: 16 of 16 negative
lengths given back to cdc-wdm or usbfs; after: 0 of 16, each URB fails
with -EPROTO and actual_length 0.  Positive lengths and too large ones
behave the same on both kernels.  Reproducer available on request.

 drivers/usb/usbip/usbip_common.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 100f8920624b..24597b374e04 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -847,6 +847,8 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct urb *urb)
 			return 0;
 
 		size = urb->actual_length;
+		if (size < 0)
+			goto error;
 	}
 
 	/* no need to recv xbuff */
-- 
2.34.1

