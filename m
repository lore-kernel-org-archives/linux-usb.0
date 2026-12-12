Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066864;
	b=s8CA/uTHvhyXWo2hcWMBOtjv3G5kODho7DqmTcmYfu047j9aXPoeCgOoasL9dmQy237N
	 Zci5gO/umAn4ruQogY6QfXCb55oIMr0d6WU/QcwW5Cvi37Y/qSNU+AbkBcf1ssXWmmWNt
	 5u7xsV59YPTNkK0nS0DnOkM+N6Cqh65rsaqtrad2/84ooizJNMl1JrRbvQpjLtjVkqVoP
	 JrGcjZGAcPTzD1f4KUWDIMD0F5CMqRGXi/V81CMulTjPEr5h+RuCfBVvLuRjhIwP+62u6
	 aWjwpQyD1Lpk2Q7CLwJWfPA6NcuyK0Q+6bZ60pxTsBRkUk7nkY3dBYQa8S1DBLtgozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
	b=Ozzfb1GORkGqIsXQKzZUaywPXmcbQdvUaw5kxnbyV0vg0EMFOmYFtEiXfxQUCC6a41gm
	 KdPek/TtUG+NOB9MLgepLBdXU5Uz5bGZbQUSv3aD09Cj0ukv1Yn1IdMjQ3wJwz8SRljxM
	 VvMCmWq9P5r2zEvfZ1LCccO6SyQWOuEM3JuemWy9PYfO8zDXQRFWkTzthzdSIg4Yoggmo
	 riH2iZOKgWtfvYWI+QxK6iHZVTWux+2e7B2cYvTWakl57PW6JQWBmBOcSfN/knOnZxnTl
	 NfIHvz8yDEuXhb4TdIS+4Dq8ACsCfOa+XP+AyA4AFQ08n9R6YiFqTfMlyQotDmgFA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEF6606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1119312f8f.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066862; x=1797671662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=Yk3TW5mUN7CenQNy0CyRd790xZSpGIosdHULTvuLxgUe1V04VRN17rxB3g4xhRFAFL
         9SnGciJepwXI//Fc+AtaMhQG/gtnh8J+p1DtvpsYbS5MtdzQqlyB1F+eRcO6qL/eAvm4
         NiIsN0Lty2OFKOHNo7WYkG46tgv1qexOLjSyog5UT0WUcn0vOPAnKQk6tdoxHrnNPMKZ
         fmuULPg6DjssKLOrTLRJy2oMkRm3SR9spzXE2Wd4/bJJGCHaH1DeTEn9lHuWSYxKR869
         S3cxPf+xORi5ewtL+Avpc/qBg1R8H7G5obQ9HzlWSnxYo2OTWlWGTmnAk39TyaSm6Lff
         x4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066862; x=1797671662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=27rz1aHBO3jI2BeWlBP6O9PhqYiDam8Pi6FG2ajHDbnPeXW7i3M4JuvxdfLVjhMZdA
         lEkNATwZRdNF7qopXo4+vfl1XW3St3Ts6zPe6OMiF+2cQothdPklRN40vu0s4mbwMEDW
         UmRSFnx1cv5NbBev+5bQ33D4DAP44q8WPZ/ZGbf5xM3KkcmUT+7g0185zc3AlvNq5d7S
         faiPaJx7XxSyr2RtbO4DwtKiMeEWcO6cLw+/YWVoHTTgdHbdPmTNDX9PQ3qWn/Nx4Dhm
         +p+2vpjeU7c3/LPi9IaGXCmJAGpf7EQ+K/hi8rgpXmIkyxegx3/G8HQbw8axjowYX4wL
         InGg==
X-Forwarded-Encrypted: i=1; AL+hErEediJpNeTpILZRXp03Hp1ueZvgnho63GWMvPrTXw1o/dKY0uFxA4J3U2qtu3GvBdfs9KrtNtTRNVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/n98gXgzuNRktffOEgF8Rjj96k558fwt1kU6JjsLJiBiwSny
	1h2mU7GnTgTeuuTGvZGuXj/GSZxzUUomyrFbYsg7eq9ueaQYncgeyJ1c
X-Gm-Gg: AZFdTZf5cwdlgZRnqSv+u96Fta/pnxbK2ytz2RzbZKxLEEIyFfJ0J2UY1iDpifCCbtj
	0U6qgHRvG7KDh8J1e3ayN7rbOQDyNo/faqeOH5pU5uWxU4fVj32JHC7G029aw4AkhIhZZeE1Xfh
	tI7GZXK64H4AqZSvTK4/dF5BPrmtJLfianqXBTqnbSMH8XG2hx7Ic6kkjWO1gl9vtfjgLag6z9j
	o1KP2VWTvbLqenj3swhpsvQBhJIlshkZnOhyoRyqAjq4MazokxxF0V7It7w8juvfQ0ZP2L42qFT
	T4Hb6vOxheV3hkTAYUrz8zxdySTsSQ3/KFePrluIkU2BQ7oma5LpWZZhXsI+oCdMTxDmGBH5Bn+
	i9zDum+Qp5mp2i5RSEPIHJBAIoTjI5j7tDou7eeOxIKZk493VT4dKpqWnto3X2rq2xjZFHrj3BU
	tUQcR1VDuYkjqHwzCSQjD3kkrAm2Vqvb2R4kZGzNVUn/T1B/kWrIYBG3Jc4SsWPsqEZzz+oPCVC
	IfHAjOPMhFWxLbHY87xC3AbCeeEz8yGf+ukUTICFK02q+Dj8IKdE4uAcy2staBwIz8zBU5sN6mf
	zS040kDUQ4WYi2F156pk3XN6YkDIhMfAak6b4UaO+tndeUh7NyVXedyZ/WoNQgsbmSQWO9UdaUY
	A6nqWpeS38+rvlQdKdEqoF6P5pACGRq+3GgBh6PVWCp0=
X-Received: by 2002:a05:6000:2997:20b0:487:27f9:840 with SMTP id ffacd0b85a97d-4e4e7333534mr1500062f8f.53.1797066862367;
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33c7c4198sm10550341f8f.0.2026.12.12.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 09:14:05 +0000
Message-ID: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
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
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without
    Port 0 in the normal orientation fails with and without it (-71 on
    address), a separate problem. Not tested on a kernel before b38fa168a848.

 drivers/usb/typec/mux/ps883x.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bd..088d0b5f371c 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -178,6 +178,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -195,6 +196,21 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		msleep(60);
 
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
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

