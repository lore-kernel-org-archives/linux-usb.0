Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412197;
	b=bt65NJlnv7GqSSiXVR4SIWJsI+Vz35W3o26WUoH9B8WQd/MoWmt5eC7791XHeH246ngV
	 ltUC73YLE67m145ZhOmF0egTj+cu+qylSB6ED5C4QJ2Qnq0YwUKDMu2d2NOGkOfNyFUNv
	 rqRLEVHqNfNdEqFg/xwtWxWPq91DVjPDOG7RFhmL/2cvmFLrXnVnXiWQGjGaA/ZmCVrUd
	 KFBXGKwuS71GQbSYM3RRo9+QgzIWKR5ECqQQEQo/pGC+Vh/QtuVh1rZV3E1bJIMvdQt1T
	 aSNpqcktrA7GnoWyhIfwhD/Fu2Xd9jnBmOmqMsuaPpcN/rT0PZayHzw4BrM2UiBov+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
	b=Jd/i0nmNAzA+Ujq2V0dL6M4gdHuXq75qPYQbcl3rJQTrUEkaKPlHiWwejR8X2oVoDxDB
	 68kiInHteLnn3QqLtbKY7TsgitI9uRzU5VlAY+fOMZILXV9QLuMUpm2ycY9QfrrNTD7k3
	 uB4EwfROpXG5fNNNI0/OaQ4mlYlMFTDSF0h9rH8g7fLvRvra1z2KJZYDSIUbHEC8OFbGR
	 Yg6QCsULHHOHq6I7vQ/gAfb64EEO58sPyxj2rMtcrSvyf1Z9GElJXJtvffYSIftHjIoYt
	 EpA5PhpauFvFFnqhFJNLfB1i2tb3HA94XuXukkvlWI/LETIEziVPvEdvt+WD4mNAy9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vqVNrMjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E825F606A324
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E825F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=vqVNrMjz
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1818397c88.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 01:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412196; cv=none;
        d=google.com; s=arc-20260327;
        b=B2Dh4h8BwoMZ6uZLRyt3oc51Z1C+EgRQExEapPGUAawB9odAECQB4G5+4lQ6xlUx6a
         ayHSAq0pRWB0BTfbDKWOzDJdl2lswTp6+segU6QWpXJoa7GY1WJC+uf4Lrm9aczFtkMc
         5Hs7C0TWCeoXShueROC9hwZkvPS8qDxZzEMXfoBhE3KF7aNaGBdRm13mEZz0kxPKiURA
         yg98MMbURtk4svWZhrD1CqLNVogR5qH5+G3Sq0RGVFlDAZ2u32PVZ0F0jQaH8DzyX6n+
         l/E9YaE82+ICBj10AK/saaMyaXGg9hqJwo0tJgaO0RiyZl0ciWnqCBdkH04MUR8MHtx+
         RRbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        fh=U4hjJTbPfO0aDsrk/vvkt4YxBPMcffPXkRa/e5gPR8w=;
        b=Gj0Qs/uFvwqzBcOfQ8O19W4pgI4nnOtb6ke4VtpZwOZMT0JdaGWiArYXnz3nxltnru
         o//HqkOVYMvU1Lzs3Di/qUkHk7+VnPkTX1FzFfn+JOl/6R0inn648QHBNwnvYFLTxBNv
         PLOBsnNcLoZ3COBnwfnjbBQIeQJj42xj8QizLMLgyZjelvNli/c1vQUTefUtEVsQFpm3
         wRdtY7X10wfJQ0xtR6l2kTpMiWbNS7b1b9pNBxYycU3bV7DdeOPlRZAP2QMuU/AiD0/e
         xRKKxGonJmf8q+Ajk80P29cY7VcXiqObpohTWyZ0cJ7xvYd/V8nMo7RHHgFyKv1FA9yO
         /8LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797412196; x=1798016996; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=vqVNrMjzRWK7ps/CO7+kEjAZZgElfFvinLadaOb05Xbmg+Z/lTrABY1XNg8H22Z7n/
         M048UJiK+Dp2XvKRloKPZeKnZZjtqgjwbLY1D/a5X2ezg/hB+nDGwe9Ynd9AvPFKPsDs
         Gnedt65w7JQyPojST0bfDCzcGU+ic5buSrTB0oWyXAlp0EZYW/06VtniL+e2o/RRThp9
         ov53GLcJUIa6wMQuFgzDiz6J0KGL8LNbcivQwY1jx0JY+Wta6CuusO6jZ2Nxn75fs0qm
         tZSxL+cilm2EdFpxyRAWbyMjpk6U78Kob7E+djRznEDayIhaYFdap0mDaMymcijyGchb
         0dyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412196; x=1798016996;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RN9H2l18fXq0NWHfrv0hzET315yC2ZvbEmMhJ8dN7jc=;
        b=lIzOZ1+gES9I14NXAJBGqWx71hvluCkusW5rPxYxLTq+y/FNV009PcnlXyScq2gsnQ
         J7+iIM4ireIrOzK7G3h/4H1O3ER9g1sKxjdv+PMSNvdtHy39G5MSDfYJHPbDjFVFTBgU
         VZa77DI1Srirdmha0WIvIGTD+Ee+Xisw8Rz5h7k3kx23a8k3mEc+gf85G/aK0e2o4AOl
         dRHbl5cqNuY3S8ODsmLbx7bQwsxusIflSOhkSxORM6JFLpQgO8H6PEQtLREyuXao/rl+
         Ckzm3JFWb1AA39UoWHlIFaQhTLvzx1a8pYmyuMQ1y9raTzJKkTb6y73yIQ6DFaI+acf/
         aGgA==
X-Forwarded-Encrypted: i=1; AL+hErHD6lsAOFNaNPuckZ1h9lgjQlpTLMWiCnJPDmXScnVcstEv77K0XB2PaEItNQg524wem75ch49NzEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+IZUSULR+YOw/iYGrJ5otbvK8vBQtpAeQl1eOL/wIcu6pc+7T
	v+a7dH4+NxLYSL2EHbJv9s3JTQ1+JnHh0zZSGkj0Wymko9Vmyd6f48GRH8WNP1d6tqHMj/rRyPp
	kq//xkjHD5OtANh+M5e+vlbiLmUwHtl3ZBX/VHz8wbA==
X-Gm-Gg: AZFdTZft8LOASoFnEyWWy+6KNe77U43k4iC4ZGGxYa5dole58eAJmm7TCA/VSNVly8J
	ikScj/I8zM3vu7Wr5Knw/RcThm58eYqpygFutyeNhUzpYEaozR9OqAziz3dSwRyWdWAW0lrKK/h
	e7V3/N44s1pKXsF+GQpgHTVPHpRCcSMqPIiKN6mc6vj4u+bF7KhaDuzvvF5J89iI9DJyCnHRdRB
	j18Cdq8LkNZ4+x3KeJczRK4EdIaXO/Z0qtNyXk4Qk02mKc1OHuisZ7AXiy4DL47YU+qPUmfyPVL
	QWjKlUkL0BE6+VZnNgN6WqgoyrEhydl5TWcjYPOkkuF6tPSVZYXPXRk35xFsYg/ZbFTts0LV5cx
	M/SUrpxvXjCGBKXK5Mhu9iAhtCETLB44vaeONivNQ5wUAK+yhJGGR0Ax9Pt277t7D6GO0m/LjD6
	QSDBU=
X-Received: by 2002:a05:7022:7f0c:b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b858b7267cmr1869105c88.5.1797412195873; Wed, 16 Dec 2026
 01:09:55 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:39:43 +0530
X-Gm-Features: Aa3M54qqD895d2JF-Kd5FJUHYHiqSMYrmd0UHA9hoIjVyhKivC7sVa44kWkcyAc
Message-ID: <CAAPs2HQ+nqWL6a0htVK1qfFNhsdfTmPPrLW_zYRNANgaM6fBiw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] usb: dwc3: recover USB3 link after controller
 power loss
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Fabio Estevam <festevam@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, imx@lists.linux.dev, 
	jun.li@nxp.com, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, Sascha Hauer <s.hauer@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"

Tested on i.MX8MP (Mecha Comet, onboard GL3523 hub) on top of
usb-testing. Without the series, the hub's SuperSpeed port stalled for
~2.5 s on every resume. With it, the SuperSpeed port resets once and never
disconnects. Kernel resume time goes from ~3 s to ~0.8 s.

Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
