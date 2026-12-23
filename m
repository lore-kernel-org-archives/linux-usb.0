Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026611;
	b=4buT70BzNHc2xKaG7iuq93DZH69CR7eTtyunGNGJIm0b2y32tkIccDc5fKtNgQU5ebes
	 HY68JkbKb8nBIiCSCZOAKijRXpxXCbKjxhBuDTPTfrhEHSpxoQ1VF/Oyi1OgcCCetu/Gz
	 LYtHcNPi6cy80g4AwYvi/ndmZeQ3TrpWkSWRNBepilnXrBlrBJ1WQmNgaZCA4pNham7tP
	 WqbykuWlOVEGc+C95ICA07Fhgb5R07rGrh87zTzq/2Ta7dyxDAQOTvzjn5UbKP+8qZm2d
	 Xgl1z3O15gvz1Lzt5ttGYHmoL1tW+X2IcIZtxAcjx4VgPMsg1UR/49YDo3T8T/hX5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
	b=Emd90dV1LlOuA7rCF3pgLOoE5+W2NlwX87n9OJwTEACA8IxITKz2VTYsI3PlUlVfyruR
	 LtiOSIhWuyhGC3ptoXbr1+efuSXZkBmLWLbXLnUu5RW5gM+sDykkGgSRY4R8QkT6UWoDm
	 ns9xMn11q3r0HJ8OgA/8IzI3Mun1eDPM6sdgWpo1cEUlcuE8BRK/NF0wZr+h7YYr10o83
	 hDuUYAQxrY/a4y+I7bI1HY+ffSMHzYOdJvSsDLre7SijiPfFezFHvhqZfH/8OdxySQz3k
	 ApqwYAilAurwtBBtT+ikGYIGOROCADFeQq+g4c4kuJdVf/uNhC54Hw7gfrk5gaJzBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5953606A339
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5953606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=farTmnvL
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1082162f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026609; x=1798631409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=farTmnvLRPlC/CSjQW3hkIhpSh3/31cJ08TK/h5XdQOdepL8jzzfQxancy+W1ucK5J
         PzPM0M/dFGECckJJ8wf4fY7NH3heItwdoFoT1aakCewl3ky46H2JIu6eMvcLJE8VmD2x
         DOxf8ma3dYUJpy9kRlqZjFChXG5aL53JYirjhg4lxbcWK8vlJLfvf/Aaarxg5OMnTMTm
         tEOhFtUY2bxUprBhbKGkmVCCMcKJxpt41XssvVjAPLsHeG9kxTDk19h5+pgYrmS5MjRV
         714MhNkZPJRutzPhuRM+ZH/e2jdmJ94sWUfEHDy0jQuxldt2xuSp2s+RuI6gkzS74jtI
         jyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026609; x=1798631409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ezY/2o/6yLV30J7Kvqnosm0nJDDcOCABhzXVKBA6osk=;
        b=OhGNwxaZIbooYWIH8uEzwVvpSp1qK3ib3xy6Ja5SlncbD3FPCAIiQmuKPp6dIX8afq
         xq52ShyVoLeNjbFge+kdl9DY+OIHtoJgX+tWE7U402dbsAvKV+NhFwqi5CG6CBq/TKhU
         sjK+cOAaMULFmviUgtcM6F5ezUUnEgiZCxlRRYerD0NzuVhCDPzA6fP6uAGS3jT01So9
         Z1ksgrVABSFuGJKaNmeCOXANqN17pNjsjOUsfXLNaVYwtGzgzsjgyjBoJXyc0I8weiBD
         y5YurRjnLYXGKSMRof879NJfVRb0cGjOBzDGJROrcEnHOv3qaLWgv+oLAFEiV9JUY45O
         Qj2g==
X-Forwarded-Encrypted: i=1; AL+hErFA3uwBdsTeoNl3LehBxWe0gI5hk2M2yedPcCUAHCNs5OaQN035HCrjiDROGqsUYG+jHzpl6tL+ULo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjEtecHbwzF9iN6wyWXhXbp1awk7V4tmJftTZxsW8rW82aervr
	U53CuX5mfk/hnTjQeS9XmdAHXBtpTNd2BBm78c7GWyniWFez2crfJIo7
X-Gm-Gg: AZFdTZdahixOaVYSaucRQO3V3wiz1hI9NENWNjdXJhOnRNrmEv8VjSK7tMA+96Zy4Fv
	qTCZbXKR0nqxyg4z8JbwP/jbsJjW7OdRz3iyuzygnXu7bJUXd4mCs3CU1RyR2rOV3DE88CRN79h
	B3dCYlSAIyRHS7gbgR5ZzTUCz24+TcUyfDBAqHjCzJlfhPFkBS0V6ATs4IcAJzwHgz65zF22z87
	rh4pHkOQVwYu4b4vJZHK7rmyZZtmbBSZXIfLpRnz1hHmW5mSjEys7S7pmtTkaEwAk4QemrEM41V
	WwfK63U2q1QnV1kU3NgN1wb7FCziZeUz7H7EP3gQgPhO3PVtehSm1SZ83Wj/DFlouL3mLwN29Wv
	FTeBvG+AbXCQ2u0YLa6rFvh5lJOU5c4BlSSChag5LjbKcK1DODUxZ6CCjtWlcoaqj6g8r+ZErRt
	sCDokG+q7PhuFaVWh/mQdai3NMU5sHq1IxxT6gBBebhEz/5gdkYWThH6U0MOFQkD3/3gjm3f852
	y3GlNeTKjAKf1JNr5VBE7jjU6O81nD/aaTaGACeYuzY2GAUMzJsEsuL8BK+FmhviScsGvTaUQP/
	r64xc+MF9KvxnzU8//2M1+g+47a+GuQZFL+7fcnecWLfTfJpNah08KRFpYZYTqY3A9GoV53glN+
	fZXUnY0FuZeGm1v1IEYFwOQAHSPuS6XWVca1IPuza
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr9772798f8f.52.1798026609162;
        Wed, 23 Dec 2026 03:50:09 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13500982f8f.48.2026.12.23.03.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:08 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: typec: ucsi: Free the canceled partner tasks on unregister
Date: Wed, 23 Dec 2026 13:49:25 +0200
Message-ID: <fcab8cb90c8a6213339f1dcd52bb81e2eb134f73.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

ucsi_unregister_port() queues the delayed partner tasks again without a
delay, only for them to find that the partner is gone and free
themselves before destroy_workqueue() returns.

Free the canceled tasks directly. No functional change, but the teardown
no longer needs the workqueue to make progress, which it will not while
the system is suspended once the workqueue is freezable.

Cc: stable@vger.kernel.org # needed by the next patch
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
Applies on top of commit a57cb14de70a ("usb: typec: ucsi: Fix deadlock
between port unregistration and DP altmode work"), which is also tagged
for stable.

 drivers/usb/typec/ucsi/ucsi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index b76a528b4a45..2164bf854c3b 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2037,19 +2037,18 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 
 static void ucsi_unregister_port(struct ucsi_connector *con)
 {
-	struct ucsi_work *uwork;
+	struct ucsi_work *uwork, *tmp;
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
 		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
-		/*
-		 * queue delayed items immediately so they can execute
-		 * and free themselves before the wq is destroyed
-		 */
-		list_for_each_entry(uwork, &con->partner_tasks, node) {
-			if (cancel_delayed_work(&uwork->work))
-				queue_delayed_work(con->wq, &uwork->work, 0);
+		/* Tasks that are already running free themselves */
+		list_for_each_entry_safe(uwork, tmp, &con->partner_tasks, node) {
+			if (cancel_delayed_work(&uwork->work)) {
+				list_del(&uwork->node);
+				kfree(uwork);
+			}
 		}
 		mutex_unlock(&con->lock);
 
-- 
2.43.0

