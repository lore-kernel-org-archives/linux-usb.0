Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209386;
	b=MYFU5rePzVKD8bIS1bRjS4KiQ7Y7YSRAhzmKLhhr5ttwLqIEN2fBonstHUDweWHhctYp
	 LDPlF+Kyndi8gUw8+O64wxGFMMV/5/dZiUgVZKYv3nxRz4ahEKocwyveOyIC9Tjl2qP7+
	 sId9VbH6oIchmOfi8NeFYvD+IJt8BTnCFr+UIfUYVdc9FOgMipq/yMNhl5Cxg1XwaBvzz
	 PjBBeryYaZDAKE1efHwuyBvrVkeqEPiaHAfEih2/X9hYLJkpzy6yDvagJsaDRZ2eaTJLS
	 +g/mk+k88gwXjU3MNgIy9GPSGzPwLPwO9OgXdK07Qtnzgy3OAoevUsGlzaCnQNDiU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
	b=wh57V0Ri3sfTEgEu6jN1LYCkIx+KBJI95tATeqTYGgKOti7A54W7TWZwWBiCnS8dKDes
	 qf5PgIhubghZrxKc00AHSIKCyv9i6Hrae5SXf/fxzYjlqx9Iz2LONur6OeHdY/stesrcw
	 oUA/JmR6Nu7y5z111PbCRcON9gkwo1WzRuYJeb5e2sy6rgUAVUcRS8U1dOBnOeOoS+sBX
	 9RTc7VV7xJ0pW81uj+6PGY9FyH8FDDjbCPoM5j6gR3a8G5kaOqiAPo9VE38QBhUEnE7uP
	 aefmOcvmRpBx8w00NvQspIyipA5MLn5jCqJ4dVd1A4fl4mNImCGnrZgNjeme+bmgH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FR7jCsQr;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA17606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 00:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FR7jCsQr
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0634667aaso12098435ad.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209385; x=1797814185; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
        b=FR7jCsQrQT7qFoZQH7M2SjqfDlDyNYpMgWBUME71eS66bW0XtZgKoCRyZNA57oVCfa
         y4xKMGb2NnX/vEIzXZbvvwW+fzfr2qn/jLHNmVq0B9RDf+A60Dlh+to/12dwDYZNPEvh
         06J7BTLam3mBIaMtKyX8wzH2d6UcIC09rg3aLXMpJd79T6In3yxXf8p0iXwyq3v/LRte
         u6ZmGuEuf4PSe7OTl4QB0E/HgJT21A4CzsFRdZRAK6t+Olty1rt/knA2POPbvJWjbd/m
         MG1CU6aENV4+vXYJBELKPtA7ejpmXy8dCBaeeMjhW96n/cMKBje34QOUeciOdF2C9FfF
         eiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209385; x=1797814185;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TEVqnyOacMNjNIHCLm+Wd3yHgs3Si+UEtsrJKt2cCA=;
        b=M7GBYlcc6v0jGRUERmFSv8obp8pbS5gXWJu2pPWKEIILbJ6SAo5XKvCuAw/rmWTFr3
         6VUyaOOXpjX04pqNhge54S9gw5HE65NzZEhk37dF1GxpfgTwEYYzh+sQj7O+ayYNWbFH
         067pCZ9CaKAwIqsxFSh681+bJn0vrgebI/D+lei6HC/PqrU3U7Z4vxKiY1HsoE5wxmXS
         TRqoOFvjUgbV+L1kqJFPt0L7L1rZa4bgmU/ogdzS5QCRBhUOBXmGDL17szkRmzv54wCU
         wHskveOfxz36j20wzxtqTUU8RSrnFTZAc0JuED92J6lOlHWfx8eNtPl6gZL05/I2c6x3
         11vw==
X-Gm-Message-State: AB4q+uFBNWER4/onD+kMRcqSoYOtL6bF1oJ+lgwgikZYfrrNBkePyW38
	a23Sk9rWfN9P9qGnmil3gZBNCj3MeoHgJMzOb/ZkxZd8a+FxAetkQ3/M
X-Gm-Gg: AZFdTZfgoTBb1xl3xbWhZBEXHtArrZc17Tt9SlnJtssHQThcOFhkYuIyVDILCFo6z5f
	oqInG0TetwPr6qL4YDWjXgnsTHliSXhKxHw8210jJnFoos2u+UAdJzB1FMKmuvNN+mO+YcWDLT8
	ehP7FH58KLdEmQEIRXi2z1XVfqHoE3MxMqBlAfrdSryjiVpPoy8F/UHq9EDSjItnND8cUOfLK6x
	IPILZzJLaxGyOM4WrX8SbmFGst9lZwk9+/v4qh/ncQ7ZBISvYW2ZJSA3LGDZiZXCW8P5xMsX2Xp
	GPV+7LI4j7nTIiCiMzvvT2fXiMWYrr+qFxTKG2VHc4OexAYMUEkp7uPJKifDwLuMIb97UQi2CvX
	9hUrUvBGEIl/dRX9xPryAJy/FUbbzq+pgZxSuReNig9vXFAm5F4MJELHsTlJhlkxWZX5LBzFtgY
	RgHRO/onONY4dRDKahSg2PBjUnOZ3+aK41NQSQn1pdjrAvUTCFq64wjh4hrMllDyVMBIsavOdER
	ZY/K/O5Wt07fhjOvWtLOb0JitHc2vbjtvqdfB9K4WgEZoVURRNqJ0UPsUkIWmc1IxHlxPuFF3S9
	tyNGSPe7tghmE/l3Al79RLrNk8hu0rjNmVmSmY/aKFDZfYBEIY39KF3UyfsHCXDeEC6M7l6V3gS
	8//ATyjLFnWIj4VXrNB0c214KFzofM+uHRD1PEh/Libuy15H9FmlH3qwE
X-Received: by 2002:a17:902:e552:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f49acc3196mr36781885ad.24.1797209385401;
        Sun, 13 Dec 2026 16:49:45 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9cf9csm25429775ad.58.2026.12.13.16.49.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:49:45 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: gaokun: Forward HPD low on physical detach
In-Reply-To: <sashiko-outbox-266665@kernel.org>
References: <20261213085321.1636-1-getfeus@gmail.com> <sashiko-outbox-266665@kernel.org>
Date: Mon, 14 Dec 2026 09:49:42 +0900
Message-ID: <179720938258.24928.16748753497935693157@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Yes. I replayed a DP-to-USB transition against v2 with a mock bridge.
After reporting HPD high for DP, the driver received a USB-only
update with CC still attached and HPD low (09 19 -> 05 09 in the
EC's 0xd3 port data). It skipped the disconnect notification and
left hpd_connected set.

On a Huawei MateBook E Go I used an instrumented kernel with v2 and
a separate orientation change. I switched inputs on an LG monitor,
turned it off and on, and unplugged the DP end of the cable with
USB-C still attached. Of 21 right-port updates, only one selected
USB-only mode, before the first DP connection.

Unplugging at the monitor gave 09 09 (DP, HPD low). After reconnecting
and getting video back, unplugging at the laptop gave 02 00 (no CC,
no mux). The bridge received one disconnect in each case.

For v3 I'm looking at handling an explicit switch to USB-only and
checking what happens if a DP HPD-low report follows it. I'd like to
avoid sending a second disconnect for the same transition.

Thanks,
Lee Youngjoon
