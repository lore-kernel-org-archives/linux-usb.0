Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247998;
	b=rnxMfvn9v4rRArT/9LfZVFYEFBphxtncoId37JFwBi4qNjgmHKZvRYlDrocdPRCl+IOu
	 cjcrhZBYphT7erCBh1ADmh8UN/6yqGMmVTQ4RSlBULMEJYfB28PC+S5MkcyfZXMXi3ZC6
	 jfpOnLACfTPA7krd/J1a803rq1bOnIpL6DHHMND6P6gtf1VJuhJpLZmgUYfiV7HjCwJVI
	 Dv3HKL1F8T+HHPyMGAGKgMSIWWhGUGdBN3SFzX6TMF/ELPfTuzVXmgQjLT6ZiYILIfF5z
	 KN0FvpruczU5pc4KbiHA6u1bkXYmFUJ2/PWy3ZN9crvyjNjlwkjsYs3+8fpK4sFQYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=k1LIg9XMHiRkT8JKM15WcT00VZMT7pVRenFQl4OJgr4=;
	b=jqtMd/po+ZzCeVNxkhD/DDmbGTjYe+VIVT5adfDw2xFKifuQE1TkM+NwGdazOmzPtBnu
	 eWYdYHCGnwPsoMr9id9zSuy2ZDxvTVnpKsB+5B96y7eAkRbHwVjj5ZgIlfMjt9fiCieF4
	 BDca/ogJ0SV5mnDwEkrmLZ4c7oHFKLPRT+ZQ5JpFnNX2HvFYaoSQqP0e1y3rPX481dZeg
	 U+rUfcs3HFNIV6JIG5PEpnQfB2m3Zgev0jj4+PhRhrHg3jZNs52jg6QdZH1vA8GK5Km6A
	 TUX87GbAs71IZ9kKOL9sf1peSi7VDfX3wsZaW6Pl3D1r2RqBYMaT4w2eyo9WZgJtZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=U4eaTKdT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557B4606A68F
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557B4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=U4eaTKdT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2372707f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 03:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797247994; x=1797852794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1LIg9XMHiRkT8JKM15WcT00VZMT7pVRenFQl4OJgr4=;
        b=U4eaTKdT02POiA+m30NddGLxw+RRK+V+R3dOAdEs1LPQgHhd7rkmwxwOHA9pxEg2F9
         bRes+1d9HgSX0QQg1YMtbDJhkYOqCScRdeenY/jtJVFLpZRj2BVqJtMewdPjgvZv91TT
         S+H0skTX2quWpooiO+ikUMOcWcxiZg0KzCdaAIiClflmkgvAa4H2+VR4qxg7FGkw6iY+
         LCbkt+zxrw39KECwRK/NuwpWp/CfS1Kb+0sTVVsmxpjXTs0RrKjXz33l/Hedk5MjPZVN
         84vCE5CkZI9gAVpae9uvziIWY24V0EmEqTawrI130xQs9zaWT7brd9ToWHLwuiaaBeej
         /rww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247994; x=1797852794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1LIg9XMHiRkT8JKM15WcT00VZMT7pVRenFQl4OJgr4=;
        b=yQDr9PZPz/78BNORnxWkH9jfq1LGsPgQRbbe65zYzjBAKn/ExDy3qNvzak4SRdiGfr
         l18Rn4d8W8OimfjjhoMlG6JcGOOAa1so2z+9Rg3pS6mSY3x52nRn9zSlbhDjJnQRBtdf
         NmjjFI1xdkL75OBggr4d4WLUpCElWXXf+Rsz+zRsk+XG/Spu+zloddPoIKhbmw2yArsL
         AZrrHVQJRvb10e4j5TPQy0tD/FQ2SKEn4H/gWcQqI/B2Siy7oxokiXE38Zbe+XS6mUx2
         9hbXt1UdVQeKB2kK9Z2AovlV5O7QkRzOJGKHeu597nCbSXMbZ8lwTgieddy2LFihLJ+t
         L8yw==
X-Gm-Message-State: AB4q+uGdU23HqBQDA4qMu4hwE5Q/zkOmUKYUG+V0l1+UP4l2OfLLlUb6
	gq5aplWMcp437KME5pu5pqUPkwpJBbXpwxULKC7HZ9/8P6YpeZAcUKjrke7xTh3kvsE=
X-Gm-Gg: AZFdTZePXfba+6w4+E+fkwQnyYfb5SUwwYYitth4InCF/1orynqTalN9OkO/0i1Gl3S
	YknFfPTe1J9wZNhh8G0HHAtEriinKEm/+6OtGqhMaJAoi0SyOyJAQpAyp66v4zof8SVZ4lqVltM
	hiWHpduMMP+r0c0KJKRJ4paS9CBqg6Z8HYGmB54O7kHxiXZFn+jY42zEJ1gxLzi/qg34asvHjwY
	uJaLzlzCUimrxuEADzAVTuYUDcJtXdk5z93B2bBbBp0hCqhWl1jOo4onU4d7c7V+WrTt+8mZk0q
	GSEB9b3FVr3RLGOL+n63kzAVRviY3jnD3+jki2fnujM82r0pnIG62LJEv3+TwtGptDOEBn+Ml9v
	SCigkE9W3AadV6J+TrZC2fKpnOq6DrsRpaKZpsZqzIG2UCBJGSnWlfAGAif8yDVgtgNt+ZPxF/4
	WB4+QTrzCyYVbzbIHy6xfM5axleof4sBmeUAPDlfIM21z7gqjXwrNpbT3f8j3VrZLqwDO5Z9Rj1
	Nucc4qDTOeYu68U4KyefRHCRhnSAK+33VSnP1YlonqaaZzn7zWeGNcrueplGXILQODEON+WQFoX
	A5YvjlyXmfhV87/22/7aY/U3l8OlDyjxlQfDInt4tBTkCe8757IHn/lkgHQs6Y+Xwo3Tef8226g
	RQV6HzDbUS2RM2UvPawVhWgzsNiUDQFg=
X-Received: by 2002:a05:6000:268a:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4e4e23bf647mr11060195f8f.2.1797247993696;
        Mon, 14 Dec 2026 03:33:13 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8832981f8f.13.2026.12.14.03.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:13 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 15:33:03 +0400
Subject: [PATCH 2/2] usb: typec: hd3ss3220: Clear the interrupt status
 before reading the state
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hd3ss3220-irq-v1-2-47cf854dcb42@flipper.net>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
In-Reply-To: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Biju Das <biju.das@bp.renesas.com>
Cc: linux-usb@vger.kernel.org, Alexey Charkov <alchark@flipper.net>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2360; i=alchark@flipper.net;
 h=from:subject:message-id; bh=d+ZF99EZDemDWT7B5ND/Bejz2cQMCZweyGcp3X7ZsFg=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTLX/5+fDuP5Zx1Oyo5ntyzuBT6aZmzrcqEM1v/+s77n
 ed8xONhScdEFgYxLgZLMUWWud+W2E414pu1y8PjK8wcViaQIdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Z2ikY6xjxMDFKQBTvfcIwz+dI76+5y0nN/Cnvlgkw9iz+kyDzukiJWYnGWWHC7HnPtQy/C++bax
 xq1Ez/9my0iYtxjcTtYW6NVz2/ZwZM2Phi+LCem4A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The interrupt handler reads the attached state and only then clears
INTERRUPT_STATUS, and probe does the same. A change that the chip reports
in between is cleared without being read, so the port keeps the old role,
and the VBUS state that follows it, until the next change. On a Flipper
One with a partner switching its Rd on and off, a detach landing while
the handler switched VBUS on for the preceding attach left VBUS on with
nothing attached for up to 1.2s, 11 times in 2000 attach and detach
cycles.

Clear the status first, so that any later change asserts INT_N again.
With that, the same test showed no stale VBUS state.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/usb/typec/hd3ss3220.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index f8204b4a9c0b..e8b93da9f491 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -278,16 +278,17 @@ static irqreturn_t hd3ss3220_irq(struct hd3ss3220 *hd3ss3220)
 {
 	int err;
 
-	err = hd3ss3220_set_role(hd3ss3220);
-	if (err < 0)
-		return IRQ_NONE;
-
+	/* Clear first, so that a change from here on asserts INT_N again */
 	err = regmap_write_bits(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL,
 				HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS,
 				HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS);
 	if (err < 0)
 		return IRQ_NONE;
 
+	err = hd3ss3220_set_role(hd3ss3220);
+	if (err < 0)
+		return IRQ_NONE;
+
 	return IRQ_HANDLED;
 }
 
@@ -512,10 +513,6 @@ static int hd3ss3220_probe(struct i2c_client *client)
 	if (ret < 0)
 		goto err_unreg_port;
 
-	ret = hd3ss3220_set_role(hd3ss3220);
-	if (ret < 0)
-		goto err_unreg_port;
-
 	ret = regmap_read(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL, &data);
 	if (ret < 0)
 		goto err_unreg_port;
@@ -528,6 +525,10 @@ static int hd3ss3220_probe(struct i2c_client *client)
 			goto err_unreg_port;
 	}
 
+	ret = hd3ss3220_set_role(hd3ss3220);
+	if (ret < 0)
+		goto err_unreg_port;
+
 	if (client->irq > 0) {
 		ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
 					hd3ss3220_irq_handler, IRQF_ONESHOT,

-- 
2.56.1

