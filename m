Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066991;
	b=m6sXm2X14AWVmv2+1uYsfW4wjk0gdZBiKzBlVNdQBhVz47/zTQO88x2DkJC7P3HoYiJ6
	 N2CF364UxlnEcWZl+y+w8q69hR5C9MnJJEw5v3zQpLwBznG96aM+MnphPEovNa2UN//bp
	 MOyQlclkY+urHALnS6MlV0tMtaYdogP0cP9q+aQ+oBrTUd38zOLOlgTcRADd3/pQs1uzV
	 9vkOKvO0vdIYWgv8X+85BHRSI7wxV7EXc3LrQ2sTj3MpzWa28ySZmsfaLtJ5bb3MlXWW6
	 KwZ40sWzKBpvWqsF6B1PNUDo+4uYH9HsFAIVai1+Uej1LCzUx5OJPCX42bbVnlkPiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UdgEAdkiC8h/kEpsAaJ7eyZb5Lc/7MIaReTqkeoBWko=;
	b=0WQxvTpgSk+tzwxRCaLVBiJs5+/roGUTf9KHrxwckepesi/8esLTmZA9GiTLASH2EPu8
	 OYBwxmXUgX6jO+Ym7L2mlIDeU+bdlsLDdUHyaeCRcqk2KVr6RCNgiTLb0MxuDuQqcu6u0
	 q71Mu06feXkt5UiR3T4h11zjxkxnKT3Fj4A2tDO7M5WZi5GfjYsXn6nnrCINHfHN1yeYf
	 ceKa+2y+3+6E0vI8M400upL236iASyNx5R6wkWJp/9N+zfSJbugXtfXYwMmHk24LmA340
	 6YkyA3z7Xs11dWCgQMS64XDMh+vihY4DkoKq2/YN0x1riqX7t+andyTevM1IlowFYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOwbRdwZ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994EF606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOwbRdwZ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1119507a91.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066990; x=1797671790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdgEAdkiC8h/kEpsAaJ7eyZb5Lc/7MIaReTqkeoBWko=;
        b=OOwbRdwZYSw0pFr5Qx2LOY8K0oigpO8VJ5+M0bzFWY0J9plB2FLrQ8HGuA+iKVn2As
         XYIRS2Kbztj9SRld+2TakRlpOj3iy8miBs4wks9WOAYDpw9jF+3lzE14zfXbj+W9MA6K
         XtjOvXOMCg9uj1uAy3TTjWqF2CRVRNpNFNj+AIYisblA7SmFCtgfQNSC+qnMv7G+oV+8
         r9hjMl3zx7ZAFB6q7zCKc69EwJwExFbsuqgEC1pS9oiAooDykQFo2RfzLkRu5siy9bAb
         rwURhjhhnXOuAjOGFrmzxvYuBW/j5TtF6+cnoRpgsvGiG0F8T5nGWVd8EGwOchnhVLt6
         /5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066990; x=1797671790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdgEAdkiC8h/kEpsAaJ7eyZb5Lc/7MIaReTqkeoBWko=;
        b=pOEv6dGW2CUqbBZyC7mdJDJ5sHkJlsdA/Qrs7scO7zD6u2WKL7dr6ruWSVesjJ5hSJ
         NGEe9CqAnjsv3pX8iXywMhJYJ/Znt+iuhB2zFq48GFxupMolNBsOc0DP7MSGIwmfzpjF
         1afjXdrB/A8PKk11t+YfRftzjmlIcqBHKibqBRsUErEW/9XNCjmmxtqiAHdMol5NbVcj
         fBu24zC9vTG5F3zkDh32iJi+AfUdms36Wnak0eJQgNFBH0nj2r3sJXstRnCMBIHPoUaf
         7VQ2OZy7Lqv9Dm8yJbJcI2AD51G8JjAqYyqlzsY6oyjrmPqdMzxjLQKXOTySRu6wX+g0
         3BEQ==
X-Forwarded-Encrypted: i=1; AL+hErEH/xe20GGg97m1rJRwx6qS0zNoksCuIcM3+Oi13S425rHIxD3yFR7bAOtR8uYLW9PIG1ewoueq+0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ4CcmcJ0NWfzXU8LNTH9ejhHaatPGcoJzTu4jPfRFZjX862iQ
	7HmRtSX+zQoEZA/Z74kAYvsOJosunJDnMzGe9iS7rFySua5zYPVHgClX
X-Gm-Gg: AZFdTZes1U+Kwr0B88rckirA4LvZkSyxfZeBJ5/UgnND47YoGrOImIjrFSnp742SkHC
	7ioyHh7mPyzvVB1fMA42ux8LQRQ9w2/U1ow2ayhlOk49Gj6OitzQPgv1oUXlr1TRRMGWbwm4ntW
	ea49W2w6zuhOXi+4VSyw4cv4o5EJJSwhKWoYhcrek09ymnJAvhq+BpLQdP+uc22p36EP1t3i9C/
	dkoHQMyCCNR6jhcOIF8NBdpnyYNiS+sKmHTIViOKltoKpmS3Y36GdonulvY26QZ9wtcA+GTG5UX
	6BDVcq3sNQSNA0bUr/PvzBEYO50ybiqT3mP7b3XzeSKl+5p1cPeJu+jdGD9Yz227RFCImv5LeoO
	nMP+UPvB2rDQA5t/iKyz33GHFQ2L3Cz+7ehALjWRiAOHnE29yWrLDM59wCjy67UIbxuwFgNzWUA
	2UYkoMrAfsJ58quIF4MzI9a52lPzZtR4E6FhsABcaOa6+3es29b50UZihQwd9RG+t0CfCRppoPM
	2R1lkf+NQOMX3+yHZBgz9H5jjvU+7+9v0CJ3lbr8uS4jHNSnEVpic+bddex8fJ4nDFHZs2byWar
	1X12qjtn4QDTGTZ6DTF2Jc5DBcH5cy5jew==
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr209344a91.19.1797066989731;
        Sat, 12 Dec 2026 01:16:29 -0800 (PST)
Received: from localhost ([38.207.137.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm7749197a91.6.2026.12.12.01.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:16:28 -0800 (PST)
From: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>
To: stern@rowland.harvard.edu
Cc: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net
Subject: [PATCH] usb-storage: add MAX_SECTORS_64 quirk for 14cd:1212
Date: Sat, 12 Dec 2026 17:15:55 +0800
Message-ID: <20261212091555.3560839-1-chotaotao1qaz2wsx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b090f730-655b-4496-a955-c537fd7f544a@rowland.harvard.edu>
References: <b090f730-655b-4496-a955-c537fd7f544a@rowland.harvard.edu>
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

The 14cd:1212 microSD reader can return data from the wrong LBA when a
READ(10) larger than 64 KiB is followed by a read starting 64 KiB beyond
the previous read's end. The BOT command completes successfully, but the
data begins at the previous read's end, 64 KiB before the requested LBA.

Add US_FL_MAX_SECTORS_64 for bcdDevice 1.00. This limits requests to
64 sectors (32 KiB), below the large-read trigger.

The problem was reproduced on three physically separate readers from
two OEMs, on ARM64 and x86_64 hosts. Direct libusb BOT READ(10) tests
reproduced it, while the same card and command sequence passed with a
different reader.

On an Amlogic G12A ARM64 host running 6.18.54,
usb-storage.quirks=14cd:1212:m set max_hw_sectors_kb and max_sectors_kb
to 32 without manual queue settings. Buffered and O_DIRECT reads of the
previously affected files matched known-good hashes before. A SCSI trace
sample confirmed that no READ(10) or WRITE(10) exceeded 64 sectors.

Reported-by: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>
Closes: https://lore.kernel.org/linux-usb/34f2ac0a-04d0-41cf-a2a4-11a93c7c9b91@gmail.com/
Link: https://lore.kernel.org/linux-usb/b090f730-655b-4496-a955-c537fd7f544a@rowland.harvard.edu/
Signed-off-by: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>
---
 drivers/usb/storage/unusual_devs.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/storage/unusual_devs.h b/drivers/usb/storage/unusual_devs.h
index 492b5f050..309ab85ea 100644
--- a/drivers/usb/storage/unusual_devs.h
+++ b/drivers/usb/storage/unusual_devs.h
@@ -2182,6 +2182,16 @@ UNUSUAL_DEV(  0x13fe, 0x3600, 0x0100, 0x0100,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_BULK_IGNORE_TAG ),
 
+/*
+ * Reported by Xuntao Chi <chotaotao1qaz2wsx@gmail.com>
+ * Large reads can make subsequent reads return data from the wrong LBA.
+ */
+UNUSUAL_DEV(0x14cd, 0x1212, 0x0100, 0x0100,
+		"Super Top",
+		"microSD card reader",
+		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+		US_FL_MAX_SECTORS_64),
+
 /* Reported by Francesco Foresti <frafore@tiscali.it> */
 UNUSUAL_DEV(  0x14cd, 0x6600, 0x0201, 0x0201,
 		"Super Top",
-- 
2.43.0

