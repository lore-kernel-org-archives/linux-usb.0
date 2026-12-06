Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595380;
	b=XI4Q9pP7gjVHXFl2KbnOknA+ytQ7arRzkYPsO11Ol0rA9rCVp8vJ/rF+9K+gNuQNLUgz
	 J39k4m01cdvnNKrq5wwYv9cCNSksns/Q74n8AUR3ca9NhIoDeSkdvr99xJSxdDz//byVu
	 O5ES1iXjjl6Tuh49pOoirQJpNpg8yl8qtXLy2c/V0GLKKD4tZpm0ppZEvp/WCvEUqa2rY
	 M5HPIpPbOJaU80zM3PMGU7s26ISkLqxdZReN3FuyQc0LrpxLwjjaaJ5KYzd/Bm/pg7ZvJ
	 BOkebXhWKmp4NVHcjK6kmQZCORD3yVfEnpRXzDf/zKUZO3MRhHhwcxLx7Z0YTaUO3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
	b=boQ4d6kFh3zrSzYHK67/CxeK0+72vmNZKE5J3Sv4vUBTR3lUUpNFDvGy8G6h5Xbc8Wn5
	 E6/0cEIqXHEcXkuKJfJzCxajghnGRJA0YRi6QT/GInFVmEq6R8aekLJIygTvj7eK9Qf02
	 vQQwa06+QFyEnTHFFL0p4tI62ELrSdnNRHFcuJDk/zDEcg7UghOyarfx00W1pKVTAzKVV
	 Hj/QAwgbv/09/E6yClRBg+Au9KuwENW0Nt+GSIx19iBF3AToICgGVDnIK4u0NC9KOinwf
	 BMVfbUuSIX9RQ7KMXAXvZFTVCnwm+U7zDbDjhRx/N6+/uSEZlCucOCPwnqW01f/Kp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0+2moNc;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38191606A324
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 22:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38191606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0+2moNc
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-386c336eab8so4488866eec.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 14:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796595379; x=1797200179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
        b=y0+2moNc8oW2CAxyIh1rROdJscijQYNmmbIC9rF9pxiYGxowJY44qUVGyC9EEKX/Hk
         omI6J98ZG0bUpbwg2IzuwfyxnISB/zfiUGzzAk6Rwy94SsWwLQ3OkZSoaw/veq3Aw41r
         Vs8ysDwU7NbEGEmL047MM3f/EgM3+UXxJZqmsrNMJZEKIOu/ijl6iZwJg91SYYzY+hgr
         ot4Tsru54IDQXtwUhaSZOi8qqh74fgu7NwPpIAVxVTCEvPSJJDOX+BSwIjwGZN+wEZkT
         KjrJq/CwX4UATseVk8xMO+FWD/Gu9tZ9rnhiQIQ7P8MELabX0all8T9541Gr7OpacU6U
         TPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595379; x=1797200179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWbLIH4lq2QCl0h/ZPOG5HHxeLuSTZ4l/UUqUCc/HYg=;
        b=uEWfosvhhOex5V+6BY6708reD48b8qjvA/vbqRxlyke1nH+Hu75NUwAAty2Ttz17X6
         sZyjvFxFQ95qbF9EQ5jl8m2zkt9+NaIo1Z3W/fAD8AD6gouA5R+CX20lvIYteoTsBKIw
         8ML6np59CBkM9YNrN9xMgkdxJMXr3H5eM+niQexllGpnPYPwpAuHqmyeInkOC/8XuuAs
         ozAk9zGvGNgsUu9R/es9KTI0MTAd0V1SCwannW+ankHDprrlXym0KJamRfn6wJgm6260
         f2cAlMnW/pBugN6oOb/w0xjCWnQbUgoIvUVozr+bMBbJJo3QZwQv+XDj6IDWMcbnVxKG
         +a7w==
X-Forwarded-Encrypted: i=1; AL+hErFWr7XVqtcDCzM2j7XsKg3Mtt4mMQ9TJ+WqB/Y1eDqxZVCDm73yKXkvyB2ZO6XEa2oHKRPOFbTpfos=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhR5jfEiK4d8HAAzMt2V9dy8gVOPDu47vMDZPaoeIkxoFn9r5k
	gJVhLwBYV8qIKODA+/4WCUySvoYk0qbJm8umNrxuz2QMrPK39kpqiFVk
X-Gm-Gg: AZFdTZeJO97bAnnSlsbQ2LfcUFm8edDplBeQzm7HnY7HWhKMmywKil/ar6LA95Gegw8
	0MXL2e2zyAqW9hTvhy5j7SYqn+zW+54esw4QP7jArDWb1GqAx2IGSzAA9jPfwVHuxJYXmZ+22IC
	ObU3Ip5BgJZuBsQ9OL+RbYBvrqxeUWmpWiWc/hDqhExvQegFzDYkbhCUAF8mr6TavdxrA2nuQK3
	w5G3B4Crt5mKjWKemk1ElqE/Blykzsee+KYGuBzwqjIcCVNMaDHnU3QPUjiAh+g7CYjvj/mvkzK
	9iBYrsULc8q7OIyJsCFGaTcwPacwjaRlpb7SCGg9sMRPSp9qYDaGGcqVqlvhb0wakLq8nj5Ywfr
	PBphQZh5lOLuD8sPC1pHhkjNfywqUUmvGPelEvoSeaoJGVIUGTvJv5TS/gr71Pt4DG1W7We3yBe
	DkTyW/FYTaGuTFDAGvM7Glmm8t7Oej9+Fzv7ATkEcpcSVvWZYevPmRVAbe0wPqTUDWLG/29ttQU
	z3KCnhZU3MdGInbxOvAeGDYcPt1IqrX2QosoPTWnt2a9k8108Xf4boU/yIva9OKRD7umKRa0BY2
	fT1z05qxji3vPQocXb5tohf+DdanqmqgC8zAKRTX/iRjMpPD7Ia46oxhenshUfwgouQgleNIIBM
	jMN4K6cn3qEJBFSj3rWnrK90KNk4DH0rBmFJwemMgV/UySmewwOd+Cda1XaFQqCFBdDwZHQigc0
	NRoPhBehkI1Vm2Ri9nP48=
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-38742d5d9dfmr15814406eec.14.1796595379215;
        Sun, 06 Dec 2026 14:16:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm38766380eec.2.2026.12.06.14.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:16:18 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Sergey Shtylyov <s.shtylyov@auroraos.dev>,
	Jakub Kicinski <kuba@kernel.org>,
	Peter Korsgaard <peter@korsgaard.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH] net: usb: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 14:15:58 -0800
Message-ID: <20261206221614.307652-1-enelsonmoore@gmail.com>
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

A few files in drivers/net/usb contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/usb/ch9200.c | 6 +-----
 drivers/net/usb/dm9601.c | 5 +----
 drivers/net/usb/sr9700.c | 5 +----
 drivers/net/usb/sr9800.c | 5 +----
 drivers/net/usb/sr9800.h | 5 +----
 5 files changed, 5 insertions(+), 21 deletions(-)

diff --git a/drivers/net/usb/ch9200.c b/drivers/net/usb/ch9200.c
index 5cd825f26420..b7aaab4c147d 100644
--- a/drivers/net/usb/ch9200.c
+++ b/drivers/net/usb/ch9200.c
@@ -1,10 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * USB 10M/100M ethernet adapter
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied
- *
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/usb/dm9601.c b/drivers/net/usb/dm9601.c
index c8e0f8868210..1b42dc323124 100644
--- a/drivers/net/usb/dm9601.c
+++ b/drivers/net/usb/dm9601.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Davicom DM96xx USB 10/100Mbps ethernet devices
  *
  * Peter Korsgaard <jacmet@sunsite.dk>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 //#define DEBUG
diff --git a/drivers/net/usb/sr9700.c b/drivers/net/usb/sr9700.c
index 50981a28376a..f6108d0eccfb 100644
--- a/drivers/net/usb/sr9700.c
+++ b/drivers/net/usb/sr9700.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CoreChip-sz SR9700 one chip USB 1.1 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
  *
  * Based on dm9601.c
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/usb/sr9800.c b/drivers/net/usb/sr9800.c
index 6fd33a5b2279..c4ab23b9cb0e 100644
--- a/drivers/net/usb/sr9800.c
+++ b/drivers/net/usb/sr9800.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /* CoreChip-sz SR9800 one chip USB 2.0 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
  *
  * Based on asix_common.c, asix_devices.c
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.*
  */
 
 #include <linux/module.h>
diff --git a/drivers/net/usb/sr9800.h b/drivers/net/usb/sr9800.h
index 98ac1c45740e..1917f8892008 100644
--- a/drivers/net/usb/sr9800.h
+++ b/drivers/net/usb/sr9800.h
@@ -1,10 +1,7 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /* CoreChip-sz SR9800 one chip USB 2.0 Ethernet Devices
  *
  * Author : Liu Junliang <liujunliang_ljl@163.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef	_SR9800_H
-- 
2.43.0

