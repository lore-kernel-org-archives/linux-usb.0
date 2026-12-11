Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990267;
	b=euCJ6vZ0b98a18Q5n4rlPEZwfEeoJdP/bA0Ys8oMIre8uiXCgrYuG5LFxY3SV9HJC8Rh
	 WvAFxUuGun+oL5UVPX/r+GUcgk42O0EhuhPmrlMAwmPOyOOfKSxryg1q+6u/A9uD+t1Pi
	 F/T8JiiHlGzzyBBcPkscxFvOA4Jw63tIKV/PJT93OxMh2ugKWUEWn0LFjjKwCxoZGTUae
	 DXmg0PUv7l2WyLJLYgem+Acyg8nVJnn9Gf3t2kR+lqmW4zcZedN0ZvPz4UgV+eCbpVMs9
	 7az/zjWXEuMYCwWd7t7ASwzlMd4ZNUbCenG+Mb4m1G8L/U2qfKKQZd5WmyiY4RRnMwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
	b=LhCPJL1SdfyE07CHwl2Fvm0J7M+ZblwyPjRl8W9PILJkPrMwAC93bHla0dEN0pmlpXlZ
	 d+Mqa8JPDlsLvEIs3P/MtX3tbRr5N4eoXF9/MHVFNZ092i5oDTEsPUKhTpXdusnsA50k6
	 TdenwaIKVTPmiHQQ+2eO2S7fN0ZQAmcIbUJ/egV4z72gMP3Ag3AcDogtPFrR04CST7+Ud
	 fYdRENVtK85qkDr9H8Q3OqoVaqHlIfW1ftWd/x/EK3UKF2UJu+43T7PoGUpCHAi7FqBu3
	 vpeYKOqLju4zi6FEqPgAXFZQSfMeqHd4Fp5ikPBzVlk4cnr4ye7XNENreW8nSEiCRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+KqMPiH;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65032606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65032606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+KqMPiH
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so2431325ad.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990266; x=1797595066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
        b=S+KqMPiHwQJR7B7qCGtLpiZZSh4tBpOwPJxG5yC2ZpIE0L4Z/GsouR9hVZaGDt+6zb
         H1MIa/xwRMKCdRqeRBx1L5BPhGzGis+YlmeZSvPL2Nx91bXHB0GDBy4EA1IewUkVfr0J
         J48xL+V15uRLDOcVvUZGcH2yWNdM92ZT0YoTfGYlM7tsUZjd7v5hhB09WOMZn4YEhNGn
         oEzjlRY9FnBsUP1ThbXw3Q2gxe0nkGrSaRv3H82b8817qb7C/nk87IjZlRpGvDOZqVIQ
         YJoGhS7jKg6kGEuQsgrY//PfVmGqQt1f18Ap3WvqSvdk+QiXlh7PYR7uut1/LD4d50S0
         SzCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990266; x=1797595066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
        b=D33eZC+3NKiTgX1e2V55CqYh4WeNOEup8jvjcgicdHiTP9bB9F7yoC6IDWeAJ8xHLy
         b03x+E1i7+rIMdLGfHE0PqmXx992dzql7Z59S3tXFFAswdvkjjdnn3dicjVYebr/f01y
         vhU3KMgIQFY9R3at3CEziN9nvHMBZ2dJMpQIO8bmbF9v6P0IzCXhQ7CZnpZAMMagvnJC
         mEQKJiZIUKYGYNkJNwSf5PTfuHilUirgM66JfQttBys9ALbqtNrbztkMw2HNjmVVeiq9
         nic9oI34+L+Lv9figRRx0ZWApuE5nfGhOQjWm++cLoM73MGdmBlRUCUyfhhMbLxEGzcr
         98Yw==
X-Forwarded-Encrypted: i=1; AL+hErF3a5CcE8PmwYUnRXSVDY/hqARPW51P6sz9ew8yXPBVKO0hbhmMSAruyFmgFpx2m0kmPTWnJkJ0Qxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cGRreQn2yVU05IlhVHAiUPLW2i0/j8i6dWxi5vg2mJgulZF+x
	yCN//I1JVbLjuCHjQ7TREf0eOfeU5AQ6DZLJ3xpnhBlKRpdkK4UHRks8
X-Gm-Gg: AZFdTZdjZxLMPGlJYL5kMq3pZ16SURS3MK2O4lywpH38LTY+svKYgM0pH5jfAIRrsFh
	BXoSwRay/iAG3/nvGRgBi7aiy9qQe/O/Krq7EQ+J9BVLRq9w9IA0JIVa0pAMPaDd79Emx0R4oWp
	DssUD5RkA0zVJnMlh57ROX0opdCL2yXgOqeTHX3/3m06FG4hMhg721JPCHNq7gWtpjeYmO1PexW
	TfUXmlGnUe/n89HaYdXQT8q3Yy4+rU0JFZYfjQa7i9HQTgAQv3Z4KVmYljvh83Lc2XpeLgIoqwP
	ly3ZgfbGa3VB5qfychmxMgRSaiaUcn4Xjd04FpChXNhT7UxV11niTDnOZ+hoSwCf2NziAKhH7oD
	wW/PvYv9UCOEHbOVrscIpVOip3T4KWFdiqJWFkPZSgtlNKvk2qpl+txucBhMtwIIZ84TF0zBGXz
	krcbvIJHt49MTEeXX3U5hdGU9oTx5IlToT7vQlzf2SvnjFM1HNcTeIJmVmR22rpJDwE1mkf2M8a
	LD4RMQA5KQ/8D1ZUVQBUQS49TbAso1gXA/44hlDfvvmimr5U06w4MuDPQSxWlMAjlHs5V/S+io3
	h316gRoP2prBSoxMsDQcGMNGuZXjCBlot+X9/OJ9nw1K3sb/12/mTI5h3DbjJ6r9wtUbnAvv/Wk
	bhsDVAtB5eXYEacP0ynfItTpzaX8zR39s2oxMyi7b
X-Received: by 2002:a05:6a21:9197:b0:3dd:a196:309d with SMTP id adf61e73a8af0-41f32c8e2damr2286404637.77.1796990265653;
        Fri, 11 Dec 2026 03:57:45 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72732sm1425027a12.15.2026.12.11.03.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:57:45 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Piyus Kedia <piyus@iiitd.ac.in>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@kernel.org
Subject: [PATCH] usb: gadget: configfs: fix length of ext_prop data written before the type
Date: Fri, 11 Dec 2026 11:56:36 +0000
Message-ID: <20261211115636.3076-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A new extended property starts with type 0.  If its data is written
before its type, ext_prop_data_store() stores the length of the string
in data_len, and ext_prop_type_store() then sets a Unicode type without
converting it.  ext_prop_data_show() and fill_ext_prop() take data_len
as the UTF-16 length, so a 64-byte value reads back as 32 bytes and the
host gets only 31 characters of it.

Convert data_len when a property with data leaves type 0 for a Unicode
type, the same way ext_prop_data_store() does for data written after
the type.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
This applies on top of:
https://lore.kernel.org/linux-usb/20261208072352.3800545-1-piyus@iiitd.ac.in/

 drivers/usb/gadget/configfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 97192de3daf8..68c49a72e57f 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1318,6 +1318,9 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
 	    ext_prop_type_is_unicode(type))
 		ext_prop->data_len <<= 1;
+	else if (ext_prop->type == USB_EXT_PROP_RESERVED && ext_prop->data &&
+		 ext_prop_type_is_unicode(type))
+		ext_prop->data_len = (ext_prop->data_len << 1) + 2;
 	else if (ext_prop_type_is_unicode(ext_prop->type) &&
 		 (type == USB_EXT_PROP_BINARY ||
 		  type == USB_EXT_PROP_LE32 ||

base-commit: 52ed49975815071fae9252f84c7263256e6e692e
prerequisite-patch-id: 62f8c8a6bc938f3d8bf5392a063304c8509228d8
-- 
2.43.0

