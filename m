Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043296;
	b=iIPDX+K3BGTev/qdSnE4xIKTFyTsvEyfy+xpJNkUB4wuNwlj/Id/pzPEwveS5jGEM6KE
	 1hu9lZlZHl9iPnSkv2/z7fAkEaccQQP/EFh8p1IDKrXlABIUApUIn8ZrDl3nMLSIHKBd7
	 Gmql4zrl88TYTP2MK4iIM51+iNLqUv68Yk4QMVMdZ9KhryEPCaWlQPWrv/5DzJIa72sb1
	 77c4ut/uPZ+hbpD56UoUdkL4Lq73rc8C1DoGQDv92naUmeSlo4x/IOPHwLcevscle8evb
	 Tf9jw2gFcG9ZDvj77kfIfabHd6FFwNdHXWDRjW9fegrfI62Qi8IFU+zxEOxN4R5tqwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
	b=ANfBhx+NqT41FuJkaEDn2TgMsxRIKJDfYfNfUE8nJ3XfE6uPKmqwOTlWwFFhmvN2g0/y
	 XD1y51I4cJZGsDkxQB3Wdsk9ag3adQcCPpUJSvGfFYWjiaL9VufoifyjX6s7FXn9DfR56
	 /aJkHLwL1FYtuvqGqoh8gEZ9R5+kw1x/SNzG0xH0E8AcZCmNSmF2TMqDZ7S9Tdnakl1kb
	 W41IMxRN5tWBMOXAhYxjtU3tCPWYAWQOks+pCzsKj14g0SvRQjF1jypiPivrnc+zS7HMs
	 2Crza56cYvw3hQ7DTD5yhdf6p3P9yB3jf+4BKg5miVmsaKgE0cWkKPUUfV2s7XvJqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E262fDd/";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC52606A329
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E262fDd/
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso6795511a91.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043295; x=1796648095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
        b=E262fDd/ECT2l1idnbHZIJmuAf6RNYpjxUqKUEZtS52vy7KeabqlwEMD9KhW6q6y74
         bX3HjzxOShZYecBaEP8xapAcwYSXqSRt3O/bEpVGg/Kug9FMGYEfVfn48UBqzeDnLRrA
         +o6ADK4AGs35x572CZwYlkyB5xyasUFWsx1GF3b0IRr/2z2GrJwYnUWOgX4e5Gekd3KD
         CdjDFaYm6O3dDoF1C23jSTSvNNwE2frXDQKElBgPNW3f0alE8L0mcRiB47qibQpfqneE
         1WwSQrv+V39QHB9IMTinaq5cerqg8oIFzq/B33Yyv8sCjSsMgxG5XFp/n4qj97wz3kUj
         +NOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043295; x=1796648095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc5mkhLUMsWQPff/MF7T70mQJWFqKYFXxsJ/ZOAk4io=;
        b=fr+4mTkTpOaZmOrHq0vLncxJcp1zhfpXkwW2wv/rvLfJwRelktzyXM23qqJjN2arRA
         G/1Udid1P2hbqWB67M9C0b3F2ka5gziREa5bNmSjlng7unxOW9NzQjQGEfhU5f6K9M4Y
         pp0BWKxl+Rou+AJMBPfjKdZe36M1ceNGG7WaqeDhegqanYTe4xi0Q6jr1on7R2+W69kA
         VeLVnn60ckJtCvDAxOkR1mP+7GixdeuuZECWjoHQ0Qd8KS/+bEW/7Hc4wQKXutw0iJJf
         Th7yDN5vxLljKo0gEzoYTtkXT3C/0BvF3rTwZBn92nXqc7UpZNzb+YfnJDzAL4f3Z3pa
         I0Iw==
X-Forwarded-Encrypted: i=1; AL+hErEKbg/i6GMjbzA4Rm6tP5L4XhVUBxUX47O8IC0QawxezR8HR1omw4wcD2NWf4d/IRpe6edN/zIXsNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UKmiphWbE+Azz/U3gl0c0/8a40hI472xEebrlIvVT5lCR5Kb6
	AJl7kt3ScrmKNK644ynQFSHDMGYQ4+06uQ9GE+oub9jWdDl+OSibslKO
X-Gm-Gg: AZFdTZc3yPi66xmN4WwL9TvuBzKsLAvzFkkBnTEIJcM0V7jA6FBFT4iaLJG1R3Aqoge
	NBWr1niDaxge/jgfq/J5/eCkLLHupZWYbhdlCDt+aK9liPyzWDVEzdcmhEHXwlDNCkLWeZ2bW/4
	nZ2yD4fPdC7UBJHZgAKIzrJzRwsVelt03En5G4uDv3uYPAjdOZmcM+9eJM1NXpHjwFj1Rb7EaKr
	wQ3VA1yFa340AF5e9TgK/IIgsjHOn8HEh/NTiOBu0U0V9LxTpA/StePQIPy13Q/504PnB8Y4evx
	cjELFdU9D4yY0D4YLC/DZsSqpkWTUiwQzHnjNJ5SdiQIDFQbkldv1ECWBw5OrIPco6p32fIEPGx
	hTeIVs07dMEq0uCMcfJJcZaIpPudUpBiV+MvA/anyye9JKnFHSPNLuJD/Lii5pur/i2oII+0m+9
	NDASdQaEcake10JbizfwbY2cJIno1YZv4ZZO/RGfesUevsgOfyRWioLL47eye9wknhmMCXT7+RK
	5qdHpszTT8RWcYFyIKODkvlfo92iJPjoGjNbIJodWMR0DlONV9zGv4fHk/XYHV7q3HwtDZIk08Z
	2wFvMHOmBoH5fmt8sFHBjqP6G7lrqjSfzirivmjzLfrcDGWAsS09uWwtWSq9cXaJkREG
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr33222109a91.42.1796043294952;
        Mon, 30 Nov 2026 04:54:54 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm39458384a91.0.2026.11.30.04.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:54:54 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: tipd: cancel the poll work on probe error
Date: Mon, 30 Nov 2026 19:54:48 +0700
Message-Id: <20261130125448.2300198-1-congnt264@gmail.com>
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

In polling mode tps6598x_probe() queues wq_poll and then tests ret. If
the connect() callback failed earlier, ret still holds that error, so
probe jumps to err_disconnect with the poll work queued. Nothing cancels
it before the devm-allocated tps is freed.

Cancel the poll work at err_disconnect, as tps6598x_remove() does.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/tipd/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..991d42e35777 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1928,6 +1928,8 @@ static int tps6598x_probe(struct i2c_client *client)
 	return 0;
 
 err_disconnect:
+	if (!client->irq)
+		cancel_delayed_work_sync(&tps->wq_poll);
 	tps6598x_disconnect(tps, 0);
 err_unregister_port:
 	tps->data->unregister_port(tps);
-- 
2.25.1

