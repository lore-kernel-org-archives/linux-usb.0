Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046119;
	b=Kg1P5h7GG5mpiL7iACXiC/vljxZdCAsE9xCUYRrVwd17YyJnDDvUDTuhCOelXz2XeU5I
	 Cv3YPQ2GET9WALPlOeSf55jEZlqz/3irv3+FQFRsVk3JUrKpUAQ7EqUsMuwqVhgpjLTys
	 MV98B5RW60W+Sbtd62nK3R3EinoSj9Yw/9JskshZ+V/pxJki/FgaMHNpZiRZPLmAy1jP3
	 0+LI0lKEPH4Dy3qJc44u3Gw3NGwS1HeDSygJmDle833WMYgwAAHA1gcyd6ro6zQZFsLIV
	 HGPpwg3XUOfBlgx5/I5bt48qLMrkV4niRwgvxnZzXdzEfS/JSRaneay6xl6Auhul/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046119;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uSg0b6bVsLX4kqurWUhuRt4ZYmW4ADD20qIskgoGaac=;
	b=c9lmpQ3YNrkXYT3elqWS3xu3wOpWKRkjMWoUbZ5e2Ih2aHvuSxrn0/kbrPTiXNUlPNQq
	 q2o0EqcnRpVaPKAyqrdyPO+0by7MdOcC0f1eqZ+SzCyQxbslFbivjBO33XoP3OTZlUqw2
	 ffyHA1ikvXqGh8hN1Zujr4DEsiMSUx4499DHIClNneDKhbHQEZB+0JAmRIedq1Yj1Yi+y
	 hBuaoAmIGQFT4fxZ6TdS6VoU8m3LOuVnI4lj+Q8GjVE+30etr3nJtbDQCpuoP2Jzrm7wz
	 4+zqHIxSX6BkU6ozvVWPr5XtItjNbbeoMsSfYlQdPM0ECvKwswb7MtGCN8jFzHxXluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="f/vgFfP2";
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594AA606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=f/vgFfP2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797046116;
	bh=uSg0b6bVsLX4kqurWUhuRt4ZYmW4ADD20qIskgoGaac=;
	h=From:To:Cc:Subject:Date;
	b=f/vgFfP2fcRlHnb6L/FyBv1hH4/RXWV8CnPit0+cXh3USuavmrWMIs6L3mPFoPBNM
	 Wq+wm9kkYGtPpF1quHO2CoCFvUhfc6cZvCZkgz0iLL6cf4gKo3Rc7C95tPxFLSUJ9c
	 4VOkB+rp7KFEr6u5n/bFYn0CK0UXqZbGCFyfHkmg=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 72101C35; Sat, 12 Dec 2026 11:28:33 +0800
X-QQ-mid: xmsmtpt1797046113t3pz7qq1m
Message-ID: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
X-QQ-XMAILINFO: N7Z3XQrOpILurdCsNR3Y6Pa6a0f/pZJQViZyiLsc0aIMH4mPFBkVrMecKini1/
	 L9O+vfe5Gx+Wt2MzM1AjygY6ZaqqRwBapSH4+yJ2dje4ThpMId1RB2PUz0sGUrh82MoJUjmIVVnu
	 8fbYFFq5mNUoW+NO9wQlWRkEO8N2aU6ttmp3y+0FamycINDhzFDjEjLRMWuIGWQl8wKhzWGRuN3S
	 oJt6Or4av+PpmMRWbLL0RKn3QWo33wQUfu6lN7mgnKJF5lCHK3Or5iJUoVla7JtAp6rN6iGEht7R
	 8vuGCtytHDnyp4UCnP5Kj8q0//D3ci1FDn4BtXDb0Vt4knWzsZEK1b/V++VRt9JRwoNHcoG3QN6D
	 QO7yUzfJU7wQ+yumfjteTdnUipcH1F/Hx7dJIPgqOA8QhPxVvzjnGyRS98/sXXaySalT73NBpuSo
	 YJ7s+UILBUM0nD/MlutWpaC10whldu5/8EVjdtU2JOTW3431ahTMT8xCbhZQhbd64TC4e7VykA+Z
	 t5w2g1SS58wPsCFxf8+Gr9P8o7s/G8hfKsKT2vhuQgIWt2YDWFyCqyAUQ4a9AkFXQAqbXETwih7h
	 11w+jlFv6QRwaNdLyPXuoyB+HxIemH5Eg98Jrw+/30gDbGTwxupUABIKJqMhA/8OwSAHTWjDxBDJ
	 1No72PazGCoFZd1EHGOGO2jomr11mt0fK8jYz5FLhIOB8seZhSSqvzbcqjOJQ4ThKk3yxxRMExAG
	 7nN7gILTcwYMSeAqjRY1ufEDt2aJ46d9dpwEclaSMm/m3vfbMn4s0ikowjvqehpcLtSb+/+3boTz
	 cA4jJI4anlbwtxrOCOGPZyWHVoXmsuasWJ79Vbiwn1Lz30/CYFnnVGPWustm3aSrHZW4R5m6LKZ8
	 dplaiRvSvMJMKFoRpKC6IikX6CUNizAZKtBy6J8RLm6FdcBr2x9hTPLKzLYgU8D94AFDVRjzxW47
	 RQcMZK1Do5kwgpJoTioXf9GAloIA2Fbn4IJrMcAqsSrwDMfphx4QHS7JMUwvTpknWsGoodjuYL4X
	 QRLu0QUiI7cODEIcCXaemqlLg71m1DIS9rzktkv1QcUDuy6Ll5X/w2s/za+WOPDIx3LGQ6wOp+RI
	 xZASG6w7QzFnFglUQ=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	a-govindraju@ti.com,
	rogerq@kernel.org,
	radhey.shyam.pandey@amd.com,
	sven@kernel.org,
	ethantidmore06@gmail.com,
	error27@gmail.com,
	marian.c.rotariu@gmail.com
Subject: [PATCH] usb: typec: tipd: disable polling on probe failure
Date: Sat, 12 Dec 2026 03:28:31 +0000
X-OQ-MSGID: <20261212032831.26464-1-chenglingfei@foxmail.com>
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

If the connect callback fails, tps6598x_probe() logs the error but
continues with interrupt setup. In polling mode, it queues tps->wq_poll
and then jumps to err_disconnect because ret still holds the error.
This leaves the work queued, so tps6598x_poll_work() can run after
devres has freed the driver data.

Call disable_delayed_work_sync() before jumping to err_disconnect to
cancel pending work and wait for any running poll to finish. Guard the
call with !client->irq because only polling mode initializes the work.

Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled and a
simulated I2C device. KASAN reported the use-after-free in three
separate runs with the original driver. With the patch, probe still
failed as expected, but KASAN produced no such report.

BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
Read of size 8 at addr ffff8880131eb8e8 by task kworker/u8:0/13
Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
Call Trace:
 __asan_load8+0x94/0x100
 regmap_raw_read+0xa4/0x8c0
 tps6598x_block_read+0x12b/0x200 [tps6598x]
 tps6598x_interrupt+0xf1/0x540 [tps6598x]
 tps6598x_poll_work+0x4a/0xc0 [tps6598x]

 drivers/usb/typec/tipd/core.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -1913,8 +1913,11 @@
 				   msecs_to_jiffies(POLL_INTERVAL));
 	}
 
-	if (ret)
+	if (ret) {
+		if (!client->irq)
+			disable_delayed_work_sync(&tps->wq_poll);
 		goto err_disconnect;
+	}
 
 	i2c_set_clientdata(client, tps);
 	fwnode_handle_put(fwnode);

