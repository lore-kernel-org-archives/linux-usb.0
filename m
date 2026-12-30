Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642999;
	b=3OqyJrSJ0PCfmcglOl/3E4ImX4zQc+u+IM6wLQn7OaKOWd+s03p/5dAM8RKbxKxio/jD
	 6cWOIwGmxFJ8Unaqc7W5HY/u1B8mTxq5Y6zO0FC7kylYHwkl+r8Vi3OjxvsNwC5EUB/ij
	 f4KvjdIp91miC/H3C6JmsFq0HQik4X52vFhpn5pE/UJaC0AKd4oCX4Ojpf85eZ5DldlHj
	 bzwTRKZ2sA3pFSyqcatuDYultB6sj8wZck0BSbC65Q5dyql/Ttz/yBVGISCNnqBhSbqkw
	 XBV2XSunDby4/iDv3M1WhZUi1NvA3otChikTuP1mvIqTR4L35x5Zb1igHYyoAasXm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qm5wliZZg6J3ziPqEaoK4wyXRCeYHGDCmi3aKs7cdPs=;
	b=fB1tmZStu/cKH1G6UO6eSTdjoGQjvKp9lbF0+eBPj7SZjz+6Ul+pFtxRa/lD3pM/uWqm
	 ygEDnzI+tBp5sqblsaSKdwwddrBOJqmKZu3RxG+yQhu0vhME7MJbJYFywkU/FcQfjlmzB
	 7QPhFabRHMCmbxyHAYOehwJw3EqrumvDJaA+WQqqPfnSvpWoP3sHGMuD9y0Fn1sOS9Huf
	 IqmbNmT5R8aAsxX0d7XQoc6rNPkH7GTLocCq6WMd4rbMgCsPJVhkzdb6idnF9qcqbclSz
	 qANDB1AstGFf4rO276UaF3ewJbWvIzcYKwc5IW5aigi6yOsKpuQ0DuI8Zfc2HR1K/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVoPYVFs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E29606A686
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E29606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVoPYVFs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so11395883eec.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798642998; x=1799247798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qm5wliZZg6J3ziPqEaoK4wyXRCeYHGDCmi3aKs7cdPs=;
        b=qVoPYVFsnr4wDxNAVmjLcar8LTqAaH2VlC/NMjxJNfFifV3sj5BT5FPW9QGdOHmK/1
         piONEa2YqpEkaLzvmBg3HA8nvKqBO4LZ+dv16cpBlsaLC78RzKfbLeVRTkQjPNKZebS2
         S+Ct7oqe3zt/wS/FkXQnEqZuP6DUbmLlGV2oGy5daKx87hFVX2nkbnZeQZS9jdzvyWQF
         YzU1amCWJ8s6IZCwO2wOHDpXuG4VdSU/GydMltUxhPhVrhM/F4TojY5UDmHYN2DQ/tvo
         fZRj5dfLH0PVDiEZ8mOyNPzQnpwJ4mrZB3DYBUehjtAYcJhK39l6kRGMFgGVvvPQRUdV
         yUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642998; x=1799247798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qm5wliZZg6J3ziPqEaoK4wyXRCeYHGDCmi3aKs7cdPs=;
        b=cFcyiWaRwVKm4VZXTcq9H+GbhN6QEYxj9ZgsDQzK1EsZ09q+1lZBD5XPHNwpJ1jYv6
         asBEFuv9kD6rwrGI8KqhD/ksujlFa7L0EUVcmmkWcdDgWYr7LNxv0AvUXiX3DeeENdaP
         0+w8bzrBWHQG63X7sRUM9AODDhxHinnsbx1BxT4pup/s8jzpP+XC+UJbWS6n2SecQzVd
         afUBjBdf74/pd0Gu9cUuBY0ucc6v4MC6T6l1MhjYmCFtNw2Q90OMHInchTDfeMunceQw
         S70GqUtAU4d+TyQm2BoFJTgG7SkcgzQ/SgfvStMpllz/ncdQO/ozhwS7giFUH/ZeK+vb
         ZlgQ==
X-Forwarded-Encrypted: i=1; AL+hErE4JVfUiyVr1uCj930yiyrFM+aCA0/LVY+cTEyxZ25blFbAwd/UlP8gdify/VZkSiNVDOccZqDQJNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFszaEfqNLBxxT6h16k/KXaadfbMFibbBrqCmOoV0+++lSeA4lu
	A3z3Mh+6QK7hqSE2wWoNyCMKi7FCD7lKjnYtyyfiOqIAVf6LrZ1BvdCe
X-Gm-Gg: AZFdTZf6AFyuE3idhskB9RBtjRCvBjoBRxESF39nlOxrGi9JUo06r3kWqyWAaL//lzd
	MoFTTFY0NqrhsT+Wb4ij4wako3Z2fd5BfyWPow6TJd8CM4Nnu7ngFf2rDVEMnZudCC5BWb8DKJL
	mYJy7sVpRGRpkXUkcSaA6G/p0m8AHcR3yEx5dUEI0XgMtfiKjYS7M49kDO7Gzn0+MAVNACP6Wv1
	4gq7DiCYOzg1d9qEtXaWRAQ42kdXAonyugkob0eWwy78xaCzqV/oHyhlBCPSBqHcCP7oAM3yQTA
	+P5g8uKgtrMUUqzJBxNIavqXsirK+/FCyl2Y8OssAX/goKUW9/VIMSBmIrVeM0hRYLt2XjWTGph
	6RfIMfJcq7jDIt3elbn79mvHkw2QJDN/ICjeNc8tJBKX1aNeLcstceu2b7CHAePgSNV4hgTzs9c
	PvEowPH6IiV6MVQGG07TnQMIo4/Ut0oDj5e/sh9Tmm9ICwVnY77TGaPl24OftYwdw+vF0i1ag4z
	sYc7y3QTYdKzFD4YV2hDm5nDrfD0X2iejpL5IJo4VGeOJiRh4/RKDclwsSFPDg2Ai0ypt9LwOBK
	hESSvW+EmFkZquZKGsDbobNdeQKwHRBmPZypeg3bpRS5/9bzqC5RwJNXIZbBr9FrAfxXwtiifR7
	N3udCEvhPIj7903d2f/VisxQSdFvK5ggv2IGfNQ==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr34315645eec.6.1798642997756;
        Wed, 30 Dec 2026 07:03:17 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm44703475eec.10.2026.12.30.07.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:03:17 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
Subject: [PATCH] USB: idmouse: skip image validation after failed readout
Date: Wed, 30 Dec 2026 23:03:12 +0800
Message-ID: <20261230150312.70417-1-yuanye.ma20@gmail.com>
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

idmouse_create_image() breaks out of its bulk read loop when a transfer
fails or a signal is pending, leaving most of bulk_in_buffer
uninitialized. The image validation that follows runs regardless and
reads the border bytes of the incomplete buffer, which is a use of
uninitialized memory.

Only validate the image when the readout completed, and otherwise fall
through to the device reset with the error preserved. This also gives
userspace the proper errno instead of a possibly bogus -EAGAIN.

Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=eb269880649b099d5a49
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/usb/misc/idmouse.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/misc/idmouse.c b/drivers/usb/misc/idmouse.c
index 3e37adf2bb57..4a69bd59a8e4 100644
--- a/drivers/usb/misc/idmouse.c
+++ b/drivers/usb/misc/idmouse.c
@@ -178,6 +178,10 @@ static int idmouse_create_image(struct usb_idmouse *dev)
 		bytes_read += bulk_read;
 	}
 
+	/* only validate the image if the readout completed */
+	if (result < 0)
+		goto reset;
+
 	/* check for valid image */
 	/* right border should be black (0x00) */
 	for (bytes_read = sizeof(HEADER)-1 + WIDTH-1; bytes_read < IMGSIZE; bytes_read += WIDTH)
-- 
2.98.0

