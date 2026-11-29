Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958737;
	b=2727S0pjo/vKntAZPokGjY6XtI7dSCH3GuJiQSuAPq9SXB7odl5as7ScnoyymEatOrmp
	 6aH6T7i6hXcXRDdj1TnlpkaVbvAOnKoobPpk9IdBieSpdGh1yDroOEGapRBwlLZeyMnkU
	 79YbG6S/OJbZyRbhYGznaahjdtvxymoN7xrSb8AqTg9Iy+r+6tM8ZbsOFsHAL/vTg9OPw
	 PQnW5MFigy7jhZPvANgyimGL9jHg9t6g5YkwqoZdXfH7QyxVf/eqUlNRGEH16IJlkic+7
	 Qg/6iEA7xrNCHD53WhZoMEfW86wv6lVWWiThO/DM4k6dQPCw5YgDLHWhCiWWbtyX7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
	b=leB/SSitAqJZGZrTvcEDunnJf0iv5ZI2QQc/+Uk994A1jVuDHvndJQRb18Rk+5BLp2tc
	 aYjGWzZz2AL/7nh9fy/vM0q5/XO51FVr+eq66yAYcMWCC4ZChLxxjUSWrD70kFPN4kmaB
	 Wr48YpxyZu4MgvY5Lmdl7usFzmWvEBHgzwlDkGZ2VgZD3hHXx/gcFna0PdgAFSAcTs/oO
	 gl8H3gbt5NaTW+UueM7LT8LHskZ/zEGAv5jWw/n2ofJsAymG/+j/R4YtTr3iuxzveWjbi
	 KEF9UbzWjiT563yeTy5h7H8BMVyrp7Xxg/UxW75rX+MLEh/M7f8TDj8gcWKvFSNVQXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3466D606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3466D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so4518314b3a.2
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958736; x=1796563536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=PA067SueiLV5jwxq+044nitFoRMcu8TrAhjPpmlHDkKqXII3ilmSPMVsr0G9dDP+3q
         Uk1e05eTFZnaHqADYuD5Q9IOZkJOIqSdm2DNj0rfZM2RXpowsGZAJeZJdAH/NZ+Gg6PQ
         VQHHiBPRH5E8hZeodYN3A/iuTTeq8wJv6lqRsdh8DxjIcOMcm4BjiURXThjyX/wcxQDM
         vAkqp6uMOIVPt1Nrl6HCblejthai+BJ1SOx6jaxkOoY3JBJGfr5WHPCSSdJfed1n2xLq
         GvFk+6KQNj3VT9Hfl99agZIOO5Hf1KqdR7k3JF/xzLDoRFOajIusUKI85+LCu59eC8aQ
         hMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958736; x=1796563536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=Qs9DW3g3DihVYr7IaJKG05mXLEla7vDfRf5boZMo4hqUHertQMu6a747Q43ycGJKPf
         +2ITnkQdn7Fq7uGfiEPQcO35J6XOP/hWUDq56TKPMbmgoMbna0uW0y9Hdp5hk7d0exp2
         JLcdGBPoQs2bCxrpoVlRyEIMF2+UzTuxdwZ1/I6AV5N3jntpGHjPMfir1K8V/NP442W4
         UmnEItRuwOCIpPsBvkBs+ds2KIZ3SaIy5whCtWStjTZ2C2xxSMNbYLPtTwwqw+7+S9bN
         Yd3LqKILbpgOHU0N+OkK8iP2kgm/6nzJIOoyh5GXQalEaE+dKckyZeA7W0yX11KzRNQb
         eqGg==
X-Forwarded-Encrypted: i=1; AL+hErG3ej2k5p/xakGHnPfsEQWlStD9wE7tcrazMdzvgbDzxncbjTqt+BjNXU8OoKOZ5Uk4TK7RD2F/rqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9WVBrcT+dDU2ios8zP5T4X6J+RTeR+BRze8w5FIkIfGyQM+Sh
	TvgUhGDyH2p8nTq0cEUsf1RVBiu70NR118+j6zacKNHhWa4mgwkno09Z
X-Gm-Gg: AZFdTZcMmO8EhWo9Le7PzxK+pfO18IOROmPfYuABJXcLJNmVHbASGbkFMlUuuGF5+J/
	wcIsFRmIM7yYW5fTUO6WHs8G6pOAL03YnhTZVsxai2pg15IE0tcRv+zGghhRLemv9EzcojKZpwQ
	NctkatG6OGPZe0sWqNIgX/WOTw2tY/gPn3EuTyoRRYFJBdHc1s+awa8Nv/ZsK0nvG8vcRij2fFY
	mEk8/uOfQVl09KVIwvazhlQx6Xd9dnZbMBY2IeeKS/HjnExJ4m0kLGIGZmVINig1Wlu9q8W02e0
	70Ie8ukxuEROJ4W4la9Uk1SFIEswdCWjV2pxpxssSZiCibAdZ01uhdVh0UFr9vZMpnAvWkAd7/Z
	q4bqfFZVG2OCkGzQcbGtQE0HtwVabcYMvT/A96mkuEIbx2imKEzsHj+pBrcpt02Hbr0CJrylcpP
	pG8b26j+1oaytubsfq8XNIfGEOGzD32C5zgaJvAXlE/mwllLjesba461DM1mCBhEClf+h0mktLi
	6xQdqHDWGQSlWvv20Rji1/h1mO4bRUVhbSumz2byFnlux6CmTqOKafhg9JAaJEhmjQ7rd/EZ8Z8
	oKNEpd7vwqKStm1sVSkgN89bgszcA0UlE2eAzWmxq/4uGQ121ZTvzDSgT21D8A8DpOCouVhzHjq
	fplioj+a6p6pBdQ3amrgRjrpRV5EUGnGwtMu8zXTiADTOiRlihIhvqEcRTQ==
X-Received: by 2002:a05:6a00:92a6:b0:8c6:71c1:e65e with SMTP id d2e1a72fcca58-8c87c3882f1mr30842211b3a.27.1795958736450;
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm15470150b3a.34.2026.11.29.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on property removal
Date: Sun, 29 Nov 2026 22:25:07 +0900
Message-Id: <20261129132508.387095-1-dreams200260@gmail.com>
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

ext_prop_data_store() allocates the property value with kmemdup() and
stores it in ext_prop->data (freeing the previous value), but
ext_prop_drop() only frees ext_prop->name:

	list_del(&ext_prop->entry);
	--desc->ext_prop_count;
	kfree(ext_prop->name);

and usb_os_desc_ext_prop_release() frees only the item itself. So every
rmdir of an OS descriptor extended property that has been given a value
leaks that value.

Reproduced by creating an ncm function and repeatedly doing mkdir
functions/ncm.usb0/os_desc/interface.ncm/p, writing type 3 and a value,
and rmdir. kmemleak:

unreferenced object 0xffff88804b79e000 (size 1024):
  comm "bash", pid 9567, jiffies 4294950045
  hex dump (first 32 bytes):
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
  backtrace (crc 2fcade99):
    __kmalloc_node_track_caller_noprof+0x4cd/0x880
    kmemdup_noprof+0x2b/0x60
    ext_prop_data_store+0xb4/0x300
    configfs_write_iter+0x307/0x500
    vfs_write+0xc11/0x1140
    ksys_write+0x121/0x240
    do_syscall_64+0x132/0x7c0
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

Free ext_prop->data together with ext_prop->name.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/configfs.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 51df6d1d1487a..46a2f1c6308c1 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1450,6 +1450,7 @@ static void ext_prop_drop(struct config_group *group, struct config_item *item)
 	list_del(&ext_prop->entry);
 	--desc->ext_prop_count;
 	kfree(ext_prop->name);
+	kfree(ext_prop->data);
 	desc->ext_prop_len -= (ext_prop->name_len + ext_prop->data_len + 14);
 	if (desc->opts_mutex)
 		mutex_unlock(desc->opts_mutex);
