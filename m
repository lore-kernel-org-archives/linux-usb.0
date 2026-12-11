Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005973;
	b=ZVukqLQphFDBX+xpUip4wkwg3UGiriChmwtgoNDv97V5LOUYLAhk+l1SmxM7CZ30LuTh
	 M8xlg+6sP3OsjfecV2/TQmPq48Tk1OqkhMVjgRUiWy6dkQ2bzJNRsU4pU/srXfVMsWfi5
	 EVwica/4UQ/2iEcwiQI9CgJvcCs80/MS08uP83KNEVNRjihcf3nCo/IzPxkZAGGPiRfzj
	 WlkJ5d8nkLpvUBgUUTOep8W/kMKvnzJ1z3GWHmqAuaLqv6NKE/0qqJ9zQky4pQcgU6DOh
	 qBXiXhWhHE5EIMLgW8+7LISNoRpknpdbXORrs/TP+XHHrQjWsCQtYW2KbLFm8NidTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
	b=GT9AjS3bVRajXefGuiE37p3VTc7DSllsmq3WpxpRg4z57t/SUeEJCuz/3vtenVa2MKr9
	 fEf213hXvTBR1b4YMlulWyY8WU83fC9k3NbfgxL8QpJ9NbdWAzDsXtxpkv/XSHCv2ZDIx
	 YTmZZsiy53HG/UzMYQJ5CJW4K+igI+uGVjHF54kvVZKPsbL0VT4/teQi9I0mxoi8Sj047
	 SJpP4sWiGJ+pArgyWGZXeEM4wCOXDZBc075OTGgySBRfe6SZeCoEwNYql9TZTFS1IlOsG
	 uastcpY6aDPzFk5TXTe6omZqjVbrTDqPeOFC63QsvICrXzvzpUxyH9gxt9DRCSZsTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D9roaGg/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88971606A32F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88971606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9roaGg/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6750215e9.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005972; x=1797610772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=D9roaGg/sPxqsPYImcsQhtguU8+/2PWJPxK3rr0FZSJjsIqhWs7RjSRaSaskurc0c3
         Kd6z/h1bq+NkHamdRTETmZvOrFeYiCilwAazpf1mWxwlYZiZneZmxNirnRI+hhdK3c2+
         TTiKe0MDTp2p9WviB7+UDfvL18JoiJzS/s39HPPZrbTtO4I7zlhX3Nw8BNxSf98GFt/l
         D4hEyad4qGWVb6wAZ+Lxjj2kuMPKlgbilKLqW4wYlLARJWH7sA5D/bd3YmPnW4pTa27u
         hG2kmLd7+K7tq22vFJkknZ1bU/mhN8IXfrrxZB/1ok7Tt19kswXGZo1FFunOW7rZj5pZ
         FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005972; x=1797610772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=vFZvVbkvoVVU3v4+i3VuNYRCed+TwPLIalSKw/ynJNmgML8NbXxAgaaVyQ6QmUMaIq
         OwO1Z96978dVs2I4sYLlG8VsNq8tmHLrFiX1MHYW5+Z5AM5HAVMnDBQ3qUFSk1zvr1qp
         NrYCNMxaBB5gnhkGZXp3WQl8Cd2Z465w5hUqrOj0nNog8Fw4eEw4YMXDFHPVZVdt5b9W
         quhgDGLIKHUZ04ptVDlIPXfW6VL7lI0KHXlLj2ZptBm2lqVRyjZhHQgRyxWj1Gfs4jrN
         XzlzAbTsOcv5rgLS4+KIGuHDE9t9a9WNnInsZIL2FkPjEMwt9PfywAcZbV0W731dMpoR
         aTQA==
X-Forwarded-Encrypted: i=1; AL+hErE2xPWJKwh3L8cem4rzvlRJHQDSaAAYc2bS2/trGqH4nli8yI2sUjx6W2c6t44m7PFUin5ENg8+95o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5qkdSbVhETNtiC81c2Z6e7TxfMsk4CIootu/eQTilC1yMv4Vt
	OebavFpBrfpmIa0M+fp9ayNBS+6e5IGjB+/S9C6kc3TrXNEQ4QzvxT9Y
X-Gm-Gg: AZFdTZdLYNSWf1KlPwZz3czg8f2d4ITCXmZEVj3IM4Cd5BX09YqOFGGZXUu3fUP4+oD
	+HDkRCjzz7aiPaydOZlqvtSetF0LgFrwgrs+fXbT65ZPNehVMeaKito8uTiKp2pUavwCrVdP861
	KmXn+nWOoXmeFVDSsmGDrcbjj656b+raUkQ2JOhshkAS0CFZOeVMcnAGEa6UZKK6L50hZPVWIVA
	nsYvrdEMPTEt21ZL0fJgM820YBQrLnyUzbnCzmApe393nVEgE/6U0o9QFHaL0OLqDUkUPk0Feuz
	Id6zlEBUgaS7NUKPBgHULIj+YDtFYIsaGpSBsdkR2v48/xgXZTwmu/rAGdveb9u3tdUSHtMaGA0
	TyDXvIPhrl2AgqJYSf5eWqomV33WP5CPm2GNrXw/prXQcw88NX0DNm+S+QjeJ59Eg0eR3ot8KGv
	A2YZGqzfNAqnYeDJ2AoZCy5kBs8+M+WJPwTzCeqsgqB8X2vgqZkV/4R8+Vy35/0ejIHEVfTnLtE
	XpcXvuabJpYcBDmylcQ/jI9EHjKbSjvGSJfI0fxTgr3o+2CFToqK+tNmR3eGpfvVcTcOnGC/Hfd
	y+U9M5tUo+dBcZjtutkMkQz9pvm44AAqX/+aKM9VQ0XmS9WCUOgTYx5ng/6LdbuBtXP9Nj+h1g=
	=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr61709395e9.29.1797005971855;
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm83398405e9.3.2026.12.11.08.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Fri, 11 Dec 2026 18:16:07 +0200
Message-ID: <20261211161608.1773-7-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 74b7babe5d73..3205e5d53c10 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -472,6 +473,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
-- 
2.43.0

