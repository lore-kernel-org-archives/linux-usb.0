Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098910;
	b=0VsL6iaT333p6tMyvzv60LSfPXVF0gwzNv1sE1EmMZMriJa9sV3l+jHfaQCFVoZgHmJe
	 Le1LbR/dfEyDUJaAS24eUjDAPPxPxpZHHMwO/ok01BbpYbj9NhBojSOKClCR3Xa4bIC7V
	 Cc4uA97FnvRpaBGHgQRJT0aL0o06ub54W8mhnI7TCMfY8JqtOuxk+5UqpwqosIK4HN3jT
	 8HwU46cAQ7GyLRwvG6x87GqradULlWD+3FFq91qzQcXEzQttAJDeGBSdap1yctEz4EAhq
	 FtYVrQyy3UXV3+9m4VaOO/wnpmwZ/9+cE5zgDfzozyanixFJ923uaRSbZV0qR7BIU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
	b=A15HAr/+L3reigCYEPIaDZ2Nm5pYx3BwXILVkq4JBgYhwX8hg5tyw7sdlavb1VvvjSWj
	 DRpOMCSUG0EgH3k5373AbFg2ldSDvuQ9PP5fm/Q8wh7hePGmds4r7rLBSr7fK10ft9c9k
	 Q+xefF8SNmDaCibJFJCdq7psgPgMMVZB3Fn5CQxzqRQIGn9tWLv7odlaIEtoDVdMP3MaJ
	 WPpaw6VR8v2O/RijddSo4+5TqaF0z1YKapsNR8R+NsN4mBr3KQ7KSMS0fymHGANv2m+dX
	 QSp90T/YmaPunvqGaZJ7qRpVHvsRmExBe3NdhzidbYBfDBLX4DqXAYZg5yx4baN68QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YP+A08/3";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4623606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 04:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4623606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YP+A08/3
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso10966148eec.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 20:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098909; x=1796703709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
        b=YP+A08/3uEvmF0vFO4jXrb4fTyZgtyyToYpVa5HdD24X/ds4Y3NgOR0p8r0J7PHMjT
         6ifexba5Fd4hE6K8zBCKKxi6Y9rgs1WcKKoBA7qk7+wS27Kqamsprif4vYi2FgH/XXzt
         gzoIukbLtZxVzcL9X7rXCLkjLxDeMJJoDoA6sDJJzYnVgLylQZNoVbTPcze0UrPTokl9
         zxVxYrMcDGkU1uM9stBeMsU0lpPwKY8pbNOL+uyEqA4CDBr/6L23R/jJtuf82KGWlPGY
         gWX4tLE0Vu8GmgUdTVWODIWVn3Ojzd79CU9PLUeyfJ2oWhLUd8NItjx6dIBBkKQfp6xW
         e+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098909; x=1796703709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3R73qVzR4aojaoyQgaiMdjmwqnde6QveCkLH1D9qllk=;
        b=JQxl0liAgY9KePC1gkYbbH2THZObuPsVcpdSzEWjHXw33P1ysX0rbh9kt9/0PpP2nN
         LgKR0lld8f7OVpgpsHJ6ZiqW/4/eYRYPtZbLw2Ce+qhQxAc5gqvllVNK3uaYWnLKOl8q
         /snTKWiKqAIC1h2KYnNLSeeXns1LB32qRuuMXiq2z8rmsEcuG+C5uBK9V5gw5L7vFQYu
         VR/sjPMWUURODfl5w3fVACLvSSXFc3BbHzBVxknQ6WnZIMfnC0EeQkIu1lzg3BvUVELK
         +A1MxELS1CqwRBo7LMGqIo4kJ50xrdxXopbPE509fXZTa9FHs7X4fLmKBqUQCEc/ObN4
         dwzQ==
X-Forwarded-Encrypted: i=1; AL+hErHdYqmtpKz6jjzOxU5Lrw9nJhCzjQc8u9qvBda9O1k6VxJ2RLC0yk0RWkU5Jyx7tuilAVTyiWeOIOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z96CWMoZxMgV5/+1k9Mr/xgl18/apeGQbXY7ShURq+qe5xCW16q
	nYQWgxHE97B3mBl8TjV6uLZnU8gxulC8mmGHnbH7mNnuRRjA1jFHv26m
X-Gm-Gg: AZFdTZfq1WlYnRD+OLTiRBaTL43UBi4EiApeOoaEM3F2BQoCpicU2Zf1IuSnFb71C60
	WXai9ba2IZ6jddxEsc80nrUwztvZINgh0kWafh7bB+2ei9o2JNfS79fnyaB6GL2a7kg9iSvt2xX
	4whsgIyPz5hDNUP9YkeE/McGEi0treEWZ4EO+cGxfkmwUqk+2X5aJjvF1/pq0iSwsmaYBJqIwR/
	t9gSKKXumc81Q/6yjOTSkRZb9prdIJzutAWuRySEP4XuzkVGSB0vBuYNjHV7SoRE21DCeIWt3X3
	SLg+mGooiUQYyvP64LyUcOTrTJ/npRU/SiJdAweigYSBGcj5VZ1QkloaLaY96AhAJr8XzaAaF+U
	G8cdrGYOAC3D5eqdQc2U16vqCEBAzm3EMVn0Ty/s0mhXsq+GSyG4fRzsp/CnWWBe6XOp8IuL7vI
	N/e54hKQAxNCJEWlDs5LY5K6gYGMBeNnsFJ52Hw2Ynq9EzjZHHms4Z4yJg+ifkrOWf5J3dPze8+
	YiP/Q+9hQYZlcw3N4jKBNYlKK0cMMbYvCW9GHd/AspF31gKwEVO3HZB1NYQCJai3VIGv3q2DMnW
	YFSSJqEeLIZIW+8OKhA57uxsIgfxCd0Bp3+UkGRn2jEqKT5ZS6NRPfo15OmvhEw+KbDh
X-Received: by 2002:a05:7300:bf10:b0:376:b957:bfb with SMTP id 5a478bee46e88-3856f7563b1mr42769866eec.17.1796098908913;
        Mon, 30 Nov 2026 20:21:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm35295618eec.4.2026.11.30.20.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:21:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: tipd: do not fail probe on a connect() error in polling mode
Date: Tue,  1 Dec 2026 11:21:42 +0700
Message-Id: <20261201042142.3169367-1-congnt264@gmail.com>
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

In polling mode tps6598x_probe() queues wq_poll and then tests ret,
which still holds the error from the connect() callback. Probe fails
with the poll work queued, and nothing cancels it before the
devm-allocated tps is freed.

In IRQ mode a failed connect() is only logged, because
devm_request_threaded_irq() overwrites ret. Test ret only for the IRQ
request, so polling mode behaves the same and never fails probe after
queueing the work.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Do not cancel the poll work in the error path. Test ret only for the
  IRQ request, so a failed connect() is not fatal in polling mode, as in
  IRQ mode (Sashiko review of v1).

 drivers/usb/typec/tipd/core.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..9b0a50076507 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1906,6 +1906,8 @@ static int tps6598x_probe(struct i2c_client *client)
 						tps->data->irq_handler,
 						IRQF_SHARED | IRQF_ONESHOT,
 						dev_name(&client->dev), tps);
+		if (ret)
+			goto err_disconnect;
 	} else {
 		dev_dbg(tps->dev, "no IRQ specified, using polling mode\n");
 		INIT_DELAYED_WORK(&tps->wq_poll, tps6598x_poll_work);
@@ -1913,9 +1915,6 @@ static int tps6598x_probe(struct i2c_client *client)
 				   msecs_to_jiffies(POLL_INTERVAL));
 	}
 
-	if (ret)
-		goto err_disconnect;
-
 	i2c_set_clientdata(client, tps);
 	fwnode_handle_put(fwnode);
 
-- 
2.25.1

