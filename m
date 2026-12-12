Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109877;
	b=S5/piAGy6haoLc4Pc6n4E1RKFtHR8jvXaZ0VI3an7vV9pWsFpOgQ4iQZkl8JKtUuW7ef
	 uLGvZ1YuSk3sZB572WEYwU1maEerX6S9Hq+HY/3u1HH+X5JTVVE//oP6meWROnkHgXv9T
	 0tVBTkW3rDVRU9OrauaUd4+X3D3h0KSI2ra3KUrfycKcGQm2l1t9OlRgYOPutvHb4AH1O
	 x2VB06N+/m1aUjNzSuyTCDNXnUN1WrZ0qzOT3/hjtkQE/Ge9SeVQoT/heCVDaKV2HpaN/
	 zSOHsStAGXyQJDBhF8kAA1xxFk6a26qrEesjiYHcRgT1mYIGn/7qe1v/T0mBHMjC3tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
	b=1nfoion6ouU/0Hk9HiEzdr7SScSHQ81lXSEwBseZE67GscgY5koodkjdPrbtpynOGxLM
	 pTMpqd80kyHRxq6vuPB/hcvnao90hqdvr1DDeTHaCb/KmFOJ6/W2vc9UMwSaefUanujZm
	 lMfDmWf8rbzlTPo2vs9mZdeKQ0/C8u8yhBasGmfZxijnwZy7t0oPE5oan+8Txt4QnpMYa
	 d60vYL0uwHDJVExVYmZ33rV8PT7jjzp0mVB+lTTS9+3Vvrie45Sj8O6vXEWHY8mZisAvY
	 SPUyc0pm1818xRvadMH7fd9YsRngfHHdj80lcQZE01apdidUd14hBclerw5ztACSBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53DA606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 21:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1044471f8f.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109875; x=1797714675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=MBLLc5FjTz1bty6R24ciqxELgDhql2y2Ydcc1AO1ujGU5O0wr7pSSTBQmPVZy9YTLM
         nEmb/UJCMkePXUQ67O9OvzE5LzEAUDe4QyNV8OxcflARaeu+OC9ybBF9vcZBX15xpxF3
         kmnCmYpgzWzLT7gQSsXNR+qUPEw81i4EDuLprrAxdKexioT2lNxbUdG1gilNsFi/HoRL
         M0//vjKMltJLhLZyPhJMzaPaHzRHTq2ZiOcZAQOC/lpIPHjkLvR5toAqBP6EQ0n6gS7u
         GQxdeGEfgvWJYE5vQQRWcpOEyvhAXfczPUqXROU9rTwgcRcn10CuT4yJy4fTbVsogpK6
         FbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109875; x=1797714675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=IgJHQlR2cP6LR7nFUVr6JwB+wnA/Mkxtz3CmAmWFJaGv4r9X4yItJNdvCrYGtfj2rl
         cQfFEItSqao74Gxs1FPLQ6ZDQGpaYU/ClLdQWeEneVYjafLp9e3NjE3ZKAXrv7bTmWuY
         R6PGe3n9M+19YTluLyaUpnKdcjgARkWUwfKzN3cZljNoI4jAnPgbmL+xuajGOsvNEwXW
         zrADqRDz+UhSiG3ikoosTgLfSgbQkQAZbPY0KTDG9fb60tCOi6Ik9SMEYh50YWtSrIbE
         PQWHQLu3vuD2uGi6CZ9jo/ggA20gn3h6ouwZAQ4hRETJ8K0LtZ4i4v6cth2/5E76sGHL
         yHNw==
X-Forwarded-Encrypted: i=1; AL+hErH6+mSZIHMxD0JbIjCEI9EYWzu92KdIpTXo47q7BF5D4IFxvJ8bDSkSCKaHgPMQNWTO6LxbupB3c90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLZ3ifAC5KAtgXtLxlaq1gsfJhAY8WBt2MT/GTMMwvDoi0acHx
	ZHfGe307dlbhWGcX9nbtVgOmC0qINbqr30P/bt3C4NJrlZgRD8V7TuZy
X-Gm-Gg: AZFdTZdbRHuwtsa/JdsIlcdR8Fw65+fFLt2EbsgDZwZGmt9iHuKFEQ2b/mT+a8LbTGd
	y7JBTdSgal7L7JEarVb2HJDwrCOylM6QjWLrqZhZiSwOGkau7QZPKccS7NXEek+pqwrMmgaerT9
	zMtEdYS8G76DF1SCfSEV1wKM1+WA0QeF6C8VJ2B/VtmkMZeRyxzkXYV/WEE7KAVbXWBICqDFm2q
	UufCXWb2eLz5fU3uQ6NrEhT0fVZPbcHjpLPAj7jC+4i614aj7UyGgqhgAUv1JXBhhXHz4ad72w0
	BiVpPMuMYrNFo4JvhMAWAMO7wn6DPVoonarEseWEENQ7LCkXEA62s8QkKCHJYFLZ5bckdGLx9u1
	bgw1KbaP7yM1HK5R+USTyVUJVir2pDR0X7ZbbpuiUiot8s0nIUtMjqiOUIQ17AQIZaa+oSU36xn
	9+/iQ6GDBKILA4peu+YDSAr8HekrXHXIzlxUIhMf+VAyW51XuD2+/KB7L4uMtyEYoCAqfsQrYXY
	PqYl4D4RltzwmccAUXvYjsG77ud4uiVyQ9Sc1G6Ip4d+lp0TFTD9e7aqWHZNSmm2e/7uY2qh6Xc
	yjJnKIyjAfeJc4eSRkAdin+MxqKy/hEDj9ZbHf72UqYOHsVzSxhvddcTe1DWF/0vM/30JGpuLAN
	SvMWdfG9C0spf48+XjJe3d2qXkZGP7qiQBH7JzRVule4=
X-Received: by 2002:a05:6000:40ca:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4e4e723dd57mr5176776f8f.26.1797109874760;
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fbesm636117f8f.49.2026.12.12.13.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Josh Pozzolo <sweatshopking@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 21:10:59 +0000
Message-ID: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since the retimer is powered off while nothing is connected, it gets its
final configuration right after power-up. On a Surface Pro 11, a USB 3
device plugged in with the reversed orientation is then not detected at
all. The normal orientation works.

Write a disconnected state and wait 10 ms before the real configuration.

sweatshopking reported the problem on the same machine and proposed a
similar fix.

Written with the help of an AI coding assistant (Claude).

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
    stabilizing delay on power-up". The tests below already had his delay:
    it does not fix the reversed case on its own.
    
    Changes in v2:
    - Rebased on top of Jens' patch.
    - Put the retimer back in reset if clearing fails (sashiko).
    - Added Jens' Tested-by.
    - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjesusmiranda@gmail.com/
    
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without

 drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 9c0a78e19546..988c7a6b259e 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
+
+		/*
+		 * Start from a disconnected state. Without it, a USB 3
+		 * device plugged in with the reversed orientation is not
+		 * detected.
+		 */
+		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
+			ret = regmap_write(retimer->regmap, reg, 0);
+			if (ret) {
+				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
+				ps883x_reset(retimer);
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

