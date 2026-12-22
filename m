Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966326;
	b=vudGosnoTrfDi//iWXXYAFwHX8CnU0XqfsdnHuG7BKHb2TORH+FhHZk1p/xK9EHBwCNi
	 ND/wlnX1KPzHhbLugxw80mTQ4COTZSOb9CI2oeFtsktCiXR3UWo5uJpwaUHl8/dJLfb+V
	 An/miVkoTinkb6A3Id5/AU6EjszZ+MD9TTzoFMrLFcj+vw2YpdEqzuaQEPKr2hfrclZcZ
	 2YMN+IaYVhwHRZ48+FQ21ABxaGEUhznuy7GWg2oBvVFErG6Jl/2KMMQ8DBcV6FPowRgqD
	 Kdpef7u2Cr63IoW9s70xeC0La8r/F4cLZq926nmN8tsjbVk2yuhHTx1cNdTYa3JZ6Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966326;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uKOyhVj/VU+mKTlZcVyEYZUpnggUbGlFRbw7yweteUs=;
	b=zPpdozhH4gEv5xdKd5/omId4HrAqn3KkiwsB49iwehBRkcSqTyIY/s0E4RTlkOggWDYq
	 yu3EcR5MRLb7DyFeMaM+m5MfRWt1Qh86MyEbSs2C+rUzjeu2cnndy/Sab/jA5VnIYSN43
	 xBvpMCzWd1F/dypSugNMcjbAXniJreXcZeLP4g60DQI/U8WF9BURLDNM+QsSZ0ONJhabe
	 rA7TPMT4+Ja71IGrkw6Xsvg+yzouWuZIWfXzVaO7EjdqmEaeRjo04TX2Avax8zw9e97O8
	 P84naxhjn2yORQrUE2NNOVrtvlEhC8LoVTLA2Y6DxYmMBFW5l+a92CmjVd4F82yQ8Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AJ/EXbgx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80F5606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ/EXbgx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797966326;
	b=ReV7Lnj0Nue2krsWWDvKPUE0QnI7tiL/oLeOmtQ95fe8x4+Xn8qJEYyWXntpmdaCBUtu
	 p/yCgOYrz9XQjjPB5JYxSD2hIThlZPFcbxXFSEm/6FXnNqmpcmP9hcdyd8bpz6n06xTEs
	 V+5gm2T61AwexA8YDLYajIaaXDkzRNDNMKhacqudYMQM9tvIYn7P39HtID9dSrOFCu7T4
	 63k26p2vuxiDosSNrljp7A5S2UMhVwDiK27zduDy1Od1c//w7bnaos8SUOfvoGWkYQOM8
	 bHk/DLLhMqcTQLISvKbub1dIXiiujL2m71/DYHIsMng1emZIis7R1uFq0kej/fU7qlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966326;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uKOyhVj/VU+mKTlZcVyEYZUpnggUbGlFRbw7yweteUs=;
	b=xw/OwrudWJqfsntW02eoUKr2Mx95dC2SCkUdaN17FUCyMqTQsju5d+Ug3TtZH54LLKFp
	 1qebzfI9SKCvcfuAjjZVDONdb2iF2I8nQW8fDzl3Hl+w4lWdwuSCrjqVGT+RW81lzozrB
	 /lhzY4ojLyz3fd/FI/pP1LZDgTWyC/4u0Oe/Sm8eyuxdbJZMNB3rp9pq7bjIppwjvHFm/
	 DTrVcn9liyB27mXC1iiLEJ/3flUey30AjrqxthBcF0NxhHEv+6a2eGc4VK2zl0QolZ2NB
	 kqoB4khMjcKY1RudFLgboHQ0P2Pq7rLOdn8t6hGmummOpqKuoZXp5rWjBfeiK+Psjfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17EAF1F000DB;
	Tue, 22 Dec 2026 19:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966326;
	bh=uKOyhVj/VU+mKTlZcVyEYZUpnggUbGlFRbw7yweteUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AJ/EXbgxaLWngR70vtFeS8UGLYdmr3rGnmrK/QsLkLJuhjBAv3Wv80b0JImMjI3R0
	 oAKPDB0Eig3FEoSqfd0lmU6DGa5cpprkOow/X1apKFTnO2Mb2Yi9tHJykC/o2KS5ud
	 vtZclW1Rvk6vcuMJNrRNq7TRyMtNBW92AqB8WgAKj3o9DBhYi83relRbTNom4uzWCh
	 NhJBSOg8Bz2jlZp++jhsf5FF0JLiiklpWt16vgxf1q4bk1Jdye9iwUvc/bFokNXPDx
	 ppczHKGqluOevrFeSpSoqrUMPkHmNsdff6CfA9/pEzemL4avtIi3zeHykUdmWQRxMA
	 uhR+XSaU119Bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97D2F56A80;
	Tue, 22 Dec 2026 19:05:25 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Tue, 22 Dec 2026 20:05:16 +0100
Subject: [PATCH v2 2/2] usb: typec: mux: ps883x: Fix unbalanced regulator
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
Message-Id: <20261222-ps883x_probe_cleanup-v2-2-170db63202e2@oldschoolsolutions.biz>
References: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
In-Reply-To: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797966324; l=2126;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=0y5CCgy1J6ZqzwqKaVmVKi1+WLqIJdVEDliF7fEkVfQ=;
 b=eAAieGEM5HsNbcfhxGjkGG55cwkg2L71EJbJPq2/vPl62aYEIPg+zDy4cURPZAjHdCjAZo7Mt
 ecwrIye/dQ3Au8EjdhFQ0BtX2GH3Jl6Wg6eT8xET835HAyoNGCXTs9x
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/typec/mux/ps883x.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 7557905de7fa6..709172e061cef 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -569,8 +569,7 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 err_clk_disable:
 	clk_disable_unprepare(retimer->xo_clk);
 err_vregs_disable:
-	gpiod_set_value(retimer->reset_gpio, 1);
-	ps883x_disable_vregs(retimer);
+	ps883x_reset(retimer);
 err_mux_put:
 	typec_mux_put(retimer->typec_mux);
 err_switch_put:
@@ -590,7 +589,9 @@ static void ps883x_retimer_remove(struct i2c_client *client)
 
 	clk_disable_unprepare(retimer->xo_clk);
 
-	ps883x_disable_vregs(retimer);
+	/* Already disabled by ps883x_reset() if the retimer is powered off */
+	if (!retimer->in_reset)
+		ps883x_disable_vregs(retimer);
 
 	typec_mux_put(retimer->typec_mux);
 	typec_switch_put(retimer->typec_switch);

-- 
2.53.0


