Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177977;
	b=opce6G+6E6E5F/X6ww/9Y3bQVN+MaqGKrw86N0mG/Zq5+qYto7fRvsgQk+Tfmgb/AQm5
	 f5SMM4+1AA5VjAMqazWdeKjoK7l7q42y4fzDvDjKHH+H/YF5l11h4a3fScmdr7bdHdsHA
	 dh369y05YffcKRRQgh9s59ibZz1LjI2MyfATWYoULKG3/q4S136+GG7SWRIi3Mh/INLDS
	 XGlpIocBmd4ShXrVbBLHM0ItAK1Kom74iOgs7iY3FXdVh9Wfm/6PG2oTQJD9CL3JoJc1u
	 ZDeXcg5qyyW6qJ4+E/yB/MDjeKB6VppbfTVUJb2YbMlYoUyBRZO60nUplNFxUYuMksg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177977;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zfU5RgWZnBuG/Tll8F0rjCg+yF21+2UqRjCYPRiIjdU=;
	b=Sf7lkOSGQFnEL98vNcCfLkjI/QUCnZ2/d+wKGy7zvD5W5PIfw/ve/PHW5U/lo6vEzV+8
	 lKqCc6o8vhvPJMRCZ9jj4AQAYLQ8ZgsB/DY/OhAtGWrKRPQhVEIWD/S3nDfhK/WQaEyA9
	 leP20kdfJRfhahSW7HuGFgwcjQPLrKx8aHedY7rh2t7J3sQz8DQB8KTxSR0VghyiNZDsq
	 hW/stfKwcT2Iu3hgijajebulKat4kRW09q9PFFrH/BXYKhL1Z8qQGbhfgmjmdDza1AAHi
	 5VlcF0rSwKKTMYSsrHsrfJK2+8VswKyGF2M+3pTn0yI23DoBMO1VVIuiSQZU2P5iEDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2PS7q0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B8B606A339
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2PS7q0I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797177977;
	b=tcs3SSF2IAC5rObHQulls3hcM0ufT8i3HGq6+16F/RKE5aoyZFlQM4lKZdSQAeJTpjCO
	 d8m3MqpaqkMpK8M/5AslJRAR5F0ciuKzSMvHyCyA1p8ASmM795kw0Ef0aRXYnLg5sboai
	 TrZtnhRQ1SBG2lpYJECh5slJcMUu1ws3HZO5+ePGcFV/Bcj2cbd4m1XJsch5oFgq32OCK
	 EMcm29s9sjkvoB89iPARaQS3u6qhaktHMsSItoM8LpPn9wdOXm5gQVnPW0ic3q17zLTzV
	 PkE42U9pOi+IYqRKbtDA9Np0C6AmCJzbGIKqf1tfsteyPXpck3FssRgnhaW2AHJBZow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797177977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zfU5RgWZnBuG/Tll8F0rjCg+yF21+2UqRjCYPRiIjdU=;
	b=LYJ9lIOVURB/sU/pg5LHLXgxMaMIliIAp8ViwoajJfsGkIEsnVlPwONZIcxxIkx147r/
	 2NE5mATkHkQrT7v3KPaUxb3O6HJrfRZW2FZQDK7aTKbIUm5a3aIHHTdW6M8YtR4nmE++a
	 QlpMo83ZAw0ccdOlKuNbmOJNOaSsJYOQs9/4FsgBaLRbVACVIvmYELpfvPrQ5Cqe3geXw
	 vEuaZql4Ohzcel5/U+Wh3Bj9OxiRys1OZmnPxXP1mGq55GpWZt3YC9oFDLDov3K+QjyVl
	 KYM9yFaVm5Rvyyt6nR9SHbHlCUXRfn3AsosjkYABBIeSmnLBtfvtUcAOKir38ZaKxCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C14C1F01565;
	Sun, 13 Dec 2026 16:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177977;
	bh=zfU5RgWZnBuG/Tll8F0rjCg+yF21+2UqRjCYPRiIjdU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O2PS7q0IaH+NogTaVkwaxf1MbNLGOiGSf3A7Q4KS1EWK/cj5DlOk7qqzCT9QweDXz
	 p2bdUEGDAO+RdfQ8lJQyy3EhO3JsEfFctoS+YO4dGPRN4e5PYdu5/wdV9Z0flI0mLh
	 6yePOQUswrdsky3RFmQznDQ5YN0kvU0ZEj70PUkSuyvqarbIMl0YJ6bdnxyin3UaZI
	 SqtlzQkHdQNosOv95Q/GNmHvqAEuhyW9KYOvZhJRP5HP3BnSwER8w4ISYkBrra4YgR
	 pNj+zelwkNoUbXmjwMEu5cACWt7WFU+DQMApKMkh0wiX0Mo29bYNHO+9uTRZIkp/MB
	 2ahjC/R/P7/zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9DEA53566;
	Sun, 13 Dec 2026 16:06:15 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sun, 13 Dec 2026 17:06:00 +0100
Subject: [PATCH 2/2] usb: typec: mux: ps883x: Fix unbalanced regulator
 disable on cleanup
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
Message-Id: <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797177974; l=2004;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=2rtipYvttlczeixeoh7auP/tC2nmlJfRlatrLWG4Txg=;
 b=cap43KusS6xguY3RtxC/7QyEJa85GG1VKCHT58Rv2iSiiMkNsbui3ph50126bfD2dbgOyAnNR
 qJXIvCS23EaDDYZBon/TP0iZkRfuEnO9q3Vl7GHLz2Vhz6j7BJFy1Jh
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
off when not in use"), the retimer is put in reset and its supplies are
disabled at the end of probe, and again whenever it is not in use. The
probe error path and ps883x_retimer_remove(), however, still disable the
supplies unconditionally.

If probe fails after the retimer was powered off, or the driver is
unbound while the retimer is powered off, the supplies are disabled a
second time. The regulator core detects this and warns:

  unbalanced disables for ...

Use ps883x_reset() in the probe error path, which already does nothing
if the retimer is in reset. In remove(), keep the existing order of
asserting reset before disabling the clock, and only disable the
supplies if the retimer is not already powered off.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/typec/mux/ps883x.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 5c5ab3b26b80c..94e57eb4b208f 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -532,8 +532,7 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 err_clk_disable:
 	clk_disable_unprepare(retimer->xo_clk);
 err_vregs_disable:
-	gpiod_set_value(retimer->reset_gpio, 1);
-	ps883x_disable_vregs(retimer);
+	ps883x_reset(retimer);
 err_mux_put:
 	typec_mux_put(retimer->typec_mux);
 err_switch_put:
@@ -553,7 +552,9 @@ static void ps883x_retimer_remove(struct i2c_client *client)
 
 	clk_disable_unprepare(retimer->xo_clk);
 
-	ps883x_disable_vregs(retimer);
+	/* Already disabled by ps883x_reset() if the retimer is powered off */
+	if (!retimer->in_reset)
+		ps883x_disable_vregs(retimer);
 
 	typec_mux_put(retimer->typec_mux);
 	typec_switch_put(retimer->typec_switch);

-- 
2.53.0


