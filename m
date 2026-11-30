Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040327;
	b=htcIharLDFWGAZn3PkK8iEhXLNnbeAq3tdM64pUzIaVarjSlxrosTH3FVymMHrJDJeTv
	 nnVVZQif7anJ/Cdk7sH0IDiFMHmZdQiXZPK+Tyh8pq2MqcjFPyK2q2SMJtgbL+3c5QQIA
	 yo2DgbVqNaNgrp+85JtMcMc7/TTBCSpetXBQpYl+luR1csopuAhwxrqQW8TmeReJiw3Kt
	 RaTTIobVrsRsY1FwGV/qT8Yc8cnshECn8SkJgnmUH8XWb/1zCaGuUlrFhWRTe66DZ1j88
	 TEHpWXiA0UWrLkv1KWLDCnqHSelTX+6nrDn4dbMkeAKkDQoIwDCsVyAgtipOXIqglvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
	b=nakIXWO7QhWaZfLWwaMmzBKIKBqFwLlh0h0AunGDEOlbxblvUUwLDYecEabIbx3aBQrl
	 k6fZLgfUzjC+Nzdv8LH7FYI5bteOWurVLAu1FVVnHJcIvO1lqyB4X+elvdeOqZ5tq9BKQ
	 ueqQca5LZ9Lnng3OOH6J2+ua7GPei4bubR2ddKculsePzlWHbwtbv2/xmBTchWu01q5id
	 LmWweWFDTLr9Dc7Shzn/32vt8Vn6KtJAJ4pQk/yi35zkpnO2o5sxqS6IWV0XzupOaYqhD
	 opyMTuPOUlFdDzq4SnFMAhancKMIgHV5C0fRnlDvdrpSPtTMkc1/FnzF4e/38c8BlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk+QdQtW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCFE606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk+QdQtW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso9725944eec.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040326; x=1796645126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
        b=Uk+QdQtWUnTjsycvYdQ8A9nepNvCKrg/fAe+f704KVKnVWZWjV5ztDeNU5P0oklfuA
         YgT5SF4BwL6WOQs6m1zHbykx7OGpPe2j4k1eEj2FE/PEL9Yjt07CRwKdmwnIqb1IAWHH
         Rihu03BFSEgXKXAR00PUgCxPZgfNikujXyvGJisR/c8kjiUaODKvfsWEtrRhd0hxOjQ2
         TkMO2h4baXvGPJbyV/PdISZ/80ja3W5LW/Xe4bHdxH04y3zd5iRuvWBqD3NLUvrQVe+x
         PyOFIBBApL5QW766p3xKvUNP5jUyXiEYkf8t64Z9B64IwDpx+r+7rSDsNyK0t/+SVyK7
         Mmig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040326; x=1796645126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5d0e2xWzqYSMr4aMS98P1fsVA2sV5nubiG/Z5+z9wKQ=;
        b=JFvVOpOF0ll+0C9Zixm8OJQ7EoZc3Gca4rO205/fwX7GjL2ouLggrcFW+M+1gOiNcz
         6cuaun7rvRZPFnig29i1Uxm8bTSMXRUoixWauIOJe+2XOy7S07piI0ujrwX0wXA/XaJq
         rNNiiFHR6GgmfsOFOkyCH4HqZxAvxIJsvMsWbH0wXzhGCugCL+s4kl+1kBMJ1T8AcCcS
         ZW6IHeuMBbLiQRdHwCRCW9g81UxpGmkwCtGMWISwn8bpRt4yV442OkCF3f5SbaB4g2fe
         bN9D983pY/h6iz/WyROYKswn96GXUNBx2sKm2AvRlLsWO1YDBUke2coJzMfdUTOrCiBb
         Di9Q==
X-Forwarded-Encrypted: i=1; AL+hErH1aZ+hw0i6G2mw0ZSU94g4I9fVnnn72Nq0aJ76Ih3Osb4ZSyVxuyt+L6Ms3YKUlG1W9uN70MifGe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UVamDQZ4dk8t/hSSUnGdl1BeVOBDmUfi/OoUmQ5JvCYylaWPQ
	M6X+tJwHEpUZR3LH+RUHxr6iBCA9nA9mCk1tZtQgomZsjoIBEb97N7I4
X-Gm-Gg: AZFdTZfqvyKFBpZo3xLZj8dRgDwdEjv64rfPguD4eNxWeFWbj21ah6x2zVniWUUErag
	3eYbt09nhQCrfHh+yXJ3VCeoGTW038VVwBLedjx/Xy+28Uj2BAYyFQRz5zTpoLA5aLmulz2hE4D
	4bqeY9cXnSGGNeY8BSBVpsQspMv9BaxJYrL0N4+SPjRUC1FGdjhI9ygHhQZv7/2Ae8oxZSHnxLl
	WQ+3ZDijssx53QxYbAXjbk4nFBZ6OxmN33v4KJZyefFIQeYFUvOGiejFKq96PIaiazgbQGWyqp3
	hgWWdyX+QRL1h6aQEFf5pvwru3S5Gna0IlE8CTqGn1LZVNkEeBf2xtv/dQzhX6CUnvS4hH63Jzt
	lLPkgb01HObOHEncKbPur8EcZU7U9wPiXwwEJUQ8f6v+VuKttn0FJIw7pAwhl9ZDYSYjC/6PpyS
	mFJ5SAjBYPiw5xHaL8vuV1P28E+6B8uxdVsHlRlOcWG65x7rlJ80LtFgbs7+4wIMaurX5En0/rO
	3bPFK4hZ0oKsZJj/JDsSNBvc7pLa/8HCqWlOBLglM8DyzYaGV/PXKekEt3lPk3nGcYVnSIiwGZg
	AJZECAHLohJCwVEI50GJxfveNolZ0Vz/DvKfQmX7mswEmp4=
X-Received: by 2002:a05:7301:3c0b:b0:386:d466:51f1 with SMTP id 5a478bee46e88-386db4e2b51mr21526837eec.4.1796040326425;
        Mon, 30 Nov 2026 04:05:26 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm90785522eec.20.2026.11.30.04.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:05:26 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: rt1719: unregister the partner on remove
Date: Mon, 30 Nov 2026 19:05:21 +0700
Message-Id: <20261130120521.2140921-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

typec_unregister_port() does not unregister a partner registered by the
driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
live after remove() returns, and its handler can register a new partner
on the unregistered port.

Disable the IRQ and unregister the partner in remove().

Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/rt1719.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..18693cdc55d3 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -929,6 +929,10 @@ static void rt1719_remove(struct i2c_client *i2c)
 {
 	struct rt1719_data *data = i2c_get_clientdata(i2c);
 
+	/* The devm-managed IRQ is only freed after remove() returns */
+	disable_irq(i2c->irq);
+
+	typec_unregister_partner(data->partner);
 	typec_unregister_port(data->port);
 	usb_role_switch_put(data->role_sw);
 }
-- 
2.25.1

