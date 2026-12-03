Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258921;
	b=PQ4CEughfxxj82l8qA62GSSG9MiWTuPET/f7SZ4IvpL1wOEMPGd1m7bXkuQDbch2JJ2H
	 9pK2m7LocIAo0ly5uc8oO0DzHi+uadKYADRuhWWJB6ZP850eCXSrnA7pZzkJh8JVnvLbn
	 uk8Xog9c32JYBPV+0Ing2T8YYBxXvM9wJQcHLNF4EH5+rlHd75yCYBU4pITLDBZTJ8Db/
	 /8GNtdg0eb5d6l2ofKLbwShINeWu0PL7l6KBpL70y8p1HX/y8qHg84LMwEqTz8tswia7A
	 nvZ/qetLbrqNdtDrcvuaTXCAIUWiXCBmf7+rbaFY6t8Bp+7+KZpS47G1B7QP+3QjbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258921;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KrMVbK0MUdXTZcdUxGKhHHWYruTMwkz71K88+BgoKfk=;
	b=s6+ShrfbMBPlZ19T3P9dgfGrqwXN4SnOSAZqt6bvS77RqkwU4NKSQ4It6mEVgh2I0B84
	 OtZJTABGTmb8ThOAV6GaD3SViYB+7vfRYVG0KNymzdkA6JrffMPDxnjux4jzjCCz46Ua/
	 753nnPgT+jelwsR6J+pPDuNZdrYZC+EE1sLAdvT5c7CqFauRHDKmOrz7cFobqRfEzuaDw
	 T7KJVRbU9wOl1lKAQYmgA634bgP5UDoKY6UnOH2SPuohKqPhPkGQgUvGcTOwgfU3mU3ae
	 Souyog/KH0MKCgRC3H5uItfQq9PO1TNZMW/7L/ftw21FITxpRQv77XTvkdxDkinTh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF1606A32F
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso5687641c88.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 16:48:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258919; x=1796863719;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KrMVbK0MUdXTZcdUxGKhHHWYruTMwkz71K88+BgoKfk=;
        b=nQCXMFNyO2DNUm//s20q8S6yZmeCSXI9E7C7rSNS7NktwwfDrEAkPFwq3YqY7kpZ7j
         rs9HeW02/FCcVzdZsVCPzw3bk/J4hBg6k0gqpqJduGclkMM6JKyhzKzsmgEWXqyEZ6xL
         3jHxvdOUx93F1KeoND+hXPnOp/F2kXhiN/cPray/mWrS/LiW9/CDmuuXj7inGBpAau4i
         EpBhexf53EMn+gcMqasKCuvdvBpx2vRLT7ibDK/NtJ7LWt5CDCJKs+xNmYxR3dVDEcvl
         Xx5KcBnBDtfvxRxwET0mnnE0GTnvb6bvaOixk85BZfzZHzLnqJe4+AVHuiRlT5MpeRWi
         ynlw==
X-Forwarded-Encrypted: i=1; AL+hErG/pNPSMMD+d8XmjRuCXErzHPe570tZbkFyTRcc1OaIfei7X4LUr2WYdMsgx22a91ucRx7sTVqpqg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5R4hBTI3FLP8rZ+y9FrfcspvJS6dNA8lrrDfeCbdgx6GPcbpb
	LHSJy7sXKd2cX+LZQGg7OIoLIMVDzBTAAZFDP34i9qiMIZhvfhsC0IO/
X-Gm-Gg: AZFdTZd57eLDVEsNh2xOwHidATwWUecN4ix7HruPaEkgsW9HDp5mEe7FpqXAeTE2rR0
	IaSx7v21+UL2FwDY5VJuM7wSVymqmwYse0h+t/+Rwc3QA0uUaPmDocZayX6WkGhGpe2ZYxjfrnO
	5fUAjnxs/9hO4s0o/JSb1YbmAdfkiYvL8khBPiTdJsv9C07Qzw8rJv1DzuZ96Nj4HwK+y8+wTyh
	OBmL8UJiNwsVmsGfk2a2q9BUiTFFX3c7feE4/WBLUyWoenF3nPy+C8Oo4hFl13UsAdv4XOsPoix
	qVEeFTRI7eu+DSEnCH2KrJP4CRbd1C+ZPLLel4OQjsSGbOsrJpXBcOnZ3UiO78zEH6qfVf03DN3
	chRGW4EFIWbEZIoyYA0TVdDuemVrL+btu2z0sPU0PifV40xxUVIKu2qgrW4ukBBRlEzDRo2nY/p
	XdRAr42n4CdrBNOtkStHpzMV5tPx61uI8yYD2a1zCVk2dnFalmP7gUOPcaOkpVLdmpLlYOLoDU2
	4b0DrGi3IPZTF3mTbbDLEk5ILCY6CnzzSrn3PIvxZhY2yGqZ4xQlPkRcvrliNuUaUXRznVph6Zo
	2FYMl6p4wviOjunRxClaNtfOnMNhy8o3rTqXx/K5KCMUcld9OhLcqDbY94gywb31QUiPj+8=
X-Received: by 2002:a05:7022:b056:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b5568652e2mr43037094c88.10.1796258918610;
        Wed, 02 Dec 2026 16:48:38 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:38 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] usb: core: Fix three use-after-free windows in the USB
 anchor protocol
Date: Thu, 03 Dec 2026 08:48:35 +0800
Message-ID: <179625891568.5518.7782041808979544421@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This series closes three use-after-free windows in the USB anchor
teardown and URB giveback protocol:

1. Serialize usb_anchor_check_wakeup() and usb_anchor_resume_wakeups()
   under anchor->lock so a waiter cannot observe the anchor unused and
   free it while a giveback still touches anchor->wait.
2. Atomically re-check urb->anchor, increment anchor->suspend_wakeups,
   and unanchor the URB under anchor->lock during URB giveback via
   usb_unanchor_urb_and_suspend_wakeups().
3. Protect lockless urb->anchor readers with contention-gated RCU and
   replace busy-waiting in kill/poison/scuttle drains with wait_event().

Changes since v3:
- Use guard(spinlock_irqsave), scoped_guard(), and guard(rcu)() in
  drivers/usb/core/urb.c.
- Annotate __usb_anchor_check_wakeup(), __usb_anchor_prepare_rcu_gp(),
  and __usb_unanchor_urb() with __must_hold(&anchor->lock) and
  lockdep_assert_held(&anchor->lock).
- Shorten comments and rewrite all commit messages concisely per review.

v3: https://lore.kernel.org/r/179578612505.44635.14553263875690325600@kylinos=
.cn
v3 review: https://lore.kernel.org/all/2026112752-comic-stream-65a3@gregkh/

Hongyu Xie (3):
  usb: core: Fix use-after-free in anchor wakeup protocol
  usb: core: Close anchor capture-to-increment race in URB giveback
  usb: core: Close residual anchor read-to-lock window with RCU

 Documentation/driver-api/usb/anchors.rst |  14 +-
 drivers/usb/core/hcd.c                   |   5 +-
 drivers/usb/core/urb.c                   | 305 +++++++++++++++++++----
 drivers/usb/core/usb.h                   |   1 +
 include/linux/usb.h                      |   8 +-
 5 files changed, 276 insertions(+), 57 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
--=20
2.32.0

