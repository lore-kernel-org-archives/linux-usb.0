Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964997;
	b=PNdc4hRyZG7xEO4eyAHml+koV3uK7Yhf5cUjeEu5Nthegc+1h4VpHwa5uXirWe4kwy8S
	 JKUpFAsX66RB0zG532udAYhvY8dwXPx3abGEi4L2+XYZeqWugSY6+6RuV2uQeU7oAPeXR
	 xUxNUPIqlxNByIGK0tAB0aiYZQlirgulmT+ZStWCQ/Xc5CK7nEos65shf3+zqFRIP0uVM
	 9faHmSiAFbYTUzHX64FZmaMHbtKLDZVzFKG2dX4h4QbygHCMcKV0ZHSkMVMk8OLyB+Zu5
	 rG2HDcTLprlAEDuYgr1vXVMj8oF39CuD2WGawIoxXykE9Lzd3yUd4GpOL/gKcrDAZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
	b=l1J6Cn6Fx6xUi7hYFH2R2dpV97i9YG7ckluXvvjSlApkSTYjObPUe8wHQfjEzq2zJQQk
	 XpBouQjuJzUGE8QjTKi5W4OjyPGzEAnh6znioehWZ1Mg0Z6uaidM0ry6rujJUTccaNTrq
	 A0mCri75wnIJT/fykOZVWGpLy4RuywG4Nyaxu4M4O8uqCPGF6MMJv0CwiFgxph2nSK82m
	 P/1GG72XtfEFq5PRFCJ0yRX7HnGkNXqdDorwqGOQl5hecV9yVEYFa+49XCYEIcNO8rz1i
	 vdMLFrgD7qyiP2gukrK4L2WRXda6ZzIUC4sQzqbUg2x1v8xiaV51Hy97ZpHYuQjsgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7457606A336
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7457606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so3555295ad.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 20:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964996; x=1797569796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=XDJRmxHh0lvlNXiLuntA76kNiU+eVtDc/kJ7vIMYI3lhLkcUDLtRHJs51IFFZKmsgv
         AoViLK09qC0lxsc6qss2z2lQ5DNiW6l1QqzWp9Su5sTuH8DnNxPnprs60KnTBtcH6fv0
         wEjo/Vxr2Ev7G7Eg/M3r5Dyz081ZLB1scEcektJ3g5hy4cwCHfpJQAjrU2Lk53kmPiJH
         aLUhWDQHITQsTIyXSPvYfFqd6c8vE5l/ZZBiFi287CFytZ/Dl6Szo2tHb5P9fbrOQ07D
         DBmybxI+AwvO+acOdfojbmy7007LrPFmgCn+B+YJHNN+sm4jPQXUHQPB+Yxmt1b6ElIm
         KJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964996; x=1797569796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=FhfGP6LmXO6IWfxsz0MRae3kyq3mTOs4D3aoXGz0oRzay1N76bNbi+LEOqia26/vZT
         IwOrWahXjhMydDopZYTq+pSGRctnx+TeXIvmQ/5DuTHWcj6HuXt2thipKuJyoo/qxC2j
         HA+GIXL0CxXhz0sda3sDagX6VtvPnOH2rCxj1HmO1+iFAavVZSn6LBC/4LDoKp3dlUd+
         MmtomWJPvTgE3UKeuL5eSKbyMByI51JBfwjTcYNlHtPuFWX06boVVFnwVLcHt3nhpPL4
         JRX7v1M2QYPDFRUdBYPKeVVXLjqYSaRdgswzq1DlROzLjnlpyjnmB7mKmaEPHIRCzyd6
         mcxw==
X-Forwarded-Encrypted: i=1; AL+hErHTSgOwbiIlx7GkdQ3ptSNbga6++qkLUn0FsEZ6pzfiq2r7N7jKS6KsfEnyOb+X3nmuBxwZtP56wh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PB3XDMycmjEFTXttGadNakD+MFDKoU8ECVLAD0IevS8bjoY0f
	SlcDVEFekPs+kt+ZBV3LLl3rxWEI0oGMISn1kxLVCGjlHjPgpT+CUrLYPdc5FX+EgDflew==
X-Gm-Gg: AZFdTZcx2VVr9Ww79+UN0b5nweIp3zUrOOfMbWURpGgXQ7sy1XPblsXofgZLG4msT3Q
	ia01OLxCTPlr2BN+nFYuNU8camn3awLtIUZi8C3uhInhNegYd5C2nSxHWC6Z8I/RBF6oJHq1hMF
	MrEd1X04P2v4rTEyQqyyoUdNXcIKCfoOIuNjf0dR7ABNEaNG4HuWEnSx7sm86ZXvfHFLLqMFqVg
	vM/fgwBqjgYvD+vHf/RCp7AX0wvQ4VHJ+/HMnQGxGRVlTtk4iTqxS37ryDQGlOqpwk8HBidAdoc
	suBiDbG9e3z+a2RQnCU95ny3pTyx3SIVpWvHhVYtIhMmfFp0M/wyY5pVOZECkIkG71zCmtFOvUR
	HbMB4TVQU4jIPS9vCeqiM4ob0KR6yLXNat1gekpn0JkJLBY97PnTAWBWLiQqQ5dcpskNeGXYoB3
	55iVwLDXcsYSIR4/5B1dOA9UWvDfmKmUfwHzJqbgiZ4jlVWhvbwA2ar6XRSGGhZtIj4HhjtoNae
	QqzL4mZHflxNOMlqoT+sE6OqmSolPnTcQtQL2Aum0rCL7H6gmMlp24/pBXW/tl8SAYcNrH/D5nx
	ZiZqz9vFf3qFwgWWBW3ZpHYH7nNnSudUwRZsRplNWP+V20+dluPlFH3kO/V3xVuJ722uKcr+3yi
	sNbQQD0Qdi4Rxur9/RziZ5/aqLuBUpGJEuXZCYxrv
X-Received: by 2002:a05:6a20:244a:b0:416:8d42:357b with SMTP id adf61e73a8af0-41f2ba4a7cbmr1662099637.0.1796964996019;
        Thu, 10 Dec 2026 20:56:36 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5b8casm619627a12.8.2026.12.10.20.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:56:35 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Yingjie Wang <x-professor@outlook.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: update ext_prop_len on property type change
Date: Fri, 11 Dec 2026 04:55:58 +0000
Message-ID: <20261211045558.71072-1-dennylin0707@gmail.com>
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

ext_prop_type_store() doubles or halves ext_prop->data_len when a
property changes between a binary and a Unicode type, but leaves the
interface total in desc->ext_prop_len as it was.  ext_prop_data_store()
and ext_prop_drop() later subtract the new data_len, so the total no
longer matches the properties and can go negative.  len_ext_prop()
returns it as the dwLength of the extended properties descriptor.

For example, writing type 3, 100 bytes of data, type 1 and then "hello"
to a new property first leaves dwLength 100 bytes short and then makes
the host read dwLength 4294967259 for a 63-byte descriptor.

Update desc->ext_prop_len around the data_len change, as
ext_prop_data_store() already does.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/usb/gadget/configfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index f3c03586cf1b..8ed43d8bc7f6 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1304,6 +1304,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);
 
+	desc->ext_prop_len -= ext_prop->data_len;
 	if ((ext_prop->type == USB_EXT_PROP_BINARY ||
 	    ext_prop->type == USB_EXT_PROP_LE32 ||
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
@@ -1318,6 +1319,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 		   type == USB_EXT_PROP_LE32 ||
 		   type == USB_EXT_PROP_BE32))
 		ext_prop->data_len >>= 1;
+	desc->ext_prop_len += ext_prop->data_len;
 	ext_prop->type = type;
 
 	if (desc->opts_mutex)

base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
-- 
2.43.0

