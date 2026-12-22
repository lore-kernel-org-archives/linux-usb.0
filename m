Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=FqTgf0Y2nt72eDeQDEst6SFolqNb/AJl8/sao1rB9qIqnRSH/MwXFEvjDceAwvqavor2
	 VtUCPqpyJVqkombJNNu+y7AmfkjUU5TOIVD2IeIJVBgWUSFsil4nncEgCS0mIJ4l9IUDx
	 FiPyI9XDmz+BE/Fca74c4MwJNDGKUvTm/lc2NePWaxS8HThEq/1yS5oYKMQMDfLJuwmVV
	 lsm9/AI1DUcxHDPDuoz2okreAiFPotcdGY4iM4VNeLQOY3NErAXxyxOneKFOWMmy9QNeA
	 kh0gPcLHO+o2bggK3LuO/e4Ayqb1KpNJwToy6Qe/3sf2VOewl4J5B25EV48fGCTK0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
	b=mzePXUolCnc7BgNW1FY0rl/8ziEHN1JAa6Kfq4ISp8EArNmflAvombyyCtpwggHaCZga
	 MX3cWEiPjupVwe7Z93z+yjHkXoqn7UwGw6vXw7CMCxbSEHt0qgTPJ/pQzw+16WUpUjiDX
	 15+l4ae6AmH2jUNDtpI71UKDkq/x8HCvzrB57zkjzE2ByqVaaieSpy0TBCn80gq+j9z7n
	 D4qz0A8rehPdzUYolJYq3rG33HoyUcabZab2i4RICWh1pPFdvduz0pNsaR1UczvSeTiW1
	 9Du7AA05uJVY/Pk+HuAzrJVgK2RTO2Ic8n0o4zq/qSE+WqndpUC2uqaE6Bob7UP1B8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98E4606A33B
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98E4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8554725e9.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=NJ7UbsQUKTtHhDBu4KKCJf7hD/Wx+zH/dGyqzdypRaJAXuYxBQ37pqlHfZMB2gukKo
         UN/xcXvNEVlQPSU1lDNWSAhYrFnvazKFHK4tTBkKYQHKQlHESJjhn1TafupfWCiIveAh
         8xM5cZeNKHN4L7fXLlrf6J7ijLk+uFNyY+V+QlLJlnZlykYva5ObePahDYiTQXNtIzPO
         /nCNw175+fpJfxMZhJDwW4/OixvgTVsUl47aYDt6aEAXXFeFmMhMZw175Pw8Oazu7mZL
         iRZoUw66ULrho+9xicYucBxTqsGeT8zvt+ahH4SVNVFbzrPFHzTwD+ZUnoJiKD+v2n3A
         Z8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=xWwWTNn/A/8ASzj9WPYnMAzLZO2qbxXKxfDznV4tenvv++bQPOSjaIprx5J2yWFprJ
         NtOcR7Qs0tlsXD77+da+62CfkrjUD5XP1EN5EIV7yL+Izdrw8om07NmIv1i6/sZaPkjq
         ZF25E/cLumY1WqdsgsJMW8WVrkpML127XiHz2RRLJB+Jlf2K6AzUNV9y3nLo28ZSlQv8
         GTrUv76zkTGCJOd61KLB0TaOLjK+UpU3gkeYWt2aGZUTVrAPXl9M7Oa23B1yiedAlZsj
         CJkKGgZ3SlYSDciPIm/RWqLO8ruXfSa7I9pFEiiWckjnzg+SR91soWGbAFJ2c93KgAck
         tOwg==
X-Forwarded-Encrypted: i=1; AL+hErH/nhuQ3CNxX/xWxMbcu+ghbkkM6525XycZWJgS5wWaERIQf6Kas//yXm10BQlotxeSoIdEITlxrHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ/IBLk7EgswS59d5E/0L5/yk36AyN3C2k3DP7LibkRLujy+Rr
	kITBBOLZYNZsyUBYRWGhjnE3kbXjGfum+b/w7F75VbHaDH5Zt1qxobZ7
X-Gm-Gg: AZFdTZejv+bA1ByMdJlpyS+TIxWdNaf83g5eRVq8OGXNMh5z9cmLzI+xmm4/blxRqKJ
	RnwAva//ZZLckZf7bqBFWe+beP75MrYzA8Y/dYyRrO960zR4ugFkln/PFJWPCf7r7ArqqWq3azc
	LZJvPDTLtRSMTVCpiITgVlrXWH8XxscYfYQPjZ9shGp9tXWyvYRetTBQEq42duWBD9uljvf8yZE
	zC8uhnFbrfH7/easogjagl3LXpQ3/7fDJb8z0XnUCcJFi8c2ujZVLAf2VPF13Wo6yaR32tDze9b
	Y/n2+2gmvBNd2JqpoAG20g1bf9OMqEGNYPKlsF7l6roiRxXnjcDp3rDWZ/dS1GL6Hen7/m8Eb1g
	pXMYz+3S8WJCK1scUP8umfk22F+1Me7KtZjLVpGQMlSGIUvgR3yy/KPF9Dvwveuu75A6obnH6w7
	hvNsizMNDaDOq3dpaKfIelAR/3iK9xD0EQ6+cTpnj1fsrdzSMxqBzOU/lnPuM6LxOnAN9h2mspP
	mzgzXCgSHuJbJqHQ74acOfHfdlGOjbpVzPcHAC93fCC30jA5v8Sf3dimk961o2myeXkdc/TFYon
	e2qiuqptyOnQ0hQixzrkDsqBc1jY0i+DxXl88OYZR6fKQd5DW1cNGqbXFDecLuCMCX43xYWTLVw
	FoeJ37E4kIbPyTr0aappoZZTsgGPQzC0fVtRnyWVhF2DKMzLbHQgBY+rb9gDFSoTV1LV4nQbfbx
	O39O5ekSB6iCFJzisT4xof7diDAYhHGGYCtw==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr46995605e9.13.1797965383184;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm236573835e9.8.2026.12.22.10.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 13:49:37 -0500
Message-ID: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

Use devm_regulator_get_enable() instead. Without a vbus-supply it just
gets a dummy regulator and the probe carries on as before. Boards that
do have one still get it enabled.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18. This change fixed USB there.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Suggested-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---
 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f2bfbcde1881 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -247,7 +247,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 		}
 	}
 
-	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
+	err = devm_regulator_get_enable(&ofdev->dev, "vbus");
 	if (err)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
-- 
2.53.0

