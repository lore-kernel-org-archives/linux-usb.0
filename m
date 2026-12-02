Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232883;
	b=hL4ELDS15pWMmFi/pz8AdMIGOBKCwURlmtszXhqtjUEkqNvlk1kir0DBQraY72gGKKR7
	 of87WZpydh3N1TsSOxms4qAx11jma9ofPzryl8yXqunwzqNUcuoPPwJ8qMzHaRQIFZD9A
	 YMcGmqFT0cnGGJYay67c5RydTyTKL3/TMD7dcEWvC1qMH4zPTuuVut7Uwu9Egcd19XLks
	 TLbdubu5t3D+mVQirOjIeb9jjLFl2FzsXlCZAQa4lrOw4mU+eqdV48FaVRThKZFe2AmhE
	 kJnSSRCL93lQL2UHzAyzjCNshnRMp4vDUSoSgRvXIDvfIeKznBhg02ybT3rGSG1VQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
	b=Fct4L5bIOhMpRVInt+LoHnKNoic4bsAunFBj0I3xDzhPyrL2CdfAEPB/jxWkLF+C4reE
	 Spep1XJPHZclv65CZ3PEgzcxilN4+lllkFHS2ys5sKW5s8v2I1r9CRrKdBg9dQ3yuXDZW
	 hyxYXeNVHZH3AzddvUF5jaiUNCphYdukUWMNFjeu7gazaPnZkQTfYYJaoa1Jb9K1AxcIU
	 6acqQxYacRiDKOgDkMcL8msTkgXcNcnojuq/KK0tYFLL2bTbfaKPjmSH/QHfU8yB3ir2/
	 bRJGzK/jZvmTeiQlqHF8VjuVNsaDLjuwYQk2hZpGREYl9Wx40n+51/AQzo6lvDTPzSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkms8ytH;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224DD606A32A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 17:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 224DD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkms8ytH
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so20616544c88.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 09:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232882; x=1796837682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
        b=rkms8ytHZM2xITmQXOX+KvJ6VI9puLlSCj5QTxIjSZntIIjQfUN09avIHZ8dyHJKTk
         lRffwTAWyGwzsiPPrLQRGFTPVxRK7BOltrfP04jHfo9Dgxrg3N/SQ8nAnfRH2TVLemn+
         F6n86VKkdMS3SlZCW16x9pphmFohcDO0UD2AaGixvy/nPAZdMzK7mhb5l0EoEZ7ZJIfH
         TAR359i9kJZ5+RSbP2V0/KTu+D6xaIrSrF/qYc/MF7Dp8iSnX9pCP1BCvy6IaBKwuqJ8
         Pd3VZ6slIox8VabPvlEa10h0RgW27tNy/PBFby/ffFCVKZhb9MRbLCeumYIFKZRHXAho
         +DPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232882; x=1796837682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
        b=ZrEHc+FsfgkOAjCD6zwRNJhshpDIufZ0rpIhu3loasiY/ESpt/enAJ8iwtjtcZRieO
         zCUvHC3jh3sjZJ2j+7X0HmoP+Yxe9qBZDM+42nm2gRBoqgX8isHCHwmjceM34UfkO1Yn
         dkv50ITf3GuYZGTOXxjb71TA9dkfJ5B9EKwQ11W/OesPlIaBEOr2YjfYkFQ5kA4RxibR
         d0QB1msSl78kmGG/YCOaV5imlzvVY2xe0DAwLPDOFFYKtDIBHTxezP2v5CCotYoHpsLU
         heNeAb8cKKV5ZRbyxKz4q6PJ3E5RXvdSIvmSPUNMoqGrXXiRyNE1jwRVRSMPHdVxIK2z
         F2dw==
X-Forwarded-Encrypted: i=1; AL+hErGnRThi7D6MNTTN7kBjDlgSdUAlqVw5dtyW+uqtB/K2UFIuWXHFZcoDSNC16NQOIwNwYwzT1HCEGSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1z0sqY6iJ61PSDNWg5ESSXpDan0UrhtdJzr+PqrhY3IjwKJie
	0Uknr7w5WsIxX29p5UBDHlAZTZCjtXyA4JNamW4KrVOk/zs3if1aPpQg
X-Gm-Gg: AZFdTZcrTuFHcoDz35g1kA/fFTQriUALx77wkN6dHKMdUSyEXOkyOwkpOCxEWXmbGJY
	5Z0HEH0nBJ+ZGMwd0chBL8JLnLnIjC/LrEzuzVYUQf1Hoo8iDBYqtw/L/Ghf5BAP0T7mwfRXKjx
	dhEwQyLW0QE+l8S0ZUkjAAdskTZ6ztGoVJyzJ2mDu3sU56Qtf7qAmh4RBECdh8ocyR/OC+4vIMJ
	ZQ5N5ifQ7bu+mbeJ8A3/KMkrqDKTJh6nUFWz+Bz21RnW95GnaBDBa+hazRg6TEn8Y/JvwFkhclI
	jbA8KYDPp95nX78FTjgD4C0uryevcUn3Hv32g0epjkCJsvO6JmJUn/x/a5z/Y1H3SRIzWKuJ1RB
	m/eQD9QzQuRrBN7jeDIaeHGxOWeebVjvUr/F1QIGDn/p/UP/HKLgO0tU2c1JUtfxdSfgc56d+wZ
	H+NTDtD5lQUNq+QSxsIgjyQeS84tZSSqfVVuxZDu5Ng1tJAhCq+G0pA4OeNEpZpcswCdoOGXLCY
	ndjfQs5gkrzxZhXYHU0WnmFZxYKwjAnd8UvxzUqhecNaQkybbGAgip3unvmeGvblywHBJE0mL+C
	kcWMYtXHcK1htYOKUoKxWpeNfV5TY3LdRf60hNeH/As5t0g=
X-Received: by 2002:a05:7022:f902:10b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1b5c4727eadmr3756667c88.11.1796232881914;
        Wed, 02 Dec 2026 09:34:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm86452005c88.11.2026.12.02.09.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:34:41 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: rt1719: unregister the partner on remove
Date: Thu,  3 Dec 2026 00:34:36 +0700
Message-Id: <20261202173436.3634770-1-congnt264@gmail.com>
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

Cc: stable@vger.kernel.org
Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Add Cc: stable (Heikki Krogerus).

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

